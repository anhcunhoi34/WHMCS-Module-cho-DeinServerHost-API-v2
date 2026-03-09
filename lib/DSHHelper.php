<?php

namespace WHMCS\Module\Server\DSH;

class DSHHelper
{
    /**
     * Build API client from WHMCS server params
     */
    public static function getClient(array $params): DSHApiClient
    {
        $apiKey = $params['serveraccesshash'] ?? $params['configoption3'] ?? '';
        return new DSHApiClient($apiKey);
    }

    /**
     * Extract DSH Service ID from WHMCS params
     */
    public static function getServiceId(array $params): int
    {
        // Custom field "Service ID" or dedicated IP field
        if (!empty($params['customfields']['Service ID'])) {
            return (int) $params['customfields']['Service ID'];
        }

        if (!empty($params['model'])) {
            foreach ($params['model']->serviceProperties as $key => $value) {
                if (strtolower($key) === 'serviceid') {
                    return (int) $value;
                }
            }
        }

        // Fallback: configoption1
        return (int) ($params['configoption1'] ?? 0);
    }

    /**
     * Map DSH power status to readable label + CSS class
     */
    public static function mapPowerStatus(string $status): array
    {
        $map = [
            'power on'  => ['label' => 'Running',  'class' => 'success', 'icon' => 'fa-play-circle'],
            'power off' => ['label' => 'Stopped',  'class' => 'danger',  'icon' => 'fa-stop-circle'],
            'running'   => ['label' => 'Running',  'class' => 'success', 'icon' => 'fa-play-circle'],
            'stopped'   => ['label' => 'Stopped',  'class' => 'danger',  'icon' => 'fa-stop-circle'],
            'paused'    => ['label' => 'Paused',   'class' => 'warning', 'icon' => 'fa-pause-circle'],
        ];

        $key = strtolower(trim($status));
        return $map[$key] ?? ['label' => ucfirst($status), 'class' => 'secondary', 'icon' => 'fa-question-circle'];
    }

    /**
     * Log API activity
     */
    public static function log(string $action, $request, $response, array $params): void
    {
        logModuleCall(
            'dsh',
            $action,
            is_array($request) ? json_encode($request) : $request,
            is_array($response) ? json_encode($response) : $response,
            '',
            [$params['serveraccesshash'] ?? '']
        );
    }
}