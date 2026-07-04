<?php

function sanitize($data)
{
    return htmlspecialchars(trim($data));
}

function redirect($page)
{
    header("Location: $page");
    exit();
}