# Athena Lab - UAG

## Overview
This project demonstrates a serverless data analytics architecture using:
- Amazon Athena
- AWS Glue Data Catalog
- Amazon S3
- AWS CloudFormation

## Features Implemented
- Creation of AWS Glue database and external tables
- Query optimization using bucketized data (January dataset)
- Partitioned Parquet table for performance improvement
- Creation of Athena views
- Deployment of Athena Named Query using Infrastructure as Code (CloudFormation)
- IAM policy validation following least privilege principle

## Files Included
- athenaquery.cf.yml → CloudFormation template for Athena Named Query
- queries.sql → SQL statements used during the lab

## Deployment Instructions

Validate template:
aws cloudformation validate-template --template-body file://athenaquery.cf.yml

Create stack:
aws cloudformation create-stack --stack-name athenaquery --template-body file://athenaquery.cf.yml
