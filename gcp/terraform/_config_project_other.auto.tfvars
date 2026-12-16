other_projects = {
  "express-tools" = {
    project_id = "et79zi-tools"
    env        = "tools"
    iam_bindings = [
      {
        role = "projects/et79zi-tools/roles/roledeveloper"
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
  },
  "common-sandbox" = {
    project_id = "c4hnrd-sandbox"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/c4hnrd-sandbox/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role    = "roles/cloudsql.instanceUser"
        members = ["patrick.wei@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "max.wardle@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "max.wardle@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/c4hnrd-sandbox/serviceAccounts/sa-api@c4hnrd-sandbox.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/9f393e88-0c5d-4d7e-aa28-fbd65172f563"
        ]
      }
    ]
    instances = [
      {
        instance = "common-db-sandbox"
        databases = [
          {
            db_name = "docs"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = ["leo.1.dube@gov.bc.ca"]
              readwrite = ["sa-api"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "notify-db-sandbox"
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
        roles       = ["projects/c4hnrd-sandbox/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/c4hnrd-sandbox/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/c4hnrd-sandbox/roles/roleapi", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-sandbox/topics/notify-delivery-smtp-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-sandbox/topics/notify-delivery-gcnotify-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-sandbox/topics/notify-delivery-gcnotify-housing-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/c4hnrd-sandbox/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      doc-sandbox-sa = {
        description = "Document Services Service Account"
        resource_roles = [
          {
            resource      = "docs_ppr_sandbox"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_nr_sandbox"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_mhr_sandbox"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "docs_business_sandbox"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      }
    }
  },
  "connect-sandbox" = {
    project_id = "gtksf3-tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/gtksf3-tools/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role = "projects/gtksf3-tools/roles/roledeveloper"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/cloudsql.instanceUser"
        members = ["thor.wolpert@gov.bc.ca"]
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
        resource      = "projects/gtksf3-tools/serviceAccounts/sa-pubsub@gtksf3-tools.iam.gserviceaccount.com"
        roles         = ["roles/iam.serviceAccountTokenCreator"]
        resource_type = "sa_iam_member"
        members = [
          "anish.batra@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    instances = [
      {
        instance = "auth-db-sandbox"
        databases = [
          {
            db_name = "auth-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "auth"
            database_role_assignment = {
              readonly  = ["jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = ["sa-api"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      },
      {
        instance = "pay-db-sandbox"
        databases = [
          {
            db_name = "pay-db"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "postgres"
            database_role_assignment = {
              readonly  = ["jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job"]
              admin     = ["sa-db-migrate"]
            }
          }
        ]
      }
    ]
    service_accounts = {
      sa-db-migrate = {
        roles       = ["projects/gtksf3-tools/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/gtksf3-tools/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/gtksf3-tools/topics/auth-event-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/account-mailer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/namex-pay-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/assets-pay-notification-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/business-pay-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/gtksf3-tools/roles/roleapi", "roles/cloudsql.client", "roles/iam.serviceAccountTokenCreator", "roles/cloudsql.instanceUser", "roles/serverless.serviceAgent", "roles/cloudtrace.agent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "auth-account-mailer-sandbox"
            roles         = ["roles/storage.objectViewer"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "auth-accounts-sandbox"
            roles         = ["projects/gtksf3-tools/roles/rolestore"]
            resource_type = "storage_bucket"
          },
          {
            resource      = "projects/gtksf3-tools/topics/auth-event-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/account-mailer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/namex-pay-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/assets-pay-notification-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/business-pay-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-queue = {
        roles       = ["projects/gtksf3-tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      }
    }
  },
  "bor-sandbox" = {
    project_id = "yfjq17-tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/yfjq17-tools/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/artifactregistry.repoAdmin"
        members = [
          "brandon.1.sharratt@gov.bc.ca",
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
        role = "projects/yfjq17-tools/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/yfjq17-tools/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfjq17-tools/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/yfjq17-tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-db-migrate = {
        roles       = ["projects/yfjq17-tools/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      btr-cd = {
        roles       = ["roles/editor"]
        description = ""
      },
      sa-solr-importer = {
        roles       = ["projects/yfjq17-tools/roles/rolesolrimporter"]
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
  "bcr-businesses-tools" = {
    project_id = "a083gt-tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/a083gt-tools/roles/SRE"
        members = [
          "doug.lovett@gov.bc.ca",
        ]
      },
      {
        role = "projects/a083gt-tools/roles/roledeveloper"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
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
        role = "roles/securitycenter.assetsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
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
          "ketaki.deodhar@gov.bc.ca",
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
        roles       = ["projects/a083gt-tools/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/a083gt-tools/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/a083gt-tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-solr-importer = {
        roles       = ["projects/a083gt-tools/roles/rolesolrimporter"]
        description = "Service Account for solr importer services"
      }
    }
  },
  "business-number-hub-sandbox" = {
    project_id = "keee67-tools"
    env        = "sandbox"
    iam_bindings = [
    ]
  },
  "ppr-sandbox" = {
    project_id = "eogruh-sandbox"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/eogruh-sandbox/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "meng.dong@gov.bc.ca",
        ]
      },
      {
        role    = "roles/resourcemanager.projectOwnerInvitee"
        members = ["patrick.wei@gov.bc.ca"]
      },
      {
        role = "projects/eogruh-sandbox/roles/SRE"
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
        instance = "ppr-sandbox"
        databases = [
          {
            db_name = "ppr"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "user4ca"
            database_role_assignment = {
              readonly  = ["leo.1.dube@gov.bc.ca"]
              readwrite = ["sa-api", "sa-job"]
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
      sa-job = {
        roles       = ["projects/eogruh-sandbox/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/eogruh-sandbox/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/eogruh-sandbox/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-db-migrate = {
        roles       = ["projects/eogruh-sandbox/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      ppr-sandbox-sa = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.admin", "roles/storage.admin"]
        description = "Default service account for ppr cloud services"
      }
    }
  },
  "search-sandbox" = {
    project_id = "k973yf--tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/k973yf--tools/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/k973yf--tools/roles/roledeveloper"
        members = [
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    instances = [
      {
        instance = "search-db-integration"
        databases = [
          {
            db_name = "search"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "int_user"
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
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber", "roles/run.invoker"]
        description = "Service Account for running pubsub services"
      },
      sa-job = {
        roles       = ["projects/k973yf--tools/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/k973yf--tools/roles/roleapi", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/k973yf--tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-db-migrate = {
        roles       = ["projects/k973yf--tools/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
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
            resource      = "projects/k973yf--tools/serviceAccounts/854458797060-compute@developer.gserviceaccount.com"
            roles         = ["roles/iam.serviceAccountUser"]
            resource_type = "sa_iam_member"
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
  "web-presence-sandbox" = {
    project_id = "yfthig-tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/yfthig-tools/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "max.wardle@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "max.wardle@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
    ]
    service_accounts = {
      sa-job = {
        roles       = ["projects/yfthig-tools/roles/rolejob"]
        description = "Service Account for running job services"
      },
      sa-api = {
        roles       = ["projects/yfthig-tools/roles/roleapi"]
        description = "Service Account for running api services"
      },
      sa-cdcloudrun = {
        roles       = ["projects/yfthig-tools/roles/rolecdcloudrun"]
        description = "Service Account for running cdcloudrun services"
      }
    }
  },
  "strr-sandbox" = {
    project_id = "bcrbk9-tools"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/bcrbk9-tools/roles/roledeveloper"
        members = [
          "dietrich.wolpert@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
        ]
      },
      {
        role = "projects/bcrbk9-tools/roles/SRE"
        members = [
          "jimmy.palelil@gov.bc.ca",
          "severin.beauvais@gov.bc.ca",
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
          "max.wardle@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "max.wardle@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/bcrbk9-tools/serviceAccounts/sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser"]
        members = [
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/github-actions-pool/subject/repo:bcgov/STRR:environment:terraform-dev"
        ]
      },
      {
        resource      = "projects/bcrbk9-dev/serviceAccounts/sa-eventarc@bcrbk9-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.serviceAccountUser"]
        members = [
          "serviceAccount:sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"
        ]
      },
      {
        resource      = "projects/bcrbk9-dev/serviceAccounts/sa-pubsub@bcrbk9-dev.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.serviceAccountUser"]
        members = [
          "serviceAccount:sa-strr-infra@bcrbk9-tools.iam.gserviceaccount.com"
        ]
      },
      {
        resource      = "bcrbk9-sandbox-strr-access-logs"
        resource_type = "storage_bucket"
        roles         = ["roles/storage.objectCreator"]
        members       = ["group:cloud-storage-analytics@google.com"]
      },
    ]
    instances = [
      {
        instance = "strr-db-sandbox"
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
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-db-migrate = {
        roles       = ["projects/bcrbk9-tools/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-job = {
        roles       = ["projects/bcrbk9-tools/roles/rolejob", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [{
          resource      = "projects/bcrbk9-tools/serviceAccounts/sa-job@bcrbk9-tools.iam.gserviceaccount.com"
          roles         = ["roles/iam.serviceAccountTokenCreator"]
          resource_type = "sa_iam_member"
        }]
      },
      sa-api = {
        roles       = ["projects/bcrbk9-tools/roles/roleapi", "roles/storage.admin", "roles/cloudsql.instanceUser"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/bcrbk9-tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-strr-infra = {
        roles       = ["roles/eventarc.admin", "roles/pubsub.admin"]
        description = "Service Account for managing strr infrastructure (Pub/Sub, BigQuery)"
        external_roles = [
          {
            roles      = ["roles/eventarc.admin", "roles/pubsub.admin"]
            project_id = "bcrbk9-dev"
          },
          {
            roles      = ["roles/eventarc.admin", "roles/pubsub.admin"]
            project_id = "bcrbk9-test"
          },
          {
            roles      = ["roles/eventarc.admin", "roles/pubsub.admin"]
            project_id = "bcrbk9-prod"
          },
          {
            roles      = ["roles/bigquery.dataOwner", "roles/bigquery.jobUser"]
            project_id = "c4hnrd-dev"
          },
          {
            roles      = ["roles/bigquery.dataOwner", "roles/bigquery.jobUser"]
            project_id = "c4hnrd-test"
          },
          {
            roles      = ["roles/bigquery.dataOwner", "roles/bigquery.jobUser"]
            project_id = "c4hnrd-prod"
          },
          {
            roles      = ["roles/bigquery.dataOwner", "roles/bigquery.jobUser"]
            project_id = "c4hnrd-sandbox"
          },
        ]
        resource_roles = [
          {
            resource      = "strr-tools-terraform-state"
            roles         = ["roles/storage.objectAdmin"]
            resource_type = "storage_bucket"
          },
        ]
      }
    }
  },
  "api-gateway-sandbox" = {
    project_id = "okagqp-sandbox"
    env        = "sandbox"
    iam_bindings = [
      {
        role = "projects/okagqp-sandbox/roles/SRE"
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
      apigee-sandbox-sa = {
        roles       = ["roles/apigee.developerAdmin", "roles/bigquery.dataEditor", "roles/bigquery.jobUser", "roles/iam.serviceAccountTokenCreator", "roles/logging.admin", "roles/storage.admin"]
        description = "Service account for the BC Registries Apigee sandbox/uat environment."
      }
    }
  },
  "bcr-businesses-sandbox" = {
    project_id = "a083gt-integration"
    env        = "sandbox"
    iam_bindings = [
      {
        role    = "projects/a083gt-integration/roles/cloud_sql_proxy_user"
        members = ["john.a.m.lane@gov.bc.ca"]
      },
      {
        role = "projects/a083gt-integration/roles/roledeveloper"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "darci.denis@gov.bc.ca",
          "david.mckinnon@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "dima.kostenyuk@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "leo.1.dube@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "jay.sharp@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
        ]
      },
      {
        role = "roles/cloudsql.client"
        members = [
          "john.a.m.lane@gov.bc.ca",
          "serviceAccount:sa-db-migrate@a083gt-prod.iam.gserviceaccount.com",
        ]
      },
      {
        role = "roles/cloudsql.admin"
        members = [
          "serviceAccount:sa-db-migrate@a083gt-prod.iam.gserviceaccount.com",
        ]
      },
      {
        role    = "roles/cloudsql.viewer"
        members = ["john.a.m.lane@gov.bc.ca"]
      },
      {
        role    = "roles/iam.serviceAccountTokenCreator"
        members = ["andriy.bolyachevets@gov.bc.ca"]
      },
      {
        role = "roles/iam.serviceAccountUser"
        members = [
          "ketaki.deodhar@gov.bc.ca",
        ]
      },
      {
        role = "projects/a083gt-integration/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role    = "roles/pubsub.editor"
        members = ["ketaki.deodhar@gov.bc.ca"]
      },
      {
        role = "roles/run.admin"
        members = [
          "ketaki.deodhar@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "john.a.m.lane@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role = "roles/securitycenter.findingsViewer"
        members = [
          "chiu.oddyseus@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "john.a.m.lane@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
        ]
      },
      {
        role    = "roles/storage.objectUser"
        members = ["ketaki.deodhar@gov.bc.ca"]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/a083gt-integration/serviceAccounts/sa-solr-importer@a083gt-integration.iam.gserviceaccount.com"
        resource_type = "sa_iam_member"
        roles         = ["roles/iam.workloadIdentityUser", "roles/iam.serviceAccountTokenCreator"]
        members = [
          "principal://iam.googleapis.com/projects/331250273634/locations/global/workloadIdentityPools/central-keycloak-pool/subject/9f393e88-0c5d-4d7e-aa28-fbd65172f563"
        ]
      }
    ]
    instances = [
      {
        instance = "businesses-db-integration"
        databases = [
          {
            db_name = "businesses"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "business_app"
            database_role_assignment = {
              readonly = ["sa-solr-importer", "leo.1.dube@gov.bc.ca", "jay.sharp@gov.bc.ca", "darci.denis@gov.bc.ca"]
              readwrite = ["sa-job",
                "sa-api",
                "dima.kostenyuk@gov.bc.ca",
              "mark.ruffolo@gov.bc.ca"]
              admin = ["sa-db-migrate", "sa-db-migrate@a083gt-prod.iam.gserviceaccount.com"]
            }
          }
        ]
      },
      {
        instance = "namex-db-integration"
        databases = [
          {
            db_name = "namex"
            roles   = ["readonly", "readwrite", "admin"]
            owner   = "userHQH"
            database_role_assignment = {
              readonly = []
              readwrite = ["sa-api",
                "paul.adeyinka@gov.bc.ca",
              ]
              admin = ["sa-db-migrate"]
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
        roles       = ["projects/a083gt-integration/roles/rolejob", "roles/cloudsql.client", "roles/cloudsql.instanceUser"]
        description = "Service Account for running job services"
        resource_roles = [
          {
            resource      = "projects/a083gt-integration/topics/business-emailer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/business-events-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/business-filer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
        ]
      },
      sa-api = {
        roles       = ["projects/a083gt-integration/roles/roleapi", "roles/iam.serviceAccountTokenCreator", "roles/cloudtasks.enqueuer", "roles/cloudtasks.viewer", "roles/cloudtasks.taskDeleter", "roles/cloudsql.instanceUser", "roles/run.serviceAgent"]
        description = "Service Account for running api services"
        resource_roles = [
          {
            resource      = "projects/a083gt-prod/locations/northamerica-northeast1/services/namex-solr-syn-api-prod"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-integration/locations/northamerica-northeast1/services/namex-api-sandbox"
            roles         = ["roles/run.invoker"]
            resource_type = "cloud_run"
          },
          {
            resource      = "projects/a083gt-integration/topics/namex-emailer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/namex-nr-state-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/business-emailer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/business-events-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/a083gt-integration/topics/business-filer-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/gtksf3-tools/topics/namex-pay-sandbox"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          },
          {
            resource      = "projects/c4hnrd-sandbox/topics/doc-api-app-create-record"
            roles         = ["roles/pubsub.publisher"]
            resource_type = "pubsub_topic"
          }
        ]
      },
      sa-queue = {
        roles       = ["projects/a083gt-integration/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      sa-cdcloudrun = {
        roles       = ["projects/a083gt-integration/roles/rolecdcloudrun"]
        description = "Service Account for running cdcloudrun services"
      },
      sa-db-migrate = {
        roles       = ["projects/a083gt-integration/roles/roledbmigrate"]
        description = "Service Account for running db alembic migration job"
      },
      sa-lear-migrate = {
        roles       = ["projects/a083gt-integration/roles/roleapi", "roles/cloudsql.client", "roles/cloudsql.admin"]
        description = "Service Account for migrating db from openshift"
        resource_roles = [
          { resource      = "projects/358864940488/secrets/OC_TOKEN_cc892f-sandbox"
            roles         = ["roles/secretmanager.secretAccessor"]
            resource_type = "secret_manager"
          },
          {
            resource      = "lear-db-dump-sandbox"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      },
      sa-solr-importer = {
        roles       = ["projects/a083gt-integration/roles/rolesolrimporter"]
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
  "common-tools" = {
    project_id = "c4hnrd-tools"
    env        = "tools"
    iam_bindings = [
      {
        role = "projects/c4hnrd-tools/roles/SRE"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "projects/c4hnrd-tools/roles/roledeveloper"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "dietrich.wolpert@gov.bc.ca",
          "doug.lovett@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "jimmy.palelil@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "mark.ruffolo@gov.bc.ca",
          "megan.a.wong@gov.bc.ca",
          "meng.dong@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "paul.adeyinka@gov.bc.ca",
          "rajandeep.kaur@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
          "thayne.werdal@gov.bc.ca",
          "severin.beauvais@gov.bc.ca",
          "vishnu.preddy@gov.bc.ca",
        ]
      },
      {
        role = "roles/artifactregistry.admin"
        members = [
          "kial.jinnah@gov.bc.ca",
        ]
      },
      {
        role = "roles/artifactregistry.reader"
        members = [
          "anish.batra@gov.bc.ca",
          "brandon.1.sharratt@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
      {
        role    = "roles/cloudasset.owner"
        members = ["anish.patel@gov.bc.ca"]
      },
      {
        role = "roles/securitycenter.assetsViewer"
        members = [
          "Chris.Gabel@gov.bc.ca",
          "chiu.oddyseus@gov.bc.ca",
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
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
          "eve.deng@gov.bc.ca",
          "jia.xu@gov.bc.ca",
          "karim.jazzar@gov.bc.ca",
          "ketaki.deodhar@gov.bc.ca",
          "kial.jinnah@gov.bc.ca",
          "omid.x.zamani@gov.bc.ca",
          "steven.chen@gov.bc.ca",
          "sumesh.kariyil@gov.bc.ca",
        ]
      },
    ]
    resource_iam_bindings = [
      {
        resource      = "projects/c4hnrd-tools/locations/us/repositories/gcr.io"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.reader"]
        members       = ["Chris.Gabel@gov.bc.ca", "chiu.oddyseus@gov.bc.ca", "dietrich.wolpert@gov.bc.ca", "eve.deng@gov.bc.ca", "karim.jazzar@gov.bc.ca", "ketaki.deodhar@gov.bc.ca", "megan.a.wong@gov.bc.ca", "meng.dong@gov.bc.ca", "omid.x.zamani@gov.bc.ca", "rajandeep.kaur@gov.bc.ca", "steven.chen@gov.bc.ca", "thayne.werdal@gov.bc.ca", "vishnu.preddy@gov.bc.ca"]
      },
      {
        resource      = "projects/c4hnrd-tools/locations/northamerica-northeast1/repositories/vm-repo"
        resource_type = "artifact_registry"
        roles         = ["roles/artifactregistry.writer"]
        members       = ["paul.adeyinka@gov.bc.ca"]
      },
    ]
    custom_roles = {
      cdcloudbuild = {
        title       = "CD Cloud Build"
        description = "Role for cloud deploy CD flow."
        permissions = [
          "artifactregistry.tags.list",
          "artifactregistry.tags.update",
          "resourcemanager.projects.get",
          "iam.serviceAccounts.actAs",
          "secretmanager.versions.access",
          "cloudbuild.builds.create",
          "cloudbuild.builds.get",
          "storage.buckets.get",
          "storage.buckets.list",
          "storage.buckets.create",
          "storage.buckets.delete",
          "storage.objects.create",
          "storage.objects.get",
          "storage.objects.delete",
          "storage.objects.list",
          "artifactregistry.repositories.downloadArtifacts",
          "artifactregistry.repositories.get",
          "artifactregistry.repositories.uploadArtifacts",
          "artifactregistry.tags.create",
          "artifactregistry.tags.delete",
          "artifactregistry.tags.get",
          "serviceusage.services.get"
        ]
      },
      cdclouddeploy = {
        title       = "CD Cloud Deploy"
        description = "Role for cloud deploy CD flow."
        permissions = [
          "resourcemanager.projects.get",
          "cloudbuild.builds.create",
          "cloudbuild.builds.get",
          "cloudbuild.builds.list",
          "iam.serviceAccounts.actAs",
          "pubsub.topics.publish",
          "serviceusage.services.use",
          "storage.buckets.create",
          "storage.buckets.get",
          "storage.buckets.delete",
          "clouddeploy.config.get",
          "clouddeploy.deliveryPipelines.create",
          "clouddeploy.deliveryPipelines.get",
          "clouddeploy.deliveryPipelines.list",
          "clouddeploy.deliveryPipelines.update",
          "clouddeploy.jobRuns.get",
          "clouddeploy.jobRuns.list",
          "clouddeploy.jobRuns.terminate",
          "clouddeploy.locations.get",
          "clouddeploy.locations.list",
          "clouddeploy.operations.cancel",
          "clouddeploy.operations.get",
          "clouddeploy.operations.list",
          "clouddeploy.releases.abandon",
          "clouddeploy.releases.create",
          "clouddeploy.releases.get",
          "clouddeploy.releases.list",
          "clouddeploy.rollouts.advance",
          "clouddeploy.rollouts.cancel",
          "clouddeploy.rollouts.create",
          "clouddeploy.rollouts.get",
          "clouddeploy.rollouts.ignoreJob",
          "clouddeploy.rollouts.list",
          "clouddeploy.rollouts.retryJob",
          "clouddeploy.rollouts.rollback",
          "clouddeploy.targets.create",
          "clouddeploy.targets.get",
          "clouddeploy.targets.getIamPolicy",
          "clouddeploy.targets.list",
          "clouddeploy.targets.update",
          "logging.logEntries.create",
          "run.executions.cancel",
          "run.executions.get",
          "run.executions.list",
          "run.jobs.get",
          "run.jobs.list",
          "run.jobs.run",
          "run.locations.list",
          "run.operations.get",
          "run.operations.list",
          "run.revisions.get",
          "run.revisions.list",
          "run.routes.get",
          "run.routes.list",
          "run.services.get",
          "run.services.list",
          "run.tasks.get",
          "run.tasks.list",
          "source.repos.get",
          "source.repos.list"
        ]
      }
    }
    service_accounts = {
      sa-compliance-scanner = {
        roles       = ["projects/c4hnrd-tools/roles/rolejob"]
        description = "Service Account for compliance scanning job"
        resource_roles = [
          {
            resource      = "gcp-residency-compliance-checker-reports"
            roles         = ["roles/storage.admin"]
            resource_type = "storage_bucket"
          }
        ]
      },
      sa-cloud-function-sql-manager = {
        description = "Service Account for running cloudsql updates"
        external_roles = [{
          roles      = ["roles/cloudsql.admin"]
          project_id = "a083gt-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "a083gt-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "a083gt-integration"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "a083gt-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "mvnjri-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "c4hnrd-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "c4hnrd-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "c4hnrd-sandbox"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "c4hnrd-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "c4hnrd-tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "gtksf3-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "gtksf3-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "gtksf3-tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "gtksf3-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "yfjq17-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "yfjq17-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "yfjq17-tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "yfjq17-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "keee67-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "keee67-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "keee67-tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "keee67-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "eogruh-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "eogruh-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "eogruh-sandbox"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "eogruh-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "k973yf-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "k973yf-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "k973yf--tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "k973yf-prod"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "bcrbk9-dev"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "bcrbk9-test"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "bcrbk9-tools"
          },
          {
            roles      = ["roles/cloudsql.admin"]
            project_id = "bcrbk9-prod"
          }
        ]
        resource_roles = [
          {
            resource      = "common-tools-sql"
            roles         = ["roles/storage.objectAdmin"]
            resource_type = "storage_bucket"
          }
        ]
      },
      sa-job = {
        roles       = ["projects/c4hnrd-tools/roles/rolejob", "projects/c4hnrd-tools/roles/cdcloudrun"]
        description = "Service Account for running job services"
      },
      sa-pubsub = {
        roles       = ["roles/iam.serviceAccountTokenCreator", "roles/pubsub.publisher", "roles/pubsub.subscriber"]
        description = "Service Account for running pubsub services"
      },
      sa-api = {
        roles       = ["projects/c4hnrd-tools/roles/roleapi", "roles/cloudtrace.agent"]
        description = "Service Account for running api services"
      },
      sa-queue = {
        roles       = ["projects/c4hnrd-tools/roles/rolequeue"]
        description = "Service Account for running queue services"
      },
      github-actions = {
        roles       = ["projects/c4hnrd-tools/roles/cdcloudbuild", "projects/c4hnrd-tools/roles/cdclouddeploy", "roles/cloudbuild.builds.builder", "roles/cloudbuild.builds.editor", "roles/iam.serviceAccountTokenCreator", "roles/iam.serviceAccountUser", "roles/run.developer", "roles/run.viewer", "roles/storage.admin"]
        description = "A service account with permission to deploy from GitHub repository"
        resource_roles = [
          {
            resource      = "projects/c4hnrd-tools/serviceAccounts/github-actions@c4hnrd-tools.iam.gserviceaccount.com"
            roles         = ["roles/cloudbuild.serviceAgent"]
            resource_type = "sa_iam_member"
          },
          {
            resource      = "fin-warehouse"
            roles         = ["roles/storage.objectUser"]
            resource_type = "storage_bucket"
          },
        ]
      }
    }
  }
}
