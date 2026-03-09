<?php

namespace WHMCS\Module\Server\DSH;

class DSHApiClient
{
    private $baseUrl = 'https://api.dsh.gg/api/v2';
    private $apiKey;
    private $lastError;
    private $lastHttpCode;

    public function __construct(string $apiKey)
    {
        $this->apiKey = $apiKey;
    }

    /**
     * Generic request method
     */
    private function request(string $method, string $endpoint, array $data = []): ?array
    {
        $url = $this->baseUrl . $endpoint;

        $ch = curl_init();

        $headers = [
            'Authorization: Bearer ' . $this->apiKey,
            'Accept: application/json',
            'Content-Type: application/json',
        ];

        curl_setopt_array($ch, [
            CURLOPT_URL            => $url,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT        => 30,
            CURLOPT_HTTPHEADER     => $headers,
            CURLOPT_SSL_VERIFYPEER => true,
        ]);

        switch (strtoupper($method)) {
            case 'POST':
                curl_setopt($ch, CURLOPT_POST, true);
                if (!empty($data)) {
                    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
                }
                break;
            case 'PUT':
                curl_setopt($ch, CURLOPT_CUSTOMREQUEST, 'PUT');
                if (!empty($data)) {
                    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
                }
                break;
            case 'DELETE':
                curl_setopt($ch, CURLOPT_CUSTOMREQUEST, 'DELETE');
                break;
            case 'GET':
            default:
                if (!empty($data)) {
                    $url .= '?' . http_build_query($data);
                    curl_setopt($ch, CURLOPT_URL, $url);
                }
                break;
        }

        $response = curl_exec($ch);
        $this->lastHttpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        if (curl_errno($ch)) {
            $this->lastError = curl_error($ch);
            curl_close($ch);
            return null;
        }

        curl_close($ch);

        $decoded = json_decode($response, true);

        if (json_last_error() !== JSON_ERROR_NONE) {
            $this->lastError = 'Invalid JSON response';
            return null;
        }

        return $decoded;
    }

    // ─── Service Methods ────────────────────────────────────

    /**
     * Get all services
     */
    public function getServices(): ?array
    {
        return $this->request('GET', '/service');
    }

    /**
     * Get service details
     */
    public function getService(int $serviceId): ?array
    {
        return $this->request('GET', "/service/{$serviceId}");
    }

    /**
     * Cancel service (DELETE)
     */
    public function cancelService(int $serviceId): ?array
    {
        return $this->request('DELETE', "/service/{$serviceId}");
    }

    /**
     * Start service
     */
    public function startService(int $serviceId): ?array
    {
        return $this->request('POST', "/service/{$serviceId}/start");
    }

    /**
     * Stop service
     */
    public function stopService(int $serviceId): ?array
    {
        return $this->request('POST', "/service/{$serviceId}/stop");
    }

    /**
     * Reset (cold reboot) service
     */
    public function resetService(int $serviceId): ?array
    {
        return $this->request('POST', "/service/{$serviceId}/reset");
    }

    /**
     * Trigger provisioning
     */
    public function provisionService(int $serviceId, array $data = []): ?array
    {
        return $this->request('POST', "/service/{$serviceId}/provisioning", $data);
    }

    /**
     * Boot into rescue mode
     */
    public function rescueService(int $serviceId): ?array
    {
        return $this->request('POST', "/service/{$serviceId}/rescue");
    }

    /**
     * Get available templates for a service
     */
    public function getTemplates(int $serviceId): ?array
    {
        return $this->request('GET', "/service/{$serviceId}/templates");
    }

    /**
     * Get provisioning status
     */
    public function getProvisioningStatus(int $serviceId): ?array
    {
        return $this->request('GET', "/service/{$serviceId}/provisioning/status");
    }

    /**
     * Cancel provisioning
     */
    public function cancelProvisioning(int $serviceId): ?array
    {
        return $this->request('DELETE', "/service/{$serviceId}/provisioning/cancel");
    }

    /**
     * Get console URL (noVNC)
     */
    public function getConsole(int $serviceId): ?array
    {
        return $this->request('GET', "/service/{$serviceId}/console");
    }

    /**
     * Get service power status
     */
    public function getStatus(int $serviceId): ?array
    {
        return $this->request('GET', "/service/{$serviceId}/status");
    }

    // ─── Order Methods ──────────────────────────────────────

    public function getOrders(): ?array
    {
        return $this->request('GET', '/order');
    }

    public function createOrder(array $data): ?array
    {
        return $this->request('POST', '/order', $data);
    }

    public function getOrder(int $orderId): ?array
    {
        return $this->request('GET', "/order/{$orderId}");
    }

    public function deleteOrder(int $orderId): ?array
    {
        return $this->request('DELETE', "/order/{$orderId}");
    }

    // ─── Billing Methods ────────────────────────────────────

    public function getPaymentMethods(): ?array
    {
        return $this->request('GET', '/billing/paymentmethods');
    }

    // ─── Protection Methods ─────────────────────────────────

    public function getProtectionRouting(string $ip, int $cidr): ?array
    {
        return $this->request('GET', "/protection/routing/{$ip}/{$cidr}");
    }

    public function updateProtectionRouting(string $ip, int $cidr, array $data): ?array
    {
        return $this->request('PUT', "/protection/routing/{$ip}/{$cidr}", $data);
    }

    public function getProtectionIncidents(string $ip): ?array
    {
        return $this->request('GET', "/protection/incidents/{$ip}");
    }

    // ─── Utility ────────────────────────────────────────────

    public function getLastError(): ?string
    {
        return $this->lastError;
    }

    public function getLastHttpCode(): ?int
    {
        return $this->lastHttpCode;
    }
}