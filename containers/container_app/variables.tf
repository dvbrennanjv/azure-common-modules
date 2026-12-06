variable "service" {
  type        = string
  description = "app/product used in naming"
}

variable "index3" {
  type        = string
  description = "3 numbers used for naming"
}

variable "env" {
  type        = string
  description = "env code (pr, ts, dv)"
}

variable "location" {
  type        = string
  default     = "West US"
  description = "azure resource location"
}

variable "resource_group_name" {
  type        = string
  description = "resource group name for placement"
}

variable "revision_mode" {
  type        = string
  default     = null
  description = "Revision mode of the container app."
}

variable "container_name" {
  type        = string
  default     = null
  description = "Name of the Container."
}

variable "container_image" {
  type        = string
  default     = null
  description = "Name of the Container Image to use."
}

variable "container_cpu" {
  type        = number
  default     = null
  description = "CPU count for the container app."
}

variable "container_memory" {
  type        = string
  default     = null
  description = "Memory count for the container app."
}





