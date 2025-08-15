variable "folder_id" {
  type        = string
  description = "YC folder id"
  default     = "b1gmg1i9j6a0pruqgld7" # students
}

variable "zone" {
  type        = string
  description = "YC zone"
  default     = "ru-central1-d"
}

variable "subnet_id" {
  type        = string
  description = "YC subnet id"
  default     = "fl8tum0h6sin2embthh6" # private-infra-ru-central1-d:10.12.0.0/16
}
