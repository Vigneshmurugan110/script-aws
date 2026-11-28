#!/bin/bash

##################
# Author- Vignesh
#
# Version- 1
#
# Aws Resource Usage Report
#
#################

#Resources

#Aws S3 Bucket
#Aws Ec2 Instances
#Aws Lambda Functions
#Aws IAM users


# List S3 Buckets:
echo "List of Buckets"
aws s3 ls > trackerreport

# List Ec2 Instances:
echo "List of Instances"
aws ec2 describe-instances | jq .'Reservations[].Instances[].InstanceId' >> trackerreport 

# List Lambda Functions:
echo "List of Lambda Functions"
aws lambda list-functions >>> trackerreport

# List IAM Users:
echo "List of IAM Users"
aws iam list-users >>>> trackerreport




