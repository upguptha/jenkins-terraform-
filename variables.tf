variable "env" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}

# Subnet CIDR ranges
variable "ws_cidr_range1" {
  description = "CIDR range for subnet 1"
  type        = string
}

variable "ws_cidr_range2" {
  description = "CIDR range for subnet 2"
  type        = string
}

# Regions
variable "ws_region1" {
  description = "Region for subnet 1"
  type        = string
}

variable "ws_region2" {
  description = "Region for subnet 2"
  type        = string
}

# Firewall
variable "ws_direction" {
  description = "Firewall direction (INGRESS or EGRESS)"
  type        = string

}

variable "ws_source_range" {
  description = "Source IP ranges for firewall"
  type        = list(string)
}
# VM Configuration
variable "ws_count" { 
  description = "Number of VM instances"
  type        = number
}

variable "ws_machine_type" {
  description = "Machine type for VM"
  type        = string
  default     = "e2-medium"
}

variable "ws_availability_zone" {
  description = "Zone where VM will be created"
  type        = string
}

variable "ws_image" {
  description = "Boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "ws_label" {
  description = "Label for VM disk"
  type        = string
  default     = "vm-disk"
}

variable "ws_project" {
  
}