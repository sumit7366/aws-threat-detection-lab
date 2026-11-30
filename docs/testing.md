# Testing

Run Python syntax and unit tests before submitting infrastructure changes:

```bash
python3 -m compileall -q lambda
python3 -m pytest -q tests
```

For Terraform changes, run:

```bash
terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform init -backend=false
terraform -chdir=terraform validate
```

CI also runs the Lambda unit tests and Terraform validation on pushes and pull requests.
