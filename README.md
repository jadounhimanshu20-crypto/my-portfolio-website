# STUDENT MANAGEMENT SYSTEM | AWS EC2 + RDS

**Live Website:** http://44.210.53.58/index.php

A Student Management System deployed on AWS EC2 with RDS MySQL, Nginx and Elastic IP.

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
