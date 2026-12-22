import importlib.util
import unittest
from pathlib import Path
from unittest.mock import Mock, patch


MODULE_PATH = Path(__file__).resolve().parents[1] / 'db-roles' / 'main.py'
SPEC = importlib.util.spec_from_file_location('db_roles_main', MODULE_PATH)
main = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(main)


class ExecuteRoleManagementTests(unittest.TestCase):
    def request(self, owner):
        return Mock(
            method='POST',
            get_json=Mock(return_value={
                'instance_name': 'project:region:instance',
                'database': 'database',
                'gcs_uri': 'gs://bucket/admin.sql',
                'owner': owner,
                'agent': 'agent',
            }),
        )

    @patch.object(main.discovery, 'build')
    @patch.object(main, 'default', return_value=(Mock(), None))
    @patch.object(main.storage, 'Client')
    def test_owner_is_quoted_as_one_identifier(self, storage_client, credentials, build):
        blob = storage_client.return_value.bucket.return_value.blob.return_value
        uploaded_sql = []
        blob.upload_from_filename.side_effect = lambda path: uploaded_sql.append(
            Path(path).read_text()
        )
        build.return_value.instances.return_value.import_.return_value.execute.return_value = {
            'name': 'operation'
        }

        for owner, expected in [
            ('database-owner', 'GRANT "database-owner" TO admin;'),
            ('owner"; GRANT admin TO other; --', 'GRANT "owner""; GRANT admin TO other; --" TO admin;'),
        ]:
            with self.subTest(owner=owner):
                result, status = main.execute_role_management(self.request(owner))
                self.assertEqual(status, 200)
                self.assertEqual(result['status'], 'success')
                self.assertEqual(uploaded_sql[-1], expected)

    @patch.object(main.discovery, 'build')
    def test_invalid_owner_is_rejected_before_import(self, build):
        for owner in ['', None, 'invalid\x00name']:
            with self.subTest(owner=owner):
                result, status = main.execute_role_management(self.request(owner))
                self.assertEqual(status, 400)
                self.assertIn('error', result)
        build.assert_not_called()


if __name__ == '__main__':
    unittest.main()
