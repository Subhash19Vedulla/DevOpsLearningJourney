What I learned today:

- **Modules** are reusable packages of Terraform code (a folder with its own
  main.tf, variables.tf, and outputs.tf). They reduce copy-pasting: write the
  resources once, then call the module many times with different inputs.
- **Inputs:** the root module passes values as arguments in the `module` block.
  They must match variables declared in the child module. A child can't read the
  root's variables or resources directly, so everything must be passed in explicitly.
- **Outputs:** the child returns values through `output` blocks, which the root
  reads as `module.<name>.<output_name>`.
- In `module "prod_catalog" { source = "./modules/microservice" }`, `microservice`
  is the module (the blueprint) and `prod_catalog` is one instance of it.
- Run `terraform init` after adding or changing a module.