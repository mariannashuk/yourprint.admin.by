<?php
include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');

$page_name = isset($_GET['page']) ? $_GET['page'] : 'delivery';
$pages_map = array(
    'main' => '/',
    'services' => '/services/',
    'delivery' => '/delivery/',
    'portfolio' => '/portfolio/',
    'contacts' => '/contacts/',
    'about' => '/about/',
);

$page_link = isset($pages_map[$page_name]) ? $pages_map[$page_name] : '/delivery/';

$stmt = mysqli_prepare($DB, "SELECT * FROM `pages` WHERE `page_link` = ?");
mysqli_stmt_bind_param($stmt, 's', $page_link);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$page = mysqli_fetch_assoc($result);
mysqli_stmt_close($stmt);



$template = file_get_contents(PATH_TEMPLATE . 'admin_page_text.html');

$active_main = ($page_name == 'main') ? 'admin_color_active' : '';
$active_services = ($page_name == 'services') ? 'admin_color_active' : '';
$active_delivery = ($page_name == 'delivery') ? 'admin_color_active' : '';
$active_portfolio = ($page_name == 'portfolio') ? 'admin_color_active' : '';
$active_contacts = ($page_name == 'contacts') ? 'admin_color_active' : '';
$active_about = ($page_name == 'about') ? 'admin_color_active' : '';

$active_classes = array(
    'main' => $active_main,
    'services' => $active_services,
    'delivery' => $active_delivery,
    'portfolio' => $active_portfolio,
    'contacts' => $active_contacts,
    'about' => $active_about
);

foreach ($active_classes as $key => $class) {
    $template = str_replace('{ADMIN_COLOR_ACTIVE_' . strtoupper($key) . '}', $class, $template);
}


$page_id = isset($page['page_id']) ? $page['page_id'] : '';
$page_name_text = isset($page['page_name']) ? htmlspecialchars($page['page_name']) : 'Доставка';
$page_text = isset($page['page_text']) ? htmlspecialchars($page['page_text']) : '';

$template = str_replace('{PAGE_ID}', $page_id, $template);
$template = str_replace('{PAGE_NAME}', $page_name_text, $template);
$template = str_replace('{PAGE_TEXT}', $page_text, $template);
$template = str_replace('{PAGE_LINK}', $page_link, $template);

echo $template;

