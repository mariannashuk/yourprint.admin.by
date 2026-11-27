<?php
include('config.php');
include(PATH_INCLUDE . 'function.php');
include('connect.php');

$DB = @mysqli_connect('localhost', 'ЛОГИН','ПАРОЛЬ', 'yourprintby') or die('no connect MYSQL');


if (isset($_GET['delete_id']) && isset($_GET['table'])) {
    session_start();
    $id = (int)$_GET['delete_id'];
    $table = $_GET['table'];

    if ($table == 'menu') {
        $stmt = mysqli_prepare($DB, "DELETE FROM `menu` WHERE `menu_id` = ?");
        mysqli_stmt_bind_param($stmt, 'i', $id);
        if (mysqli_stmt_execute($stmt)) {
            $_SESSION['success'] = 'Пункт меню удален!';
        } else {
            $_SESSION['error'] = 'Ошибка удаления: ' . mysqli_error($DB);
        }
        mysqli_stmt_close($stmt);
    }

    if ($table == 'services') {
        $stmt = mysqli_prepare($DB, "DELETE FROM `services` WHERE `service_id` = ?");
        mysqli_stmt_bind_param($stmt, 'i', $id);
        if (mysqli_stmt_execute($stmt)) {
            $_SESSION['success'] = 'Услуга удалена!';
        } else {
            $_SESSION['error'] = 'Ошибка удаления: ' . mysqli_error($DB);
        }
        mysqli_stmt_close($stmt);
    }

    header('Location: ' . $_SERVER['HTTP_REFERER']);
    exit;
}





   if ($_SERVER['REQUEST_METHOD'] === 'POST') {
       session_start();
       $referer = $_SERVER['HTTP_REFERER'];
       //echo($referer);
      if ($referer ==  SITE . "/") {

       $login = $_POST['login'];
       $password = $_POST['password'];

       if (empty($login) || empty($password)) {
           $_SESSION['error'] = 'Пожалуйста, заполните все поля';
           header('Location: ' . SITE . '/');
           exit;
       }
       else
       {
           $stmt = mysqli_prepare($DB, "SELECT * FROM `user` WHERE `user_login` = ?");
           mysqli_stmt_bind_param($stmt, 's', $login);

           mysqli_stmt_execute($stmt);
           $result = mysqli_stmt_get_result($stmt);
           $user = mysqli_fetch_assoc($result);
           mysqli_stmt_close($stmt);

           if ($user && password_verify($password, $user['user_password'])) {
               $_SESSION['user_id'] = $user['user_id'];
               $_SESSION['user_login'] = $user['user_login'];
               header('Location: admin_panel.php');
           } else {
               $_SESSION['error'] = 'Неверное имя пользователя или пароль';
               header('Location: ' . SITE . '/');
               exit;
           }
       }
       exit;
      }
       if (strpos($referer, "/admin_new_value.php") !== false)
       {
           $table = $_POST['table'];

           if ($table == 'menu') {
               $name = $_POST['name'];
               $link = $_POST['link'];
               $text = ($_POST['text'] == 0) ? "" : $_POST['text'];
               $position = $_POST['position'];
               $visible = $_POST['visible'];
               $footer = $_POST['footer_visible'];

               $stmt = mysqli_prepare($DB, "INSERT INTO `menu` (`menu_name`, `menu_link`, `menu_text`, `position`, `visible`, `footer_visible`) VALUES (?, ?, ?, ?, ?, ?)");
               mysqli_stmt_bind_param($stmt, 'sssiii', $name, $link, $text, $position, $visible, $footer);
               mysqli_stmt_execute($stmt);
               mysqli_stmt_close($stmt);

               $_SESSION['success'] = 'Пункт меню добавлен!';
               header('Location: admin_panel.php');
               exit;
           }

           if ($table == 'services') {
               $name = $_POST['service_name'];
               $notice = $_POST['service_notice'];
               $link = $_POST['service_link'];
               $position = $_POST['position'];
               $visible = $_POST['visible'];
               $footer = $_POST['footer_visible'];

               $image_name = $_FILES['service_image']['name'];
               if (isset($_FILES['service_image']) && $_FILES['service_image']['error'] == 0) {
                   $upload_dir = __DIR__ . '/images/';
                   $ext = pathinfo($_FILES['service_image']['name'], PATHINFO_EXTENSION);
                   move_uploaded_file($_FILES['service_image']['tmp_name'], $upload_dir . $image_name);
               }


               $stmt = mysqli_prepare($DB, "INSERT INTO `services` (`service_name`, `service_background`, `service_notice`, `service_link`, `position`, `visible`, `footer_visible`) VALUES (?, ?, ?, ?, ?, ?, ?)");
               mysqli_stmt_bind_param($stmt, 'ssssiii', $name, $image_name, $notice, $link, $position, $visible, $footer);
               mysqli_stmt_execute($stmt);
               mysqli_stmt_close($stmt);

               $_SESSION['success'] = 'Услуга добавлена!';
               header('Location: admin_service.php');
               exit;
           }
       }
       if (strpos($referer, SITE . "/admin_page_text.php") !== false)
       {
           $page_id = isset($_POST['page_id']) ? $_POST['page_id'] : '';
           $page_text = isset($_POST['page_text']) ? $_POST['page_text'] : '';

           if (!empty($page_id)) {
               $stmt = mysqli_prepare($DB, "UPDATE `pages` SET `page_text` = ? WHERE `page_id` = ?");
               mysqli_stmt_bind_param($stmt, 'si', $page_text, $page_id);

               if (mysqli_stmt_execute($stmt)) {
                   $_SESSION['success'] = 'Текст страницы успешно сохранен!';
               } else {
                   $_SESSION['error'] = 'Ошибка сохранения: ' . mysqli_error($DB);
               }
               mysqli_stmt_close($stmt);
           }

           header('Location: ' . $referer);
           exit;
       }


if (strpos($referer, "admin_edit_value.php") !== false) {
    $id = $_POST['id'];
    $table = $_POST['table'];

    if ($table == 'menu') {
        $name = $_POST['name'];
        $link = $_POST['link'];
        $text = $_POST['text'];
        $position = $_POST['position'];
        $visible = $_POST['visible'];
        $footer = $_POST['footer_visible'];

        $stmt = mysqli_prepare($DB, "UPDATE `menu` SET `menu_name`=?, `menu_link`=?, `menu_text`=?, `position`=?, `visible`=?, `footer_visible`=? WHERE `menu_id`=?");
        mysqli_stmt_bind_param($stmt, 'sssiiii', $name, $link, $text, $position, $visible, $footer, $id);
        mysqli_stmt_execute($stmt);
        mysqli_stmt_close($stmt);

        $_SESSION['success'] = 'Пункт меню обновлен!';
        header('Location: admin_panel.php');
        exit;
    }

    if ($table == 'services') {
        $name = $_POST['service_name'];
        $notice = $_POST['service_notice'];
        $link = $_POST['service_link'];
        $position = $_POST['position'];
        $visible = $_POST['visible'];
        $footer = $_POST['footer_visible'];

        $stmt = mysqli_prepare($DB, "UPDATE `services` SET `service_name`=?, `service_notice`=?, `service_link`=?, `position`=?, `visible`=?, `footer_visible`=? WHERE `service_id`=?");
        mysqli_stmt_bind_param($stmt, 'sssiiii', $name, $notice, $link, $position, $visible, $footer, $id);
        mysqli_stmt_execute($stmt);
        mysqli_stmt_close($stmt);

        $_SESSION['success'] = 'Услуга обновлена!';
        header('Location: admin_service.php');
        exit;
    }
}
}
?>
