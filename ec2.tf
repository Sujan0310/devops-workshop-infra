
module "jenkins_ec2" {
  source        = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//ec2?ref=ec2-module&depth=1"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  ingress_rules = var.ingress_rules
  instance_name=var.instance_name
}

module "jenkins_ssh_key" {
  source         = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//local-file?ref=local-file&depth=1"
  fileName       = var.fileName
  content        = "${chomp(module.jenkins_ec2.private_key)}\n"
  filePermission = var.filePermission
}
