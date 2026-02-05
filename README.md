# iac-repo-3-tier
This repository contains a complete Azure DevOps multi‑stage CI pipeline designed to:

Clone the source code
Build a Docker image
Authenticate securely to Docker Hub using Azure Pipeline variables
Push the built image to your Docker Hub repository

The pipeline uses Azure DevOps Hosted Agents (ubuntu-latest) and follows a clear, maintainable stages → jobs structure.