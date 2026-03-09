<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

require_once __DIR__ . '/lib/DSHApiClient.php';
require_once __DIR__ . '/lib/DSHHelper.php';

use WHMCS\Module\Server\DSH\DSHApiClient;
use WHMCS\Module\Server\DSH\DSHHelper;

// ─── Module Meta ────────────────────────────────────────────

function dsh_MetaData(): array
{
    return [
        'DisplayName'    => 'DeinServerHost VPS Control',
        'APIVersion'     => '1.1',
        'RequiresServer' => true,
        'ServiceSingleSignOnLabel' => 'Open Console',
    ];
}

// ─── Configuration Options ──────────────────────────────────

function dsh_ConfigOptions(): array
{
    return [
        'Service ID' => [
            'Type'        => 'text',
            'Size'        => 10,
            'Description' => 'DSH Service ID (auto-filled on provision)',
        ],
        'Template ID' => [
            'Type'        => 'text',
            'Size'        => 10,
            'Description' => 'Default OS Template ID for provisioning',
        ],
        'API Key' => [
            'Type'        => 'password',
            'Size'        => 60,
            'Description' => 'DSH API Key (or use Server Access Hash)',
        ],
    ];
}

// ─── Provisioning Functions ─────────────────────────────────

function dsh_CreateAccount(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $templateId = (int) ($params['configoption2'] ?? 1);

        $result = $client->provisionService(
            DSHHelper::getServiceId($params),
            ['templateid' => $templateId]
        );

        DSHHelper::log('CreateAccount', ['templateid' => $templateId], $result, $params);

        if ($result && ($result['status'] ?? '') === 'OK') {
            return 'success';
        }

        return $client->getLastError() ?? 'Provisioning failed';
    } catch (\Exception $e) {
        DSHHelper::log('CreateAccount', $params, $e->getMessage(), $params);
        return $e->getMessage();
    }
}

function dsh_SuspendAccount(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->stopService(DSHHelper::getServiceId($params));

        DSHHelper::log('SuspendAccount', [], $result, $params);

        if ($result && ($result['status'] ?? '') === 'OK') {
            return 'success';
        }

        return $client->getLastError() ?? 'Suspend failed';
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

function dsh_UnsuspendAccount(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->startService(DSHHelper::getServiceId($params));

        DSHHelper::log('UnsuspendAccount', [], $result, $params);

        if ($result && ($result['status'] ?? '') === 'OK') {
            return 'success';
        }

        return $client->getLastError() ?? 'Unsuspend failed';
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

function dsh_TerminateAccount(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->cancelService(DSHHelper::getServiceId($params));

        DSHHelper::log('TerminateAccount', [], $result, $params);

        if ($result && ($result['status'] ?? '') === 'OK') {
            return 'success';
        }

        return $client->getLastError() ?? 'Termination failed';
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

// ─── Server Test Connection ─────────────────────────────────

function dsh_TestConnection(array $params): array
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->getServices();

        if ($result && ($result['status'] ?? '') === 'OK') {
            return ['success' => true, 'error' => ''];
        }

        return ['success' => false, 'error' => $client->getLastError() ?? 'Connection failed'];
    } catch (\Exception $e) {
        return ['success' => false, 'error' => $e->getMessage()];
    }
}

// ─── Admin Custom Actions ───────────────────────────────────

function dsh_AdminCustomButtonArray(): array
{
    return [
        'Start Server'   => 'startServer',
        'Stop Server'    => 'stopServer',
        'Restart Server' => 'restartServer',
        'Rescue Mode'    => 'rescueMode',
    ];
}

function dsh_startServer(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->startService(DSHHelper::getServiceId($params));
        DSHHelper::log('startServer', [], $result, $params);
        return ($result['status'] ?? '') === 'OK' ? 'success' : ($client->getLastError() ?? 'Failed');
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

function dsh_stopServer(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->stopService(DSHHelper::getServiceId($params));
        DSHHelper::log('stopServer', [], $result, $params);
        return ($result['status'] ?? '') === 'OK' ? 'success' : ($client->getLastError() ?? 'Failed');
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

function dsh_restartServer(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->resetService(DSHHelper::getServiceId($params));
        DSHHelper::log('restartServer', [], $result, $params);
        return ($result['status'] ?? '') === 'OK' ? 'success' : ($client->getLastError() ?? 'Failed');
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

function dsh_rescueMode(array $params): string
{
    try {
        $client = DSHHelper::getClient($params);
        $result = $client->rescueService(DSHHelper::getServiceId($params));
        DSHHelper::log('rescueMode', [], $result, $params);
        return ($result['status'] ?? '') === 'OK' ? 'success' : ($client->getLastError() ?? 'Failed');
    } catch (\Exception $e) {
        return $e->getMessage();
    }
}

// ─── Client Area Output ─────────────────────────────────────

function dsh_ClientArea(array $params): array
{
    $client = DSHHelper::getClient($params);
    $serviceId = DSHHelper::getServiceId($params);

    // Handle AJAX actions
    if (isset($_POST['dsh_action'])) {
        header('Content-Type: application/json');
        $action = $_POST['dsh_action'];
        $response = ['success' => false, 'message' => 'Unknown action'];

        try {
            switch ($action) {
                case 'start':
                    $result = $client->startService($serviceId);
                    break;
                case 'stop':
                    $result = $client->stopService($serviceId);
                    break;
                case 'restart':
                    $result = $client->resetService($serviceId);
                    break;
                case 'rescue':
                    $result = $client->rescueService($serviceId);
                    break;
                case 'console':
                    $result = $client->getConsole($serviceId);
                    if ($result && isset($result['URL'])) {
                        echo json_encode(['success' => true, 'url' => $result['URL']]);
                        exit;
                    }
                    break;
                case 'status':
                    $result = $client->getStatus($serviceId);
                    if ($result) {
                        $powerInfo = DSHHelper::mapPowerStatus($result['message'] ?? 'unknown');
                        echo json_encode([
                            'success' => true,
                            'status'  => $powerInfo['label'],
                            'class'   => $powerInfo['class'],
                            'icon'    => $powerInfo['icon'],
                            'raw'     => $result,
                        ]);
                        exit;
                    }
                    break;
                case 'reinstall':
                    $templateId = (int) ($_POST['template_id'] ?? 0);
                    if ($templateId > 0) {
                        $result = $client->provisionService($serviceId, ['templateid' => $templateId]);
                    } else {
                        echo json_encode(['success' => false, 'message' => 'Invalid template ID']);
                        exit;
                    }
                    break;
                case 'provisioning_status':
                    $result = $client->getProvisioningStatus($serviceId);
                    if ($result) {
                        echo json_encode(['success' => true, 'data' => $result]);
                        exit;
                    }
                    break;
                default:
                    echo json_encode($response);
                    exit;
            }

            if (isset($result) && ($result['status'] ?? '') === 'OK') {
                $response = ['success' => true, 'message' => 'Action completed successfully'];
            } else {
                $response = ['success' => false, 'message' => $client->getLastError() ?? 'Action failed'];
            }
        } catch (\Exception $e) {
            $response = ['success' => false, 'message' => $e->getMessage()];
        }

        echo json_encode($response);
        exit;
    }

    // Gather data for template
    $serviceInfo = $client->getService($serviceId);
    $statusInfo = $client->getStatus($serviceId);
    $templates = $client->getTemplates($serviceId);

    $powerStatus = DSHHelper::mapPowerStatus($statusInfo['message'] ?? 'unknown');

    return [
        'tabOverviewReplacementTemplate' => 'templates/clientarea',
        'templateVariables' => [
            'serviceId'     => $serviceId,
            'serviceInfo'   => $serviceInfo,
            'powerStatus'   => $powerStatus,
            'statusRaw'     => $statusInfo,
            'templates'     => $templates['items'] ?? [],
            'moduleUrl'     => $params['systemurl'] ?? '',
            'whmcsServiceId'=> $params['serviceid'],
        ],
    ];
}

// ─── Single Sign On (Console) ───────────────────────────────

function dsh_ServiceSingleSignOn(array $params): array
{
    try {
        $client = DSHHelper::getClient($params);
        $serviceId = DSHHelper::getServiceId($params);
        $result = $client->getConsole($serviceId);

        if ($result && isset($result['URL'])) {
            return [
                'success'    => true,
                'redirectTo' => $result['URL'],
            ];
        }

        return ['success' => false, 'errorMsg' => 'Could not retrieve console URL'];
    } catch (\Exception $e) {
        return ['success' => false, 'errorMsg' => $e->getMessage()];
    }
}