-- phpMyAdmin SQL Dump
-- version 4.7.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 07 2026 г., 14:23
-- Версия сервера: 5.6.37
-- Версия PHP: 5.5.38

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `yourprintby`
--

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `position` int(11) NOT NULL,
  `visible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `position`, `visible`) VALUES
(1, 'Плакаты', 1, 1),
(2, 'Визитки', 2, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `menu`
--

CREATE TABLE `menu` (
  `menu_id` int(11) NOT NULL COMMENT 'Идентификатор меню',
  `menu_name` char(40) NOT NULL COMMENT 'Название пункта меню',
  `menu_link` char(255) NOT NULL COMMENT 'Ссылка на страницу',
  `menu_text` text NOT NULL COMMENT 'Текст выпадающего меню',
  `position` int(11) NOT NULL COMMENT 'Порядковый номер',
  `visible` int(11) NOT NULL COMMENT 'Видимость',
  `footer_visible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `menu`
--

INSERT INTO `menu` (`menu_id`, `menu_name`, `menu_link`, `menu_text`, `position`, `visible`, `footer_visible`) VALUES
(1, 'Услуги', '/services/', '', 1, 1, 1),
(2, 'Доставка и оплата', '/delivery/', '', 2, 1, 1),
(3, 'Портфолио', '/portfolio/', '', 3, 1, 1),
(4, 'Контакты', '/contacts/', '', 4, 1, 1),
(5, 'О нас', '/about/', '', 5, 1, 1),
(6, 'Главная', '/', '', 6, 0, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `pages`
--

CREATE TABLE `pages` (
  `page_id` int(11) NOT NULL COMMENT 'Идентификатор страницы',
  `page_name` char(80) NOT NULL,
  `page_link` char(255) NOT NULL COMMENT 'Ссылка страницы',
  `title` char(255) NOT NULL,
  `keywords` char(255) NOT NULL,
  `description` char(255) NOT NULL,
  `h1` char(80) NOT NULL,
  `background` char(50) NOT NULL,
  `crumbs` varchar(3000) NOT NULL,
  `page_text` text NOT NULL,
  `price` int(11) DEFAULT NULL,
  `price1_name` varchar(255) DEFAULT NULL,
  `price2_name` varchar(255) DEFAULT NULL,
  `menu_id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `service_id` int(11) DEFAULT NULL,
  `subservice_id` int(11) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `visible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `pages`
--

INSERT INTO `pages` (`page_id`, `page_name`, `page_link`, `title`, `keywords`, `description`, `h1`, `background`, `crumbs`, `page_text`, `price`, `price1_name`, `price2_name`, `menu_id`, `template_id`, `service_id`, `subservice_id`, `category_id`, `visible`) VALUES
(1, 'Главная', '/', 'Главная', 'Главная', 'Сайт типографии', '', '', '', '<div class=\"flex backround_image_slider padding_120 padding_10vh\">\r\n    <div class=\"flex flex_jc_space_between width_100vw margintop_auto gap_15px_mobile\">\r\n        <h1 class=\"h1 color_beige\">Вы придумываете.<br>Мы воплощаем!</b></h1>\r\n        <button class=\"button bordercolor_beige color_beige alignself_center\">Оформить заказ</button>\r\n    </div>\r\n</div>\r\n<div class=\"backgroundcolor_blue padding_120 padding_60 flex flex_jc_space_between flex_column_480px gap_15px_mobile nowrap_768px\">\r\n    <div class=\"flex flex_column flex_jc_center gap_5px flex_ai_center textalign_center\">\r\n        <img class=\"alignself_center\" src=\"{SITE}/icons/Car.svg\">\r\n        <h2 class=\"h2 color_beige\">Бесплатная доставка</h2>\r\n        <p class=\"color_beige opacity_70 p\">Действует при заказе<br>75 BYN и выше</p>\r\n    </div>\r\n    <div class=\"flex flex_column gap_5px flex_ai_center textalign_center\">\r\n        <img class=\"alignself_center\" src=\"{SITE}/icons/Money.svg\">\r\n        <h2 class=\"h2 color_beige\">Стоимость</h2>\r\n        <p class=\"color_beige opacity_70 p\">Мы предлагаем<br>конкурентоспособные цены</p>\r\n    </div>\r\n    <div class=\"flex flex_column gap_5px flex_ai_center textalign_center\">\r\n        <img class=\"alignself_center\" src=\"{SITE}/icons/Safe.svg\">\r\n        <h2 class=\"h2 color_beige\">Безопасность</h2>\r\n        <p class=\"color_beige opacity_70 p\">Честная цена без скрытых<br>платежей и депозитов </p>\r\n    </div>\r\n    <div class=\"flex flex_column gap_5px flex_ai_center textalign_center\">\r\n        <img class=\"alignself_center\" src=\"{SITE}/icons/Progress.svg\">\r\n        <h2 class=\"h2 color_beige\">Надежность</h2>\r\n        <p class=\"color_beige opacity_70 p\">Надежные сотрудники и<br>качественное оборудование</p>\r\n    </div>\r\n</div>\r\n<div class=\"backgroundcolor_beige flex flex_jc_space_between padding_120 padding_60 flexwrap_wrap contacts\">\r\n{SERVICES}\r\n</div>\r\n<div class=\"backgroundcolor_blue padding_120 flex flex_jc_space_between padding_80 gap_30px flex_column_480px\">\r\n    <div class=\"flex flex_column gap_40px flex_ai_center\" style=\"flex:1\">\r\n        <div class=\"textalign_center\">\r\n            <h1 class=\"h1 color_beige\">Вопрос-ответ</h1>\r\n            <p class=\"color_beige opacity_70 p\">Отвечаем на популярные вопросы</p>\r\n        </div>\r\n        <div class=\"flex flex_column gap_10px flex_row_480px\">\r\n            <p id=\"FAQ_area1\" class=\" FAQ_area FAQ_area_active stroke_gold p backgroundcolor_gold color_blue padding_10_all alignself_start\">Организация доставки и оплата</p>\r\n            <p id=\"FAQ_area2\" class=\" FAQ_area stroke_gold p backgroundcolor_gold color_blue padding_10_all alignself_start\">Требования к макетам</p>\r\n            <p id=\"FAQ_area3\" class=\"FAQ_area stroke_gold p backgroundcolor_gold color_blue padding_10_all alignself_start\">Стоимость и тиражи</p>\r\n            <p id=\"FAQ_area4\" class=\"FAQ_area stroke_gold p backgroundcolor_gold color_blue padding_10_all alignself_start\">Материалы: качество и гарантии</p>\r\n        </div>\r\n    </div>\r\n    <div id = \"FAQ_block_questions1\" class=\"FAQ_block_questions flex flex_column gap_15px flex_1_7\">\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Осуществляете ли вы доставку по всей стране или только по городу?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">По городу мы возим заказы собственной курьерской службой. Для доставки в другие регионы мы пользуемся услугами проверенных транспортных компаний</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Возможна ли доставка заказа в выходные или праздничные дни?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Наш стандартный график доставки — будние дни. Если вам критично получить тираж в субботу или праздничный день, пожалуйста, укажите это при оформлении заказа.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Какие способы оплаты доступны для физических и юридических лиц?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Принимаем оплату всеми удобными способами.Для юрлиц: Безналичный расчет по счету (предоставляем полный пакет закрывающих документов, работаем с НДС/без НДС).\r\n                Для физлиц: Оплата картой на сайте, по QR-коду или наличными в офисе при получении.</div>\r\n        </div>\r\n    </div>\r\n\r\n\r\n    <div id = \"FAQ_block_questions2\"  class=\"FAQ_block_questions flex flex_column gap_15px flex_1_7\" style=\"display:none\">\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">В каком формате лучше присылать файл, чтобы ничего не \"поехало\"?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Лучше всего в PDF или TIFF.\r\n                Эти форматы «замораживают» ваш макет: картинки не потеряются, а текст не сдвинется. Программы типа Word или PowerPoint не подходят, так как они могут исказить цвета и размеры при печати.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Как близко к краю можно ставить текст?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Ответ: Не ближе 5 мм от края (линии реза).\r\n                Это «безопасная зона». Во-первых, так важная информация (телефон, логотип) точно не попадет под нож. Во-вторых, макет с «воздухом» по краям выглядит гораздо профессиональнее.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли использовать фото из интернета?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Только если у них высокое разрешение (300 DPI).\r\n                Картинки из соцсетей выглядят четко на телефоне, но при печати могут стать размытыми и «пиксельными». Для качественного оттиска фото должно быть тяжелым и четким при большом увеличении.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Какой размер макета делать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Делайте макет в реальном размере (1:1).\r\n                Не нужно присылать визитку размером с плакат или наоборот. Создавайте рабочую область ровно того размера, который вы хотите получить в руки (плюс вылеты по краям). Это исключит ошибки при масштабировании.</div>\r\n        </div>\r\n    </div>\r\n    <div id = \"FAQ_block_questions3\"  class=\"FAQ_block_questions flex flex_column gap_15px flex_1_7\" style=\"display:none\">\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">АРАРАРожно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n    </div>\r\n    <div id = \"FAQ_block_questions3\"  class=\"FAQ_block_questions flex flex_column gap_15px flex_1_7\" style=\"display:none\">\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">АРАРАРожно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\" FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n        <div class=\"stroke_1px flex flex_column FAQ_block\">\r\n            <div class=\"flex gap_40px flex_jc_space_between flex_ai_center\" >\r\n                <p class=\"flex_1_480px p color_beige\">Можно ли изменить адрес доставки, если заказ уже запущен в печать?</p>\r\n                <img class=\"FAQ_arrow\" src=\"{SITE}/icons/FAQ_arrow.svg\">\r\n            </div>\r\n            <div class=\"FAQ_answer backgroundcolor_beige color_blue p padding_10_all FAQ_visibility_hidden\">Да, просто свяжитесь с вашим менеджером до момента передачи готового тиража в службу доставки.</div>\r\n        </div>\r\n    </div>\r\n</div>\r\n<div class=\"backgroundcolor_blue flex flex_column gap_15px padding_60 feedback_480px\">\r\n\r\n    <div class=\"padding_100 flex gap_15px align_items_center flex_row_480px\">\r\n        <button id=\"button_arrow_left\" class=\"button_arrow stroke_gold button_arrow\"><img src=\"{SITE}/icons/button_arrow_gold.svg\"></button>\r\n        <div class=\"flex gap_15px flex_row_480px\">\r\n            <div class=\"backgroundcolor_beige flex flex_column  padding_feedback gap_30px\" style=\"flex:1; \">\r\n                <div class=\"flex gap_10px flex_ai_end\">\r\n                    <img class=\"avatar\" src=\"{SITE}/icons/avatar1.png\">\r\n                    <div>\r\n                        <h2 class=\"avatar_name h2 color_blue\">Julia Malysheva</h2>\r\n                        <p class=\"avatar_username color_blue opacity_70 p\">@julia_mlshv</p>\r\n                    </div>\r\n                </div>\r\n                <p class=\"avatar_text p color_blue textalign_justify padding_top_20px\">Сотрудники лапочки, а печать на высоте. Уже не первый год печатаю у вас, и нет причин не любить этот печатный центр ;)</p>\r\n                <div class=\"avatar_range flex flex_jc_space_between\" style=\"margin-top: auto\">\r\n                    <img class=\"stars_480px\" src=\"{SITE}/icons/stars5.svg\">\r\n                    <p class=\"p color_blue\">31/01/2026</p>\r\n                </div>\r\n            </div>\r\n\r\n            <div class=\"backgroundcolor_beige flex flex_column padding_feedback gap_30px\" style=\"flex:1;\">\r\n                <div class=\"flex gap_10px flex_ai_end \">\r\n                    <img class=\"avatar\" src=\"{SITE}/icons/avatar2.png\">\r\n                    <div>\r\n                        <h2 class=\"h2 color_blue\">Julia Malysheva</h2>\r\n                        <p class=\"color_blue opacity_70 p\">@julia_mlshv</p>\r\n                    </div>\r\n                </div>\r\n                <p class=\"p color_blue textalign_justify  padding_top_20px\" >Сотрудники лапочки, а печать на высоте. Уже не первый год печатаю у вас, и нет причин не любить этот печатный центр ;)</p>\r\n                <div class=\"avatar_range flex flex_jc_space_between\" style=\"margin-top: auto\">\r\n                    <img class=\"stars_480px\" src=\"{SITE}/icons/stars5.svg\">\r\n                    <p class=\"p color_blue\">31/01/2026</p>\r\n                </div>\r\n            </div>\r\n\r\n            <div class=\"backgroundcolor_beige flex flex_column padding_feedback gap_30px\" style=\"flex:1;\">\r\n                <div class=\"flex gap_10px flex_ai_end\">\r\n                    <img class=\"avatar\" src=\"{SITE}/icons/avatar3.png\">\r\n                    <div>\r\n                        <h2 class=\"h2 color_blue\">Julia Malysheva</h2>\r\n                        <p class=\"color_blue opacity_70 p\">@julia_mlshv</p>\r\n                    </div>\r\n                </div>\r\n                <p class=\"p color_blue textalign_justify  padding_top_20px\">Сотрудники лапочки, а печать на высоте. Уже не первый год печатаю у вас, и нет причин не любить этот печатный центр ;)</p>\r\n                <div class=\"avatar_range flex flex_jc_space_between\" style=\"margin-top: auto\">\r\n                    <img class=\"stars_480px\" src=\"{SITE}/icons/stars5.svg\">\r\n                    <p class=\"p color_blue\">31/01/2026</p>\r\n                </div>\r\n            </div>\r\n        </div>\r\n        <button  id=\"button_arrow_right\" class=\"button_arrow stroke_gold button_arrow rotatedY\"><img src=\"../icons/button_arrow_gold.svg\"></button>\r\n    </div>\r\n    <div class=\"flex gap_5px flex_jc_center\">\r\n        <div class=\"stroke_gold point point_active\"></div><div class=\"stroke_gold point\"></div><div class=\"stroke_gold point\"></div>\r\n    </div>\r\n</div>\r\n<div class=\"backgroundcolor_blue map padding_120\">\r\n   {MAP}\r\n</div>\r\n</div>', NULL, NULL, NULL, 6, 1, NULL, NULL, 0, 1),
(2, 'Услуги', '/services/', 'Услуги типографии ТвойПринт. Полиграфические услуги недорого', 'Услуги типографии ТвойПринт. Полиграфические услуги недорого', '', 'Услуги', '', '<nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/\">Услуги</a></li>\r\n        </ul>\r\n    </nav>', '<p class=\"p color_blue backgroundcolor_beige padding_120 textalign_justify padding_top_40px\">Несмотря на диджитализацию, в современном мире полиграфия по-прежнему играет важную роль в развитии бизнеса, продвижении товаров, формировании имиджа бренда. Благодаря печатной продукции компании эффективно взаимодействуют со своей аудиторией, доносят актуальную информацию и повышают лояльность. С помощью полиграфии удобно привлекать новых клиентов, удерживать существующих и формировать позитивное восприятие бренда. Оригинальный дизайн и качественная, насыщенная, яркая печать делают вашу рекламу заметной и действенной.</p>', NULL, NULL, NULL, 1, 2, NULL, NULL, 0, 1),
(3, 'Доставка и оплата', '/delivery/', 'Доставка и оплата типографии ТвойПринт', '', '', 'Доставка и оплата', '', ' <nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/delivery/\">Доставка и оплата</a></li>\r\n        </ul>\r\n    </nav>', '<div class=\" backgroundcolor_beige flex  flex_jc_center flex_ai_center gap_20px padding_top_40px\">\r\n    <h2 class=\"h2 color_blue\">Способы оплаты</h2>\r\n</div>\r\n<ol class=\"p color_blue backgroundcolor_beige textalign_justify padding_40 padding_120\">\r\n    <li>Наличными в офисе Твой Принт</li>\r\n    <li>Банковскими картами Visa, MasterCard и др.</li>\r\n    <li>Безналичным расчетом (для юридических лиц и индвидуальных предпринимателей)</li>\r\n</ol>\r\n\r\n<div class=\" backgroundcolor_beige flex  flex_jc_center flex_ai_center gap_20px padding_top_40px\">\r\n    <h2 class=\"h2 color_blue\">Доставка</h2>\r\n</div>\r\n<ol class=\"p color_blue backgroundcolor_beige textalign_justify padding_40 padding_120\">\r\n    <li>Наличными в офисе Твой Принт</li>\r\n    <li>Банковскими картами Visa, MasterCard и др.</li>\r\n    <li>Безналичным расчетом (для юридических лиц и индвидуальных предпринимателей)</li>\r\n</ol>\r\n', NULL, NULL, NULL, 2, 3, NULL, NULL, 0, 1),
(4, 'Портфолио', '/portfolio/', 'Портфолио типографии ТвойПринт', '', '', 'Портфолио', '', '<nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/portfolio/\">Портфолио</a></li>\r\n        </ul>\r\n    </nav>', '', NULL, NULL, NULL, 3, 4, NULL, NULL, 0, 1),
(5, 'Контакты', '/contacts/', 'Контакты типографии ТвойПринт', '', '', 'Контакты', '', '<nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/contacts/\">Контакты</a></li>\r\n        </ul>\r\n    </nav>', '<div class=\"flex backgroundcolor_beige padding_120 flex_jc_space_between padding_40 contacts_contacts\">\r\n    <div class=\"backgroundcolor_blue flex flex_column flex_jc_center flex_ai_center textalign_center height_200px padding_30_all gap_10px width_340px\">\r\n        <img class=\"height_55px\" src=\"{SITE}/icons/contacts_map.svg\">\r\n        <h2 class=\"h2 color_beige\">Адрес</h2>\r\n        <p class=\"p color_beige\">117587, г.Минск, ул. Академика<br>Курчатова, 5</p>\r\n    </div>\r\n    <div class=\"backgroundcolor_blue flex flex_column flex_jc_center flex_ai_center textalign_center height_200px padding_30_all  gap_10px width_340px\">\r\n        <img class=\"height_55px\" src=\"{SITE}/icons/contacts_phone.svg\">\r\n        <h2 class=\"h2 color_beige\">Связь</h2>\r\n        <p class=\"p color_beige\">+375 (44) 489-99-59<br>yourprint@mail.ru</p>\r\n    </div>\r\n    <div class=\"backgroundcolor_blue flex flex_column flex_jc_center flex_ai_center textalign_center height_200px padding_30_all  gap_10px width_340px\">\r\n        <img class=\"height_55px\" src=\"{SITE}/icons/contacts_clock.svg\">\r\n        <h2 class=\"h2 color_beige\">Часы работы</h2>\r\n        <p class=\"p color_beige\">Пн - Пт: 09:00 - 18:00<br>Сб и Вс: выходной</p>\r\n    </div>\r\n</div>\r\n\r\n<div class=\"backgroundcolor_beige padding_120 flex flex_jc_center gap_10px\">\r\n    <div class=\"backgroundcolor_blue contacts_icon cursor_pointer\"><img src=\"{SITE}/icons/header_vk.svg\"></div>\r\n    <div class=\"backgroundcolor_blue contacts_icon cursor_pointer\"><img src=\"{SITE}/icons/header_instagram.svg\"></div>\r\n    <div class=\"backgroundcolor_blue contacts_icon cursor_pointer\"><img src=\"{SITE}/icons/header_telegram.svg\"></div>\r\n    <div class=\"backgroundcolor_blue contacts_icon cursor_pointer\"><img src=\"{SITE}/icons/header_viber.svg\"></div>\r\n</div>\r\n\r\n<div class=\"backgroundcolor_beige map\">\r\n {MAP}\r\n</div>', NULL, NULL, NULL, 4, 5, NULL, NULL, 0, 1),
(6, 'О нас', '/about/', 'О нас | Типография ТвойПринт', '', '', 'О нас', '', ' <nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/about/\">{H1}</a></li>\r\n        </ul>\r\n    </nav>', '<div class=\" backgroundcolor_beige flex flex_column flex_jc_center gap_20px padding_top_40px padding_bottom_40px\">\r\n    <p class=\"p color_blue backgroundcolor_beige textalign_justify padding_120\">\r\n        Типография 50 копеек выполняет любые полиграфические услуги. С 2003 года мы помогаем бизнесам повышать продажи, находить новых партнеров и клиентов через брендирование и полиграфию в ярком, современном исполнении, которое запоминается надолго. За последние четыре года было выполнено более 15 000 заказов.\r\n    </p>\r\n    <h2 class=\"h2  color_blue backgroundcolor_beige textalign_center padding_120\">За что нас любят клиенты:</h2>\r\n    <ol class=\"p color_blue backgroundcolor_beige textalign_justify padding_120\">\r\n        <li>Команда профессионалов – опытные, внимательные к деталям менеджеры и дизайнеры</li>\r\n        <li>Гибкость и индивидуальный подход – подберем оптимальное решение задачи для каждого клиента в рамках заданного бюджета</li>\r\n        <li>Актуальность – исследуем тренды в области дизайна, используем передовые технологии в полиграфической индустрии</li>\r\n        <li>Репутация и опыт – за 22 года работы заслужили доверие и уважение клиентов, благодаря креативному подходу к дизайну, качеству полиграфии и соблюдении сроков выполнения заказов</li>\r\n    </ol>\r\n\r\n    <h2 class=\"h2 color_blue backgroundcolor_beige textalign_center padding_120\">Мы на рынке всерьез и надолго, поэтому:</h2>\r\n\r\n    <ol class=\"p color_blue backgroundcolor_beige textalign_justify padding_120\">\r\n        <li>Обслуживаем физические и юридические лица</li>\r\n        <li>Используем электронный документооборот</li>\r\n        <li>Консультируем по дизайну и рекомендуем материалы</li>\r\n        <li>Оформляем заказы в офисе и онлайн</li>\r\n        <li>Доставляем в любой регион РФ через транспортные компании</li>\r\n        <li>Мы готовы помочь воплотить ваши идеи в реальность через наши полиграфические услуги.</li>\r\n    </ol>\r\n</div>', NULL, NULL, NULL, 5, 6, NULL, NULL, 0, 1),
(7, 'Широкоформатная печать', '/services/large_format/', 'Услуги типографии ТвойПринт. Широкоформатная печать', '', '', 'Широкоформатная печать', '', ' <nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/\">Услуги</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/large_format/\">{H1}</a></li>\r\n        </ul>\r\n    </nav>', '<p class=\"p color_blue backgroundcolor_beige padding_120 textalign_justify padding_top_40px\">Несмотря на диджитализацию, в современном мире полиграфия по-прежнему играет важную роль в развитии бизнеса, продвижении товаров, формировании имиджа бренда. Благодаря печатной продукции компании эффективно взаимодействуют со своей аудиторией, доносят актуальную информацию и повышают лояльность. С помощью полиграфии удобно привлекать новых клиентов, удерживать существующих и формировать позитивное восприятие бренда. Оригинальный дизайн и качественная, насыщенная, яркая печать делают вашу рекламу заметной и действенной.</p>', NULL, NULL, NULL, 1, 7, 1, NULL, 0, 1),
(8, 'Копировальный центр', '/services/copy_center/', 'Услуги типографии ТвойПринт. Копировальный центр', '', '', 'Копировальный центр', '', ' <nav>\r\n        <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/\">Услуги</a></li>\r\n            <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n            <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/large_format/\">{H1}</a></li>\r\n        </ul>\r\n    </nav>', '<p class=\"p color_blue backgroundcolor_beige padding_120 textalign_justify padding_top_40px\">Широкоформатная печать создает изделия крупного размера с высоким качеством и детализацией.\r\n    Яркие и четкие изображения привлекают внимание с любого расстояния, используются в рекламе, дизайне интерьеров, выставочной деятельности и других сферах.\r\n    Современные технологии и импортное оборудование открывают широкие возможности для реализации креативных идей на высоком профессиональном уровне.\r\n</p>', NULL, NULL, NULL, 1, 7, 2, NULL, 0, 1),
(9, 'Оперативная полиграфия', '/services/instant_printing/', 'Услуги типографии ТвойПринт. Оперативная полиграфия', '', '', 'Оперативная полиграфия', '', '', '', NULL, NULL, NULL, 1, 7, 3, NULL, 0, 1),
(10, 'Журналы, книги,\r\nкаталоги', '//', '', '', '', '', '', '', '', NULL, NULL, NULL, 1, 7, 4, NULL, 0, 1),
(11, 'Полиграфия для ресторанов', '//', '', '', '', '', '', '', '', NULL, NULL, NULL, 1, 7, 5, NULL, 0, 1),
(12, 'Свадебная полиграфия', '//', '', '', '', '', '', '', '', NULL, NULL, NULL, 1, 7, 6, NULL, 0, 1),
(13, 'Сувенирная продукция', '//', '', '', '', '', '', '', '', NULL, NULL, NULL, 1, 7, 7, NULL, 0, 1),
(14, 'Плакаты и постеры', '/services/large_format/placards/', 'Услуги типографии ТвойПринт. Печать и постеры', '', '', 'Плакаты и постеры', '', ' <nav>\r\n            <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/\">Услуги</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/large_format/\">Широкоформатная печать</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"./service_large_format_1.html\">{H1}</a></li>\r\n            </ul>\r\n        </nav>', '<p class=\"p color_blue backgroundcolor_beige textalign_justify padding_bottom_40px\">\r\n        Широкоформатная печать — это цифровая печать на различных материалах,\r\n        размеры которых позволяют изготавливать практически любую полиграфическую продукцию — от маленькой наклейки (стикера)\r\n        до огромной баннерной растяжки (брендмауера). Основная сфера применения широкоформатной печати — это реклама и декоративно-отделочные работы,\r\n        ведь с помощью различных видов широкоформатной печати можно изготавливать рекламные вывески и баннеры, и печатать рекламно-информационные стенды,\r\n        афиши или плакаты, а также декорировать интерьеры с помощью специальных обоев с фотопечатью или изготавливать высококачественные репродукции картин.\r\n        Цена зависит от особенностей проекта, размера продукта, тиража. </p>\r\n\r\n    <table class=\"padding_40\" style=\"width:100%;\">\r\n        <thead class=\"backgroundcolor_gold_opacity_0_5 h2 color_blue text textalign_left\"><tr>\r\n            <th class=\"table_padding\">{PRICE1_NAME}</th>\r\n            <th class=\"table_padding\">{PRICE2_NAME}</th>\r\n        </tr></thead>\r\n        <tbody class=\"p color_blue\">\r\n            {PRICES_TABLE}\r\n        </tbody>\r\n    </table>\r\n     <div class=\" backgroundcolor_beige flex  flex_jc_center flex_ai_center gap_20px padding_top_40px\">\r\n        <h2 class=\"h2 color_blue\">Ознакомиться со всем прайсом:</h2><a><img src=\"{SITE}/icons/PDF.svg\"></a>\r\n     </div>\r\n     <p class=\"p color_blue backgroundcolor_beige textalign_justify padding_40\">\r\n        Широкоформатная печать — это цифровая печать на различных материалах,\r\n        размеры которых позволяют изготавливать практически любую полиграфическую продукцию — от маленькой наклейки (стикера)\r\n        до огромной баннерной растяжки (брендмауера). Основная сфера применения широкоформатной печати — это реклама и декоративно-отделочные работы,\r\n        ведь с помощью различных видов широкоформатной печати можно изготавливать рекламные вывески и баннеры, и печатать рекламно-информационные стенды,\r\n        афиши или плакаты, а также декорировать интерьеры с помощью специальных обоев с фотопечатью или изготавливать высококачественные репродукции картин.\r\n        Цена зависит от особенностей проекта, размера продукта, тиража. </p>', 1, 'Материал', 'Стоимость за 1м2 с учетом НДС', 1, 8, 1, 1, 1, 1),
(15, 'Накатка на подоснову', '/services/large_format/rolling_on_the_base/', 'Услуги типографии ТвойПринт. Накатка на подоснову', '', '', 'Накатка на подоснову', '', '<nav>\r\n            <ul class=\"breadcrumb color_beige opacity_70 p\">\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}\">Главная</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/\">Услуги</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/large_format/\">Широкоформатная печать</a></li>\r\n                <li class=\"color_beige opacity_70 p\">&gt;</li>\r\n                <li><a class=\"color_beige opacity_70 p\" href=\"{SITE}/services/large_format/rolling_on_the_base/\">{H1}</a></li>\r\n            </ul>\r\n        </nav>', '<p class=\"p color_blue backgroundcolor_beige textalign_justify padding_bottom_40px\">\r\n        Широкоформатная печать — это цифровая печать на различных материалах,\r\n        размеры которых позволяют изготавливать практически любую полиграфическую продукцию — от маленькой наклейки (стикера)\r\n        до огромной баннерной растяжки (брендмауера). Основная сфера применения широкоформатной печати — это реклама и декоративно-отделочные работы,\r\n        ведь с помощью различных видов широкоформатной печати можно изготавливать рекламные вывески и баннеры, и печатать рекламно-информационные стенды,\r\n        афиши или плакаты, а также декорировать интерьеры с помощью специальных обоев с фотопечатью или изготавливать высококачественные репродукции картин.\r\n        Цена зависит от особенностей проекта, размера продукта, тиража. </p>\r\n\r\n    <table class=\"padding_40\" style=\"width:100%;\">\r\n        <thead class=\"backgroundcolor_gold_opacity_0_5 h2 color_blue text textalign_left\"><tr>\r\n            <th class=\"table_padding\">{PRICE1_NAME}</th>\r\n            <th class=\"table_padding\">{PRICE2_NAME}</th>\r\n        </tr></thead>\r\n        <tbody class=\"p color_blue\">\r\n            {PRICES_TABLE}\r\n        </tbody>\r\n    </table>\r\n     <div class=\" backgroundcolor_beige flex  flex_jc_center flex_ai_center gap_20px padding_top_40px\">\r\n        <h2 class=\"h2 color_blue\">Ознакомиться со всем прайсом:</h2><a><img src=\"{SITE}/icons/PDF.svg\"></a>\r\n     </div>\r\n     <p class=\"p color_blue backgroundcolor_beige textalign_justify padding_40\">\r\n        Широкоформатная печать — это цифровая печать на различных материалах,\r\n        размеры которых позволяют изготавливать практически любую полиграфическую продукцию — от маленькой наклейки (стикера)\r\n        до огромной баннерной растяжки (брендмауера). Основная сфера применения широкоформатной печати — это реклама и декоративно-отделочные работы,\r\n        ведь с помощью различных видов широкоформатной печати можно изготавливать рекламные вывески и баннеры, и печатать рекламно-информационные стенды,\r\n        афиши или плакаты, а также декорировать интерьеры с помощью специальных обоев с фотопечатью или изготавливать высококачественные репродукции картин.\r\n        Цена зависит от особенностей проекта, размера продукта, тиража. </p>', 2, 'Материал', 'Стоимость за 1м2', 1, 8, 1, 2, 2, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `portfolio_photos`
--

CREATE TABLE `portfolio_photos` (
  `photo_id` int(11) NOT NULL,
  `photo_link` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `position` int(11) NOT NULL,
  `visible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `portfolio_photos`
--

INSERT INTO `portfolio_photos` (`photo_id`, `photo_link`, `category_id`, `position`, `visible`) VALUES
(1, 'portfolio_1_1.png', 2, 1, 1),
(2, 'portfolio_1_2.png', 2, 2, 1),
(3, 'portfolio_1_3.png', 2, 3, 1),
(4, 'portfolio_1_4.png', 2, 4, 1),
(5, 'portfolio_2_1.png', 1, 1, 1),
(6, 'portfolio_1_5.png', 2, 5, 1),
(7, 'portfolio_1_6.png', 2, 6, 1),
(8, 'portfolio_1_7.png', 2, 7, 1),
(9, 'portfolio_1_8.png', 2, 8, 1),
(10, 'portfolio_1_9.png', 2, 9, 1),
(11, 'portfolio_1_10.png', 2, 10, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `prices`
--

CREATE TABLE `prices` (
  `price_id` int(11) NOT NULL,
  `price_name` varchar(100) NOT NULL,
  `price_text` varchar(30) NOT NULL,
  `price_page` int(11) NOT NULL,
  `visible` int(11) NOT NULL,
  `position` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `prices`
--

INSERT INTO `prices` (`price_id`, `price_name`, `price_text`, `price_page`, `visible`, `position`) VALUES
(1, 'Постерная бумага 150 г/м2', '18', 1, 1, 1),
(2, 'Постерная бумага 150 г/м2 с односторонней ламинацией', '25,2', 1, 1, 2),
(3, 'Пленка самоклеющаяся', '27,6', 1, 1, 3),
(4, 'Пленка самоклеющаяся с ламинацией', '35,4', 1, 1, 4),
(5, 'Пленка самоклеющаяся с плоттерной резкой', '35,4', 1, 1, 5),
(6, 'Пленка самоклеющаяся с ламинацией и плоттерной резкой', '43,2', 1, 1, 6),
(7, 'Пленка бэклит (для световых коробов)', '54,6', 1, 1, 7),
(8, 'Баннер бэклит (для световых коробов)', '31,2', 1, 1, 8),
(9, 'Баннер литой 440 г/м2', '27,6', 1, 1, 9),
(10, 'Роллап 1*2 м', '186', 1, 1, 10);

-- --------------------------------------------------------

--
-- Структура таблицы `services`
--

CREATE TABLE `services` (
  `service_id` int(20) NOT NULL,
  `service_name` varchar(35) NOT NULL,
  `service_background` varchar(255) NOT NULL,
  `service_notice` varchar(40) NOT NULL,
  `service_link` char(255) NOT NULL,
  `position` int(11) NOT NULL,
  `visible` int(11) NOT NULL,
  `footer_visible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `services`
--

INSERT INTO `services` (`service_id`, `service_name`, `service_background`, `service_notice`, `service_link`, `position`, `visible`, `footer_visible`) VALUES
(1, 'Широкоформатная<br>печать', 'services_1.png', 'Рекламные баннеры, интерьерная печать', '/large_format/', 1, 1, 1),
(2, 'Копировальный<br>центр', 'services_2.png', 'Печать, ламинация, переплет, фото', '/copy_center/', 2, 1, 1),
(3, 'Оперативная<br>полиграфия', 'services_3.png', 'Визитки, буклеты, сертификаты, стикеры', '/instant_printing/', 3, 1, 1),
(4, 'Журналы, книги,<br>каталоги', 'services_4.png', 'Печать и переплет', '/magazines_and_books/', 4, 1, 1),
(5, 'Полиграфия для<br>ресторанов', 'services_5.png', 'Меню, плейсметы, тейбл-тенты', '/restaurants_polygraphy/', 5, 1, 1),
(6, 'Свадебная<br>полиграфия', 'services_6.png', 'Меню, пригласительные, план рассадки', '/wedding_printing/', 6, 1, 1),
(7, 'Сувенирная<br>продукция', 'services_7.png', 'Наклейки, календари, скетчбуки', '/souvenir_products/', 7, 1, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `subservices`
--

CREATE TABLE `subservices` (
  `subservice_id` int(11) NOT NULL,
  `subservice_name` varchar(50) NOT NULL,
  `subservice_background` varchar(255) NOT NULL,
  `subservice_link` char(255) NOT NULL,
  `position` int(11) NOT NULL,
  `visible` int(11) NOT NULL,
  `service_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `subservices`
--

INSERT INTO `subservices` (`subservice_id`, `subservice_name`, `subservice_background`, `subservice_link`, `position`, `visible`, `service_id`) VALUES
(1, 'Плакаты и<br>постеры', 'large_format_1.png', '/services/large_format/placards/', 1, 1, 1),
(2, 'Накатка на<br>подоснову', 'large_format_2.png', '/services/large_format/rolling_on_the_base/', 2, 1, 1),
(3, 'Печать<br>чертежей', 'large_format_3.png', '/services/large_format/printing_drawings/', 3, 1, 1),
(4, 'Печать на<br>холсте', 'large_format_4.png', '/services/large_format/\r\nprint_on_canvas/', 4, 1, 1),
(5, 'Фотокартины', 'large_format_5.png', '/services/large_format/photo_paintings', 5, 1, 1),
(6, 'Стенды<br>roll-up', 'large_format_6.png', '/services/large_format/roll_up_stands', 6, 1, 1),
(7, 'Печать<br>баннеров', 'large_format_7.png', '/services/large_format/banner_printing', 7, 1, 1),
(8, 'Рамки<br>Инстаграм', 'large_format_8.png', '/services/large_format/printing_instagram_frames', 8, 1, 1),
(9, 'Печать<br>А4, А3', 'large_format_1.png', '/services/copy_center/printing_copying_a4_a3/', 1, 1, 2),
(10, 'Брошюровка<br>документов', 'large_format_2.png', '/services/copy_center/documents_binding', 2, 1, 2);

-- --------------------------------------------------------

--
-- Структура таблицы `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `user_login` varchar(50) NOT NULL,
  `user_password` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Дамп данных таблицы `user`
--

INSERT INTO `user` (`user_id`, `user_login`, `user_password`) VALUES
(1, 'admin', '$2y$10$0AQZn1eiIXT19oeKuQk1IuQBJkQx1aTBOmZriBVoQMXHWtPidetTa'),
(2, 'Marianna', '$2y$10$Z8nV59tTXiBv38eKrHIlbu1edRXibTa5ebQJPKjRfirbnAbv6Ltty');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Индексы таблицы `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`menu_id`);

--
-- Индексы таблицы `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`page_id`),
  ADD KEY `menu_id` (`menu_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Индексы таблицы `portfolio_photos`
--
ALTER TABLE `portfolio_photos`
  ADD PRIMARY KEY (`photo_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Индексы таблицы `prices`
--
ALTER TABLE `prices`
  ADD PRIMARY KEY (`price_id`);

--
-- Индексы таблицы `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Индексы таблицы `subservices`
--
ALTER TABLE `subservices`
  ADD PRIMARY KEY (`subservice_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Индексы таблицы `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT для таблицы `menu`
--
ALTER TABLE `menu`
  MODIFY `menu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Идентификатор меню', AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT для таблицы `pages`
--
ALTER TABLE `pages`
  MODIFY `page_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Идентификатор страницы', AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT для таблицы `portfolio_photos`
--
ALTER TABLE `portfolio_photos`
  MODIFY `photo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- AUTO_INCREMENT для таблицы `prices`
--
ALTER TABLE `prices`
  MODIFY `price_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
--
-- AUTO_INCREMENT для таблицы `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT для таблицы `subservices`
--
ALTER TABLE `subservices`
  MODIFY `subservice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
--
-- AUTO_INCREMENT для таблицы `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `pages`
--
ALTER TABLE `pages`
  ADD CONSTRAINT `pages_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`menu_id`);

--
-- Ограничения внешнего ключа таблицы `portfolio_photos`
--
ALTER TABLE `portfolio_photos`
  ADD CONSTRAINT `portfolio_photos_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Ограничения внешнего ключа таблицы `subservices`
--
ALTER TABLE `subservices`
  ADD CONSTRAINT `subservices_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`service_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
