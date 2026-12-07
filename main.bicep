param staticSites_Frontend_name string = 'Frontend'
param sites_Cloud_Master_Backend_name string = 'Cloud-Master-Backend'
param virtualNetworks_ffk_vnet_name string = 'ffk-vnet'
param serverfarms_ASP_KaratLLM_a9f4_name string = 'ASP-KaratLLM-a9f4'
param privateEndpoints_db_private_endpoint_name string = 'db-private-endpoint'
param flexibleServers_ffk_db_server_name string = 'ffk-db-server'
param privateEndpoints_pdf_private_endpoint_name string = 'pdf-private-endpoint'
param storageAccounts_ffkconvocationstorage_name string = 'ffkconvocationstorage'
param privateDnsZones_privatelink_blob_core_windows_net_name string = 'privatelink.blob.core.windows.net'
param userAssignedIdentities_Cloud_Master_Bac_id_877a_name string = 'Cloud-Master-Bac-id-877a'
param privateDnsZones_privatelink_postgres_database_azure_com_name string = 'privatelink.postgres.database.azure.com'

resource flexibleServers_ffk_db_server_name_resource 'Microsoft.DBforPostgreSQL/flexibleServers@2026-04-01-preview' = {
  name: flexibleServers_ffk_db_server_name
  location: 'Israel Central'
  sku: {
    name: 'Standard_B2s'
    tier: 'Burstable'
  }
  properties: {
    dataEncryption: {
      type: 'SystemManaged'
    }
    replica: {
      role: 'Primary'
    }
    storage: {
      type: 'Premium_LRS'
      iops: 120
      tier: 'P4'
      storageSizeGB: 32
      autoGrow: 'Disabled'
    }
    network: {
      publicNetworkAccess: 'Enabled'
    }
    authConfig: {
      activeDirectoryAuth: 'Enabled'
      passwordAuth: 'Enabled'
      tenantId: '14e59b11-7e00-46d8-b5e4-4e974f05d85a'
    }
    version: '18'
    administratorLogin: 'ffk_admin'
    availabilityZone: '2'
    backup: {
      backupRetentionDays: 7
      geoRedundantBackup: 'Disabled'
    }
    highAvailability: {
      mode: 'Disabled'
    }
    maintenanceWindow: {
      customWindow: 'Disabled'
      dayOfWeek: 0
      startHour: 0
      startMinute: 0
    }
    replicationRole: 'Primary'
  }
}

resource userAssignedIdentities_Cloud_Master_Bac_id_877a_name_resource 'Microsoft.ManagedIdentity/userAssignedIdentities@2025-05-31-preview' = {
  name: userAssignedIdentities_Cloud_Master_Bac_id_877a_name
  location: 'israelcentral'
  properties: {
    isolationScope: 'None'
    assignmentRestrictions: {
      providers: []
    }
  }
}

resource privateDnsZones_privatelink_blob_core_windows_net_name_resource 'Microsoft.Network/privateDnsZones@2024-06-01' = {
  name: privateDnsZones_privatelink_blob_core_windows_net_name
  location: 'global'
  properties: {}
}

resource privateDnsZones_privatelink_postgres_database_azure_com_name_resource 'Microsoft.Network/privateDnsZones@2024-06-01' = {
  name: privateDnsZones_privatelink_postgres_database_azure_com_name
  location: 'global'
  properties: {}
}

resource virtualNetworks_ffk_vnet_name_resource 'Microsoft.Network/virtualNetworks@2025-09-01' = {
  name: virtualNetworks_ffk_vnet_name
  location: 'israelcentral'
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    encryption: {
      enabled: false
      enforcement: 'AllowUnencrypted'
    }
    privateEndpointVNetPolicies: 'Disabled'
    subnets: [
      {
        name: 'default'
        id: virtualNetworks_ffk_vnet_name_default.id
        properties: {
          addressPrefixes: [
            '10.0.0.0/24'
          ]
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
          defaultOutboundAccess: false
        }
      }
      {
        name: 'ffk-subnet'
        id: virtualNetworks_ffk_vnet_name_ffk_subnet.id
        properties: {
          addressPrefix: '10.0.1.0/24'
          serviceEndpoints: []
          delegations: [
            {
              name: 'delegation'
              id: '${virtualNetworks_ffk_vnet_name_ffk_subnet.id}/delegations/delegation'
              properties: {
                serviceName: 'Microsoft.Web/serverfarms'
              }
              type: 'Microsoft.Network/virtualNetworks/subnets/delegations'
            }
          ]
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
        }
      }
    ]
    virtualNetworkPeerings: []
    enableDdosProtection: false
  }
}

resource storageAccounts_ffkconvocationstorage_name_resource 'Microsoft.Storage/storageAccounts@2026-06-01' = {
  name: storageAccounts_ffkconvocationstorage_name
  location: 'israelcentral'
  sku: {
    name: 'Standard_LRS'
    tier: 'Standard'
  }
  kind: 'StorageV2'
  properties: {
    allowCrossTenantDelegationSas: false
    dualStackEndpointPreference: {
      publishIpv6Endpoint: false
    }
    dnsEndpointType: 'Standard'
    defaultToOAuthAuthentication: false
    publicNetworkAccess: 'Enabled'
    allowCrossTenantReplication: false
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
    allowSharedKeyAccess: true
    networkAcls: {
      ipv6Rules: []
      bypass: 'AzureServices'
      virtualNetworkRules: []
      ipRules: []
      defaultAction: 'Allow'
    }
    supportsHttpsTrafficOnly: true
    encryption: {
      requireInfrastructureEncryption: false
      services: {
        file: {
          keyType: 'Account'
          enabled: true
        }
        blob: {
          keyType: 'Account'
          enabled: true
        }
      }
      keySource: 'Microsoft.Storage'
    }
    accessTier: 'Hot'
  }
}

resource serverfarms_ASP_KaratLLM_a9f4_name_resource 'Microsoft.Web/serverfarms@2024-11-01' = {
  name: serverfarms_ASP_KaratLLM_a9f4_name
  location: 'Israel Central'
  sku: {
    name: 'B1'
    tier: 'Basic'
    size: 'B1'
    family: 'B'
    capacity: 1
  }
  kind: 'linux'
  properties: {
    perSiteScaling: false
    elasticScaleEnabled: false
    maximumElasticWorkerCount: 1
    isSpot: false
    freeOfferExpirationTime: '2026-12-09T11:16:55.6066667'
    reserved: true
    isXenon: false
    hyperV: false
    targetWorkerCount: 0
    targetWorkerSizeId: 0
    zoneRedundant: false
    asyncScalingEnabled: false
  }
}

resource staticSites_Frontend_name_resource 'Microsoft.Web/staticSites@2024-11-01' = {
  name: staticSites_Frontend_name
  location: 'East US 2'
  sku: {
    name: 'Free'
    tier: 'Free'
  }
  properties: {
    repositoryUrl: 'https://github.com/cmoileboss/cloud-master'
    branch: 'main'
    stagingEnvironmentPolicy: 'Enabled'
    allowConfigFileUpdates: true
    provider: 'GitHub'
    enterpriseGradeCdnStatus: 'Disabled'
  }
}

resource flexibleServers_ffk_db_server_name_03683e6c_ec02_4de8_afde_4fb56bee1c92 'Microsoft.DBforPostgreSQL/flexibleServers/administrators@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: '03683e6c-ec02-4de8-afde-4fb56bee1c92'
  properties: {
    principalType: 'User'
    principalName: 'pedrona.guillaume_gmail.com#EXT#@pedronaguillaumegmail.onmicros'
    tenantId: '14e59b11-7e00-46d8-b5e4-4e974f05d85a'
  }
}

resource flexibleServers_ffk_db_server_name_Default 'Microsoft.DBforPostgreSQL/flexibleServers/advancedThreatProtectionSettings@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'Default'
  properties: {
    state: 'Disabled'
  }
}

resource flexibleServers_ffk_db_server_name_backup_639298262005221372 'Microsoft.DBforPostgreSQL/flexibleServers/backups@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'backup_639298262005221372'
}

resource flexibleServers_ffk_db_server_name_backup_639299126397603085 'Microsoft.DBforPostgreSQL/flexibleServers/backups@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'backup_639299126397603085'
}

resource flexibleServers_ffk_db_server_name_allow_alter_system 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'allow_alter_system'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_allow_in_place_tablespaces 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'allow_in_place_tablespaces'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_allow_system_table_mods 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'allow_system_table_mods'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_algorithm 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.algorithm'
  properties: {
    value: 'sha256'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_k_anonymity_provider 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.k_anonymity_provider'
  properties: {
    value: 'k_anonymity'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_masking_policies 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.masking_policies'
  properties: {
    value: 'anon'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_maskschema 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.maskschema'
  properties: {
    value: 'mask'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_privacy_by_default 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.privacy_by_default'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_restrict_to_trusted_schemas 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.restrict_to_trusted_schemas'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_salt 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.salt'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_sourceschema 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.sourceschema'
  properties: {
    value: 'public'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_strict_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.strict_mode'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_anon_transparent_dynamic_masking 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'anon.transparent_dynamic_masking'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_application_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'application_name'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_archive_cleanup_command 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'archive_cleanup_command'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_archive_command 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'archive_command'
  properties: {
    value: 'BlobLogUpload.sh %f %p'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_archive_library 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'archive_library'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_archive_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'archive_mode'
  properties: {
    value: 'always'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_archive_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'archive_timeout'
  properties: {
    value: '300'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_array_nulls 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'array_nulls'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_authentication_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'authentication_timeout'
  properties: {
    value: '30'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_analyze 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_analyze'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_buffers'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_format 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_format'
  properties: {
    value: 'text'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_level'
  properties: {
    value: 'log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_min_duration 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_min_duration'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_nested_statements 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_nested_statements'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_parameter_max_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_parameter_max_length'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_settings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_settings'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_timing 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_timing'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_triggers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_triggers'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_verbose 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_verbose'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_log_wal 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.log_wal'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_auto_explain_sample_rate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'auto_explain.sample_rate'
  properties: {
    value: '1.0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_analyze_scale_factor 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_analyze_scale_factor'
  properties: {
    value: '0.1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_analyze_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_analyze_threshold'
  properties: {
    value: '50'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_freeze_max_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_freeze_max_age'
  properties: {
    value: '200000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_max_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_max_workers'
  properties: {
    value: '3'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_multixact_freeze_max_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_multixact_freeze_max_age'
  properties: {
    value: '400000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_naptime 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_naptime'
  properties: {
    value: '60'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_cost_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_cost_delay'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_cost_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_cost_limit'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_insert_scale_factor 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_insert_scale_factor'
  properties: {
    value: '0.2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_insert_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_insert_threshold'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_max_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_max_threshold'
  properties: {
    value: '100000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_scale_factor 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_scale_factor'
  properties: {
    value: '0.2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_vacuum_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_vacuum_threshold'
  properties: {
    value: '50'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_work_mem 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_work_mem'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_autovacuum_worker_slots 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'autovacuum_worker_slots'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_accepted_password_auth_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.accepted_password_auth_method'
  properties: {
    value: 'md5,scram-sha-256'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_enable_temp_tablespaces_on_local_ssd 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.enable_temp_tablespaces_on_local_ssd'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_extensions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.extensions'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_fabric_mirror_enabled 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.fabric_mirror_enabled'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_copy_with_binary 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_copy_with_binary'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_skip_analyze 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_skip_analyze'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_skip_extensions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_skip_extensions'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_skip_large_objects 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_skip_large_objects'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_skip_role_user 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_skip_role_user'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_migration_table_split_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure.migration_table_split_size'
  properties: {
    value: '20480'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_change_batch_buffer_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.change_batch_buffer_size'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_change_batch_export_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.change_batch_export_timeout'
  properties: {
    value: '30'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_max_fabric_mirrors 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.max_fabric_mirrors'
  properties: {
    value: '3'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_max_snapshot_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.max_snapshot_workers'
  properties: {
    value: '3'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_onelake_buffer_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.onelake_buffer_size'
  properties: {
    value: '100'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_onelake_use_workspace_dns 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.onelake_use_workspace_dns'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_parquet_compression 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.parquet_compression'
  properties: {
    value: 'zstd'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_snapshot_buffer_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.snapshot_buffer_size'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_cdc_snapshot_export_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_cdc.snapshot_export_timeout'
  properties: {
    value: '180'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_backend_flush_after 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'backend_flush_after'
  properties: {
    value: '256'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_backslash_quote 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'backslash_quote'
  properties: {
    value: 'safe_encoding'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_backtrace_functions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'backtrace_functions'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bgwriter_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bgwriter_delay'
  properties: {
    value: '20'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bgwriter_flush_after 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bgwriter_flush_after'
  properties: {
    value: '64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bgwriter_lru_maxpages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bgwriter_lru_maxpages'
  properties: {
    value: '100'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bgwriter_lru_multiplier 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bgwriter_lru_multiplier'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_block_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'block_size'
  properties: {
    value: '8192'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bonjour 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bonjour'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bonjour_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bonjour_name'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_bytea_output 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'bytea_output'
  properties: {
    value: 'hex'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_check_function_bodies 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'check_function_bodies'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_checkpoint_completion_target 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'checkpoint_completion_target'
  properties: {
    value: '0.9'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_checkpoint_flush_after 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'checkpoint_flush_after'
  properties: {
    value: '32'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_checkpoint_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'checkpoint_timeout'
  properties: {
    value: '600'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_checkpoint_warning 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'checkpoint_warning'
  properties: {
    value: '30'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_client_connection_check_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'client_connection_check_interval'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_client_encoding 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'client_encoding'
  properties: {
    value: 'UTF8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_client_min_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'client_min_messages'
  properties: {
    value: 'notice'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cluster_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cluster_name'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_commit_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'commit_delay'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_commit_siblings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'commit_siblings'
  properties: {
    value: '5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_commit_timestamp_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'commit_timestamp_buffers'
  properties: {
    value: '256'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_compute_query_id 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'compute_query_id'
  properties: {
    value: 'auto'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_config_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'config_file'
  properties: {
    value: '/datadrive/pg/data/postgresql.conf'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_constraint_exclusion 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'constraint_exclusion'
  properties: {
    value: 'partition'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cpu_index_tuple_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cpu_index_tuple_cost'
  properties: {
    value: '0.005'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cpu_operator_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cpu_operator_cost'
  properties: {
    value: '0.0025'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cpu_tuple_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cpu_tuple_cost'
  properties: {
    value: '0.01'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_createrole_self_grant 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'createrole_self_grant'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_auth_delay_ms 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.auth_delay_ms'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_auth_failure_cache_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.auth_failure_cache_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_encrypted_password_allowed 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.encrypted_password_allowed'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_history_max_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.history_max_size'
  properties: {
    value: '65535'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_max_auth_failure 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.max_auth_failure'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_no_password_logging 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.no_password_logging'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_contain 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_contain'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_contain_username 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_contain_username'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_ignore_case 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_ignore_case'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_digit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_digit'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_length'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_lower 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_lower'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_repeat 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_repeat'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_special 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_special'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_min_upper 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_min_upper'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_not_contain 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_not_contain'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_reuse_history 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_reuse_history'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_reuse_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_reuse_interval'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_valid_max 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_valid_max'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_password_valid_until 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.password_valid_until'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_reset_superuser 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.reset_superuser'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_contain 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_contain'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_contain_password 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_contain_password'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_ignore_case 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_ignore_case'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_digit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_digit'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_length'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_lower 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_lower'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_repeat 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_repeat'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_special 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_special'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_min_upper 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_min_upper'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_username_not_contain 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.username_not_contain'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_whitelist 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.whitelist'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_credcheck_whitelist_auth_failure 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'credcheck.whitelist_auth_failure'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_database_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.database_name'
  properties: {
    value: 'postgres'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_enable_superuser_jobs 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.enable_superuser_jobs'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_host 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.host'
  properties: {
    value: '/tmp'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_cron_launch_active_jobs 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.launch_active_jobs'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_log_min_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.log_min_messages'
  properties: {
    value: 'warning'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_cron_log_run 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.log_run'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_log_statement 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.log_statement'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_max_running_jobs 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.max_running_jobs'
  properties: {
    value: '32'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_timezone 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.timezone'
  properties: {
    value: 'GMT'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cron_use_background_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cron.use_background_workers'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_cursor_tuple_fraction 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'cursor_tuple_fraction'
  properties: {
    value: '0.1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_data_checksums 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'data_checksums'
  properties: {
    value: 'on'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_data_directory 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'data_directory'
  properties: {
    value: '/datadrive/pg/data'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_data_directory_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'data_directory_mode'
  properties: {
    value: '0700'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_data_sync_retry 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'data_sync_retry'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_DateStyle 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'DateStyle'
  properties: {
    value: 'ISO, MDY'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_deadlock_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'deadlock_timeout'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_assertions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_assertions'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_discard_caches 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_discard_caches'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_io_direct 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_io_direct'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_logical_replication_streaming 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_logical_replication_streaming'
  properties: {
    value: 'buffered'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_parallel_query 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_parallel_query'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_pretty_print 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_pretty_print'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_print_parse 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_print_parse'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_print_plan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_print_plan'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_debug_print_rewritten 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'debug_print_rewritten'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_statistics_target 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_statistics_target'
  properties: {
    value: '100'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_table_access_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_table_access_method'
  properties: {
    value: 'heap'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_tablespace 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_tablespace'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_text_search_config 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_text_search_config'
  properties: {
    value: 'pg_catalog.english'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_toast_compression 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_toast_compression'
  properties: {
    value: 'lz4'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_default_transaction_deferrable 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_transaction_deferrable'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_transaction_isolation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_transaction_isolation'
  properties: {
    value: 'read committed'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_default_transaction_read_only 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'default_transaction_read_only'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_duckdb_max_memory 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'duckdb.max_memory'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_duckdb_max_workers_per_postgres_scan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'duckdb.max_workers_per_postgres_scan'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_duckdb_memory_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'duckdb.memory_limit'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_duckdb_threads 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'duckdb.threads'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_duckdb_worker_threads 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'duckdb.worker_threads'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_dynamic_library_path 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'dynamic_library_path'
  properties: {
    value: '$libdir'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_dynamic_shared_memory_type 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'dynamic_shared_memory_type'
  properties: {
    value: 'posix'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_effective_cache_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'effective_cache_size'
  properties: {
    value: '393216'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_effective_io_concurrency 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'effective_io_concurrency'
  properties: {
    value: '16'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_enable_async_append 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_async_append'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_bitmapscan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_bitmapscan'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_distinct_reordering 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_distinct_reordering'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_gathermerge 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_gathermerge'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_group_by_reordering 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_group_by_reordering'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_hashagg 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_hashagg'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_hashjoin 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_hashjoin'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_incremental_sort 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_incremental_sort'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_indexonlyscan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_indexonlyscan'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_indexscan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_indexscan'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_material 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_material'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_memoize 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_memoize'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_mergejoin 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_mergejoin'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_nestloop 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_nestloop'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_parallel_append 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_parallel_append'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_parallel_hash 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_parallel_hash'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_partition_pruning 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_partition_pruning'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_partitionwise_aggregate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_partitionwise_aggregate'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_partitionwise_join 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_partitionwise_join'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_presorted_aggregate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_presorted_aggregate'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_self_join_elimination 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_self_join_elimination'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_seqscan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_seqscan'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_sort 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_sort'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_enable_tidscan 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'enable_tidscan'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_escape_string_warning 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'escape_string_warning'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_event_source 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'event_source'
  properties: {
    value: 'PostgreSQL'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_event_triggers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'event_triggers'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_exit_on_error 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'exit_on_error'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_extension_control_path 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'extension_control_path'
  properties: {
    value: '$system'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_external_pid_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'external_pid_file'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_extra_float_digits 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'extra_float_digits'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_file_copy_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'file_copy_method'
  properties: {
    value: 'COPY'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_from_collapse_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'from_collapse_limit'
  properties: {
    value: '8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_fsync 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'fsync'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_full_page_writes 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'full_page_writes'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_effort 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_effort'
  properties: {
    value: '5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_generations 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_generations'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_pool_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_pool_size'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_seed 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_seed'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_selection_bias 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_selection_bias'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_geqo_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'geqo_threshold'
  properties: {
    value: '12'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_gin_fuzzy_search_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'gin_fuzzy_search_limit'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_gin_pending_list_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'gin_pending_list_limit'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_gss_accept_delegation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'gss_accept_delegation'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_hash_mem_multiplier 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'hash_mem_multiplier'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_hba_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'hba_file'
  properties: {
    value: '/datadrive/pg/data/pg_hba.conf'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_hot_standby 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'hot_standby'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_hot_standby_feedback 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'hot_standby_feedback'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_huge_page_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'huge_page_size'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_huge_pages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'huge_pages'
  properties: {
    value: 'try'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_huge_pages_status 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'huge_pages_status'
  properties: {
    value: 'off'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_icu_validation_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'icu_validation_level'
  properties: {
    value: 'warning'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ident_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ident_file'
  properties: {
    value: '/datadrive/pg/data/pg_ident.conf'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_idle_in_transaction_session_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'idle_in_transaction_session_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_idle_replication_slot_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'idle_replication_slot_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_idle_session_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'idle_session_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ignore_checksum_failure 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ignore_checksum_failure'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ignore_invalid_pages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ignore_invalid_pages'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ignore_system_indexes 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ignore_system_indexes'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_in_hot_standby 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'in_hot_standby'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_integer_datetimes 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'integer_datetimes'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_IntervalStyle 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'IntervalStyle'
  properties: {
    value: 'postgres'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_io_combine_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'io_combine_limit'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_io_max_combine_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'io_max_combine_limit'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_io_max_concurrency 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'io_max_concurrency'
  properties: {
    value: '64'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_io_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'io_method'
  properties: {
    value: 'worker'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_io_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'io_workers'
  properties: {
    value: '3'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_above_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_above_cost'
  properties: {
    value: '100000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_debugging_support 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_debugging_support'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_dump_bitcode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_dump_bitcode'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_expressions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_expressions'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_inline_above_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_inline_above_cost'
  properties: {
    value: '500000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_optimize_above_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_optimize_above_cost'
  properties: {
    value: '500000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_profiling_support 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_profiling_support'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_provider 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_provider'
  properties: {
    value: 'llvmjit'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_jit_tuple_deforming 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'jit_tuple_deforming'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_join_collapse_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'join_collapse_limit'
  properties: {
    value: '8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_krb_caseins_users 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'krb_caseins_users'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_krb_server_keyfile 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'krb_server_keyfile'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_lc_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lc_messages'
  properties: {
    value: 'en_US.utf8'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_lc_monetary 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lc_monetary'
  properties: {
    value: 'en_US.utf-8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_lc_numeric 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lc_numeric'
  properties: {
    value: 'en_US.utf-8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_lc_time 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lc_time'
  properties: {
    value: 'en_US.utf8'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_listen_addresses 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'listen_addresses'
  properties: {
    value: '*'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_lo_compat_privileges 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lo_compat_privileges'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_local_preload_libraries 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'local_preload_libraries'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_lock_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'lock_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_autovacuum_min_duration 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_autovacuum_min_duration'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_checkpoints 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_checkpoints'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_connections'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_destination 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_destination'
  properties: {
    value: 'stderr'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_directory 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_directory'
  properties: {
    value: 'log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_disconnections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_disconnections'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_duration 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_duration'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_error_verbosity 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_error_verbosity'
  properties: {
    value: 'default'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_executor_stats 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_executor_stats'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_file_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_file_mode'
  properties: {
    value: '0600'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_log_filename 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_filename'
  properties: {
    value: 'postgresql-%Y-%m-%d_%H%M%S.log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_hostname 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_hostname'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_line_prefix 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_line_prefix'
  properties: {
    value: '%t-%c-'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_lock_failures 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_lock_failures'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_lock_waits 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_lock_waits'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_min_duration_sample 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_min_duration_sample'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_min_duration_statement 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_min_duration_statement'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_min_error_statement 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_min_error_statement'
  properties: {
    value: 'error'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_min_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_min_messages'
  properties: {
    value: 'warning'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_parameter_max_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_parameter_max_length'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_parameter_max_length_on_error 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_parameter_max_length_on_error'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_parser_stats 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_parser_stats'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_planner_stats 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_planner_stats'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_recovery_conflict_waits 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_recovery_conflict_waits'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_replication_commands 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_replication_commands'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_rotation_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_rotation_age'
  properties: {
    value: '60'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_log_rotation_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_rotation_size'
  properties: {
    value: '102400'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_log_startup_progress_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_startup_progress_interval'
  properties: {
    value: '10000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_statement 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_statement'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_statement_sample_rate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_statement_sample_rate'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_statement_stats 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_statement_stats'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_temp_files 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_temp_files'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_timezone 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_timezone'
  properties: {
    value: 'UTC'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_log_transaction_sample_rate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_transaction_sample_rate'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_log_truncate_on_rotation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'log_truncate_on_rotation'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_logfiles_download_enable 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'logfiles.download_enable'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_logfiles_retention_days 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'logfiles.retention_days'
  properties: {
    value: '3'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_logging_collector 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'logging_collector'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_logical_decoding_work_mem 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'logical_decoding_work_mem'
  properties: {
    value: '65536'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_maintenance_io_concurrency 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'maintenance_io_concurrency'
  properties: {
    value: '16'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_maintenance_work_mem 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'maintenance_work_mem'
  properties: {
    value: '157696'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_active_replication_origins 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_active_replication_origins'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_connections'
  properties: {
    value: '429'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_files_per_process 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_files_per_process'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_function_args 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_function_args'
  properties: {
    value: '100'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_identifier_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_identifier_length'
  properties: {
    value: '63'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_index_keys 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_index_keys'
  properties: {
    value: '32'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_locks_per_transaction 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_locks_per_transaction'
  properties: {
    value: '64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_logical_replication_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_logical_replication_workers'
  properties: {
    value: '4'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_notify_queue_pages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_notify_queue_pages'
  properties: {
    value: '1048576'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_parallel_apply_workers_per_subscription 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_parallel_apply_workers_per_subscription'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_parallel_maintenance_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_parallel_maintenance_workers'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_parallel_workers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_parallel_workers'
  properties: {
    value: '8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_parallel_workers_per_gather 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_parallel_workers_per_gather'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_pred_locks_per_page 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_pred_locks_per_page'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_pred_locks_per_relation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_pred_locks_per_relation'
  properties: {
    value: '-2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_pred_locks_per_transaction 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_pred_locks_per_transaction'
  properties: {
    value: '64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_prepared_transactions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_prepared_transactions'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_replication_slots 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_replication_slots'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_slot_wal_keep_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_slot_wal_keep_size'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_stack_depth 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_stack_depth'
  properties: {
    value: '2048'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_max_standby_archive_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_standby_archive_delay'
  properties: {
    value: '30000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_standby_streaming_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_standby_streaming_delay'
  properties: {
    value: '30000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_sync_workers_per_subscription 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_sync_workers_per_subscription'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_wal_senders 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_wal_senders'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_wal_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_wal_size'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_max_worker_processes 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'max_worker_processes'
  properties: {
    value: '8'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_md5_password_warnings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'md5_password_warnings'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_metrics_autovacuum_diagnostics 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'metrics.autovacuum_diagnostics'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_metrics_collector_database_activity 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'metrics.collector_database_activity'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_metrics_pgbouncer_diagnostics 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'metrics.pgbouncer_diagnostics'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_metrics_system_diagnostics 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'metrics.system_diagnostics'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_min_dynamic_shared_memory 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'min_dynamic_shared_memory'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_min_parallel_index_scan_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'min_parallel_index_scan_size'
  properties: {
    value: '64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_min_parallel_table_scan_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'min_parallel_table_scan_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_min_wal_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'min_wal_size'
  properties: {
    value: '80'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_multixact_member_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'multixact_member_buffers'
  properties: {
    value: '32'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_multixact_offset_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'multixact_offset_buffers'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_notify_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'notify_buffers'
  properties: {
    value: '16'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_num_os_semaphores 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'num_os_semaphores'
  properties: {
    value: '503'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_oauth_validator_libraries 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'oauth_validator_libraries'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_parallel_leader_participation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'parallel_leader_participation'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_parallel_setup_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'parallel_setup_cost'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_parallel_tuple_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'parallel_tuple_cost'
  properties: {
    value: '0.1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_password_encryption 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'password_encryption'
  properties: {
    value: 'scram-sha-256'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_database 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.database'
  properties: {
    value: 'postgres'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_enable_superuser_instances 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.enable_superuser_instances'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_execution_acquire_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.execution_acquire_timeout'
  properties: {
    value: '30'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_host 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.host'
  properties: {
    value: '/tmp'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_list_instances_max_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.list_instances_max_limit'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_max_duroxide_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.max_duroxide_connections'
  properties: {
    value: '10'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_max_management_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.max_management_connections'
  properties: {
    value: '6'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_max_user_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.max_user_connections'
  properties: {
    value: '10'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_reconcile_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.reconcile_interval'
  properties: {
    value: '3600'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_retention_days 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.retention_days'
  properties: {
    value: '30'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_durable_worker_role 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_durable.worker_role'
  properties: {
    value: 'azuresu'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_hint_plan_debug_print 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_hint_plan.debug_print'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_hint_plan_enable_hint 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_hint_plan.enable_hint'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_hint_plan_enable_hint_table 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_hint_plan.enable_hint_table'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_hint_plan_message_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_hint_plan.message_level'
  properties: {
    value: 'log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_hint_plan_parse_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_hint_plan.parse_messages'
  properties: {
    value: 'info'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_analyze 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.analyze'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_dbname 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.dbname'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.interval'
  properties: {
    value: '3600'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_jobmon 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.jobmon'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_maintenance_wait 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.maintenance_wait'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_partman_bgw_role 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_partman_bgw.role'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_prewarm_autoprewarm 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_prewarm.autoprewarm'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_prewarm_autoprewarm_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_prewarm.autoprewarm_interval'
  properties: {
    value: '300'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_emit_query_text 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.emit_query_text'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_interval_length_minutes 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.interval_length_minutes'
  properties: {
    value: '15'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_max_captured_queries 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.max_captured_queries'
  properties: {
    value: '500'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_max_plan_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.max_plan_size'
  properties: {
    value: '7500'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_max_query_text_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.max_query_text_length'
  properties: {
    value: '6000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_parameters_capture_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.parameters_capture_mode'
  properties: {
    value: 'capture_parameterless_only'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_query_capture_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.query_capture_mode'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_retention_period_in_days 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.retention_period_in_days'
  properties: {
    value: '7'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_store_query_plans 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.store_query_plans'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_qs_track_utility 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_qs.track_utility'
  properties: {
    value: 'on'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_pg_stat_statements_max 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_stat_statements.max'
  properties: {
    value: '5000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_stat_statements_save 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_stat_statements.save'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_stat_statements_track 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_stat_statements.track'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_stat_statements_track_planning 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_stat_statements.track_planning'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_stat_statements_track_utility 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_stat_statements.track_utility'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_textsearch_default_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_textsearch.default_limit'
  properties: {
    value: '1000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pg_textsearch_memtable_pages_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pg_textsearch.memtable_pages_threshold'
  properties: {
    value: '64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaadauth_enable_group_sync 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaadauth.enable_group_sync'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_catalog 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_catalog'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_client 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_client'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_level'
  properties: {
    value: 'log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_parameter 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_parameter'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_parameter_max_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_parameter_max_size'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_relation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_relation'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_rows 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_rows'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_statement 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_statement'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_log_statement_once 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.log_statement_once'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgaudit_role 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgaudit.role'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_batch_inserts 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.batch_inserts'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_conflict_log_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.conflict_log_level'
  properties: {
    value: 'log'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_conflict_resolution 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.conflict_resolution'
  properties: {
    value: 'apply_remote'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_extra_connection_options 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.extra_connection_options'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_synchronous_commit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.synchronous_commit'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_temp_directory 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.temp_directory'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pglogical_use_spi 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pglogical.use_spi'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgms_stats_is_enabled_fs 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgms_stats.is_enabled_fs'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgms_wait_sampling_history_period 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgms_wait_sampling.history_period'
  properties: {
    value: '100'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pgms_wait_sampling_query_capture_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pgms_wait_sampling.query_capture_mode'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plan_cache_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plan_cache_mode'
  properties: {
    value: 'auto'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_compatibility_warnings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.compatibility_warnings'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_constants_tracing 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.constants_tracing'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_cursors_leaks 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.cursors_leaks'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_cursors_leaks_errlevel 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.cursors_leaks_errlevel'
  properties: {
    value: 'warning'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_enable_tracer 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.enable_tracer'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_fatal_errors 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.fatal_errors'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.mode'
  properties: {
    value: 'by_function'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_profiler 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.profiler'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_profiler_max_shared_chunks 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.profiler_max_shared_chunks'
  properties: {
    value: '15000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_regress_test_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.regress_test_mode'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_show_nonperformance_extra_warnings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.show_nonperformance_extra_warnings'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_show_nonperformance_warnings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.show_nonperformance_warnings'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_show_performance_warnings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.show_performance_warnings'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_strict_cursors_leaks 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.strict_cursors_leaks'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_trace_assert 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.trace_assert'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_trace_assert_verbosity 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.trace_assert_verbosity'
  properties: {
    value: 'default'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer_errlevel 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer_errlevel'
  properties: {
    value: 'notice'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer_show_nsubxids 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer_show_nsubxids'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer_test_mode 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer_test_mode'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer_variable_max_length 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer_variable_max_length'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_plpgsql_check_tracer_verbosity 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'plpgsql_check.tracer_verbosity'
  properties: {
    value: 'default'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_port 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'port'
  properties: {
    value: '5432'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_post_auth_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'post_auth_delay'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_postgis_gdal_enabled_drivers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'postgis.gdal_enabled_drivers'
  properties: {
    value: 'DISABLE_ALL'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_pre_auth_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'pre_auth_delay'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_primary_conninfo 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'primary_conninfo'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_primary_slot_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'primary_slot_name'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_quote_all_identifiers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'quote_all_identifiers'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_random_page_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'random_page_cost'
  properties: {
    value: '2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_agent_FP_bit_ratio 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.agent_FP_bit_ratio'
  properties: {
    value: '0.2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_avalon_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.avalon_fp_size'
  properties: {
    value: '512'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_dice_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.dice_threshold'
  properties: {
    value: '0.5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_difference_FP_weight_agents 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.difference_FP_weight_agents'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_difference_FP_weight_nonagents 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.difference_FP_weight_nonagents'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_do_chiral_sss 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.do_chiral_sss'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_do_enhanced_stereo_sss 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.do_enhanced_stereo_sss'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_featmorgan_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.featmorgan_fp_size'
  properties: {
    value: '512'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_hashed_atompair_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.hashed_atompair_fp_size'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_hashed_torsion_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.hashed_torsion_fp_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_ignore_reaction_agents 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.ignore_reaction_agents'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_init_reaction 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.init_reaction'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_layered_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.layered_fp_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_morgan_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.morgan_fp_size'
  properties: {
    value: '512'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_move_unmmapped_reactants_to_agents 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.move_unmmapped_reactants_to_agents'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_rdkit_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.rdkit_fp_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_reaction_difference_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.reaction_difference_fp_size'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_reaction_difference_fp_type 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.reaction_difference_fp_type'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_reaction_sss_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.reaction_sss_fp_size'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_reaction_sss_fp_type 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.reaction_sss_fp_type'
  properties: {
    value: '5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_sss_fp_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.sss_fp_size'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_tanimoto_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.tanimoto_threshold'
  properties: {
    value: '0.5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_rdkit_threshold_unmapped_reactant_atoms 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'rdkit.threshold_unmapped_reactant_atoms'
  properties: {
    value: '0.2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_end_command 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_end_command'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_init_sync_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_init_sync_method'
  properties: {
    value: 'fsync'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_min_apply_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_min_apply_delay'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_prefetch 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_prefetch'
  properties: {
    value: 'try'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_action 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_action'
  properties: {
    value: 'pause'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_inclusive 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_inclusive'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_lsn 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_lsn'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_name 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_name'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_time 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_time'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_timeline 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_timeline'
  properties: {
    value: 'latest'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recovery_target_xid 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recovery_target_xid'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_recursive_worktable_factor 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'recursive_worktable_factor'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_remove_temp_files_after_crash 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'remove_temp_files_after_crash'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_require_secure_transport 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'require_secure_transport'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_reserved_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'reserved_connections'
  properties: {
    value: '5'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_restart_after_crash 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'restart_after_crash'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_restore_command 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'restore_command'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_restrict_nonsystem_relation_kind 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'restrict_nonsystem_relation_kind'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_row_security 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'row_security'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_scram_iterations 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'scram_iterations'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_search_path 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'search_path'
  properties: {
    value: '"$user", public'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_segment_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'segment_size'
  properties: {
    value: '131072'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_send_abort_for_crash 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'send_abort_for_crash'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_send_abort_for_kill 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'send_abort_for_kill'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_seq_page_cost 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'seq_page_cost'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_serializable_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'serializable_buffers'
  properties: {
    value: '32'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_server_encoding 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'server_encoding'
  properties: {
    value: 'UTF8'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_server_version 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'server_version'
  properties: {
    value: '18.6'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_server_version_num 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'server_version_num'
  properties: {
    value: '180006'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_session_preload_libraries 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'session_preload_libraries'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_session_replication_role 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'session_replication_role'
  properties: {
    value: 'origin'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_shared_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'shared_buffers'
  properties: {
    value: '131072'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_shared_memory_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'shared_memory_size'
  properties: {
    value: '1149'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_shared_memory_size_in_huge_pages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'shared_memory_size_in_huge_pages'
  properties: {
    value: '575'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_shared_memory_type 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'shared_memory_type'
  properties: {
    value: 'mmap'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_shared_preload_libraries 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'shared_preload_libraries'
  properties: {
    value: 'pg_cron,pg_stat_statements'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_squeeze_max_xlock_time 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'squeeze.max_xlock_time'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_squeeze_worker_autostart 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'squeeze.worker_autostart'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_squeeze_worker_role 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'squeeze.worker_role'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_squeeze_workers_per_database 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'squeeze.workers_per_database'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl'
  properties: {
    value: 'on'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_ca_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_ca_file'
  properties: {
    value: '/datadrive/certs/ca.pem'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_cert_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_cert_file'
  properties: {
    value: '/datadrive/certs/cert.pem'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_ciphers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_ciphers'
  properties: {
    value: 'ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_crl_dir 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_crl_dir'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_crl_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_crl_file'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_dh_params_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_dh_params_file'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_groups 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_groups'
  properties: {
    value: 'X25519:prime256v1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_key_file 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_key_file'
  properties: {
    value: '/datadrive/certs/key.pem'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_library 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_library'
  properties: {
    value: 'OpenSSL'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_max_protocol_version 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_max_protocol_version'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_min_protocol_version 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_min_protocol_version'
  properties: {
    value: 'TLSv1.2'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_passphrase_command 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_passphrase_command'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_passphrase_command_supports_reload 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_passphrase_command_supports_reload'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_prefer_server_ciphers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_prefer_server_ciphers'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_ssl_tls13_ciphers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ssl_tls13_ciphers'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_standard_conforming_strings 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'standard_conforming_strings'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_statement_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'statement_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_stats_fetch_consistency 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'stats_fetch_consistency'
  properties: {
    value: 'cache'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_subtransaction_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'subtransaction_buffers'
  properties: {
    value: '256'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_summarize_wal 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'summarize_wal'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_superuser_reserved_connections 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'superuser_reserved_connections'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_sync_replication_slots 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'sync_replication_slots'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_synchronize_seqscans 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'synchronize_seqscans'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_synchronized_standby_slots 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'synchronized_standby_slots'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_synchronous_commit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'synchronous_commit'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_synchronous_standby_names 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'synchronous_standby_names'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_syslog_facility 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'syslog_facility'
  properties: {
    value: 'local0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_syslog_ident 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'syslog_ident'
  properties: {
    value: 'postgres'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_syslog_sequence_numbers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'syslog_sequence_numbers'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_syslog_split_messages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'syslog_split_messages'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_tcp_keepalives_count 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'tcp_keepalives_count'
  properties: {
    value: '9'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_tcp_keepalives_idle 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'tcp_keepalives_idle'
  properties: {
    value: '120'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_tcp_keepalives_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'tcp_keepalives_interval'
  properties: {
    value: '30'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_tcp_user_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'tcp_user_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_temp_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'temp_buffers'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_temp_file_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'temp_file_limit'
  properties: {
    value: '-1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_temp_tablespaces 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'temp_tablespaces'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_TimeZone 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'TimeZone'
  properties: {
    value: 'UTC'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_timezone_abbreviations 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'timezone_abbreviations'
  properties: {
    value: 'Default'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_trace_connection_negotiation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'trace_connection_negotiation'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_trace_notify 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'trace_notify'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_trace_sort 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'trace_sort'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_activities 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_activities'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_activity_query_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_activity_query_size'
  properties: {
    value: '1024'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_commit_timestamp 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_commit_timestamp'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_cost_delay_timing 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_cost_delay_timing'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_counts 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_counts'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_functions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_functions'
  properties: {
    value: 'none'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_io_timing 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_io_timing'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_track_wal_io_timing 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'track_wal_io_timing'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_transaction_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transaction_buffers'
  properties: {
    value: '256'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_transaction_deferrable 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transaction_deferrable'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_transaction_isolation 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transaction_isolation'
  properties: {
    value: 'read committed'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_transaction_read_only 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transaction_read_only'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_transaction_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transaction_timeout'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_transform_null_equals 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'transform_null_equals'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_unix_socket_directories 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'unix_socket_directories'
  properties: {
    value: '/tmp,/tmp/tuning_sockets'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_unix_socket_group 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'unix_socket_group'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_unix_socket_permissions 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'unix_socket_permissions'
  properties: {
    value: '0777'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_update_process_title 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'update_process_title'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_buffer_usage_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_buffer_usage_limit'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_cost_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_cost_delay'
  properties: {
    value: '0'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_cost_limit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_cost_limit'
  properties: {
    value: '200'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_cost_page_dirty 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_cost_page_dirty'
  properties: {
    value: '20'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_cost_page_hit 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_cost_page_hit'
  properties: {
    value: '1'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_cost_page_miss 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_cost_page_miss'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_failsafe_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_failsafe_age'
  properties: {
    value: '1600000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_freeze_min_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_freeze_min_age'
  properties: {
    value: '50000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_freeze_table_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_freeze_table_age'
  properties: {
    value: '150000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_max_eager_freeze_failure_rate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_max_eager_freeze_failure_rate'
  properties: {
    value: '0.03'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_multixact_failsafe_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_multixact_failsafe_age'
  properties: {
    value: '1600000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_multixact_freeze_min_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_multixact_freeze_min_age'
  properties: {
    value: '5000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_multixact_freeze_table_age 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_multixact_freeze_table_age'
  properties: {
    value: '150000000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_vacuum_truncate 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'vacuum_truncate'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_block_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_block_size'
  properties: {
    value: '8192'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_buffers 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_buffers'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_compression 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_compression'
  properties: {
    value: 'zstd'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_consistency_checking 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_consistency_checking'
  properties: {
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_decode_buffer_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_decode_buffer_size'
  properties: {
    value: '524288'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_init_zero 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_init_zero'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_keep_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_keep_size'
  properties: {
    value: '400'
    source: 'user-override'
  }
}

resource flexibleServers_ffk_db_server_name_wal_level 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_level'
  properties: {
    value: 'replica'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_log_hints 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_log_hints'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_receiver_create_temp_slot 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_receiver_create_temp_slot'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_receiver_status_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_receiver_status_interval'
  properties: {
    value: '10'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_receiver_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_receiver_timeout'
  properties: {
    value: '60000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_recycle 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_recycle'
  properties: {
    value: 'on'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_retrieve_retry_interval 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_retrieve_retry_interval'
  properties: {
    value: '5000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_segment_size 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_segment_size'
  properties: {
    value: '16777216'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_sender_timeout 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_sender_timeout'
  properties: {
    value: '60000'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_skip_threshold 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_skip_threshold'
  properties: {
    value: '2048'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_summary_keep_time 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_summary_keep_time'
  properties: {
    value: '14400'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_sync_method 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_sync_method'
  properties: {
    value: 'fdatasync'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_writer_delay 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_writer_delay'
  properties: {
    value: '200'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_wal_writer_flush_after 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'wal_writer_flush_after'
  properties: {
    value: '128'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_work_mem 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'work_mem'
  properties: {
    value: '4096'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_xmlbinary 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'xmlbinary'
  properties: {
    value: 'base64'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_xmloption 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'xmloption'
  properties: {
    value: 'content'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_zero_damaged_pages 'Microsoft.DBforPostgreSQL/flexibleServers/configurations@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'zero_damaged_pages'
  properties: {
    value: 'off'
    source: 'system-default'
  }
}

resource flexibleServers_ffk_db_server_name_azure_maintenance 'Microsoft.DBforPostgreSQL/flexibleServers/databases@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_maintenance'
  properties: {
    charset: 'UTF8'
    collation: 'en_US.utf8'
  }
}

resource flexibleServers_ffk_db_server_name_azure_sys 'Microsoft.DBforPostgreSQL/flexibleServers/databases@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'azure_sys'
  properties: {
    charset: 'UTF8'
    collation: 'en_US.utf8'
  }
}

resource flexibleServers_ffk_db_server_name_ffk_db 'Microsoft.DBforPostgreSQL/flexibleServers/databases@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'ffk-db'
  properties: {
    charset: 'UTF8'
    collation: 'en_US.utf8'
  }
}

resource flexibleServers_ffk_db_server_name_postgres 'Microsoft.DBforPostgreSQL/flexibleServers/databases@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'postgres'
  properties: {
    charset: 'UTF8'
    collation: 'en_US.utf8'
  }
}

resource flexibleServers_ffk_db_server_name_db_private_endpoint_77082bf0_2b30_4c6d_b8a4_20859ddf0b48 'Microsoft.DBforPostgreSQL/flexibleServers/privateEndpointConnections@2026-04-01-preview' = {
  parent: flexibleServers_ffk_db_server_name_resource
  name: 'db-private-endpoint.77082bf0-2b30-4c6d-b8a4-20859ddf0b48'
  properties: {
    privateEndpoint: {}
    privateLinkServiceConnectionState: {
      status: 'Approved'
      description: 'Auto-Approved'
      actionsRequired: 'None'
    }
  }
}

resource userAssignedIdentities_Cloud_Master_Bac_id_877a_name_i6vadc7cmqqzs 'Microsoft.ManagedIdentity/userAssignedIdentities/federatedIdentityCredentials@2025-05-31-preview' = {
  parent: userAssignedIdentities_Cloud_Master_Bac_id_877a_name_resource
  name: 'i6vadc7cmqqzs'
  properties: {
    issuer: 'https://token.actions.githubusercontent.com'
    subject: 'repo:cmoileboss@242951051/cloud-master@1420444204:ref:refs/heads/main'
    audiences: [
      'api://AzureADTokenExchange'
    ]
  }
}

resource privateDnsZones_privatelink_blob_core_windows_net_name_ffkconvocationstorage 'Microsoft.Network/privateDnsZones/A@2024-06-01' = {
  parent: privateDnsZones_privatelink_blob_core_windows_net_name_resource
  name: 'ffkconvocationstorage'
  properties: {
    ttl: 3600
    aRecords: [
      {
        ipv4Address: '10.0.0.5'
      }
    ]
  }
}

resource privateDnsZones_privatelink_postgres_database_azure_com_name_ffk_db_server 'Microsoft.Network/privateDnsZones/A@2024-06-01' = {
  parent: privateDnsZones_privatelink_postgres_database_azure_com_name_resource
  name: 'ffk-db-server'
  properties: {
    metadata: {
      creator: 'created by private endpoint db-private-endpoint with resource guid 062e3fb2-c30d-4414-a660-5c7d6fc7be0f'
    }
    ttl: 10
    aRecords: [
      {
        ipv4Address: '10.0.0.4'
      }
    ]
  }
}

resource Microsoft_Network_privateDnsZones_SOA_privateDnsZones_privatelink_blob_core_windows_net_name 'Microsoft.Network/privateDnsZones/SOA@2024-06-01' = {
  parent: privateDnsZones_privatelink_blob_core_windows_net_name_resource
  name: '@'
  properties: {
    ttl: 3600
    soaRecord: {
      email: 'azureprivatedns-host.microsoft.com'
      expireTime: 2419200
      host: 'azureprivatedns.net'
      minimumTtl: 10
      refreshTime: 3600
      retryTime: 300
      serialNumber: 1
    }
  }
}

resource Microsoft_Network_privateDnsZones_SOA_privateDnsZones_privatelink_postgres_database_azure_com_name 'Microsoft.Network/privateDnsZones/SOA@2024-06-01' = {
  parent: privateDnsZones_privatelink_postgres_database_azure_com_name_resource
  name: '@'
  properties: {
    ttl: 3600
    soaRecord: {
      email: 'azureprivatedns-host.microsoft.com'
      expireTime: 2419200
      host: 'azureprivatedns.net'
      minimumTtl: 10
      refreshTime: 3600
      retryTime: 300
      serialNumber: 1
    }
  }
}

resource virtualNetworks_ffk_vnet_name_default 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' = {
  name: '${virtualNetworks_ffk_vnet_name}/default'
  properties: {
    addressPrefixes: [
      '10.0.0.0/24'
    ]
    delegations: []
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
    defaultOutboundAccess: false
  }
  dependsOn: [
    virtualNetworks_ffk_vnet_name_resource
  ]
}

resource virtualNetworks_ffk_vnet_name_ffk_subnet 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' = {
  name: '${virtualNetworks_ffk_vnet_name}/ffk-subnet'
  properties: {
    addressPrefix: '10.0.1.0/24'
    serviceEndpoints: []
    delegations: [
      {
        name: 'delegation'
        id: '${virtualNetworks_ffk_vnet_name_ffk_subnet.id}/delegations/delegation'
        properties: {
          serviceName: 'Microsoft.Web/serverfarms'
        }
        type: 'Microsoft.Network/virtualNetworks/subnets/delegations'
      }
    ]
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
  }
  dependsOn: [
    virtualNetworks_ffk_vnet_name_resource
  ]
}

resource storageAccounts_ffkconvocationstorage_name_default 'Microsoft.Storage/storageAccounts/blobServices@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_resource
  name: 'default'
  sku: {
    name: 'Standard_LRS'
    tier: 'Standard'
  }
  properties: {
    staticWebsite: {
      enabled: false
    }
    containerDeleteRetentionPolicy: {
      enabled: true
      days: 7
    }
    cors: {
      corsRules: []
    }
    deleteRetentionPolicy: {
      allowPermanentDelete: false
      enabled: true
      days: 7
    }
  }
}

resource Microsoft_Storage_storageAccounts_fileServices_storageAccounts_ffkconvocationstorage_name_default 'Microsoft.Storage/storageAccounts/fileServices@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_resource
  name: 'default'
  sku: {
    name: 'Standard_LRS'
    tier: 'Standard'
  }
  properties: {
    protocolSettings: {
      smb: {
        encryptionInTransit: {
          required: true
        }
      }
    }
    cors: {
      corsRules: []
    }
    shareDeleteRetentionPolicy: {
      enabled: true
      days: 7
    }
  }
}

resource storageAccounts_ffkconvocationstorage_name_storageAccounts_ffkconvocationstorage_name_30c7ed71_de15_4aaa_bb10_74b89a23d064 'Microsoft.Storage/storageAccounts/privateEndpointConnections@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_resource
  name: '${storageAccounts_ffkconvocationstorage_name}.30c7ed71-de15-4aaa-bb10-74b89a23d064'
  properties: {
    privateEndpoint: {}
    privateLinkServiceConnectionState: {
      status: 'Approved'
      description: 'Auto-Approved'
      actionRequired: 'None'
    }
  }
}

resource Microsoft_Storage_storageAccounts_queueServices_storageAccounts_ffkconvocationstorage_name_default 'Microsoft.Storage/storageAccounts/queueServices@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_resource
  name: 'default'
  properties: {
    cors: {
      corsRules: []
    }
  }
}

resource Microsoft_Storage_storageAccounts_tableServices_storageAccounts_ffkconvocationstorage_name_default 'Microsoft.Storage/storageAccounts/tableServices@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_resource
  name: 'default'
  properties: {
    cors: {
      corsRules: []
    }
  }
}

resource sites_Cloud_Master_Backend_name_ftp 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: sites_Cloud_Master_Backend_name_resource
  name: 'ftp'
  location: 'Israel Central'
  properties: {
    allow: false
  }
}

resource sites_Cloud_Master_Backend_name_scm 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: sites_Cloud_Master_Backend_name_resource
  name: 'scm'
  location: 'Israel Central'
  properties: {
    allow: false
  }
}

resource sites_Cloud_Master_Backend_name_web 'Microsoft.Web/sites/config@2024-11-01' = {
  parent: sites_Cloud_Master_Backend_name_resource
  name: 'web'
  location: 'Israel Central'
  properties: {
    numberOfWorkers: 1
    defaultDocuments: [
      'Default.htm'
      'Default.html'
      'Default.asp'
      'index.htm'
      'index.html'
      'iisstart.htm'
      'default.aspx'
      'index.php'
      'hostingstart.html'
    ]
    netFrameworkVersion: 'v4.0'
    linuxFxVersion: 'PYTHON|3.13'
    requestTracingEnabled: false
    remoteDebuggingEnabled: false
    remoteDebuggingVersion: 'VS2022'
    httpLoggingEnabled: false
    acrUseManagedIdentityCreds: false
    logsDirectorySizeLimit: 35
    detailedErrorLoggingEnabled: false
    publishingUsername: 'REDACTED'
    scmType: 'GitHubAction'
    use32BitWorkerProcess: true
    webSocketsEnabled: false
    alwaysOn: true
    appCommandLine: 'python -m uvicorn app.main:app --host 0.0.0.0 --port 8000'
    managedPipelineMode: 'Integrated'
    virtualApplications: [
      {
        virtualPath: '/'
        physicalPath: 'site\\wwwroot'
        preloadEnabled: true
      }
    ]
    loadBalancing: 'LeastRequests'
    experiments: {
      rampUpRules: []
    }
    autoHealEnabled: false
    vnetName: '2f5875e0-ecfd-4078-974b-f9a3c03cbaf3_ffk-subnet'
    vnetRouteAllEnabled: true
    vnetPrivatePortsCount: 0
    publicNetworkAccess: 'Enabled'
    localMySqlEnabled: false
    managedServiceIdentityId: 175
    ipSecurityRestrictions: [
      {
        ipAddress: 'Any'
        action: 'Allow'
        priority: 2147483647
        name: 'Allow all'
        description: 'Allow all access'
      }
    ]
    scmIpSecurityRestrictions: [
      {
        ipAddress: 'Any'
        action: 'Allow'
        priority: 2147483647
        name: 'Allow all'
        description: 'Allow all access'
      }
    ]
    scmIpSecurityRestrictionsUseMain: false
    http20Enabled: false
    minTlsVersion: '1.2'
    scmMinTlsVersion: '1.2'
    ftpsState: 'FtpsOnly'
    preWarmedInstanceCount: 0
    elasticWebAppScaleLimit: 0
    functionsRuntimeScaleMonitoringEnabled: false
    minimumElasticInstanceCount: 1
    azureStorageAccounts: {}
    http20ProxyFlag: 0
  }
}

resource sites_Cloud_Master_Backend_name_sites_Cloud_Master_Backend_name_gyfya7fcdhechbca_israelcentral_01_azurewebsites_net 'Microsoft.Web/sites/hostNameBindings@2024-11-01' = {
  parent: sites_Cloud_Master_Backend_name_resource
  name: '${sites_Cloud_Master_Backend_name}-gyfya7fcdhechbca.israelcentral-01.azurewebsites.net'
  location: 'Israel Central'
  properties: {
    siteName: 'Cloud-Master-Backend'
    hostNameType: 'Verified'
  }
}

resource staticSites_Frontend_name_default 'Microsoft.Web/staticSites/basicAuth@2024-11-01' = {
  parent: staticSites_Frontend_name_resource
  name: 'default'
  location: 'East US 2'
  properties: {
    applicableEnvironmentsMode: 'SpecifiedEnvironments'
  }
}

resource privateDnsZones_privatelink_blob_core_windows_net_name_3tbeini5age2m 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2024-06-01' = {
  parent: privateDnsZones_privatelink_blob_core_windows_net_name_resource
  name: '3tbeini5age2m'
  location: 'global'
  properties: {
    registrationEnabled: false
    resolutionPolicy: 'Default'
    virtualNetwork: {
      id: virtualNetworks_ffk_vnet_name_resource.id
    }
  }
}

resource privateDnsZones_privatelink_postgres_database_azure_com_name_3tbeini5age2m 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2024-06-01' = {
  parent: privateDnsZones_privatelink_postgres_database_azure_com_name_resource
  name: '3tbeini5age2m'
  location: 'global'
  properties: {
    registrationEnabled: false
    resolutionPolicy: 'Default'
    virtualNetwork: {
      id: virtualNetworks_ffk_vnet_name_resource.id
    }
  }
}

resource privateEndpoints_db_private_endpoint_name_resource 'Microsoft.Network/privateEndpoints@2025-09-01' = {
  name: privateEndpoints_db_private_endpoint_name
  location: 'israelcentral'
  properties: {
    privateLinkServiceConnections: [
      {
        name: '${privateEndpoints_db_private_endpoint_name}_21c67478-b463-4a4f-b02b-dc262d223039'
        id: '${privateEndpoints_db_private_endpoint_name_resource.id}/privateLinkServiceConnections/${privateEndpoints_db_private_endpoint_name}_21c67478-b463-4a4f-b02b-dc262d223039'
        properties: {
          privateLinkServiceId: flexibleServers_ffk_db_server_name_resource.id
          groupIds: [
            'postgresqlServer'
          ]
          privateLinkServiceConnectionState: {
            status: 'Approved'
            description: 'Auto-Approved'
          }
        }
      }
    ]
    manualPrivateLinkServiceConnections: []
    subnet: {
      id: virtualNetworks_ffk_vnet_name_default.id
    }
    ipConfigurations: []
    customDnsConfigs: []
    ipVersionType: 'IPv4'
  }
}

resource privateEndpoints_pdf_private_endpoint_name_resource 'Microsoft.Network/privateEndpoints@2025-09-01' = {
  name: privateEndpoints_pdf_private_endpoint_name
  location: 'israelcentral'
  properties: {
    privateLinkServiceConnections: [
      {
        name: '${privateEndpoints_pdf_private_endpoint_name}_b4d45ba4-1681-4c47-a219-219b01d03016'
        id: '${privateEndpoints_pdf_private_endpoint_name_resource.id}/privateLinkServiceConnections/${privateEndpoints_pdf_private_endpoint_name}_b4d45ba4-1681-4c47-a219-219b01d03016'
        properties: {
          privateLinkServiceId: storageAccounts_ffkconvocationstorage_name_resource.id
          groupIds: [
            'blob'
          ]
          privateLinkServiceConnectionState: {
            status: 'Approved'
            description: 'Auto-Approved'
            actionsRequired: 'None'
          }
        }
      }
    ]
    manualPrivateLinkServiceConnections: []
    subnet: {
      id: virtualNetworks_ffk_vnet_name_default.id
    }
    ipConfigurations: []
    customDnsConfigs: [
      {
        fqdn: 'ffkconvocationstorage.blob.core.windows.net'
        ipAddresses: [
          '10.0.0.5'
        ]
      }
    ]
    ipVersionType: 'IPv4'
  }
}

resource privateEndpoints_db_private_endpoint_name_default 'Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2025-09-01' = {
  name: '${privateEndpoints_db_private_endpoint_name}/default'
  properties: {
    privateDnsZoneConfigs: [
      {
        name: 'privatelink.postgres.database.azure.com'
        properties: {
          privateDnsZoneId: privateDnsZones_privatelink_postgres_database_azure_com_name_resource.id
        }
      }
    ]
  }
  dependsOn: [
    privateEndpoints_db_private_endpoint_name_resource
  ]
}

resource storageAccounts_ffkconvocationstorage_name_default_convocations 'Microsoft.Storage/storageAccounts/blobServices/containers@2026-06-01' = {
  parent: storageAccounts_ffkconvocationstorage_name_default
  name: 'convocations'
  properties: {
    immutableStorageWithVersioning: {
      enabled: false
    }
    defaultEncryptionScope: '$account-encryption-key'
    denyEncryptionScopeOverride: false
    publicAccess: 'None'
  }
  dependsOn: [
    storageAccounts_ffkconvocationstorage_name_resource
  ]
}

resource sites_Cloud_Master_Backend_name_resource 'Microsoft.Web/sites@2024-11-01' = {
  name: sites_Cloud_Master_Backend_name
  location: 'Israel Central'
  kind: 'app,linux'
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    enabled: true
    hostNameSslStates: [
      {
        name: 'cloud-master-backend-gyfya7fcdhechbca.israelcentral-01.azurewebsites.net'
        sslState: 'Disabled'
        hostType: 'Standard'
      }
      {
        name: 'cloud-master-backend-gyfya7fcdhechbca.scm.israelcentral-01.azurewebsites.net'
        sslState: 'Disabled'
        hostType: 'Repository'
      }
    ]
    serverFarmId: serverfarms_ASP_KaratLLM_a9f4_name_resource.id
    reserved: true
    isXenon: false
    hyperV: false
    dnsConfiguration: {}
    outboundVnetRouting: {
      allTraffic: false
      applicationTraffic: true
      contentShareTraffic: false
      imagePullTraffic: false
      backupRestoreTraffic: false
    }
    siteConfig: {
      numberOfWorkers: 1
      linuxFxVersion: 'PYTHON|3.13'
      acrUseManagedIdentityCreds: false
      alwaysOn: true
      http20Enabled: false
      functionAppScaleLimit: 0
      minimumElasticInstanceCount: 1
    }
    scmSiteAlsoStopped: false
    clientAffinityEnabled: false
    clientAffinityProxyEnabled: false
    clientCertEnabled: false
    clientCertMode: 'Required'
    hostNamesDisabled: false
    ipMode: 'IPv4'
    customDomainVerificationId: '4AED52D70449D29E5C85EBD81AE05E07EFA07C7993CDC872CC09617CF2943355'
    containerSize: 0
    dailyMemoryTimeQuota: 0
    httpsOnly: true
    endToEndEncryptionEnabled: false
    redundancyMode: 'None'
    publicNetworkAccess: 'Enabled'
    storageAccountRequired: false
    virtualNetworkSubnetId: virtualNetworks_ffk_vnet_name_ffk_subnet.id
    keyVaultReferenceIdentity: 'SystemAssigned'
    autoGeneratedDomainNameLabelScope: 'TenantReuse'
    sshEnabled: true
  }
}

resource sites_Cloud_Master_Backend_name_2f5875e0_ecfd_4078_974b_f9a3c03cbaf3_ffk_subnet 'Microsoft.Web/sites/virtualNetworkConnections@2024-11-01' = {
  parent: sites_Cloud_Master_Backend_name_resource
  name: '2f5875e0-ecfd-4078-974b-f9a3c03cbaf3_ffk-subnet'
  location: 'Israel Central'
  properties: {
    vnetResourceId: virtualNetworks_ffk_vnet_name_ffk_subnet.id
    isSwift: true
  }
}
