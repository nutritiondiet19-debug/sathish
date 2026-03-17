<?php
/**
 * Logout – destroy session and redirect
 */
require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/auth.php';

$role = $_SESSION['user_role'] ?? '';
logoutUser();

if ($role === 'staff') {
    header('Location: ' . BASE_URL . '/staff/login.php?msg=logged_out');
} else {
    header('Location: ' . BASE_URL . '/admin/login.php?msg=logged_out');
}
exit;
