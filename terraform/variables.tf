variable "aws_region" {
  description = "AWS region to deploy infrastructure"
  type        = string
  default     = "ap-southeast-1" # ඔයා දැනට EC2 හදලා තියෙන region එක දාන්න
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small" # Containers 3 + Postgres 3 run වෙන නිසා t3.small වඩාත් සුදුසුයි
}

variable "key_name" {
  description = "Name of the SSH key pair in AWS"
  type        = string
  default     = "devops-server-key"
}

variable "public_key_path" {
  description = "Path to local SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}