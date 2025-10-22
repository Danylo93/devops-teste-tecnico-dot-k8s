# Teste Técnico - Analista DevOps

## Visão Geral do Projeto

Este repositório contém a implementação completa de uma solução DevOps moderna para uma aplicação PHP, incluindo containerização, automação de CI/CD, infraestrutura como código e estratégias de observabilidade.

## Estrutura do Projeto

```
├── .github/
│   └── workflows/
│       └── main.yml             # Pipeline CI/CD Simplificado
├── docs/
│   ├── OBSERVABILITY.md         # Estratégia de observabilidade
│   ├── WORKFLOWS.md             # Documentação dos workflows
│   ├── WORKFLOW_ARCHITECTURE_V2.md # Arquitetura de workflows v2.0
│   └── PIPELINE_VISUAL.md       # Pipeline visual e estrutura
├── infrastructure/
│   ├── terraform/
│   │   ├── main.tf              # Configuração principal do Terraform
│   │   ├── variables.tf         # Variáveis do Terraform
│   │   ├── outputs.tf           # Outputs do Terraform
│   │   └── terraform.tfvars.example # Exemplo de variáveis
│   └── kubernetes/
│       ├── namespace.yaml       # Namespace Kubernetes
│       ├── configmap.yaml       # ConfigMap da aplicação
│       ├── deployment.yaml      # Deployment da aplicação
│       ├── service.yaml         # Service do Kubernetes
│       ├── hpa.yaml            # Horizontal Pod Autoscaler
│       ├── ingress.yaml        # Ingress para roteamento
│       ├── monitoring.yaml     # Recursos de monitoramento
│       └── kustomization.yaml  # Kustomization
├── scripts/
│   ├── deploy.sh               # Script de deploy
│   └── setup-infrastructure.sh # Script de configuração
├── src/                        # Código da aplicação PHP
│   ├── index.php              # Aplicação principal
│   └── views/                  # Views da aplicação
├── docker/                     # Configurações Docker
│   ├── nginx.conf             # Configuração Nginx
│   ├── default.conf             # Site config
│   └── supervisord.conf       # Supervisor config
├── Dockerfile                  # Containerização da aplicação
├── docker-compose.yml          # Desenvolvimento local
├── .gitignore                  # Arquivos ignorados
├── README.md                   # Documentação principal
├── QUICK_START.md              # Guia de início rápido
├── EXECUTIVE_SUMMARY.md        # Resumo executivo
└── PROJECT_STRUCTURE.md        # Estrutura do projeto
```

## Etapas Implementadas

### 1. Containerização da Aplicação

**Decisões Técnicas:**
- **Imagem Base**: PHP 8.2-fpm-alpine (leve e segura)
- **Multi-stage Build**: Separação entre build e runtime
- **Usuário Não-root**: Execução com usuário `www-data` para segurança
- **Otimizações**: Cache de dependências, layers otimizados

**Características do Dockerfile:**
- Build em múltiplas etapas para reduzir tamanho da imagem
- Instalação de dependências do sistema e PHP
- Configuração de segurança (usuário não-root)
- Otimização de cache para builds mais rápidos

### 2. Pipeline CI/CD Simplificado

**Tecnologia**: GitHub Actions (Pipeline Unificado)

**Arquivo**: `.github/workflows/main.yml`

**Estrutura Visual:**
```
📥 Checkout → 🏗️ Build → 🛡️ Security Scan → 🐳 Push
```

**Funcionalidades:**
- **📥 Checkout do Código**: Baixar código do repositório
- **🏗️ Build da Imagem Docker**: Construir imagem multi-arquitetura
- **🛡️ Análise de Vulnerabilidades**: Scan com Trivy
- **🐳 Push para Docker Hub**: Publicar imagem no registry

**Benefícios:**
- ✅ **Simplicidade**: Um único arquivo
- ✅ **Conformidade**: Segue exatamente as especificações do teste
- ✅ **Eficiência**: 4 etapas obrigatórias
- ✅ **Manutenibilidade**: Fácil de entender e modificar

### 3. Infraestrutura como Código (IaC)

**Tecnologia Escolhida**: Amazon EKS (Elastic Kubernetes Service)

**Justificativa da Escolha:**
- **Escalabilidade**: Kubernetes oferece melhor escalabilidade horizontal
- **Portabilidade**: Solução agnóstica de cloud provider
- **Ecosistema**: Rica comunidade e ferramentas
- **Observabilidade**: Integração nativa com ferramentas de monitoramento

**Componentes da Infraestrutura:**
- **VPC**: Rede isolada com subnets públicas e privadas
- **EKS Cluster**: Cluster Kubernetes gerenciado
- **Node Groups**: Grupos de worker nodes
- **Security Groups**: Regras de segurança
- **IAM Roles**: Permissões para o cluster

### 4. Estratégia de Observabilidade

**Stack de Monitoramento Escolhida:**

1. **Prometheus + Grafana**
   - **Prometheus**: Coleta de métricas
   - **Grafana**: Visualização e dashboards
   - **Node Exporter**: Métricas de infraestrutura
   - **cAdvisor**: Métricas de containers

2. **ELK Stack (Elasticsearch, Logstash, Kibana)**
   - **Elasticsearch**: Armazenamento de logs
   - **Logstash**: Processamento de logs
   - **Kibana**: Visualização de logs

3. **Jaeger**
   - **Distributed Tracing**: Rastreamento de requisições

**3 Principais Métricas para Dashboard de Saúde:**

1. **Disponibilidade do Serviço**
   - Uptime da aplicação
   - Status dos pods/containers
   - Health checks HTTP

2. **Performance da Aplicação**
   - Tempo de resposta (latência)
   - Throughput (requisições por segundo)
   - Taxa de erro (4xx/5xx)

3. **Recursos da Infraestrutura**
   - CPU e memória utilizados
   - Uso de disco
   - Network I/O

## Como Executar

### Desenvolvimento Local

```bash
# Build da imagem
docker build -t php-app .

# Executar container
docker run -p 8080:80 php-app

# Ou usar docker-compose
docker-compose up -d
```

### Deploy na AWS

```bash
# Configurar AWS CLI
aws configure

# Inicializar Terraform
cd infrastructure/terraform
terraform init

# Planejar infraestrutura
terraform plan

# Aplicar infraestrutura
terraform apply

# Deploy da aplicação
kubectl apply -f infrastructure/kubernetes/
```

## 🚀 Pipeline CI/CD Simplificado

### Pipeline Unificado (Conforme Teste Técnico)

**Arquivo**: `.github/workflows/main.yml`

**Fluxo Visual**:
```
📥 Checkout → 🏗️ Build → 🛡️ Security Scan → 🐳 Push
```

**Características**:
- ✅ **Conformidade Total**: Segue exatamente as especificações do teste
- ✅ **4 Etapas Obrigatórias**: Checkout, Build, Security Scan, Push
- ✅ **Simplicidade**: Um único arquivo
- ✅ **Eficiência**: Pipeline otimizado
- ✅ **Manutenibilidade**: Fácil de entender e modificar

**Etapas do Pipeline**:
1. **📥 Checkout do Código**: Baixar código do repositório
2. **🏗️ Build da Imagem Docker**: Construir imagem multi-arquitetura
3. **🛡️ Análise de Vulnerabilidades**: Scan com Trivy
4. **🐳 Push para Docker Hub**: Publicar imagem no registry

### Deploy Automático

O pipeline simplificado pode ser estendido para CD adicionando as seguintes etapas:

1. **Deploy Automático**: Após build bem-sucedido
2. **Testes de Integração**: Validação da aplicação em ambiente de staging
3. **Deploy Gradual**: Blue-green ou canary deployment
4. **Rollback Automático**: Em caso de falhas

**Exemplo de extensão do pipeline:**
```yaml
- name: Deploy to EKS
  run: |
    aws eks update-kubeconfig --region $AWS_REGION --name $CLUSTER_NAME
    kubectl set image deployment/php-app php-app=${{ steps.build.outputs.image }}
    kubectl rollout status deployment/php-app
```

## Segurança

- **Container Security**: Imagem base Alpine, usuário não-root
- **Network Security**: Security groups restritivos
- **Secrets Management**: Kubernetes secrets ou AWS Secrets Manager
- **Vulnerability Scanning**: Trivy no pipeline CI
- **Image Signing**: Cosign para assinatura de imagens

## Monitoramento e Alertas

- **Health Checks**: Endpoints de saúde da aplicação
- **Resource Monitoring**: CPU, memória, disco
- **Application Metrics**: Logs estruturados, métricas customizadas
- **Alerting**: Prometheus AlertManager + Slack/Email

## Próximos Passos

1. **Implementar CD Pipeline**: Deploy automático
2. **Configurar Monitoramento**: Prometheus + Grafana
3. **Implementar Logs**: ELK Stack
4. **Backup Strategy**: Backup de dados e configurações
5. **Disaster Recovery**: Plano de recuperação de desastres

## Conclusão

Esta solução fornece uma base sólida para modernização da aplicação PHP, implementando as melhores práticas de DevOps:

- ✅ **Containerização** segura e otimizada
- ✅ **CI/CD** automatizado com GitHub Actions
- ✅ **IaC** com Terraform para infraestrutura AWS
- ✅ **Orquestração** com Kubernetes
- ✅ **Estratégia de Observabilidade** definida

A arquitetura proposta é escalável, segura e segue as melhores práticas da indústria, permitindo que a empresa mantenha a agilidade necessária para seu crescimento acelerado.
