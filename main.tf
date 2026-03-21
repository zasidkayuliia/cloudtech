terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  profile = "terraform"
}

module "dynamodb" {
  source    = "./modules/dynamodb"
  namespace = var.namespace
  stage     = var.stage
}

module "iam" {
  source            = "./modules/iam"
  namespace         = var.namespace
  stage             = var.stage
  courses_table_arn = module.dynamodb.courses_table_arn
  authors_table_arn = module.dynamodb.authors_table_arn
}

module "lambda" {
  source                   = "./modules/lambda"
  namespace                = var.namespace
  stage                    = var.stage
  aws_region               = var.aws_region
  get_all_authors_role_arn = module.iam.get_all_authors_role_arn
  get_all_courses_role_arn = module.iam.get_all_courses_role_arn
  get_course_role_arn      = module.iam.get_course_role_arn
  save_course_role_arn     = module.iam.save_course_role_arn
  update_course_role_arn   = module.iam.update_course_role_arn
  delete_course_role_arn   = module.iam.delete_course_role_arn
}


