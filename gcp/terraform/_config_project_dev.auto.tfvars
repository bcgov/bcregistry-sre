dev_projects = {
  "express-dev" = {
    project_id = "et79zi-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/et79zi-dev/roles/SRE"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "projects/et79zi-dev/roles/roledeveloper"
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
        resource      = "projects/et79zi-dev/serviceAccounts/sa-pay-events-webhook-delivery@et79zi-dev.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        resource_type = "sa_iam_member"
        members       = ["serviceAccount:service-230985195283@gcp-sa-pubsub.iam.gserviceaccount.com"]
      },
    ]
  },
  "analytics-int-dev" = {
    project_id = "mvnjri-dev"
    env        = "dev"
    iam_bindings = [
      {
        role    = "projects/mvnjri-dev/roles/SRE"
        members = ["sumesh.kariyil@gov.bc.ca"]
      },
      {
        role = "projects/mvnjri-dev/roles/roleitops"
        members = [
          "Brett.cassidy@gov.bc.ca",
          "david.draker@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "michelle.hohertz@gov.bc.ca",
          "tyson.graham@gov.bc.ca",
          "varek.boettcher@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Brett.cassidy@gov.bc.ca",
          "david.draker@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "michelle.hohertz@gov.bc.ca",
          "steven.chen@gov.bc.ca",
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
          "michelle.hohertz@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "tyson.graham@gov.bc.ca",
          "varek.boettcher@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/mvnjri-dev/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/mvnjri-dev/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/mvnjri-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      }
    }
  },
  "common-dev" = {
    project_id = "c4hnrd-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/c4hnrd-dev/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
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
        role = "projects/c4hnrd-dev/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca"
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
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/compute.networkUser"
        members = ["paul.adeyinka@gov.bc.ca"]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/c4hnrd-dev/locations/us/repositories/gcr.io"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.reader"]
        members       = ["Chris.Gabel@gov.bc.ca", "bcregistry-sre@gov.bc.ca", "chiu.oddyseus@gov.bc.ca", "jia.xu@gov.bc.ca", "sumesh.kariyil@gov.bc.ca", "karim.jazzar@gov.bc.ca", "ketaki.deodhar@gov.bc.ca", "hansen.philip@gov.bc.ca", "omid.x.zamani@gov.bc.ca", ]
      },
      {
        resource      = "projects/c4hnrd-dev/serviceAccounts/sa-api@c4hnrd-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-dev
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/6abd9000-7b9e-48ad-9fd5-8cbb382c742e"
        ]
      }
    ]

    instances = [
      {
        instance = "common-db-dev"
        databases = [
          {
            db_name = "docs"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "leo.1.dube@gov.bc.ca", "sa-job"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "notify-db-dev"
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
      sa-db-migrate = {
        roles       = ["projects/c4hnrd-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["projects/c4hnrd-dev/roles/rolequeue", "roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/c4hnrd-dev/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        external_roles = [{
          roles      = ["roles/cloudsql.client", "roles/cloudsql.instanceUser", "roles/recommender.viewer", "roles/iam.securityReviewer"]
          project_id = "a083gt-dev"
        }]
      },
      sa-api = {
        roles       = ["projects/c4hnrd-dev/roles/roleapi", "roles/cloudsql.instanceUser", "roles/serverless.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-dev/topics/notify-delivery-smtp-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-dev/topics/notify-delivery-gcnotify-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-dev/topics/notify-delivery-gcnotify-housing-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/c4hnrd-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      open-shift-artifact-registry = {
        roles       = ["roles/artifactregistry.serviceAgent", "roles/cloudbuild.builds.builder", "roles/containerregistry.ServiceAgent"]
        description = ""
      },
      documentai-workflow-service-ac = {
        roles       = ["roles/composer.environmentAndStorageObjectViewer", "roles/documentai.apiUser", "roles/eventarc.eventReceiver", "roles/logging.logWriter", "roles/serviceusage.serviceUsageConsumer", "roles/storage.objectUser", "roles/storagetransfer.user", "roles/workflows.invoker"]
        description = ""
        resource_roles = [
          { resource      = "projects/c4hnrd-dev/locations/us/repositories/gcr.io"
            roles         = ["roles/artifactregistry.repoAdmin"]
            resource_type = "artifact_registry"
          }
        ]
      },
      doc-dev-sa = {
        roles       = ["roles/artifactregistry.serviceAgent", "roles/compute.admin", "roles/storage.admin"]
        description = "Document Services Service Account"
        resource_roles = [
          { resource      = "projects/c4hnrd-dev/locations/us/repositories/gcr.io"
            roles         = ["roles/artifactregistry.repoAdmin"]
            resource_type = "artifact_registry"
          }
        ]
      },
      synthetic-monitoring = {
        roles       = ["roles/cloudfunctions.developer", "roles/logging.logWriter", "roles/monitoring.editor", "roles/run.admin", "roles/run.serviceAgent", "roles/secretmanager.secretAccessor", "roles/secretmanager.viewer"]
        description = "POC for synthetic monitoring"
        resource_roles = [
          { resource      = "registries-synthetic-monitor"
            roles         = ["roles/storage.legacyBucketReader", "roles/storage.objectAdmin"]
            resource_type = "storage_bucket"
          },
          { resource      = "projects/366678529892/secrets/PWDIDIR"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          { resource      = "projects/366678529892/secrets/USERNAMEIDIR"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          { resource      = "projects/366678529892/secrets/PWDSCBC"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          { resource      = "projects/366678529892/secrets/USERNAMESCBC"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          }
        ]
      }
    }
  },
  "connect-dev" = {
    project_id = "gtksf3-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/gtksf3-dev/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "projects/gtksf3-dev/roles/roledeveloper"
        members = [
          "anish.batra@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "divya.chandupatla@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "vishnu.preddy@gov.bc.ca",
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
        role = "roles/iam.serviceAccountUser"
        members = [
          "anish.batra@gov.bc.ca",
        ]
      },
      {
        role = "roles/run.admin"
        members = [
          "anish.batra@gov.bc.ca",
        ]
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
    ]
    resource_iam_bindings = [
      {
        resource      = "auth-static-resources-dev"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "jia.xu@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca"
        ]
      },
      {
        resource      = "ftp-poller-dev"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members = [
          "anish.batra@gov.bc.ca",
        ]
      },
      {
        resource      = "projects/gtksf3-dev/serviceAccounts/sa-pubsub@gtksf3-dev.iam.gserviceaccount.com"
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
        resource      = "projects/gtksf3-dev/serviceAccounts/sa-job@gtksf3-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: d2b3d8-dev
        "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/f28a5b83-97ff-4b15-83d4-5094e3f1f369"]
      }
    ]
    instances = [
      {
        instance = "auth-db-dev"
        databases = [
          {
            db_name = "auth-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "auth"
            database_role_assignment = {
              readonly  = ["noor.nayeem@gov.bc.ca", "divya.chandupatla@gov.bc.ca"]
              readwrite = ["sa-api", "anish.batra@gov.bc.ca", "sa-job", "yogesh.manni@gov.bc.ca", "dima.kostenyuk@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "pay-db-dev"
        databases = [
          {
            db_name = "pay-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "pay"
            database_role_assignment = {
              readonly  = ["noor.nayeem@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job", "anish.batra@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-db-migrate = {
        roles       = ["projects/gtksf3-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
        resource_roles = [
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-pay-dev"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      },
      sa-job = {
        roles       = ["projects/gtksf3-dev/roles/rolejob", "roles/cloudsql.instanceUser", "roles/cloudsql.client"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "ftp-poller-dev"
            roles         = ["roles/storage.legacyBucketWriter"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-dev/topics/auth-event-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/account-mailer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/namex-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/assets-pay-notification-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/business-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/ftp-poller-payment-reconciliation-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/gtksf3-dev/roles/roleapi", "roles/iam.serviceAccountTokenCreator", "roles/cloudsql.instanceUser", "roles/serverless.serviceAgent", "roles/cloudtrace.agent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "ftp-poller-dev"
            roles         = ["roles/storage.objectViewer", "roles/storage.legacyBucketReader"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "auth-account-mailer-dev"
            roles         = ["roles/storage.objectViewer"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "auth-accounts-dev"
            roles         = ["projects/gtksf3-dev/roles/rolestore"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-dev/topics/auth-event-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/account-mailer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/namex-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/assets-pay-notification-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/business-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/gtksf3-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      pay-test = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = ""
      },
      pay-pubsub-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for handling pay pusub subscriptions"
        external_roles = [{
          roles      = ["roles/iam.serviceAccountTokenCreator", "roles/run.invoker"]
          project_id = "bcrbk9-dev"
          },
          {
            roles      = ["roles/iam.serviceAccountTokenCreator", "roles/run.invoker"]
            project_id = "a083gt-dev"
          }
        ]

      },
      sre-role-testing-account = {
        roles       = ["projects/gtksf3-dev/roles/SRE"]
        description = ""
      }
    }
  },
  "bor-dev" = {
    project_id = "yfjq17-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/yfjq17-dev/roles/rolecdcloudrun"
        members = [
          "brandon.1.sharratt@gov.bc.ca",
        ]
      },
      {
        role = "projects/yfjq17-dev/roles/roledeveloper"
        members = [
          "brandon.1.sharratt@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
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
      {
        role = "projects/yfjq17-dev/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/yfjq17-dev/serviceAccounts/sa-solr-importer@yfjq17-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-dev
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/6abd9000-7b9e-48ad-9fd5-8cbb382c742e"
        ]
      }
    ]
    instances = [
      {
        instance = "bor-db-dev"
        databases = [
          {
            db_name = "bor"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "devUser"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-api", "paul.adeyinka@gov.bc.ca"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "btr-db-dev"
        databases = [
          {
            db_name = "btr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "devUser"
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
        roles       = ["projects/yfjq17-dev/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfjq17-dev/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfjq17-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-db-migrate = {
        roles       = ["projects/yfjq17-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-solr-importer = {
        roles       = ["projects/yfjq17-dev/roles/rolesolrimporter"]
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
  "bcr-businesses-dev" = {
    project_id = "a083gt-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/a083gt-dev/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "Chris.Gabel@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
        ]
      },
      {
        role = "projects/a083gt-dev/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "david.li@gov.bc.ca",
          "david.mckinnon@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "divya.chandupatla@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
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
          "mihai.dinu@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "reema.sagpariya@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "vishnu.preddy@gov.bc.ca",
          "yogesh.manni@gov.bc.ca",
        ]
      },
      {
        role    = "roles/cloudsql.instanceUser"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        role    = "roles/compute.loadBalancerServiceUser"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        role    = "roles/iam.serviceAccountUser"
        members = ["steven.chen@gov.bc.ca", "paul.adeyinka@gov.bc.ca"]
      },
      {
        role    = "roles/compute.instanceAdmin.v1"
        members = ["steven.chen@gov.bc.ca", "paul.adeyinka@gov.bc.ca"]
      },
      {
        role    = "roles/compute.loadBalancerAdmin"
        members = ["paul.adeyinka@gov.bc.ca"]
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
        members = ["steven.chen@gov.bc.ca",
        "paul.adeyinka@gov.bc.ca"]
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
        role = "roles/run.admin"
        members = [
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca"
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
          "yogesh.manni@gov.bc.ca",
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
          "yogesh.manni@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "colin_extracts"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["ketaki.deodhar@gov.bc.ca", "hansen.philip@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "yogesh.manni@gov.bc.ca"]
      },
      {
        resource      = "namex-db-dump-dev"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectAdmin"]
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "namex-db-dump-dev"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectUser"]
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "projects/a083gt-dev/serviceAccounts/sa-job@a083gt-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: d2b3d8-dev
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/f28a5b83-97ff-4b15-83d4-5094e3f1f369"
        ]
      },
      {
        resource      = "projects/a083gt-dev/serviceAccounts/sa-solr-importer@a083gt-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-dev
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/6abd9000-7b9e-48ad-9fd5-8cbb382c742e"
        ]
      },
      {
        resource      = "projects/a083gt-dev/serviceAccounts/sa-job@a083gt-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          # WIF OpenShift Namespace: cbaab0-dev
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/6abd9000-7b9e-48ad-9fd5-8cbb382c742e"
        ]
      },
      {
        resource      = "projects/a083gt-dev/serviceAccounts/sa-db-migrate@a083gt-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        members       = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        resource      = "projects/a083gt-dev/serviceAccounts/sa-api@a083gt-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        members       = ["steven.chen@gov.bc.ca"]
      },
      {
        resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-api-dev"
        resource_type = "cloud_run"
        roles         = ["roles/run.invoker"]
        members = [
          # auth-api
          "serviceAccount:sa-api@gtksf3-dev.iam.gserviceaccount.com",
          # dashboard-api
          "serviceAccount:dashboard-api-runtime@gtksf3-dev.iam.gserviceaccount.com",
          # uptime check (OIDC)
          "serviceAccount:service-475224072965@gcp-sa-monitoring-notification.iam.gserviceaccount.com",
        ]
      }
    ]
    instances = [
      {
        instance = "businesses-db-dev"
        databases = [
          {
            db_name = "business"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "business-api"
            database_role_assignment = {
              readonly = ["sa-solr-importer", "divya.chandupatla@gov.bc.ca", "vishnu.preddy@gov.bc.ca"]
              readwrite = [
                "sa-api",
                "sa-job@c4hnrd-dev.iam.gserviceaccount.com",
                "dima.kostenyuk@gov.bc.ca",
                "hansen.philip@gov.bc.ca",
                "leo.1.dube@gov.bc.ca",
                "mark.ruffolo@gov.bc.ca",
                "gunasegaran.nagarajan@gov.bc.ca",
                "yogesh.manni@gov.bc.ca",
                "reema.sagpariya@gov.bc.ca"
              ]
              admin = ["sa-db-migrate", "sa-job"]
            }
          }
        ]
      },
      {
        instance = "namex-db-dev"
        databases = [
          {
            db_name = "namex"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "userHQH"
            database_role_assignment = {
              readonly  = ["vishnu.preddy@gov.bc.ca", "sa-solr-importer"]
              readwrite = ["sa-api", "paul.adeyinka@gov.bc.ca", "gunasegaran.nagarajan@gov.bc.ca", "yogesh.manni@gov.bc.ca", "reema.sagpariya@gov.bc.ca", "mark.ruffolo@gov.bc.ca"]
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
      sa-db-migrate = {
        roles       = ["projects/a083gt-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/a083gt-dev/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/a083gt-dev/topics/business-emailer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-events-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-filer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/a083gt-dev/roles/roleapi", "roles/iam.serviceAccountTokenCreator", "roles/cloudtasks.enqueuer", "roles/cloudtasks.viewer", "roles/cloudtasks.taskDeleter", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-solr-syn-api-dev"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-api-dev"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-solr-api-dev"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-dev/topics/namex-emailer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/namex-nr-state-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-emailer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-events-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-filer-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-dev/topics/business-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-dev/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-dev/topics/namex-pay-dev"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      },
      sa-queue = {
        roles       = ["projects/a083gt-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      business-ar-job-process-paid = {
        roles       = ["roles/run.invoker"]
        description = ""
      },
      sa-bni-file-upload-dev = {
        roles       = ["roles/storage.objectCreator"]
        description = "Service Account to upload raw batch files to the BNI storage bucket"
      },
      business-pubsub-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = ""
      },
      sa-solr-importer = {
        roles       = ["projects/a083gt-dev/roles/rolesolrimporter"]
        description = "Service Account for solr importer services"
        resource_roles = [
          {
            resource      = "projects/a083gt-dev/locations/northamerica-northeast1/services/namex-solr-api-dev"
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
  "business-number-hub-dev" = {
    project_id = "keee67-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/keee67-dev/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
        ]
      },
      {
        role = "projects/keee67-dev/roles/roledeveloper"
        members = [
          "rajandeep.kaur@gov.bc.ca",
        ]
      },
      {
        role    = "roles/securitycenter.assetsViewer"
        members = ["kial.jinnah@gov.bc.ca"]
      },
      {
        role    = "roles/securitycenter.findingsViewer"
        members = ["kial.jinnah@gov.bc.ca"]
      },
    ]
    instances = [
      {
        instance = "hub-dev"
        databases = [
          {
            db_name = "auth-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "auth"
          },
          {
            db_name = "vans-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "vans"
          }
        ]
      }
    ]
    service_accounts = {
      bn-tasks-cloud-run-invoker = {
        roles       = ["roles/cloudtasks.enqueuer", "roles/iam.serviceAccountUser", "roles/run.invoker"]
        description = "BN Tasks Cloud Run Invoker"
      },
      sa-bni-file-upload-dev = {
        roles       = ["roles/storage.objectCreator"]
        description = "Service Account to upload raw batch files to the BNI storage bucket"
      },
      pubsub-cloud-run-invoker = {
        description = ""
        resource_roles = [
          {
            resource      = "projects/keee67-dev/locations/northamerica-northeast1/services/bn-batch-parser"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          }
        ]
      }
    }
  },
  "ppr-dev" = {
    project_id = "eogruh-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/eogruh-dev/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "meng.dong@gov.bc.ca",
        ]
      },
      {
        role = "projects/eogruh-dev/roles/SRE"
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
        resource      = "projects/eogruh-dev/locations/us/repositories/gcr.io"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.reader"]
        members       = ["bcregistry-sre@gov.bc.ca"]
      }
    ]
    instances = [
      {
        instance = "ppr-dev"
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
          }
        ]
      }
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-api = {
        roles       = ["projects/eogruh-dev/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-job = {
        roles       = ["projects/eogruh-dev/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
      },
      sa-db-migrate = {
        roles       = ["projects/eogruh-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-queue = {
        roles       = ["projects/eogruh-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      ppr-dev-sa = {
        roles       = ["roles/containerregistry.ServiceAgent", "roles/iam.serviceAccountTokenCreator", "roles/pubsub.admin", "roles/pubsub.serviceAgent", "roles/storage.admin", "roles/storage.objectCreator"]
        description = "Default service account for ppr cloud services"
        resource_roles = [
          { resource      = "projects/c4hnrd-dev/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          { resource      = "projects/eogruh-dev/locations/us/repositories/gcr.io"
            roles         = ["roles/artifactregistry.repoAdmin"]
            resource_type = "artifact_registry"
          }
        ]
      }
    }
  },
  "search-dev" = {
    project_id = "k973yf-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/k973yf-dev/roles/roledeveloper"
        members = [
          "janis.rogers@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf-dev/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf-dev/roles/roledeveloper"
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
        instance = "search-db-dev"
        databases = [
          {
            db_name = "search"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "devUser"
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
        roles       = ["roles/compute.admin", "roles/storage.objectAdmin"]
        description = "Service account used by WIF POC"
        resource_roles = [
          {
            resource      = "projects/k973yf-dev/serviceAccounts/952634948388-compute@developer.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountUser"]
            resource_type = "sa_iam_member"
          }
        ]
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/k973yf-dev/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/k973yf-dev/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-db-migrate = {
        roles       = ["projects/k973yf-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-queue = {
        roles       = ["projects/k973yf-dev/roles/rolequeue"]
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
  "web-presence-dev" = {
    project_id = "yfthig-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/yfthig-dev/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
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
          "severin.beauvais@gov.bc.ca",
          "vishnu.preddy@gov.bc.ca",
        ]
      },
      {
        role    = "roles/browser"
        members = ["bcregistry-sre@gov.bc.ca"]
      },
      {
        role    = "roles/cloudbuild.connectionAdmin"
        members = ["bcregistry-sre@gov.bc.ca"]
      },
      {
        role = "roles/firebase.admin"
        members = [
          "eve.deng@gov.bc.ca",
          "patrick.wei@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
        ]
      },
      {
        role    = "roles/firebase.analyticsAdmin"
        members = ["patrick.wei@gov.bc.ca"]
      },
      {
        role = "projects/yfthig-dev/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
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
    resource_iam_bindings = [
      {
        resource      = "projects/yfthig-dev/locations/us/repositories/gcr.io"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.reader"]
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "hansen.philip@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        "vishnu.preddy@gov.bc.ca"]
      },
      {
        resource      = "projects/yfthig-dev/locations/us/repositories/gcr.io"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.repoAdmin"]
        members       = ["eve.deng@gov.bc.ca", "steven.chen@gov.bc.ca"]
      },
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/yfthig-dev/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfthig-dev/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfthig-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      apigee-dev-sa = {
        roles       = ["roles/logging.admin", "roles/storage.admin"]
        description = "Service account for BC Registries Apigee dev environment."
      },
      github-action-467311281 = {
        roles       = ["roles/cloudbuild.builds.editor", "roles/firebaseauth.admin", "roles/firebasehosting.admin", "roles/run.viewer", "roles/serviceusage.apiKeysViewer", "roles/serviceusage.serviceUsageConsumer", "roles/storage.admin"]
        description = "A service account with permission to deploy to Firebase Hosting for the GitHub repository thorwolpert/bcregistry"
      }
    }
  },
  "strr-dev" = {
    project_id = "bcrbk9-dev"
    env        = "dev"
    custom_roles = {
      rolestrrbucketmetadata = {
        title       = "STRR Bucket Metadata Manager"
        description = "Manage metadata of existing STRR buckets through Terraform."
        permissions = [
          "storage.buckets.get",
          "storage.buckets.update",
        ]
      }
    }
    resource_iam_bindings = [
      {
        resource      = "strr_registration_documents_dev"
        resource_type = "storage_bucket"
        roles         = ["projects/bcrbk9-dev/roles/rolestrrbucketmetadata"]
        members       = ["serviceAccount:sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"]
      },
      {
        resource      = "strr_bulk_validation_requests_dev"
        resource_type = "storage_bucket"
        roles         = ["projects/bcrbk9-dev/roles/rolestrrbucketmetadata"]
        members       = ["serviceAccount:sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"]
      },
      {
        resource      = "strr_bulk_validation_responses_dev"
        resource_type = "storage_bucket"
        roles         = ["projects/bcrbk9-dev/roles/rolestrrbucketmetadata"]
        members       = ["serviceAccount:sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"]
      },
      {
        resource      = "bcrbk9-dev-strr-access-logs"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectCreator"]
        members       = ["group:cloud-storage-analytics@google.com"]
      },
    ]
    iam_bindings = [
      {
        role = "projects/bcrbk9-dev/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "janis.rogers@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "meng.dong@gov.bc.ca",
        ]
      },
      {
        role = "projects/bcrbk9-dev/roles/SRE"
        members = [
          "jimmy.palelil@gov.bc.ca",
          "severin.beauvais@gov.bc.ca",
          "kial.jinnah@gov.bc.ca"
        ]
      },
      {
        role = "roles/eventarc.admin"
        members = [
          "jimmy.palelil@gov.bc.ca"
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
    instances = [
      {
        instance = "strr-db-dev"
        databases = [
          {
            db_name = "strr-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "strr"
            database_role_assignment = {
              readonly  = []
              readwrite = ["sa-job", "sa-api", "dima.kostenyuk@gov.bc.ca", "jimmy.palelil@gov.bc.ca", "severin.beauvais@gov.bc.ca"]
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
        roles       = ["projects/bcrbk9-dev/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/bcrbk9-dev/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [{
          resource      = "projects/bcrbk9-dev/serviceAccounts/sa-job@bcrbk9-dev.iam.gserviceaccount.com"
          roles         = ["roles/iam.serviceAccountTokenCreator"]
          resource_type = "sa_iam_member"
        }]
      },
      sa-api = {
        roles       = ["projects/bcrbk9-dev/roles/roleapi", "roles/pubsub.publisher", "roles/storage.admin", "roles/storage.objectCreator", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/bcrbk9-dev/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-eventarc = {
        roles       = ["roles/eventarc.eventReceiver", "roles/run.invoker"]
        description = "Service Account for running queue services"
      },
      test-notebook-dev = {
        roles       = ["roles/cloudsql.client", "roles/cloudsql.instanceUser", "roles/cloudsql.schemaViewer"]
        description = "used with the test services"
      },
      client-sql-proxy-service-accnt = {
        roles       = ["roles/cloudsql.admin", "roles/cloudsql.client"]
        description = ""
      }
    }
  },
  "api-gateway-dev" = {
    project_id = "okagqp-dev"
    env        = "dev"
    iam_bindings = [
      {
        role = "projects/okagqp-dev/roles/SRE"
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
      apigee-dev-sa = {
        roles       = ["roles/logging.admin", "roles/storage.admin"]
        description = "Service accont for apigee gateway integration including logging."
      }
    }
  }
}
