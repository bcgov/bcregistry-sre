#!/bin/bash

# script to assing necessary grants to terraform service account

declare -a projects=("mvnjri" "c4hnrd" "gtksf3" "yfjq17" "a083gt" "keee67" "eogruh" "k973yf" "yfthig" "bcrbk9" "sbgmug" "okagqp")
declare -a environments=("prod" "test" "dev" "sandbox" "tools" "integration" "train")
terraform_iam_role="terraformInstanceIapPolicyAdmin"
terraform_iam_permissions="compute.instances.getIamPolicy,compute.instances.setIamPolicy,iap.tunnelInstances.getIamPolicy,iap.tunnelInstances.setIamPolicy"

# declare -a projects=("k973yf")
# declare -a environments=("-tools")

for ev in "${environments[@]}"; do
    for ns in "${projects[@]}"; do
        PROJECT_ID="$ns-$ev"
        echo "Processing project: $PROJECT_ID"

        if gcloud projects describe "$PROJECT_ID" --verbosity=none > /dev/null 2>&1; then
            gcloud config set project "$PROJECT_ID" > /dev/null 2>&1

            echo "Assigning terraform service account roles in $PROJECT_ID:"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/resourcemanager.projectIamAdmin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/iam.roleAdmin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/iam.serviceAccountAdmin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/storage.admin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/run.admin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/secretmanager.admin"


            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/pubsub.admin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/artifactregistry.admin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/privilegedaccessmanager.admin"

            gcloud projects add-iam-policy-binding $PROJECT_ID \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="roles/cloudsql.admin"

            existing_role=$(gcloud iam roles list --project="$PROJECT_ID" \
                --filter="name=projects/$PROJECT_ID/roles/$terraform_iam_role" \
                --format="value(name)") || {
                echo "Failed to list custom roles in $PROJECT_ID." >&2
                exit 1
            }

            if [ -n "$existing_role" ]; then
                gcloud iam roles update "$terraform_iam_role" \
                    --project="$PROJECT_ID" \
                    --add-permissions="$terraform_iam_permissions" || exit 1
            else
                gcloud iam roles create "$terraform_iam_role" \
                    --project="$PROJECT_ID" \
                    --title="Terraform instance and IAP policy admin" \
                    --description="Manage VM instance and IAP tunnel instance IAM policies." \
                    --permissions="$terraform_iam_permissions" \
                    --stage=GA || exit 1
            fi

            gcloud projects add-iam-policy-binding "$PROJECT_ID" \
                --member="serviceAccount:terraform-sa@c4hnrd-tools.iam.gserviceaccount.com" \
                --role="projects/$PROJECT_ID/roles/$terraform_iam_role" || exit 1

            echo "----------------------------------------"
        else
            echo "Project $PROJECT_ID not found or inaccessible."
            echo "----------------------------------------"
        fi
    done
done
