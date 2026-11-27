<?php
function Get_Template($file)
{
    return file_get_contents(PATH_TEMPLATE . $file);
}
function My_Parse_URL($url_site)
{
    global $DB;
    $str = '';
    $SQL = "SELECT * FROM `pages` WHERE `visible` = 1 AND `page_link`='".mysqli_real_escape_string($DB, $url_site)."'";

    $date = mysqli_query($DB, $SQL);
    $count = mysqli_affected_rows($DB);
    if($count == 1)
    {
        $inf = mysqli_fetch_array($date, MYSQLI_ASSOC);
        $inf['error'] = 0;
    }
    else
    {
        $inf['error'] = '404';
    }
    return $inf;
}






