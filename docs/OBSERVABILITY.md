# Estratégia de Observabilidade - PHP DevOps Demo

## Visão Geral

Este documento detalha a estratégia completa de observabilidade para a aplicação PHP, incluindo monitoramento, logging, tracing e alertas.

## Stack de Monitoramento

### 1. Métricas - Prometheus + Grafana

**Prometheus:**
- Coleta e armazenamento de métricas
- Query language (PromQL) para análise
- Service discovery automático
- Retenção configurável de dados

**Grafana:**
- Dashboards interativos
- Alertas visuais
- Integração com múltiplas fontes de dados
- Templates reutilizáveis

**Componentes:**
```yaml
# Prometheus Server
- prometheus-server
- prometheus-configmap
- prometheus-service

# Node Exporter (métricas de infraestrutura)
- node-exporter-daemonset
- node-exporter-service

# cAdvisor (métricas de containers)
- cadvisor-daemonset
- cadvisor-service

# kube-state-metrics (métricas do Kubernetes)
- kube-state-metrics-deployment
- kube-state-metrics-service
```

### 2. Logs - ELK Stack

**Elasticsearch:**
- Armazenamento e indexação de logs
- Busca full-text
- Agregações e análises
- Sharding e replicação

**Logstash:**
- Processamento de logs
- Enriquecimento de dados
- Parsing e transformação
- Múltiplos inputs/outputs

**Kibana:**
- Visualização de logs
- Dashboards de análise
- Alertas baseados em logs
- Machine Learning

**Fluentd/Fluent Bit:**
- Coleta de logs dos containers
- Parsing de logs estruturados
- Forwarding para Elasticsearch
- Buffer e retry

### 3. Tracing - Jaeger

**Jaeger:**
- Distributed tracing
- Performance analysis
- Dependency mapping
- Error tracking

**OpenTelemetry:**
- Instrumentação da aplicação
- Coleta de traces
- Export para Jaeger
- Context propagation

## Métricas Principais

### 1. Disponibilidade do Serviço

**Métricas:**
- `up{job="php-app"}` - Status do serviço
- `kube_pod_status_phase{phase="Running"}` - Pods em execução
- `http_requests_total{status=~"2.."}` - Requisições bem-sucedidas

**Alertas:**
```yaml
- alert: PHPAppDown
  expr: up{job="php-app"} == 0
  for: 1m
  labels:
    severity: critical
  annotations:
    summary: "PHP Application is down"
```

### 2. Performance da Aplicação

**Métricas:**
- `http_request_duration_seconds` - Tempo de resposta
- `http_requests_total` - Throughput
- `http_requests_total{status=~"5.."}` - Taxa de erro

**Alertas:**
```yaml
- alert: PHPAppHighLatency
  expr: histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m])) > 1
  for: 2m
  labels:
    severity: warning
```

### 3. Recursos da Infraestrutura

**Métricas:**
- `container_cpu_usage_seconds_total` - CPU usage
- `container_memory_usage_bytes` - Memory usage
- `node_filesystem_usage_bytes` - Disk usage

**Alertas:**
```yaml
- alert: PHPAppHighCPU
  expr: rate(container_cpu_usage_seconds_total{container="php-app"}[5m]) > 0.8
  for: 2m
  labels:
    severity: warning
```

## Implementação

### 1. Instrumentação da Aplicação

**Métricas PHP:**
```php
<?php
// Exemplo de instrumentação com Prometheus
class MetricsCollector {
    private $requestCounter;
    private $requestDuration;
    
    public function __construct() {
        $this->requestCounter = new Counter([
            'name' => 'http_requests_total',
            'help' => 'Total HTTP requests',
            'labelNames' => ['method', 'status']
        ]);
        
        $this->requestDuration = new Histogram([
            'name' => 'http_request_duration_seconds',
            'help' => 'HTTP request duration',
            'buckets' => [0.1, 0.5, 1, 2, 5]
        ]);
    }
    
    public function recordRequest($method, $status, $duration) {
        $this->requestCounter->inc(['method' => $method, 'status' => $status]);
        $this->requestDuration->observe($duration);
    }
}
```

**Logs Estruturados:**
```php
<?php
// Exemplo de log estruturado
function logRequest($requestId, $method, $uri, $status, $duration) {
    $logData = [
        'timestamp' => date('c'),
        'level' => 'info',
        'message' => 'Request processed',
        'request_id' => $requestId,
        'method' => $method,
        'uri' => $uri,
        'status_code' => $status,
        'response_time' => $duration,
        'user_agent' => $_SERVER['HTTP_USER_AGENT'] ?? null,
        'ip' => $_SERVER['REMOTE_ADDR'] ?? null
    ];
    
    error_log(json_encode($logData));
}
```

**Tracing Distribuído:**
```php
<?php
// Exemplo de tracing com OpenTelemetry
use OpenTelemetry\API\Trace\TracerInterface;

class RequestTracer {
    private $tracer;
    
    public function __construct(TracerInterface $tracer) {
        $this->tracer = $tracer;
    }
    
    public function traceRequest($method, $uri) {
        $span = $this->tracer->spanBuilder('process-request')
            ->setAttribute('http.method', $method)
            ->setAttribute('http.url', $uri)
            ->setAttribute('service.name', 'php-app')
            ->startSpan();
            
        return $span;
    }
}
```

### 2. Configuração do Kubernetes

**ServiceMonitor:**
```yaml
apiVersion: monitoring.coreos.com/v1
kind: ServiceMonitor
metadata:
  name: php-app-monitor
spec:
  selector:
    matchLabels:
      app: php-app
  endpoints:
  - port: http
    path: /metrics
    interval: 30s
```

**PrometheusRule:**
```yaml
apiVersion: monitoring.coreos.com/v1
kind: PrometheusRule
metadata:
  name: php-app-alerts
spec:
  groups:
  - name: php-app.rules
    rules:
    - alert: PHPAppDown
      expr: up{job="php-app"} == 0
      for: 1m
      labels:
        severity: critical
```

### 3. Dashboards do Grafana

**Dashboard Principal:**
- Disponibilidade do serviço
- Métricas de performance
- Recursos da infraestrutura
- Logs em tempo real

**Dashboard de Infraestrutura:**
- CPU e memória por node
- Uso de disco
- Network I/O
- Status do cluster

**Dashboard de Aplicação:**
- Request rate
- Response time
- Error rate
- Active users

## Alertas Configurados

### Críticos (P0)
- Aplicação indisponível
- Cluster Kubernetes down
- Falha de autenticação

### Altos (P1)
- Alta latência (>1s)
- Alta taxa de erro (>5%)
- Uso de CPU >80%
- Uso de memória >80%

### Médios (P2)
- Uso de disco >85%
- Network I/O alto
- Logs de erro frequentes

### Baixos (P3)
- Uso de recursos crescente
- Padrões anômalos
- Informações de sistema

## Integração com Ferramentas

### Slack
```yaml
- name: slack
  slack_configs:
  - api_url: 'https://hooks.slack.com/services/...'
    channel: '#alerts'
    title: 'PHP App Alert'
    text: '{{ range .Alerts }}{{ .Annotations.summary }}{{ end }}'
```

### Email
```yaml
- name: email
  email_configs:
  - to: 'devops-team@company.com'
    subject: 'PHP App Alert'
    body: '{{ range .Alerts }}{{ .Annotations.description }}{{ end }}'
```

### PagerDuty
```yaml
- name: pagerduty
  pagerduty_configs:
  - service_key: 'your-service-key'
    description: '{{ range .Alerts }}{{ .Annotations.summary }}{{ end }}'
```

## Métricas de Negócio

### KPIs Técnicos
- **Uptime**: >99.9%
- **Latência P95**: <200ms
- **Error Rate**: <0.1%
- **MTTR**: <15 minutos
- **MTBF**: >720 horas

### KPIs de Negócio
- **Usuários ativos**
- **Transações por minuto**
- **Revenue impact**
- **Customer satisfaction**

## Próximos Passos

1. **Implementar APM**: New Relic ou DataDog
2. **Machine Learning**: Anomaly detection
3. **Chaos Engineering**: Testes de resiliência
4. **SLO/SLI**: Service Level Objectives
5. **Cost Monitoring**: Otimização de custos

## Conclusão

Esta estratégia de observabilidade fornece visibilidade completa sobre a aplicação PHP, permitindo:

- **Detecção proativa** de problemas
- **Análise de performance** detalhada
- **Alertas inteligentes** e contextualizados
- **Insights de negócio** baseados em dados
- **Otimização contínua** da aplicação

A implementação segue as melhores práticas da indústria e garante que a equipe tenha todas as informações necessárias para manter a aplicação saudável e performática.
