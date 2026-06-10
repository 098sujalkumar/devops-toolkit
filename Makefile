PYTHON ?= python3
VENV := app/.venv
BIN := $(VENV)/bin

.PHONY: help install test run docker-build docker-up docker-down tf-init tf-plan tf-apply k8s-apply

help:
	@echo "DevOps Toolkit — available commands:"
	@echo "  make install      Install Python dependencies"
	@echo "  make test         Run tests"
	@echo "  make run          Run app locally"
	@echo "  make docker-build Build Docker image"
	@echo "  make docker-up    Start services with docker-compose"
	@echo "  make docker-down  Stop docker-compose services"
	@echo "  make tf-init      Initialize Terraform"
	@echo "  make tf-plan      Plan Terraform changes"
	@echo "  make tf-apply     Apply Terraform changes"
	@echo "  make k8s-apply    Deploy to Kubernetes"

install:
	@test -d $(VENV) || $(PYTHON) -m venv $(VENV)
	$(BIN)/pip install -r app/requirements.txt

test: install
	cd app && ../$(BIN)/pytest -v

run: install
	cd app && ../$(BIN)/uvicorn main:app --reload --host 0.0.0.0 --port 8000

docker-build:
	docker compose build

docker-up:
	docker compose up -d

docker-down:
	docker compose down

tf-init:
	cd terraform && terraform init

tf-plan:
	cd terraform && terraform plan

tf-apply:
	cd terraform && terraform apply

k8s-apply:
	kubectl apply -f kubernetes/
