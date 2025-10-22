<?php
/**
 * Aplicação PHP de Exemplo
 * Aplicação web simples para demonstração de DevOps
 */

// Configuração de erro para desenvolvimento
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Headers de segurança
header('X-Content-Type-Options: nosniff');
header('X-Frame-Options: DENY');
header('X-XSS-Protection: 1; mode=block');

// Função para obter informações do sistema
function getSystemInfo() {
    return [
        'php_version' => PHP_VERSION,
        'server_software' => $_SERVER['SERVER_SOFTWARE'] ?? 'Unknown',
        'document_root' => $_SERVER['DOCUMENT_ROOT'] ?? 'Unknown',
        'server_name' => $_SERVER['SERVER_NAME'] ?? 'Unknown',
        'request_time' => date('Y-m-d H:i:s', $_SERVER['REQUEST_TIME']),
        'memory_usage' => memory_get_usage(true),
        'memory_peak' => memory_get_peak_usage(true)
    ];
}

// Função para health check
function healthCheck() {
    $status = [
        'status' => 'healthy',
        'timestamp' => date('c'),
        'version' => '1.0.0',
        'uptime' => time() - $_SERVER['REQUEST_TIME']
    ];
    
    // Verificações básicas de saúde
    if (!function_exists('curl_init')) {
        $status['status'] = 'unhealthy';
        $status['issues'][] = 'cURL extension not available';
    }
    
    if (memory_get_usage() > 100 * 1024 * 1024) { // 100MB
        $status['status'] = 'degraded';
        $status['warnings'][] = 'High memory usage';
    }
    
    return $status;
}

// Roteamento simples
$request_uri = $_SERVER['REQUEST_URI'];
$path = parse_url($request_uri, PHP_URL_PATH);

switch ($path) {
    case '/':
    case '/index.php':
        $page_title = 'Aplicação PHP - DevOps Demo';
        $system_info = getSystemInfo();
        include 'views/home.php';
        break;
        
    case '/health':
    case '/health.php':
        header('Content-Type: application/json');
        echo json_encode(healthCheck());
        break;
        
    case '/api/info':
        header('Content-Type: application/json');
        echo json_encode(getSystemInfo());
        break;
        
    default:
        http_response_code(404);
        $page_title = 'Página não encontrada';
        include 'views/404.php';
        break;
}
?>
