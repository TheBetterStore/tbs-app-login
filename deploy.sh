export Environment=prod
export DEPLOY_BUCKET=MY_DEPLOY_BUCKET

export APP_NAME=tbs-app-login
export STACK_NAME=$APP_NAME-$Environment

echo npm run build

sam package --template-file ./template.yaml --output-template-file generated-template.yaml --s3-bucket $DEPLOY_BUCKET

aws cloudformation deploy --template-file generated-template.yaml --stack-name $STACK_NAME --no-execute-changeset \
--s3-bucket $DEPLOY_BUCKET --s3-prefix $APP_NAME \
--capabilities CAPABILITY_IAM --region ap-southeast-2 --parameter-overrides Environment=$Environment \
AppAdminCFName=tbs-app-admin-$Environment \
--tags Environment=$Environment StackName=$STACK_NAME TagProduct=$APP_NAME \
--profile thebetterstore
