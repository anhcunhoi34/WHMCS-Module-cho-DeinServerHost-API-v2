<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

/**
 * Add custom CSS for DSH panel in client area
 */
add_hook('ClientAreaHeadOutput', 1, function($vars) {
    if (isset($vars['filename']) && $vars['filename'] === 'clientarea') {
        return <<<HTML
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
HTML;
    }
    return '';
});

/**
 * Admin area notification on service provisioning
 */
add_hook('AfterModuleCreate', 1, function($vars) {
    if ($vars['params']['server']['type'] === 'dsh') {
        logActivity('DSH VPS provisioning initiated for Service ID: ' . $vars['params']['serviceid']);
    }
});