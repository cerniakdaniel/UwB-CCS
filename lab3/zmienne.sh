export MSYS_NO_PATHCONV=1
export STUDENT=student-01
export REGION=eu-north-1
export ACCOUNT_ID=$(aws sts get-caller-identity --profile admin --query Account --output text | tr -d '\r')
export BUCKET="uwb-ccs-lab3-$ACCOUNT_ID"
