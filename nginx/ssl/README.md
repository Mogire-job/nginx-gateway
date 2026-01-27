nginx-gateway/
├── nginx/
│   ├── nginx.conf
│   ├── conf.d/
│   │   ├── upstreams.conf
│   │   ├── cache.conf
│   │   ├── security.conf
│   │   ├── monitoring.conf
│   │   └── env-specific.conf
│   ├── sites-available/
│   │   ├── api-gateway.conf
│   │   └── default.conf
│   └── ssl/
│       ├── generate-certs.sh
│       └── README.md
├── docker/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── docker-compose.dev.yml
│   └── docker-compose.prod.yml
├── scripts/
│   ├── deploy.sh
│   ├── setup.sh
│   ├── test-config.sh
│   └── health-check.sh
├── tests/
│   ├── test-routes.sh
│   ├── load-test.sh
│   └── security-test.sh
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── deploy.yml
├── docs/
│   ├── architecture.md
│   ├── api-routes.md
│   └── monitoring.md
├── .dockerignore
├── .gitignore
├── .env.example
├── README.md
├── makefile
└── vs-code-config/
└── settings.json