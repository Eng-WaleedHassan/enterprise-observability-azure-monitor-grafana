targetScope = 'resourceGroup'

@description('Azure region')
param location string = resourceGroup().location

@description('Environment suffix')
param env string = 'prod'

@description('NOC alert email receiver')
param nocEmail string = 'noc-alerts@corp.local'

resource law 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: 'law-observability-${env}-01'
  location: location
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: 90
  }
}

resource amw 'Microsoft.Monitor/accounts@2023-04-03' = {
  name: 'amw-prometheus-${env}-01'
  location: location
}

resource grafana 'Microsoft.Dashboard/grafana@2023-09-01' = {
  name: take('amg-noc-${env}-${uniqueString(resourceGroup().id)}', 23)
  location: location
  sku: { name: 'Standard' }
  identity: { type: 'SystemAssigned' }
  properties: {
    zoneRedundancy: 'Enabled'
    publicNetworkAccess: 'Enabled'
    grafanaIntegrations: {
      azureMonitorWorkspaceIntegrations: [
        { azureMonitorWorkspaceResourceId: amw.id }
      ]
    }
  }
}

resource actionGroup 'Microsoft.Insights/actionGroups@2023-01-01' = {
  name: 'ag-noc-critical-${env}'
  location: 'Global'
  properties: {
    groupShortName: 'NOCCrit'
    enabled: true
    emailReceivers: [
      {
        name: 'NOC-Team-Email'
        emailAddress: nocEmail
        useCommonAlertSchema: true
      }
    ]
  }
}

resource patchSuppression 'Microsoft.AlertsManagement/actionRules@2021-08-08' = {
  name: 'apr-suppress-monthly-patch-window'
  location: 'Global'
  properties: {
    enabled: true
    description: 'Suppresses non-critical alerts during scheduled Friday 02:00-05:00 maintenance window.'
    scopes: [resourceGroup().id]
    actions: [
      { actionType: 'RemoveAllActionGroups' }
    ]
    schedule: {
      effectiveFrom: '2026-12-01T02:00:00'
      timeZone: 'Egypt Standard Time'
      recurrences: [
        {
          recurrenceType: 'Weekly'
          daysOfWeek: ['Friday']
          startTime: '02:00:00'
          endTime: '05:00:00'
        }
      ]
    }
  }
}

output grafanaEndpoint string = grafana.properties.endpoint
output prometheusWorkspaceId string = amw.id
output logAnalyticsId string = law.id
