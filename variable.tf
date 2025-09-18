variable "ami_id" {
    type = string
    #default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    default = "t3.micro"
    type = string
    validation {
      
    condition = contains(["t3.micro", "t3.medium","t3.small"], var.instance_type)
    error_message = " it should containes only t3.micro ot t3.mideum or t3.small)"
    }
}

variable "security_groud_ids" {
     type = list(string)
}