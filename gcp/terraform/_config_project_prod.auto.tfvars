prod_projects = {
  "express-prod" = {
    project_id = "et79zi-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/et79zi-prod/roles/roledeveloper"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "projects/et79zi-prod/roles/SRE"
        members = ["sumesh.kariyil@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-pay-events-webhook-delivery = {
        description = "Signs OIDC tokens for partner payment-event webhook push subscriptions"
      }
    }
    resource_iam_bindings = [
      {
        resource      = "projects/et79zi-prod/serviceAccounts/sa-pay-events-webhook-delivery@et79zi-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        resource_type = "sa_iam_member"
        members       = ["serviceAccount:service-428188281893@gcp-sa-pubsub.iam.gserviceaccount.com"]
      },
    ]
  },
  "analytics-int-prod" = {
    project_id = "mvnjri-prod"
    env        = "prod"
    iam_bindings = [
      {
        role    = "projects/mvnjri-prod/roles/roleba"
        members = ["janis.rogers@gov.bc.ca"]
      },
      {
        role = "projects/mvnjri-prod/roles/roledeveloper"
        members = [
          "adam.bush@gov.bc.ca",
          "anushka.halder@gov.bc.ca",
          "genevieve.primeau@gov.bc.ca",
          "harshiv.bagha@gov.bc.ca",
          "james.mcfarlane@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "john.a.m.lane@gov.bc.ca",
          "melissa.stanton@gov.bc.ca",
          "monica.mow@gov.bc.ca",
          "mike.huffman@gov.bc.ca",
          "olga.potiagalova@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "pam.sherwood@gov.bc.ca",
          "patty.stemkens@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "vikas.singh@gov.bc.ca",
        ]
      },
      {
        role = "projects/mvnjri-prod/roles/roleitops"
        members = [
          "Brett.cassidy@gov.bc.ca",
          "david.draker@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "michelle.hohertz@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "jordan.merrick@gov.bc.ca",
          "tyson.graham@gov.bc.ca",
          "varek.boettcher@gov.bc.ca",
        ]
      },
      {
        role = "projects/mvnjri-prod/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Brett.cassidy@gov.bc.ca",
          "david.draker@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jordan.merrick@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "michelle.hohertz@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "tyson.graham@gov.bc.ca",
          "varek.boettcher@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "Brett.cassidy@gov.bc.ca",
          "david.draker@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jordan.merrick@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "michelle.hohertz@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "tyson.graham@gov.bc.ca",
          "varek.boettcher@gov.bc.ca",
        ]
      },
      {
        role = "roles/oauthconfig.viewer"
        members = [
          "adam.bush@gov.bc.ca",
        ]
      }
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/mvnjri-prod/serviceAccounts/sa-pam-function@mvnjri-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
    ]
    instances = [
      {
        instance = "fin-warehouse-prod"
        databases = [
          {
            db_name = "fin_warehouse"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "pay"
            database_role_assignment = {
              readonly  = ["sa-notebook@c4hnrd-prod.iam.gserviceaccount.com", "sa-job@gtksf3-prod.iam.gserviceaccount.com", "758264625079-compute@developer.gserviceaccount.com", "adam.bush@gov.bc.ca", "vikas.singh@gov.bc.ca", "darci.denis@gov.bc.ca", "jia.xu@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "tyson.graham@gov.bc.ca", "varek.boettcher@gov.bc.ca", "jordan.merrick@gov.bc.ca", "michelle.hohertz@gov.bc.ca", "david.draker@gov.bc.ca", "Brett.cassidy@gov.bc.ca", "jay.sharp@gov.bc.ca", "olga.potiagalova@gov.bc.ca", "james.mcfarlane@gov.bc.ca", "john.a.m.lane@gov.bc.ca", "sa-strr-analytics@bcrbk9-prod.iam.gserviceaccount.com", "patty.stemkens@gov.bc.ca", "melissa.stanton@gov.bc.ca", "monica.mow@gov.bc.ca", "pam.sherwood@gov.bc.ca", "harshiv.bagha@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "genevieve.primeau@gov.bc.ca", "chiu.oddyseus@gov.bc.ca"]
              readwrite = ["mike.huffman@gov.bc.ca", "anushka.halder@gov.bc.ca", "jimmy.palelil@gov.bc.ca"]
              admin     = []
            }
          }
        ]
      },
      {
        instance = "fin-warehouse-prod-clone"
        databases = [
          {
            db_name = "fin_warehouse"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "pay"
            database_role_assignment = {
              readonly  = ["sa-notebook@c4hnrd-prod.iam.gserviceaccount.com", "sa-job@gtksf3-prod.iam.gserviceaccount.com", "758264625079-compute@developer.gserviceaccount.com", "adam.bush@gov.bc.ca", "vikas.singh@gov.bc.ca", "darci.denis@gov.bc.ca", "jia.xu@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "tyson.graham@gov.bc.ca", "varek.boettcher@gov.bc.ca", "jordan.merrick@gov.bc.ca", "olga.potiagalova@gov.bc.ca", "michelle.hohertz@gov.bc.ca", "david.draker@gov.bc.ca", "Brett.cassidy@gov.bc.ca", "jay.sharp@gov.bc.ca", "james.mcfarlane@gov.bc.ca", "john.a.m.lane@gov.bc.ca", "sa-strr-analytics@bcrbk9-prod.iam.gserviceaccount.com", "patty.stemkens@gov.bc.ca", "melissa.stanton@gov.bc.ca", "monica.mow@gov.bc.ca", "pam.sherwood@gov.bc.ca", "harshiv.bagha@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "genevieve.primeau@gov.bc.ca", "chiu.oddyseus@gov.bc.ca"]
              readwrite = ["mike.huffman@gov.bc.ca", "anushka.halder@gov.bc.ca", "jimmy.palelil@gov.bc.ca"]
              admin     = []
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/mvnjri-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/560428767344/secrets/DATA_WAREHOUSE_PAY_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/mvnjri-prod/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/mvnjri-prod/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/mvnjri-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      jupyter-dashboard-int-prod = {
        roles       = ["roles/iam.serviceAccountUser"]
        description = ""
      },
      sa-staff-warehouse-mvnjri = {
        roles       = ["roles/cloudsql.client", "roles/cloudsql.instanceUser", "roles/cloudsql.viewer"]
        description = "Service Account for enabling staff connecton to data warehouse"
      },
      fin-warehouse-bucket-writer = {
        roles       = ["roles/iam.serviceAccountUser", "roles/storage.objectCreator", "roles/storage.objectViewer"]
        description = ""
        resource_roles = [
          {
            resource      = "projects/mvnjri-prod/serviceAccounts/fin-warehouse-bucket-writer@mvnjri-prod.iam.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountUser"]
            resource_type = "sa_iam_member"
          }
        ]
      },
      sa-analytics-fin-warehouse = {
        roles       = ["roles/cloudsql.client", "roles/cloudsql.viewer"]
        description = "fin_warehouse database access"
      },
      client-sql-proxy-service-accnt = {
        roles       = ["roles/cloudsql.client"]
        description = "DEPRECATED: legacy key-based cloud-sql-proxy access to fin-warehouse-prod. Owner: data warehouse platform team, managed by SRE. Retire after migration to IAM DB auth."
        disabled    = true
      }
    }
    pam_bindings = [
      {
        role       = "roleitops"
        principals = ["user:Brett.cassidy@gov.bc.ca", "user:andriy.bolyachevets@gov.bc.ca", "user:david.draker@gov.bc.ca", "user:jay.sharp@gov.bc.ca", "user:tyson.graham@gov.bc.ca"]
        role_type  = "custom"
      }
    ]
  },
  "common-prod" = {
    project_id = "c4hnrd-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/c4hnrd-prod/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "roles/compute.networkUser"
        members = [
          "andriy.bolyachevets@gov.bc.ca",
          "patrick.wei@gov.bc.ca",
        ]
      },
      {
        role = "roles/run.admin"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/iam.serviceAccountUser"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/monitoring.admin"
        members = [
          "anish.patel@gov.bc.ca"
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role    = "roles/storage.admin"
        members = ["anish.patel@gov.bc.ca"]
      },
      {
        role = "roles/run.admin"
        members = [
        "rajandeep.kaur@gov.bc.ca", ]
      },
      {
        role    = "roles/bigquery.user"
        members = ["jimmy.palelil@gov.bc.ca"]
      }
    ]
    resource_iam_bindings = [
      {
        resource      = "docs_business_prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["doug.lovett@gov.bc.ca"]
      },
      {
        resource      = "docs_nr_prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["doug.lovett@gov.bc.ca"]
      },
      {
        resource      = "docs_mhr_prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["doug.lovett@gov.bc.ca"]
      },
      {
        resource      = "docs_ppr_prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["doug.lovett@gov.bc.ca"]
      },
      {
        resource      = "doc-bcmail-sftp-prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["doug.lovett@gov.bc.ca"]
      },
      {
        resource      = "projects/c4hnrd-prod/topics/SCC-alert-prod"
        resource_type = "pubsub_topic"
        roles         = ["roles/pubsub.admin"]
        members       = ["patrick.wei@gov.bc.ca"]
      },
      {
        resource = "projects/c4hnrd-prod/serviceAccounts/sa-api@c4hnrd-prod.iam.gserviceaccount.com"
        roles = [
          "roles/iam.workloadIdentityUser",
          "roles/iam.serviceAccountTokenCreator"
        ]
        resource_type = "sa_iam_member"
        members = [
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/09b902fb-6ae5-4132-8167-dea5d0e7d165"
        ]
      },
      {
        resource      = "projects/c4hnrd-prod/serviceAccounts/sa-pam-function@c4hnrd-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "pubsub_dlq_prod.strr-emailer-queue"
        resource_type = "bigquery_table"
        roles         = ["roles/bigquery.dataViewer"]
        members       = ["jimmy.palelil@gov.bc.ca"]
      },
    ]
    instances = [
      {
        instance = "common-db-prod"
        databases = [
          {
            db_name = "docs"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = ["dietrich.wolpert@gov.bc.ca", "leo.1.dube@gov.bc.ca", "megan.a.wong@gov.bc.ca", "mark.ruffolo@gov.bc.ca", "ketaki.deodhar@gov.bc.ca", "thayne.werdal@gov.bc.ca", "rajandeep.kaur@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job", "omid.x.zamani@gov.bc.ca", "paul.adeyinka@gov.bc.ca", "steven.chen@gov.bc.ca", "meng.dong@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "notify-db-prod"
        databases = [
          {
            db_name = "notify"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "notifyuser"
            database_role_assignment = {
              readonly  = ["dietrich.wolpert@gov.bc.ca", "megan.a.wong@gov.bc.ca", "mark.ruffolo@gov.bc.ca", "ketaki.deodhar@gov.bc.ca", "thayne.werdal@gov.bc.ca", "steven.chen@gov.bc.ca", "paul.adeyinka@gov.bc.ca", "eve.deng@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "meng.dong@gov.bc.ca", "rajandeep.kaur@gov.bc.ca"]
              readwrite = ["sa-api"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/c4hnrd-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/185633972304/secrets/NOTIFY_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/185633972304/secrets/USER4CA_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-db-migrate = {
        roles       = ["projects/c4hnrd-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["projects/c4hnrd-prod/roles/rolequeue", "roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/c4hnrd-prod/roles/rolejob"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-prod/serviceAccounts/sa-job@c4hnrd-prod.iam.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountTokenCreator"]
            resource_type = "sa_iam_member"
          },
          {
            resource      = "sre-buckets"
            roles         = ["roles/storage.objectUser"]
            resource_type = "storage_bucket"
          }
        ]
        external_roles = [{
          roles      = ["roles/cloudsql.client", "roles/cloudsql.instanceUser", "roles/recommender.viewer", "roles/iam.securityReviewer"]
          project_id = "a083gt-prod"
        }]
      },
      sa-notebook = {
        roles       = ["projects/c4hnrd-prod/roles/rolejob", ]
        description = "Service Account for running notebook services"
        resource_roles = [
          {
            resource      = "projects/185633972304/secrets/NOTIFY_CLIENT_SECRET"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/185633972304/secrets/BING_API_KEY"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/185633972304/secrets/BING_ID"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/185633972304/secrets/VIRUS_TOTAL_API_KEY"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/185633972304/secrets/GOOGLE_API_KEY"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
        external_roles = [{
          roles      = ["roles/cloudsql.instanceUser", "roles/run.serviceAgent", "roles/cloudsql.client"]
          project_id = "mvnjri-prod"
        }]
      },
      sa-api = {
        roles       = ["projects/c4hnrd-prod/roles/roleapi", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-prod/serviceAccounts/sa-api@c4hnrd-prod.iam.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountTokenCreator"]
            resource_type = "sa_iam_member"
          },
          {
            resource      = "projects/c4hnrd-prod/topics/notify-delivery-smtp-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-prod/topics/notify-delivery-gcnotify-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-prod/topics/notify-delivery-gcnotify-housing-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/c4hnrd-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      doc-prod-sa = {
        description = "Document Services Service Account"
        resource_roles = [
          {
            resource      = "docs_ppr_prod"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_nr_prod"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_mhr_prod"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_business_prod"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      }
    }
    pam_bindings = [
      {
        role      = "roleitops"
        role_type = "custom"
      }
    ]
  },
  "connect-prod" = {
    project_id = "gtksf3-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/gtksf3-prod/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/gtksf3-prod/roles/roledeveloper"
        members = [
          "anushka.halder@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "roles/pubsub.admin"
        members = [
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role    = "projects/gtksf3-prod/roles/rolequeue"
        members = ["doug.lovett@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/storage.objectAdmin"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "auth-static-resources-prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca"
        ]
      },
      {
        resource      = "projects/gtksf3-prod/serviceAccounts/sa-pam-function@gtksf3-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "projects/gtksf3-prod/serviceAccounts/sa-pubsub@gtksf3-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        resource_type = "sa_iam_member"
        members = [
          "anish.batra@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        resource      = "projects/gtksf3-prod/serviceAccounts/sa-job@gtksf3-prod.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-prod
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/7905838e-782a-41f5-bbc1-1930bd3682fb"
        ]
      },
    ]
    instances = [
      {
        instance = "auth-db-prod"
        databases = [
          {
            db_name = "auth-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "auth"
            database_role_assignment = {
              readonly  = ["ketaki.deodhar@gov.bc.ca", "dietrich.wolpert@gov.bc.ca", "jia.xu@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "megan.a.wong@gov.bc.ca", "mark.ruffolo@gov.bc.ca", "thayne.werdal@gov.bc.ca", "anushka.halder@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "paul.adeyinka@gov.bc.ca", "eve.deng@gov.bc.ca", "kial.jinnah@gov.bc.ca", "darci.denis@gov.bc.ca", "jay.sharp@gov.bc.ca"]
              readwrite = ["sa-api", "omid.x.zamani@gov.bc.ca", "steven.chen@gov.bc.ca", "meng.dong@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "pay-db-prod"
        databases = [
          {
            db_name = "pay-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "pay"
            database_role_assignment = {
              readonly  = ["ketaki.deodhar@gov.bc.ca", "dietrich.wolpert@gov.bc.ca", "jia.xu@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "megan.a.wong@gov.bc.ca", "mark.ruffolo@gov.bc.ca", "thayne.werdal@gov.bc.ca", "anushka.halder@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "paul.adeyinka@gov.bc.ca", "darci.denis@gov.bc.ca", "jay.sharp@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job", "steven.chen@gov.bc.ca", "meng.dong@gov.bc.ca", "omid.x.zamani@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-ocp-db-migrate = {
        roles       = ["projects/gtksf3-prod/roles/roleapi", "roles/cloudsql.client", "roles/cloudsql.admin"]
        description = "Service Account for migrating db from openshift"
        resource_roles = [
          { resource      = "projects/758264625079/secrets/OC_TOKEN_78c88a-prod"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "pay-db-dump-prod"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      },
      sa-pam-function = {
        roles       = ["projects/gtksf3-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/758264625079/secrets/AUTH_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-db-migrate = {
        roles       = ["projects/gtksf3-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
        resource_roles = [
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-pay-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      },
      sa-job = {
        roles       = ["projects/gtksf3-prod/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "ftp-poller-prod"
            roles         = ["roles/storage.legacyBucketWriter"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-prod/topics/auth-event-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/account-mailer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/namex-pay-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/assets-pay-notification-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/business-pay-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/ftp-poller-payment-reconciliation-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/gtksf3-prod/roles/roleapi", "roles/cloudsql.client", "roles/iam.serviceAccountTokenCreator", "roles/cloudsql.instanceUser", "roles/serverless.serviceAgent", "roles/cloudtrace.agent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "auth-account-mailer-prod"
            roles         = ["roles/storage.objectViewer"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "auth-accounts-prod"
            roles         = ["projects/gtksf3-prod/roles/rolestore"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-prod/topics/auth-event-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/account-mailer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/namex-pay-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/assets-pay-notification-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/business-pay-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/gtksf3-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      auth-db-bucket-writer = {
        roles       = ["roles/iam.serviceAccountUser", "roles/storage.objectAdmin", "roles/storage.objectCreator", "roles/storage.objectViewer"]
        description = "Service Account for syncing anon extension masking rule files to auth-db dump bucket"
      },
    }
    pam_bindings = [
      {
        role      = "roleitops"
        role_type = "custom"
      }
    ]
  },
  "bor-prod" = {
    project_id = "yfjq17-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/yfjq17-prod/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfjq17-prod/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/yfjq17-prod/serviceAccounts/sa-pam-function@yfjq17-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      }
    ]
    instances = [
      {
        instance = "bor-db-prod"
        databases = [
          {
            db_name = "bor"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "prodUser"
            database_role_assignment = {
              readonly  = ["dietrich.wolpert@gov.bc.ca", "megan.a.wong@gov.bc.ca", "rajandeep.kaur@gov.bc.ca"]
              readwrite = ["sa-api", "meng.dong@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "steven.chen@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/yfjq17-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/291970782611/secrets/BOR_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/yfjq17-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/yfjq17-prod/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfjq17-prod/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfjq17-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-solr-importer = {
        roles       = ["projects/yfjq17-prod/roles/rolesolrimporter"]
        description = "Service Account for solr importer services"
      },
      sa-solr-vm = {
        roles       = ["roles/logging.logWriter", "roles/monitoring.metricWriter"]
        description = "Service Account for Solr VM operations"
        external_roles = [{
          roles      = ["roles/artifactregistry.reader"]
          project_id = "c4hnrd-tools"
        }]
      }
    }
  },
  "bcr-businesses-prod" = {
    project_id = "a083gt-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/a083gt-prod/roles/roledeveloper"
        members = [
          "darci.denis@gov.bc.ca",
          "david.li@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "gunasegaran.nagarajan@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "melissa.stanton@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "mihai.dinu@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "david.mckinnon@gov.bc.ca",
          "reema.sagpariya@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "vikas.singh@gov.bc.ca",
        ]
      },
      {
        role    = "projects/a083gt-prod/roles/roleitops"
        members = ["doug.lovett@gov.bc.ca"]
      },
      {
        role = "roles/iam.serviceAccountUser"
        members = ["steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role    = "roles/pubsub.admin"
        members = ["kial.jinnah@gov.bc.ca"]
      },
      {
        role = "roles/compute.instanceAdmin.v1"
        members = ["steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        "kial.jinnah@gov.bc.ca", ]
      },
      {
        role    = "roles/compute.loadBalancerAdmin"
        members = ["steven.chen@gov.bc.ca"]
      },
      {
        role = "roles/compute.osAdminLogin"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/compute.viewer"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/iap.tunnelResourceAccessor"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/cloudscheduler.admin"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/run.admin"
        members = [
          "paul.adeyinka@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/a083gt-prod/serviceAccounts/sa-pam-function@a083gt-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "projects/a083gt-prod/serviceAccounts/sa-job@a083gt-prod.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: d2b3d8-prod
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/7126bc61-83b7-43b2-b7cb-a53243777654"
        ]
      },
      {
        resource      = "projects/a083gt-prod/serviceAccounts/sa-job@a083gt-prod.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-prod
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/09b902fb-6ae5-4132-8167-dea5d0e7d165"
        ]
      },
      {
        resource      = "businesses-db-dump-prod"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "serviceAccount:sa-db-migrate@a083gt-prod.iam.gserviceaccount.com",
        ]
      },
    ]
    instances = [
      {
        instance = "businesses-db-prod"
        databases = [
          {
            db_name = "business"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "business-api"
            database_role_assignment = {
              readonly = ["sa-lear-db-standby",
                "sa-solr-importer",
                "sa-notebook",
                "darci.denis@gov.bc.ca",
                "jay.sharp@gov.bc.ca",
                "vikas.singh@gov.bc.ca",
                "dima.kostenyuk@gov.bc.ca",
                "karim.jazzar@gov.bc.ca",
                "thayne.werdal@gov.bc.ca",
                "david.li@gov.bc.ca",
                "dietrich.wolpert@gov.bc.ca",
                "leo.1.dube@gov.bc.ca",
                "megan.a.wong@gov.bc.ca",
                "mark.ruffolo@gov.bc.ca",
                "kial.jinnah@gov.bc.ca",
                "eve.deng@gov.bc.ca",
                "david.mckinnon@gov.bc.ca",
                "mihai.dinu@gov.bc.ca",
                "hansen.philip@gov.bc.ca",
              "paul.adeyinka@gov.bc.ca"]
              readwrite = ["sa-api", "omid.x.zamani@gov.bc.ca", "steven.chen@gov.bc.ca", "meng.dong@gov.bc.ca", "doug.lovett@gov.bc.ca", "ketaki.deodhar@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "sa-job@c4hnrd-prod.iam.gserviceaccount.com"]
              admin     = ["sa-job", "sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "namex-db-prod"
        databases = [
          {
            db_name = "namex"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "userHQH"
            database_role_assignment = {
              readonly  = ["kial.jinnah@gov.bc.ca", "sa-solr-importer", "david.mckinnon@gov.bc.ca", "mihai.dinu@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "paul.adeyinka@gov.bc.ca", "mark.ruffolo@gov.bc.ca"]
              readwrite = ["sa-api", "steven.chen@gov.bc.ca", "eve.deng@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "meng.dong@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          },
          {
            db_name = "namex_solr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "userHQH"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "steven.chen@gov.bc.ca", "eve.deng@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "meng.dong@gov.bc.ca", "paul.adeyinka@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/a083gt-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/698952081000/secrets/BUSINESS_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/698952081000/secrets/BUSINESS_AR_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/a083gt-prod/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/a083gt-prod/topics/business-emailer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/business-events-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/business-filer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/a083gt-prod/roles/roleapi", "roles/iam.serviceAccountTokenCreator", "roles/cloudtasks.enqueuer", "roles/cloudtasks.viewer", "roles/cloudtasks.taskDeleter", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-solr-syn-api-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-api-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-solr-api-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-prod/topics/namex-emailer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/namex-nr-state-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/business-emailer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/business-events-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-prod/topics/business-filer-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-prod/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-prod/topics/namex-pay-prod"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      },
      sa-queue = {
        roles       = ["projects/a083gt-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-lear-db-standby = {
        roles       = ["roles/cloudsql.client", "roles/cloudsql.viewer"]
        description = "Service account used to backup business db in OpenShift Gold Cluster, as part of disaster recovery plan."
      },
      sa-notebook = {
        roles       = ["roles/cloudsql.instanceUser", "roles/run.serviceAgent", "roles/cloudsql.client"]
        description = "Run notebook jobs in ocp."
      },
      sa-db-migrate = {
        roles       = ["projects/a083gt-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-solr-importer = {
        roles       = ["projects/a083gt-prod/roles/rolesolrimporter"]
        description = "Service Account for solr importer services"
        resource_roles = [
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-solr-api-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      },
      business-ar-job-proc-paid-prod = {
        roles       = ["roles/run.invoker"]
        description = "submit AR back to the SOR"
      },
      sa-solr-vm = {
        roles       = ["roles/logging.logWriter", "roles/monitoring.metricWriter"]
        description = "Service Account for Solr VM operations"
        external_roles = [{
          roles      = ["roles/artifactregistry.reader"]
          project_id = "c4hnrd-tools"
        }]
      }
    }
    pam_bindings = [
      {
        role      = "roleitops"
        role_type = "custom"
      }
    ]
  },
  "business-number-hub-prod" = {
    project_id = "keee67-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/keee67-prod/roles/roledeveloper"
        members = [
          "rajandeep.kaur@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/keee67-prod/serviceAccounts/sa-pam-function@keee67-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      }
    ]
    instances = [
      {
        instance = "bn-hub-prod"
        databases = [
          {
            db_name = "bni-hub"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "bni-hub"
          },
          {
            db_name = "vans-db-prod"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "vans-prod"
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/keee67-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/747107125812/secrets/BNI_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "projects/747107125812/secrets/VANS_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      bn-tasks-run-invoker-prod = {
        roles       = ["roles/editor", "roles/iam.serviceAccountUser"]
        description = ""
      },
      bn-batch-processor-prod = {
        roles       = ["roles/cloudtasks.admin", "roles/editor"]
        description = ""
      },
      sa-bni-file-upload-prod = {
        roles       = ["roles/storage.objectCreator"]
        description = "Service Account to upload raw batch files to the BNI storage bucket"
      },
      pubsub-cloud-run-invoker-prod = {
        description = ""
        resource_roles = [
          {
            resource      = "projects/keee67-prod/locations/northamerica-northeast1/services/bn-batch-parser"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      }
    }
  },
  "ppr-prod" = {
    project_id = "eogruh-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/eogruh-prod/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role    = "roles/cloudsql.client"
        members = ["omid.x.zamani@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "projects/eogruh-prod/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/eogruh-prod/serviceAccounts/sa-pam-function@eogruh-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      }
    ]
    instances = [
      {
        instance = "ppr-prod"
        databases = [
          {
            db_name = "ppr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = ["eve.deng@gov.bc.ca", "leo.1.dube@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "rajandeep.kaur@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job"]
              admin     = ["sa-db-migrate"]
            }
          },
          {
            db_name = "notify"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "notifyuser"
          },
          {
            db_name = "jobs"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/eogruh-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/1060957300107/secrets/PPR_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-db-migrate = {
        roles       = ["projects/eogruh-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/eogruh-prod/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/eogruh-prod/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/eogruh-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      ppr-prod-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.admin", "roles/storage.admin"]
        description = "Default service account for ppr cloud services"
        resource_roles = [
          {
            resource      = "projects/eogruh-prod/locations/northamerica-northeast1/services/gotenberg"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/c4hnrd-prod/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      },
      sa-ppr-document-storage = {
        roles       = ["projects/eogruh-prod/roles/CustomStorageAdmin", "roles/iam.serviceAccountTokenCreator"]
        description = "Default service account for ppr cloud services"
      },
      document-pubsub-invoker = {
        roles       = ["roles/pubsub.admin"]
        description = ""
        resource_roles = [
          {
            resource      = "projects/eogruh-prod/locations/northamerica-northeast1/services/document-delivery-service"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      },
      sa-analytics-status-update-not = {
        roles       = ["roles/cloudsql.client", "roles/cloudsql.viewer"]
        description = ""
      },
      bc-ppr-client-direct-docs-prod = {
        roles       = ["projects/eogruh-prod/roles/CustomStorageAdmin", "roles/iam.serviceAccountTokenCreator"]
        description = ""
      }
    }
    pam_bindings = [
      {
        role      = "roleitops"
        role_type = "custom"
      }
    ]
  },
  "search-prod" = {
    project_id = "k973yf-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/k973yf-prod/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf-prod/roles/roledeveloper"
        members = [
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/k973yf-prod/serviceAccounts/sa-pam-function@k973yf-prod.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountUser"]
        resource_type = "sa_iam_member"
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      }
    ]
    instances = [
      {
        instance = "search-db-prod"
        databases = [
          {
            db_name = "search"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "search_service"
            database_role_assignment = {
              readonly  = ["rajandeep.kaur@gov.bc.ca"]
              readwrite = ["sa-api", "meng.dong@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "steven.chen@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pam-function = {
        roles       = ["projects/k973yf-prod/roles/rolepam"]
        description = "Service Account for running PAM entitlement grant and revoke cloud functions"
        resource_roles = [
          {
            resource      = "projects/357033077029/secrets/SEARCH_USER_PASSWORD"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/k973yf-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/k973yf-prod/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/k973yf-prod/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/k973yf-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-solr-vm = {
        roles       = ["roles/logging.logWriter", "roles/monitoring.metricWriter"]
        description = "Service Account for Solr VM operations"
        external_roles = [{
          roles      = ["roles/artifactregistry.reader"]
          project_id = "c4hnrd-tools"
        }]
      },
      gha-wif = {
        roles       = ["roles/compute.admin"]
        description = "Service account used by WIF POC"
        external_roles = [{
          roles      = ["roles/compute.imageUser"]
          project_id = "k973yf-dev"
        }]
        resource_roles = [
          {
            resource      = "projects/k973yf-prod/serviceAccounts/357033077029-compute@developer.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountUser"]
            resource_type = "sa_iam_member"
          }
        ]
      }
    }
    pam_bindings = [
      {
        role      = "roleitops"
        role_type = "custom"
      }
    ]
  },
  "web-presence-prod" = {
    project_id = "yfthig-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/yfthig-prod/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "roles/firebase.admin"
        members = [
          "eve.deng@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfthig-prod/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/yfthig-prod/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfthig-prod/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfthig-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      github-actions = {
        roles       = ["roles/cloudbuild.builds.editor", "roles/firebaseauth.admin", "roles/firebasehosting.admin", "roles/run.viewer", "roles/serviceusage.apiKeysViewer", "roles/serviceusage.serviceUsageConsumer", "roles/storage.admin"]
        description = "A service account with permission to deploy to Firebase Hosting for the GitHub repository"
      }
    }
  },
  "strr-prod" = {
    project_id = "bcrbk9-prod"
    env        = "prod"
    iam_bindings = [
      {
        role = "projects/bcrbk9-prod/roles/roledeveloper"
        members = [
          "anushka.halder@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "james.mcfarlane@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "severin.beauvais@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "mike.huffman@gov.bc.ca",
          "monica.mow@gov.bc.ca",
          "pam.sherwood@gov.bc.ca",
        ]
      },
      {
        role    = "roles/monitoring.cloudConsoleIncidentViewer"
        members = ["pam.sherwood@gov.bc.ca"]
      },
      {
        role    = "roles/stackdriver.accounts.viewer"
        members = ["pam.sherwood@gov.bc.ca"]
      },
      {
        role    = "projects/bcrbk9-prod/roles/serviceuser"
        members = ["mike.huffman@gov.bc.ca"]
      },
      {
        role    = "roles/eventarc.viewer"
        members = ["jimmy.palelil@gov.bc.ca"]
      },
      {
        role    = "roles/eventarc.admin"
        members = ["jimmy.palelil@gov.bc.ca"]
      },
      {
        role    = "roles/iap.httpsResourceAccessor"
        members = ["mike.huffman@gov.bc.ca"]
      },
      {
        role    = "roles/bigquery.user"
        members = ["jimmy.palelil@gov.bc.ca"]
      }
    ]
    resource_iam_bindings = [
      {
        resource      = "bcrbk9-prod-strr-access-logs"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectCreator"]
        members       = ["group:cloud-storage-analytics@google.com"]
      },
    ]
    instances = [
      {
        instance = "strr-db-prod"
        databases = [
          {
            db_name = "strr-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "strr"
            database_role_assignment = {
              readonly = ["anushka.halder@gov.bc.ca",
                "dietrich.wolpert@gov.bc.ca",
                "severin.beauvais@gov.bc.ca",
                "james.mcfarlane@gov.bc.ca",
                "mike.huffman@gov.bc.ca",
                "monica.mow@gov.bc.ca",
                "pam.sherwood@gov.bc.ca",
              "sa-strr-analytics@bcrbk9-prod.iam.gserviceaccount.com"]
              readwrite = ["sa-job", "sa-api", "jimmy.palelil@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    custom_roles = {
      rolenotebookuser = {
        title       = "Notebook User"
        description = "Role notebook user."
        permissions = [
          "cloudsql.instances.connect",
          "cloudsql.instances.get",
          "serviceusage.services.use"
        ]
      }
    }
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/bigquery.dataOwner", "roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/bcrbk9-prod/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/bcrbk9-prod/roles/rolejob", "roles/pubsub.publisher", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [{
          resource      = "projects/bcrbk9-prod/serviceAccounts/sa-job@bcrbk9-prod.iam.gserviceaccount.com"
          roles         = ["roles/iam.serviceAccountTokenCreator"]
          resource_type = "sa_iam_member"
        }]
      },
      sa-api = {
        roles       = ["projects/bcrbk9-prod/roles/roleapi", "roles/pubsub.publisher", "roles/storage.admin", "roles/storage.objectCreator", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/bcrbk9-prod/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-strr-analytics = {
        roles = ["projects/bcrbk9-prod/roles/rolenotebookuser", "roles/run.invoker", "roles/cloudsql.instanceUser", "roles/cloudsql.client"]
        external_roles = [{
          roles      = ["roles/cloudsql.instanceUser", "roles/run.serviceAgent", "roles/cloudsql.client"]
          project_id = "mvnjri-prod"
        }]
        description = "Service Account for running notebooks services"
      }
    }
  },
  "api-gateway-prod" = {
    project_id = "okagqp-prod"
    env        = "prod"
    iam_bindings = [
      {
        role    = "roles/iam.serviceAccountTokenCreator"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        role = "projects/okagqp-prod/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/apigee.admin"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      apigee-prod-sa = {
        roles       = ["roles/apigee.developerAdmin", "roles/bigquery.dataEditor", "roles/bigquery.jobUser", "roles/iam.serviceAccountTokenCreator", "roles/logging.admin", "roles/storage.admin"]
        description = "Service account for the BC Registries Apigee prod environment."
        external_roles = [{
          roles      = ["roles/cloudfunctions.invoker"]
          project_id = "mvnjri-prod"
        }]
        resource_roles = [
          {
            resource      = "projects/yfjq17-prod/locations/northamerica-northeast1/services/pam-request-grant-create-bor"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/gtksf3-prod/locations/northamerica-northeast1/services/pam-request-grant-create-auth-db"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/c4hnrd-prod/locations/northamerica-northeast1/services/pam-request-grant-create-docs"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/c4hnrd-prod/locations/northamerica-northeast1/services/pam-request-grant-create-notify"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/k973yf-prod/locations/northamerica-northeast1/services/pam-request-grant-create-search"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/eogruh-prod/locations/northamerica-northeast1/services/pam-request-grant-create-ppr"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/mvnjri-prod/locations/northamerica-northeast1/services/pam-request-grant-create"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      }
    }
  }
}
