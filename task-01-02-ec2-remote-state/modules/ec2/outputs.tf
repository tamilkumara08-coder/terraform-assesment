output "instance_details" {

  value = {
    for name, instance in aws_instance.this :
    name => {
      instance_id = instance.id
      private_ip  = instance.private_ip
    }
  }
}
