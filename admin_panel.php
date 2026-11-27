<?php
include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');



$DB = @mysqli_connect('localhost', 'ЛОГИН','ПАРОЛЬ', 'yourprintby') or die('no connect MYSQL');

$template = file_get_contents(PATH_TEMPLATE . 'admin_panel.html');

$shablon = "<tr {CLASS_BLUE}><td class=\"table_padding\">{ID}</td><td class=\"table_padding\">{NAME}</td><td class=\"table_padding\">{LINK}</td><td class=\"table_padding\">{TEXT}</td><td class=\"table_padding\">{POSITION}</td><td class=\"table_padding\">{VISIBLE}</td><td class=\"table_padding\">{FOOTER_VISIBLE}</td>
                <td><div class=\"flex gap_20px align_items_center\" style=\"justify-content: center;\">
                    <a href=\"admin_edit_value.php?id={ID}&table=menu\" class=\"cursor_pointer\"><img style=\"height:20px; width: auto; display: block;\" src=\"../icons/admin_alter.svg\"></a><a href=\"../form.php?delete_id={ID}&table=menu\" onclick=\"return confirm('Удалить?')\" class=\"cursor_pointer\"><img style=\"height:21px; width: auto; display: block;\" src=\"../icons/admin_delete.svg\"></a></div></td></tr>";
$str = '';
$marker = array('{ID}', '{NAME}','{LINK}','{TEXT}','{POSITION}','{VISIBLE}','{FOOTER_VISIBLE}');
$SQL = 'SELECT * FROM `menu` ORDER BY `position`';
$date = mysqli_query ($DB, $SQL);
$count = mysqli_num_rows($date);

for($i = 0; $i < $count; $i++)
{
    $inf = mysqli_fetch_array($date, MYSQLI_NUM);
    $inf[5] = ($inf[5] == 1) ? 'Да' : 'Нет';
    $inf[6] = ($inf[6] == 1) ? 'Да' : 'Нет';

    $str .= str_replace($marker, $inf, $shablon);
    if($i%2==1)
    {
        $str = str_replace('{CLASS_BLUE}', 'class="table_backgroundcolor_blue"', $str);
    }
    else
    {
        $str = str_replace('{CLASS_BLUE}', '', $str);
    }
}
$template = str_replace('{MENU}', $str, $template);
echo $template;