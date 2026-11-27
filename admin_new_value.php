<?php

include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');

$DB = @mysqli_connect('localhost', 'ЛОГИН','ПАРОЛЬ', 'yourprintby') or die('no connect MYSQL');


$type = isset($_GET['type']) ? $_GET['type'] : 'menu';

if ($type == 'menu') {
    $template = file_get_contents(PATH_TEMPLATE . 'admin_new_value.html');

    $template = str_replace('{TITLE}', 'Добавление пункта меню', $template);
    $template = str_replace('{HIDDEN_FIELDS}', '<input type="hidden" name="table" value="menu">', $template);
    $template = str_replace('{NAME}', '', $template);
    $template = str_replace('{LINK}', '', $template);
    $template = str_replace('{TEXT}', '', $template);
    $template = str_replace('{POSITION}', '', $template);
    $template = str_replace('{VISIBLE_1}', 'selected', $template);
    $template = str_replace('{VISIBLE_0}', '', $template);
    $template = str_replace('{FOOTER_1}', '', $template);
    $template = str_replace('{FOOTER_0}', 'selected', $template);


    echo $template;
}

if ($type == 'services') {
    $template = file_get_contents(PATH_TEMPLATE . 'admin_new_service.html');

    $template = str_replace('{TITLE}', 'Добавление услуги', $template);
    $template = str_replace('{HIDDEN_FIELDS}', '<input type="hidden" name="table" value="services">', $template);
    $template = str_replace('{SERVICE_NAME}', '', $template);
    $template = str_replace('{SERVICE_NOTICE}', '', $template);
    $template = str_replace('{SERVICE_LINK}', '', $template);
    $template = str_replace('{POSITION}', '', $template);
    $template = str_replace('{VISIBLE_1}', 'selected', $template);
    $template = str_replace('{VISIBLE_0}', '', $template);
    $template = str_replace('{FOOTER_1}', '', $template);
    $template = str_replace('{FOOTER_0}', 'selected', $template);

    echo $template;
}
