
locals {
  table_courses = "${var.namespace}-${var.stage}-courses"
  table_authors = "${var.namespace}-${var.stage}-authors"
}

data "archive_file" "get_all_authors" {
  type        = "zip"
  source_file = "${path.module}/src/get-all-authors.js"
  output_path = "${path.module}/builds/get-all-authors.zip"
}

resource "aws_lambda_function" "get_all_authors" {
  filename         = data.archive_file.get_all_authors.output_path
  function_name    = "${var.namespace}-${var.stage}-get-all-authors"
  role             = var.get_all_authors_role_arn
  handler          = "get-all-authors.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.get_all_authors.output_base64sha256

  environment {
    variables = {
      AUTHORS_TABLE = local.table_authors
      REGION        = var.aws_region
    }
  }
}

data "archive_file" "get_all_courses" {
  type        = "zip"
  source_file = "${path.module}/src/get-all-courses.js"
  output_path = "${path.module}/builds/get-all-courses.zip"
}

resource "aws_lambda_function" "get_all_courses" {
  filename         = data.archive_file.get_all_courses.output_path
  function_name    = "${var.namespace}-${var.stage}-get-all-courses"
  role             = var.get_all_courses_role_arn
  handler          = "get-all-courses.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.get_all_courses.output_base64sha256

  environment {
    variables = {
      COURSES_TABLE = local.table_courses
      REGION        = var.aws_region
    }
  }
}

data "archive_file" "get_course" {
  type        = "zip"
  source_file = "${path.module}/src/get-course.js"
  output_path = "${path.module}/builds/get-course.zip"
}

resource "aws_lambda_function" "get_course" {
  filename         = data.archive_file.get_course.output_path
  function_name    = "${var.namespace}-${var.stage}-get-course"
  role             = var.get_course_role_arn
  handler          = "get-course.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.get_course.output_base64sha256

  environment {
    variables = {
      COURSES_TABLE = local.table_courses
      REGION        = var.aws_region
    }
  }
}

data "archive_file" "save_course" {
  type        = "zip"
  source_file = "${path.module}/src/save-course.js"
  output_path = "${path.module}/builds/save-course.zip"
}

resource "aws_lambda_function" "save_course" {
  filename         = data.archive_file.save_course.output_path
  function_name    = "${var.namespace}-${var.stage}-save-course"
  role             = var.save_course_role_arn
  handler          = "save-course.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.save_course.output_base64sha256

  environment {
    variables = {
      COURSES_TABLE = local.table_courses
      REGION        = var.aws_region
    }
  }
}

data "archive_file" "update_course" {
  type        = "zip"
  source_file = "${path.module}/src/update-course.js"
  output_path = "${path.module}/builds/update-course.zip"
}

resource "aws_lambda_function" "update_course" {
  filename         = data.archive_file.update_course.output_path
  function_name    = "${var.namespace}-${var.stage}-update-course"
  role             = var.update_course_role_arn
  handler          = "update-course.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.update_course.output_base64sha256

  environment {
    variables = {
      COURSES_TABLE = local.table_courses
      REGION        = var.aws_region
    }
  }
}

data "archive_file" "delete_course" {
  type        = "zip"
  source_file = "${path.module}/src/delete-course.js"
  output_path = "${path.module}/builds/delete-course.zip"
}

resource "aws_lambda_function" "delete_course" {
  filename         = data.archive_file.delete_course.output_path
  function_name    = "${var.namespace}-${var.stage}-delete-course"
  role             = var.delete_course_role_arn
  handler          = "delete-course.handler"
  runtime          = "nodejs18.x"
  source_code_hash = data.archive_file.delete_course.output_base64sha256

  environment {
    variables = {
      COURSES_TABLE = local.table_courses
      REGION        = var.aws_region
    }
  }
}


