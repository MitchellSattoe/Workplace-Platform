# Terraform Template Repository

Template repository for Terraform modules. Use this to initialize your new terraform module. The template repo can be used either to create AWS or Azure Terraform modules.
The content within .github contains the actions needed for AWS modules, while azure-pipelines contains the validation pipeline that will be used in ADO in order to validate the module changes before merging.
Once you create a repo based on the modules template, you should remove in the new one the .github folder if you are creating Azure Modules or azure-pipelines if AWS

<!-- BEGIN_TF_DOCS -->
## Usage
> [!NOTE]
> The `./..` source value in the examples below should be replaced with the [GitHub reference](https://developer.hashicorp.com/terraform/language/modules/sources#github) to this module when used in your code.
> You must use `github.com/jumbo-supermarkten/terraform-module-template.git?ref=<VERSION>` where `<VERSION>` must be replaced with the [latest version of the module](https://github.com/jumbo-supermarkten/terraform-module-template/tags).

### Basic example
```hcl
module "basic" {
  source    = "../"
  your_name = "John Doe"
}
```

### Full example
```hcl
# This is the full example
module "full" {
  source    = "../"
  your_name = "John Doe"
  # Imagine there are more options here
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.2 |
| <a name="requirement_null"></a> [null](#requirement\_null) | >= 3 |


## Providers

| Name | Version |
|------|---------|
| <a name="provider_null"></a> [null](#provider\_null) | >= 3 |


## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_your_name"></a> [your\_name](#input\_your\_name) | Your name | `string` | n/a | yes |


## Outputs

| Name | Description |
|------|-------------|
| <a name="output_generated_string"></a> [generated\_string](#output\_generated\_string) | The value of the dummy string this module generates |
<!-- END_TF_DOCS -->

## Design Considerations
Add any design considerations here.
