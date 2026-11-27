<?php

include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');


$DB = @mysqli_connect('localhost', 'ЛОГИН','ПАРОЛЬ', 'yourprintby') or die('no connect MYSQL');

$template = file_get_contents(PATH_TEMPLATE . 'admin_services.html');

$shablon = "<tr {CLASS_BLUE}><td class=\"table_padding\">{ID}</td><td class=\"table_padding\">{NAME}</td><td class=\"table_padding\">{IMAGE}</td><td class=\"table_padding\">{NOTICE}</td><td class=\"table_padding\">{LINK}</td><td class=\"table_padding\">{POSITION}</td><td class=\"table_padding\">{VISIBLE}</td><td class=\"table_padding\">{FOOTER_VISIBLE}</td>
                <td><div class=\"flex gap_20px align_items_center\" style=\"justify-content: center;\">
                    <a href=\"admin_edit_value.php?id={ID}&table=services\" class=\"cursor_pointer\"><img style=\"height:20px; width: auto; display: block;\" src=\"../icons/admin_alter.svg\"></a><a href=\"../form.php?delete_id={ID}&table=services\" onclick=\"return confirm('Удалить?')\"  class=\"cursor_pointer\"><img style=\"height:21px; width: auto; display: block;\" src=\"../icons/admin_delete.svg\"></a></div></td></tr>";
$str = '';
$marker = array('{ID}', '{NAME}','{NOTICE}','{LINK}','{POSITION}','{VISIBLE}','{FOOTER_VISIBLE}');
$SQL = 'SELECT `service_id`, `service_name`, `service_background`, `service_notice`, `service_link`, `position`, `visible`, `footer_visible` FROM `services` ORDER BY `position`';
$date = mysqli_query ($DB, $SQL);
$count = mysqli_num_rows($date);

for($i = 0; $i < $count; $i++)
{
    $inf = mysqli_fetch_array($date, MYSQLI_NUM);
    $image_html = '<img src="../images/' . htmlspecialchars($inf[2]) . '" style="width:50px; height:50px; ">';

    $inf[6] = ($inf[6] == 1) ? 'Да' : 'Нет';
    $inf[7] = ($inf[7] == 1) ? 'Да' : 'Нет';

    $row = str_replace('{IMAGE}', $image_html, $shablon);
    $row = str_replace($marker, $inf, $row);


    if($i%2==1) {
        $row = str_replace('{CLASS_BLUE}', 'class="table_backgroundcolor_blue"', $row);
    } else {
        $row = str_replace('{CLASS_BLUE}', '', $row);
    }
    $str .= $row;
}
$template = str_replace('{SERVICES}', $str, $template);
echo $template;

