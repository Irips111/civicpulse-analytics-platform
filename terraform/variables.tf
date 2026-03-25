variable "location" {
  type    = string
  default = "South Africa North"
}

variable "resource_group_name" {
  type    = string
  default = "urbancityrg"
}

variable "storage_account" {
  type    = string
  default = "urbanstorageacct"
}

variable "db_admin_login" {
  type      = string
  sensitive = true
}

variable "db_admin_pass" {
  type      = string
  sensitive = true
}

variable "postgres_server" {
  type    = string
  default = "urbanlogicserver3"
}
