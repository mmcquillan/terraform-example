terraform {
  required_version = ">= 1.17.3"
}

variable "sleep_seconds" {
  description = "How long the local-exec provisioner sleeps, in seconds."
  type        = number
  default     = 30
}

resource "terraform_data" "sleepy" {
  # uuid() changes on every run, so the provisioner always re-runs.
  triggers_replace = uuid()

  provisioner "local-exec" {
    command = "/bin/bash -c \"trap -p SIGINT; echo 'Sleeping for ${var.sleep_seconds} seconds...'; sleep ${var.sleep_seconds}; echo '...done'\""
  }
}
