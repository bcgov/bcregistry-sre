test_projects = {
  "express-test" = {
    project_id = "et79zi-test"
    env        = "test"

    iam_bindings = [
      {
        role = "projects/et79zi-test/roles/SRE"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "projects/et79zi-test/roles/roledeveloper"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/cloudsql.admin"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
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
        resource      = "projects/et79zi-test/serviceAccounts/sa-pay-events-webhook-delivery@et79zi-test.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        resource_type = "sa_iam_member"
        members       = ["serviceAccount:service-375408865016@gcp-sa-pubsub.iam.gserviceaccount.com"]
      },
    ]
  },
  "common-test" = {
    project_id = "c4hnrd-test"
    env        = "test"
    developer_bastion = {
      zone     = "northamerica-northeast1-a"
      instance = "sql-bastion-2026-11-19--234730"
    }
    iam_bindings = [
      {
        role = "projects/c4hnrd-test/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "projects/c4hnrd-test/roles/SRE"
        members = [
          "eve.deng@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "roles/run.admin"
        members = [
          "doug.lovett@gov.bc.ca",
        "rajandeep.kaur@gov.bc.ca", ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/pubsub.publisher"
        members = [
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/compute.viewer"
        members = ["serviceAccount:sa-solr-importer@a083gt-test.iam.gserviceaccount.com"]
      }
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/c4hnrd-test/serviceAccounts/sa-api@c4hnrd-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/67adac47-6e8c-41f8-85e5-516af6d08095"
        ]
      },
      {
        resource      = "northamerica-northeast1-a/sql-proxy-vm-test"
        resource_type = "iap_tunnel_instance"
        roles         = ["roles/iap.tunnelResourceAccessor"]
        members       = ["serviceAccount:sa-solr-importer@a083gt-test.iam.gserviceaccount.com"]
      },
      {
        resource      = "northamerica-northeast1-a/sql-proxy-vm-test"
        resource_type = "compute_instance"
        roles         = ["roles/compute.osLogin"]
        members       = ["serviceAccount:sa-solr-importer@a083gt-test.iam.gserviceaccount.com"]
      },
      {
        resource      = "projects/c4hnrd-test/serviceAccounts/sa-cloudsql-proxy-vm@c4hnrd-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.serviceAccountUser"]
        members       = ["serviceAccount:sa-solr-importer@a083gt-test.iam.gserviceaccount.com"]
      }
    ]
    instances = [
      {
        instance = "common-db-test"
        databases = [
          {
            db_name = "docs"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "sa-job", "leo.1.dube@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "notify-db-test"
        databases = [
          {
            db_name = "notify"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "notifyuser"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["projects/c4hnrd-test/roles/rolequeue", "roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/c4hnrd-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/c4hnrd-test/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        external_roles = [{
          roles      = ["roles/cloudsql.client", "roles/cloudsql.instanceUser", "roles/recommender.viewer", "roles/iam.securityReviewer"]
          project_id = "a083gt-test"
        }]
      },
      sa-api = {
        roles       = ["projects/c4hnrd-test/roles/roleapi", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-test/topics/notify-delivery-smtp-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-test/topics/notify-delivery-gcnotify-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-test/topics/notify-delivery-gcnotify-housing-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/c4hnrd-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-cloudsql-proxy-vm = {
        description = "Service Account for vm running cloudsql proxy"
        external_roles = [{
          roles      = ["roles/cloudsql.client"]
          project_id = "a083gt-test"
        }]
      },
      doc-test-sa = {
        description = "Document Services Service Account"
        resource_roles = [
          {
            resource      = "docs_ppr_test"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_nr_test"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_mhr_test"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_business_test"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      }
    }
  },
  "connect-test" = {
    project_id = "gtksf3-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/gtksf3-test/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/cloudtrace.user"
        members = [
          "anish.batra@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "projects/gtksf3-test/roles/roledeveloper"
        members = [
          "anish.batra@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "divya.chandupatla@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "patty.stemkens@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "yogesh.manni@gov.bc.ca",
        ]
      },
      {
        role = "roles/cloudsql.admin"
        members = [
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/iam.serviceAccountUser"
        members = ["anish.batra@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "chiu.oddyseus@gov.bc.ca", ]
      },
      {
        role = "roles/pubsub.admin"
        members = ["jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/pubsub.editor"
        members = ["chiu.oddyseus@gov.bc.ca"]
      },
      {
        role    = "roles/run.admin"
        members = ["anish.batra@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "chiu.oddyseus@gov.bc.ca", ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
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
          "chiu.oddyseus@gov.bc.ca",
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
        role = "roles/monitoring.admin"
        members = [
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/logging.admin"
        members = [
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "auth-static-resources-test"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        resource      = "ftp-poller-test"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "anish.batra@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        resource      = "projects/gtksf3-test/serviceAccounts/sa-pubsub@gtksf3-test.iam.gserviceaccount.com"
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
        resource      = "projects/gtksf3-test/serviceAccounts/sa-job@gtksf3-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/67adac47-6e8c-41f8-85e5-516af6d08095"
        ]
      },
      {
        resource      = "projects/gtksf3-test/serviceAccounts/sa-job@gtksf3-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: d2b3d8-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/f118a86e-a5d7-4ab5-a33b-854d943e0aac"
        ]
      },
    ]

    instances = [
      {
        instance = "auth-db-test"
        databases = [
          {
            db_name = "auth-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "auth"
            database_role_assignment = {
              readonly  = ["noor.nayeem@gov.bc.ca", "patty.stemkens@gov.bc.ca", "divya.chandupatla@gov.bc.ca", "yogesh.manni@gov.bc.ca", "dima.kostenyuk@gov.bc.ca", "jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job", "anish.batra@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "pay-db-test"
        databases = [
          {
            db_name = "pay-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "pay"
            database_role_assignment = {
              readonly  = ["noor.nayeem@gov.bc.ca", "patty.stemkens@gov.bc.ca", "jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job", "anish.batra@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
        resource_roles = [
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-pay-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      },
      sa-db-migrate = {
        roles       = ["projects/gtksf3-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/gtksf3-test/roles/rolejob", "roles/cloudsql.instanceUser", "roles/cloudsql.client"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "ftp-poller-test"
            roles         = ["roles/storage.legacyBucketWriter"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-test/topics/auth-event-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/account-mailer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/namex-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/assets-pay-notification-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/business-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/ftp-poller-payment-reconciliation-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/gtksf3-test/roles/roleapi", "roles/cloudsql.client", "roles/iam.serviceAccountTokenCreator", "roles/cloudsql.instanceUser", "roles/serverless.serviceAgent", "roles/cloudtrace.agent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "auth-account-mailer-test"
            roles         = ["roles/storage.objectViewer"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "auth-accounts-test"
            roles         = ["projects/gtksf3-test/roles/rolestore"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-test/topics/auth-event-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/account-mailer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/namex-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/assets-pay-notification-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/business-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/gtksf3-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
    }
  },
  "bor-test" = {
    project_id = "yfjq17-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/yfjq17-test/roles/rolecdcloudrun"
        members = [
          "brandon.1.sharratt@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfjq17-test/roles/roledeveloper"
        members = [
          "brandon.1.sharratt@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfjq17-test/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
          "max.wardle@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
          "max.wardle@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/yfjq17-test/serviceAccounts/sa-solr-importer@yfjq17-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/67adac47-6e8c-41f8-85e5-516af6d08095"
        ]
      }
    ]
    instances = [
      {
        instance = "bor-db-test"
        databases = [
          {
            db_name = "bor"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "testUser"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "paul.adeyinka@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "btr-db-test"
        databases = [
          {
            db_name = "btr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "testUser"
            database_role_assignment = {
              readonly  = ["sa-solr-importer"]
              readwrite = []
              admin     = []
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/yfjq17-test/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-db-migrate = {
        roles       = ["projects/yfjq17-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-api = {
        roles       = ["projects/yfjq17-test/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfjq17-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-solr-importer = {
        roles       = ["projects/yfjq17-test/roles/rolesolrimporter"]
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
  "bcr-businesses-test" = {
    project_id = "a083gt-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/a083gt-test/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/a083gt-test/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "david.li@gov.bc.ca",
          "david.mckinnon@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "gunasegaran.nagarajan@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "mihai.dinu@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "reema.sagpariya@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "vikas.singh@gov.bc.ca",
          "vishnu.preddy@gov.bc.ca",
          "yogesh.manni@gov.bc.ca",
        ]
      },
      {
        role = "roles/databasecenter.viewer"
        members = [
        "mark.ruffolo@gov.bc.ca"]
      },
      {
        role    = "roles/compute.instanceAdmin.v1"
        members = ["steven.chen@gov.bc.ca", "paul.adeyinka@gov.bc.ca"]
      },
      {
        role    = "roles/compute.loadBalancerAdmin"
        members = ["steven.chen@gov.bc.ca"]
      },
      {
        role = "roles/compute.osAdminLogin"
        members = [
          "kial.jinnah@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/compute.viewer"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/iap.tunnelResourceAccessor"
        members = [
          "kial.jinnah@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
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
        role    = "roles/cloudsql.instanceUser"
        members = ["anish.patel@gov.bc.ca"]
      },
      {
        role = "roles/iam.serviceAccountUser"
        members = ["steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
        ]
      },
      {
        role = "roles/pubsub.admin"
        members = [
          "brandon.1.sharratt@gov.bc.ca"
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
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
        resource      = "projects/a083gt-test/serviceAccounts/sa-job@a083gt-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: d2b3d8-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/f118a86e-a5d7-4ab5-a33b-854d943e0aac"
        ]
      },
      {
        resource      = "projects/a083gt-test/serviceAccounts/sa-solr-importer@a083gt-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/67adac47-6e8c-41f8-85e5-516af6d08095"
        ]
      },
      {
        resource      = "projects/a083gt-test/serviceAccounts/sa-job@a083gt-test.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-test
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/67adac47-6e8c-41f8-85e5-516af6d08095"
        ]
      },
      {
        resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-api-test"
        resource_type = "cloud_run"
        roles         = ["roles/run.invoker"]
        members = [
          # auth-api
          "serviceAccount:sa-api@gtksf3-test.iam.gserviceaccount.com",
          # uptime check (OIDC)
          "serviceAccount:service-457237769279@gcp-sa-monitoring-notification.iam.gserviceaccount.com",
        ]
      }
    ]
    instances = [
      {
        instance = "businesses-db-test"
        databases = [
          {
            db_name = "business"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "business-api"
            database_role_assignment = {
              readonly = ["sa-solr-importer", "divya.chandupatla@gov.bc.ca", "vishnu.preddy@gov.bc.ca", "jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = [
                "sa-api",
                "sa-job@c4hnrd-test.iam.gserviceaccount.com",
                "dima.kostenyuk@gov.bc.ca",
                "mark.ruffolo@gov.bc.ca",
                "gunasegaran.nagarajan@gov.bc.ca",
                "hansen.philip@gov.bc.ca",
                "leo.1.dube@gov.bc.ca",
                "yogesh.manni@gov.bc.ca",
                "reema.sagpariya@gov.bc.ca"]
              admin = ["sa-job", "sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "namex-db-test"
        databases = [
          {
            db_name = "namex"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "userHQH"
            database_role_assignment = {
              readonly  = ["vishnu.preddy@gov.bc.ca", "sa-solr-importer"]
              readwrite = ["sa-api", "gunasegaran.nagarajan@gov.bc.ca", "reema.sagpariya@gov.bc.ca", "mark.ruffolo@gov.bc.ca", "yogesh.manni@gov.bc.ca", "paul.adeyinka@gov.bc.ca"]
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
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/a083gt-test/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/a083gt-test/topics/business-emailer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-events-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-filer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/a083gt-test/roles/roleapi", "roles/iam.serviceAccountTokenCreator", "roles/cloudtasks.enqueuer", "roles/cloudtasks.viewer", "roles/cloudtasks.taskDeleter", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-solr-syn-api-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-api-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-solr-api-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-test/topics/namex-emailer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/namex-nr-state-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-emailer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-events-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-filer-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-test/topics/business-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-test/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-test/topics/namex-pay-test"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      },
      sa-queue = {
        roles       = ["projects/a083gt-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-bni-file-upload-test = {
        roles       = ["roles/storage.objectCreator"]
        description = "Service Account to upload raw batch files to the BNI storage bucket"
      },
      business-ar-job-proc-paid-test = {
        roles       = ["roles/run.invoker"]
        description = "submit AR back to the SOR"
      },
      sa-db-migrate = {
        roles       = ["projects/a083gt-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-solr-importer = {
        roles       = ["projects/a083gt-test/roles/rolesolrimporter"]
        description = "Service Account for solr importer services"
        resource_roles = [
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-solr-api-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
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
  "business-number-hub-test" = {
    project_id = "keee67-test"
    env        = "test"
    iam_bindings = [
      {
        role    = "roles/secretmanager.secretAccessor"
        members = ["thor.wolpert@gov.bc.ca"]
      },
      {
        role    = "roles/securitycenter.assetsViewer"
        members = ["patty.stemkens@gov.bc.ca"]
      },
      {
        role = "projects/keee67-test/roles/roledeveloper"
        members = [
          "patty.stemkens@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
        ]
      },
    ]
    instances = [
      {
        instance = "bn-hub-test"
        databases = [
          {
            db_name = "bni-hub"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "bni-hub"
          }
        ]
      }
    ]
    service_accounts = {
      bn-batch-processor-test = {
        roles       = ["roles/cloudtasks.admin", "roles/editor", "roles/run.invoker", "roles/storage.admin"]
        description = ""
      },
      bn-tasks-run-invoker-test = {
        roles       = ["roles/editor", "roles/iam.serviceAccountUser", "roles/storage.objectCreator"]
        description = ""
        resource_roles = [
          {
            resource      = "projects/keee67-test/serviceAccounts/bn-tasks-run-invoker-test@keee67-test.iam.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountAdmin"]
            resource_type = "sa_iam_member"
          }
        ]
      },
      sa-bni-file-upload-test = {
        roles       = ["roles/storage.objectCreator"]
        description = "Service Account to upload raw batch files to the BNI storage bucket"
      },
      pubsub-cloud-run-invoker-test = {
        description = ""
        resource_roles = [
          {
            resource      = "projects/keee67-test/locations/northamerica-northeast1/services/bn-batch-parser"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      }
    }
  },
  "ppr-test" = {
    project_id = "eogruh-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/eogruh-test/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "meng.dong@gov.bc.ca",
        ]
      },
      {
        role = "projects/eogruh-test/roles/SRE"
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
    instances = [
      {
        instance = "ppr-test"
        databases = [
          {
            db_name = "ppr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "sa-job", "leo.1.dube@gov.bc.ca"]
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
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/eogruh-test/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
      },
      sa-db-migrate = {
        roles       = ["projects/eogruh-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-api = {
        roles       = ["projects/eogruh-test/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/eogruh-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      ppr-temp-verification-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.admin"]
        description = ""
      },
      sa-ppr-documents-test = {
        roles       = ["projects/eogruh-test/roles/ppr_document_storage_test", "roles/cloudsql.client", "roles/iam.serviceAccountTokenCreator"]
        description = ""
        resource_roles = [
          {
            resource      = "ppr_documents_test"
            roles         = ["projects/eogruh-test/roles/ppr_document_storage_test"]
            resource_type = "storage_bucket"
          }
        ]
      },
      notify-identity = {
        roles       = ["roles/cloudsql.client"]
        description = ""
      },
      ppr-test-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.admin", "roles/storage.admin"]
        description = "Default service account for ppr cloud services"
        resource_roles = [
          {
            resource      = "projects/eogruh-test/locations/northamerica-northeast1/services/gotenberg"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/c4hnrd-test/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      }
    }
  },
  "search-test" = {
    project_id = "k973yf-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/k973yf-test/roles/roledeveloper"
        members = [
          "janis.rogers@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf-test/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf-test/roles/roledeveloper"
        members = [
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    instances = [
      {
        instance = "search-db-test"
        databases = [
          {
            db_name = "search"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "testUser"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "paul.adeyinka@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      gha-wif = {
        roles       = ["roles/compute.admin"]
        description = "Service account used by WIF POC"
        external_roles = [{
          roles      = ["roles/compute.imageUser"]
          project_id = "k973yf-dev"
        }]
        resource_roles = [
          {
            resource      = "projects/k973yf-test/serviceAccounts/107836257140-compute@developer.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountUser"]
            resource_type = "sa_iam_member"
          }
        ]
      },
      sa-db-migrate = {
        roles       = ["projects/k973yf-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/k973yf-test/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/k973yf-test/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/k973yf-test/roles/rolequeue"]
        description = "Service Account for running queue services"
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
  "web-presence-test" = {
    project_id = "yfthig-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/yfthig-test/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfthig-test/roles/SRE"
        members = [
          "omid.x.zamani@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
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
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/yfthig-test/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfthig-test/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfthig-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      github-action-416185190 = {
        roles       = ["roles/cloudbuild.builds.editor", "roles/firebaseauth.admin", "roles/firebasehosting.admin", "roles/run.viewer", "roles/serviceusage.apiKeysViewer", "roles/serviceusage.serviceUsageConsumer", "roles/storage.admin"]
        description = "A service account with permission to deploy to Firebase Hosting for the GitHub repository thorwolpert/fh-test"
      },
      sa-cdcloudrun = {
        roles       = ["projects/yfthig-test/roles/rolecdcloudrun"]
        description = "Service Account for running cdcloudrun services"
      }
    }
  },
  "strr-test" = {
    project_id = "bcrbk9-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/bcrbk9-test/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "severin.beauvais@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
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
        role = "projects/bcrbk9-test/roles/SRE"
        members = [
          "jimmy.palelil@gov.bc.ca",
        ]
      },
      {
        role = "roles/eventarc.admin"
        members = [
          "jimmy.palelil@gov.bc.ca"
        ]
      },
      {
        role    = "roles/cloudsql.instanceUser"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
          "max.wardle@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "kial.jinnah@gov.bc.ca",
          "max.wardle@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "bcrbk9-test-strr-access-logs"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectCreator"]
        members       = ["group:cloud-storage-analytics@google.com"]
      },
    ]
    instances = [
      {
        instance = "strr-db-test"
        databases = [
          {
            db_name = "strr-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "strr"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-job", "sa-api", "jimmy.palelil@gov.bc.ca", "severin.beauvais@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]

    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/bcrbk9-test/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/bcrbk9-test/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [{
          resource      = "projects/bcrbk9-test/serviceAccounts/sa-job@bcrbk9-test.iam.gserviceaccount.com"
          roles         = ["roles/iam.serviceAccountTokenCreator"]
          resource_type = "sa_iam_member"
        }]
      },
      sa-api = {
        roles       = ["projects/bcrbk9-test/roles/roleapi", "roles/pubsub.publisher", "roles/storage.admin", "roles/storage.objectCreator", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/bcrbk9-test/roles/rolequeue"]
        description = "Service Account for running queue services"
      }
    }
  },
  "api-gateway-test" = {
    project_id = "okagqp-test"
    env        = "test"
    iam_bindings = [
      {
        role = "projects/okagqp-test/roles/SRE"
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
      apigee-test-sa = {
        roles       = ["roles/apigee.apiAdminV2", "roles/apigee.developerAdmin", "roles/logging.admin", "roles/logging.serviceAgent", "roles/storage.admin"]
        description = "Service account for apigee gateway integration including logging"
        resource_roles = [
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-api-dev"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-test/locations/northamerica-northeast1/services/namex-api-test"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      }
    }
  }
}
