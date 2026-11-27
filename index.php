<?php
include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');

session_start();
$url_site = $_SERVER['REQUEST_URI'];
$URL = parse_url($url_site);
$url_site = $URL['path'];
$url_site .= (substr($url_site, -1) == '/') ? '' : '/';
$page_info = My_Parse_URL($url_site);

$template = file_get_contents(PATH_TEMPLATE . 'admin_password_panel.html');
if (isset($_SESSION['error'])) {
    $error_message = '<div class="error-message textalign_center" 
style="color: #0A1833; margin-bottom: 15px; padding: 10px; background-color: rgba(10, 24, 51, 0.33); border-radius: 5px;">' . htmlspecialchars($_SESSION['error']) . '</div>';
    $template = str_replace('{ERROR_MESSAGE}', $error_message, $template);
    unset($_SESSION['error']);
} else {
    $template = str_replace('{ERROR_MESSAGE}', '', $template);
}

echo $template;