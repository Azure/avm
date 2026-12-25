mock_provider "azapi" {
  mock_data "azapi_client_config" {
    defaults = {
      subscription_id          = "00000000-0000-0000-0000-000000000000"
      tenant_id                = "00000000-0000-0000-0000-000000000000"
      subscription_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000"
    }
  }
}

mock_provider "random" {}

run "private_endpoints_use_current_stable_api_versions" {
  command = apply

  variables {
    location                = "eastus"
    private_endpoints_scope = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.KeyVault/vaults/kv"
    private_endpoints = {
      example = {
        subnet_resource_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/vnet/subnets/default"
        subresource_name              = "vault"
        private_dns_zone_resource_ids = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net"]
      }
    }
  }

  assert {
    condition     = output.private_endpoints_azapi["example"].type == "Microsoft.Network/privateEndpoints@2026-03-01"
    error_message = "Private endpoints should use API version 2026-03-01."
  }

  assert {
    condition     = output.private_dns_zone_groups_azapi["example"].type == "Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2026-03-01"
    error_message = "Private DNS zone groups should use API version 2026-03-01."
  }
}
