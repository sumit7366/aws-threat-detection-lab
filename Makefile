TERRAFORM_DIR := terraform

.PHONY: init validate fmt plan destroy test

init:
	cd $(TERRAFORM_DIR) && terraform init

validate:
	cd $(TERRAFORM_DIR) && terraform fmt -check -recursive && terraform validate

fmt:
	cd $(TERRAFORM_DIR) && terraform fmt -recursive

plan:
	cd $(TERRAFORM_DIR) && terraform plan

destroy:
	cd $(TERRAFORM_DIR) && terraform destroy

test:
	python3 -m pytest -q tests

help:
	@echo "Available targets: init validate fmt plan destroy test"
