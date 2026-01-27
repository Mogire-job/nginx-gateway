#!/bin/bash
# scripts/setup.sh

set -e

echo "🚀 Setting up NGINX Gateway Development Environment"

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p nginx/conf.d
mkdir -p nginx/sites-available
mkdir -p nginx/sites-enabled
mkdir -p nginx/ssl
mkdir -p scripts
mkdir -p tests
mkdir -p docs
mkdir -p .github/workflows
mkdir -p vs-code-config

# Create test microservices files
mkdir -p test-services
cat > test-services/user-service.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>User Service</title>
</head>
<body>
    <h1>User Service</h1>
    <p>Service running on port 3001</p>
    <p>API: /api/v1/users</p>
</body>
</html>
EOF

cat > test-services/product-service.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Product Service</title>
</head>
<body>
    <h1>Product Service</h1>
    <p>Service running on port 3002</p>
    <p>API: /api/v1/products</p>
</body>
</html>
EOF

# Set permissions
chmod +x scripts/*.sh

# Generate SSL certificates for development
echo "🔐 Generating development SSL certificates..."
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout nginx/ssl/dev.key -out nginx/ssl/dev.crt \
    -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Update .env.example with your configuration"
echo "2. Run: docker-compose up -d"
echo "3. Test: curl http://localhost:8080/health"