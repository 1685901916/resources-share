<?php
// 不引入 config.php（避免其中的 header 干扰重定向）
// 直接连接数据库
$db_host = 'db';
$db_user = '001001';
$db_pass = '001001';
$db_name = '001001';

date_default_timezone_set('Asia/Shanghai');
ini_set('log_errors', 1);
ini_set('error_log', 'error.log');

try {
    $pdo = new PDO("mysql:host=$db_host;dbname=$db_name", $db_user, $db_pass, [
        PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES 'utf8mb4' COLLATE 'utf8mb4_unicode_ci'",
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
    ]);
} catch (PDOException $e) {
    header('Location: /index.html');
    exit;
}

try {
    $customUrl = isset($_GET['custom']) ? trim($_GET['custom']) : '';

    if (empty($customUrl)) {
        header('Location: /index.html');
        exit;
    }

    $customUrl = urldecode($customUrl);

    // 查自定义短链接
    $stmt = $pdo->prepare("SELECT original_url, custom_name FROM link_records WHERE custom_short_url = ?");
    $stmt->execute([$customUrl]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($result) {
        $query = http_build_query(['type' => 'custom', 'custom' => $customUrl]);
        header("Location: /xiazai.html?{$query}");
        exit;
    }

    // 查系统加密码
    if (preg_match('/^[a-zA-Z0-9]{6,20}$/', $customUrl)) {
        $stmt = $pdo->prepare("SELECT original_url, custom_name FROM link_records WHERE encrypted_code = ?");
        $stmt->execute([$customUrl]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($result) {
            header("Location: /xiazai.html?={$customUrl}");
            exit;
        }
    }

    header("Location: /xiazai.html?error=notfound");
    exit;

} catch (Exception $e) {
    error_log("Short URL处理错误: " . $e->getMessage());
    header('Location: /index.html');
    exit;
}
?>
