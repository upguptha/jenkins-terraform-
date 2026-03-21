# Environment
env = "dev"

# Subnet CIDR ranges
ws_cidr_range1 = "10.0.1.0/24"
ws_cidr_range2 = "10.0.2.0/24"

# Regions
ws_region1 = "us-central1"
ws_region2 = "asia-southeast1"

# Firewall
ws_direction    = "INGRESS"
ws_source_range = ["0.0.0.0/0"]

# VM Configuration
ws_count               = 2
ws_machine_type        = "e2-small"
ws_availability_zone   = "us-central1-a"
ws_image               = "debian-cloud/debian-11"
ws_label               = "value"
ws_project  = "hemabhumija"
