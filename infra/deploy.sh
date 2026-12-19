#!/usr/bin/env bash
# Deploys the ReturnGift backend to your own AWS account.
# Run in AWS CloudShell (has aws + sam) or any shell with AWS credentials.
#   ./infra/deploy.sh                 # default region ap-southeast-2 (Sydney)
#   REGION=us-west-2 ./infra/deploy.sh   # only if your account allows that Region
set -euo pipefail
cd "$(dirname "$0")"
REGION="${REGION:-ap-southeast-2}"
sam build --template-file template.yaml --region "$REGION"
sam deploy --stack-name returngift --region "$REGION" \
  --resolve-s3 --capabilities CAPABILITY_IAM --no-confirm-changeset --no-fail-on-empty-changeset
echo
aws cloudformation describe-stacks --stack-name returngift --region "$REGION" \
  --query "Stacks[0].Outputs" --output table
