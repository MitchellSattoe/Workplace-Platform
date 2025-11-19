## This is where your terraform code for the provider will go.

locals {
  output_string = "Hello, World! I am ${var.your_name}."
}

resource "null_resource" "resource" {
  provisioner "local-exec" {
    command = "echo '${local.output_string}'"
  }
}
