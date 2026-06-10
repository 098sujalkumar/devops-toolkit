# DevOps Toolkit

A full-stack DevOps starter with a sample FastAPI app, Docker, CI/CD, Terraform (AWS), and Kubernetes manifests.

## Project Structure

```
devops-toolkit/
├── app/                  # Sample FastAPI application
├── .github/workflows/    # GitHub Actions CI/CD pipeline
├── terraform/            # AWS infrastructure (ECR, ECS, CloudWatch)
├── kubernetes/           # K8s deployment manifests
├── docker-compose.yml    # Local development stack
└── Makefile              # Common commands
```

## Quick Start

### Local development

```bash
make install
make test
make run
# API available at http://localhost:8000
```

### Docker

```bash
make docker-build
make docker-up
curl http://localhost:8000/health
```

### Terraform (AWS)

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
# Edit terraform.tfvars with your values
make tf-init
make tf-plan
make tf-apply
```

### Kubernetes

Update the image in `kubernetes/deployment.yaml`, then:

```bash
make k8s-apply
```

## CI/CD Pipeline

The GitHub Actions workflow (`.github/workflows/ci-cd.yml`) runs on every push and PR:

1. **Test** — installs dependencies and runs pytest
2. **Build & Push** — builds and pushes a Docker image to GitHub Container Registry (main branch only)
3. **Deploy** — placeholder step for your Kubernetes or ECS deployment

## Next Steps

- [ ] Push to GitHub and enable GitHub Actions
- [ ] Configure AWS credentials for Terraform
- [ ] Replace the deploy placeholder with `kubectl` or ECS deploy steps
- [ ] Add secrets management (AWS Secrets Manager, Vault, etc.)
- [ ] Set up monitoring (Prometheus, Grafana, or CloudWatch dashboards)
