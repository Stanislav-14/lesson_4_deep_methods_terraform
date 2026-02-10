## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~>1.12.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_vm"></a> [vm](#module\_vm) | ./modules/vms | n/a |
| <a name="module_vpc_dev"></a> [vpc\_dev](#module\_vpc\_dev) | ./modules/vpc | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloud_id"></a> [cloud\_id](#input\_cloud\_id) | n/a | `string` | `"b1gpt9ji7bna835e57op"` | no |
| <a name="input_default_cidr"></a> [default\_cidr](#input\_default\_cidr) | n/a | `list(string)` | <pre>[<br/>  "10.0.1.0/24",<br/>  "10.0.2.0/24"<br/>]</pre> | no |
| <a name="input_default_zone"></a> [default\_zone](#input\_default\_zone) | n/a | `list(string)` | <pre>[<br/>  "ru-central1-a",<br/>  "ru-central1-b",<br/>  "ru-central1-d"<br/>]</pre> | no |
| <a name="input_folder_id"></a> [folder\_id](#input\_folder\_id) | n/a | `string` | `"b1gcueo7ju4uif0skn7d"` | no |
| <a name="input_vm_web_family_image"></a> [vm\_web\_family\_image](#input\_vm\_web\_family\_image) | VM image family | `string` | `"ubuntu-2404-lts-oslogin"` | no |
| <a name="input_vm_web_platform_id"></a> [vm\_web\_platform\_id](#input\_vm\_web\_platform\_id) | VM platform id | `string` | `"standard-v3"` | no |
| <a name="input_vpc_name"></a> [vpc\_name](#input\_vpc\_name) | VPC network&subnet name | `string` | `"develop"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_all"></a> [all](#output\_all) | n/a |
| <a name="output_out"></a> [out](#output\_out) | n/a |
| <a name="output_subnet_a"></a> [subnet\_a](#output\_subnet\_a) | n/a |
| <a name="output_subnet_b"></a> [subnet\_b](#output\_subnet\_b) | n/a |
| <a name="output_vpc_network"></a> [vpc\_network](#output\_vpc\_network) | n/a |
