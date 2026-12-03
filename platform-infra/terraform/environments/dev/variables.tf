variable "project_id" {
  type    = string
  default = "decproject-uk-1201"
}
variable "region" {
  type    = string
  default = "asia-south1"
}
variable "zone" {
  type    = string
  default = "asia-south1-a"
}
variable "prefix" {
  type    = string
  default = "dec-dev"
}
# ADR-0005 CIDR plan (dev)
variable "subnet_cidr" {
  type    = string
  default = "10.10.1.0/24"
}
variable "pods_cidr" {
  type    = string
  default = "10.20.0.0/16"
}
variable "services_cidr" {
  type    = string
  default = "10.30.0.0/20"
}
variable "master_cidr" {
  type    = string
  default = "172.16.0.0/28"
}
