import importlib.util
import unittest
from pathlib import Path
from unittest.mock import Mock, patch


MODULE_PATH = Path(__file__).resolve().parents[1] / 'db-role-management' / 'main.py'
SPEC = importlib.util.spec_from_file_location('db_role_management_main', MODULE_PATH)
main = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(main)


class GrantDbRoleTests(unittest.TestCase):
    def request(self, user):
        return Mock(
            method='POST',
            get_json=Mock(return_value={
                'instance_name': 'project:region:instance',
                'database': 'database',
                'user': user,
                'role': 'readonly',
                'gcs_uri': 'gs://bucket',
            }),
        )

    @patch.object(main.time, 'sleep')
    @patch.object(main.discovery, 'build')
    @patch.object(main, 'default', return_value=(Mock(), None))
    @patch.object(main.storage, 'Client')
    def test_user_is_quoted_as_one_identifier(self, storage_client, credentials, build, sleep):
        blob = storage_client.return_value.bucket.return_value.blob.return_value
        uploaded_sql = []
        blob.upload_from_filename.side_effect = lambda path: uploaded_sql.append(
            Path(path).read_text()
        )
        build.return_value.instances.return_value.import_.return_value.execute.return_value = {
            'name': 'operation'
        }

        for user, expected in [
            ('person@example.com', 'GRANT readonly TO "person@example.com";'),
            ('person"; GRANT admin TO other; --', 'GRANT readonly TO "person""; GRANT admin TO other; --";'),
        ]:
            with self.subTest(user=user):
                result, status = main.grant_db_role(self.request(user))
                self.assertEqual(status, 200)
                self.assertEqual(uploaded_sql[-1], expected)
                self.assertEqual(result['sql_executed'], expected)

    @patch.object(main.storage, 'Client')
    def test_invalid_user_is_rejected_before_upload(self, storage_client):
        for user in ['', None, 'invalid\x00name']:
            with self.subTest(user=user):
                result, status = main.grant_db_role(self.request(user))
                self.assertEqual(status, 400)
                self.assertIn('error', result)
        storage_client.assert_not_called()


if __name__ == '__main__':
    unittest.main()
