variable "mylist" {
  type    = list
  default = ["item1", "item2", "item1"]
}

output "mylist" {
  value = var.mylist[0]
}


variable "myset" {
  type    = set(string)
  default = ["item1", "item2", "item1"]
}

output "myset_output" {
  value = var.myset[0]
}