variable "namespace" {
  type    = string
  default = "cloudtech"
}

variable "stage" {
  type    = string
  default = "dev"
}

variable "courses_table_arn" {
  type = string
}

variable "authors_table_arn" {
  type = string
}
