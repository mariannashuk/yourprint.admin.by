<?php
session_start();
include('config.php');
include('connect.php');

if (!isset($_SESSION['user_id'])) {
    header('Location: ' . SITE . '/');
    exit;
}

$id = $_GET['id'];
$table = $_GET['table'];

// ДЛЯ МЕНЮ
if ($table == 'menu') {
    $result = mysqli_query($DB, "SELECT * FROM `menu` WHERE `menu_id` = $id");
    $item = mysqli_fetch_assoc($result);

    $template = file_get_contents(PATH_TEMPLATE . 'admin_new_value.html');

    // Заменяем метки
    $template = str_replace('{TITLE}', 'Редактирование пункта меню', $template);
    $template = str_replace('{HIDDEN_FIELDS}', '<input type="hidden" name="id" value="' . $id . '"><input type="hidden" name="table" value="menu">', $template);
    $template = str_replace('{NAME}', htmlspecialchars($item['menu_name']), $template);
    $template = str_replace('{LINK}', htmlspecialchars($item['menu_link']), $template);
    $template = str_replace('{TEXT}', htmlspecialchars($item['menu_text']), $template);
    $template = str_replace('{POSITION}', $item['position'], $template);
    $template = str_replace('{VISIBLE_1}', $item['visible'] == 1 ? 'selected' : '', $template);
    $template = str_replace('{VISIBLE_0}', $item['visible'] == 0 ? 'selected' : '', $template);
    $template = str_replace('{FOOTER_1}', $item['footer_visible'] == 1 ? 'selected' : '', $template);
    $template = str_replace('{FOOTER_0}', $item['footer_visible'] == 0 ? 'selected' : '', $template);

    echo $template;
}

// ДЛЯ УСЛУГ
if ($table == 'services') {
    $result = mysqli_query($DB, "SELECT * FROM `services` WHERE `service_id` = $id");
    $item = mysqli_fetch_assoc($result);

    $template = file_get_contents(PATH_TEMPLATE . 'admin_new_service.html');

    // Заменяем метки (аналогично, но с полями для услуг)
    $template = str_replace('{TITLE}', 'Редактирование услуги', $template);
    $template = str_replace('{HIDDEN_FIELDS}', '<input type="hidden" name="id" value="' . $id . '"><input type="hidden" name="table" value="services">', $template);
    $template = str_replace('{SERVICE_NAME}', htmlspecialchars($item['service_name']), $template);
    $template = str_replace('{CURRENT_IMAGE}', /*__DIR__ .'/images/'.$item['service_background']*/'../images/' . $item['service_background'], $template);
    $template = str_replace('{SERVICE_NOTICE}', htmlspecialchars($item['service_notice']), $template);
    $template = str_replace('{SERVICE_LINK}', htmlspecialchars($item['service_link']), $template);
    $template = str_replace('{POSITION}', $item['position'], $template);
    $template = str_replace('{VISIBLE_1}', $item['visible'] == 1 ? 'selected' : '', $template);
    $template = str_replace('{VISIBLE_0}', $item['visible'] == 0 ? 'selected' : '', $template);
    $template = str_replace('{FOOTER_1}', $item['footer_visible'] == 1 ? 'selected' : '', $template);
    $template = str_replace('{FOOTER_0}', $item['footer_visible'] == 0 ? 'selected' : '', $template);

    echo $template;
}