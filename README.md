# Himanshu Thakur - Portfolio Website | CI/CD Pipeline

**Live Website:** http://44.210.53.58/index.php

A professional portfolio website deployed using a fully automated End-to-End CI/CD Pipeline.

## Tech Stack
- Jenkins - CI/CD Automation
- Docker - Containerization
- GitHub - Version Control
- AWS EC2 - Cloud Hosting
- Nginx - Web Server

## How It Works
1. Developer pushes code to GitHub
2. Jenkins automatically triggers the pipeline via Jenkinsfile
3. Docker builds a new image from the code
4. Old container is removed and new container is deployed on AWS EC2
5. Website goes live within 2 minutes - No manual deployment

## Pipeline Stages
Checkout -> Build Docker Image -> Deploy -> Post Build Notification

## Impact
- Reduced manual deployment time from 30 minutes to 2 minutes
- Zero downtime deployment with automated container replacement
- Fully reproducible infrastructure using Pipeline as Code
