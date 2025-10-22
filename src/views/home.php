<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo htmlspecialchars($page_title); ?></title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #333;
            min-height: 100vh;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .header h1 {
            margin: 0;
            font-size: 2.5em;
        }
        .content {
            padding: 30px;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin: 20px 0;
        }
        .info-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid #3498db;
        }
        .info-card h3 {
            margin-top: 0;
            color: #2c3e50;
        }
        .status-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.8em;
        }
        .status-healthy {
            background: #d4edda;
            color: #155724;
        }
        .endpoints {
            background: #e8f5e8;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
        }
        .endpoint {
            margin: 10px 0;
            font-family: monospace;
            background: white;
            padding: 10px;
            border-radius: 4px;
            border-left: 3px solid #28a745;
        }
        .footer {
            text-align: center;
            padding: 20px;
            background: #f8f9fa;
            color: #6c757d;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🚀 Aplicação PHP DevOps</h1>
            <p>Demonstração de modernização com Docker, Kubernetes e CI/CD</p>
        </div>
        
        <div class="content">
            <h2>📊 Informações do Sistema</h2>
            <div class="info-grid">
                <div class="info-card">
                    <h3>🐘 PHP</h3>
                    <p><strong>Versão:</strong> <?php echo htmlspecialchars($system_info['php_version']); ?></p>
                    <p><strong>Servidor:</strong> <?php echo htmlspecialchars($system_info['server_software']); ?></p>
                </div>
                
                <div class="info-card">
                    <h3>💾 Memória</h3>
                    <p><strong>Uso Atual:</strong> <?php echo number_format($system_info['memory_usage'] / 1024 / 1024, 2); ?> MB</p>
                    <p><strong>Pico:</strong> <?php echo number_format($system_info['memory_peak'] / 1024 / 1024, 2); ?> MB</p>
                </div>
                
                <div class="info-card">
                    <h3>🌐 Servidor</h3>
                    <p><strong>Nome:</strong> <?php echo htmlspecialchars($system_info['server_name']); ?></p>
                    <p><strong>Document Root:</strong> <?php echo htmlspecialchars($system_info['document_root']); ?></p>
                </div>
                
                <div class="info-card">
                    <h3>⏰ Tempo</h3>
                    <p><strong>Request Time:</strong> <?php echo htmlspecialchars($system_info['request_time']); ?></p>
                    <span class="status-badge status-healthy">Online</span>
                </div>
            </div>
            
            <div class="endpoints">
                <h3>🔗 Endpoints Disponíveis</h3>
                <div class="endpoint">
                    <strong>GET /</strong> - Página principal (esta página)
                </div>
                <div class="endpoint">
                    <strong>GET /health</strong> - Health check da aplicação
                </div>
                <div class="endpoint">
                    <strong>GET /api/info</strong> - Informações do sistema (JSON)
                </div>
            </div>
            
            <h3>🏗️ Arquitetura DevOps</h3>
            <p>Esta aplicação demonstra uma arquitetura moderna de DevOps com:</p>
            <ul>
                <li><strong>Containerização:</strong> Docker com multi-stage builds</li>
                <li><strong>Orquestração:</strong> Kubernetes na AWS (EKS)</li>
                <li><strong>CI/CD:</strong> GitHub Actions com análise de segurança</li>
                <li><strong>Infraestrutura:</strong> Terraform para IaC</li>
                <li><strong>Monitoramento:</strong> Prometheus + Grafana</li>
            </ul>
        </div>
        
        <div class="footer">
            <p>Desenvolvido para demonstração de práticas DevOps modernas</p>
        </div>
    </div>
</body>
</html>
