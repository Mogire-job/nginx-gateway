# NGINX API Gateway for Microservices

A production-ready NGINX configuration for routing multiple microservices with proper security, rate limiting, and monitoring.

## 🚀 Quick Start

### Prerequisites
- Docker & Docker Compose
- curl (for testing)

### Development Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/nginx-gateway.git
cd nginx-gateway

# Run setup script
chmod +x scripts/setup.sh
./scripts/setup.sh

# Start the gateway
docker-compose up -d

# Check status
docker-compose ps

# Test the gateway
curl http://localhost:8080/health