___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.

___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "M4W Quality Traffic Metrics",
  "categories": ["ANALYTICS", "MARKETING"],
  "brand": {
    "id": "brand_m4w",
    "displayName": "M4W",
    "thumbnail": ""
  },
  "description": "Template for tracking and measuring quality traffic metrics for M4W campaigns.",
  "containerContexts": [
    "WEB"
  ]
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "eventName",
    "displayName": "Event Name",
    "simpleValueType": true,
    "help": "The name of the event to track"
  },
  {
    "type": "TEXT",
    "name": "trafficSource",
    "displayName": "Traffic Source",
    "simpleValueType": true,
    "help": "Source of the traffic (e.g., organic, paid, referral)"
  },
  {
    "type": "TEXT",
    "name": "trafficMedium",
    "displayName": "Traffic Medium",
    "simpleValueType": true,
    "help": "Medium of the traffic (e.g., cpc, display, email)"
  },
  {
    "type": "TEXT",
    "name": "campaignId",
    "displayName": "Campaign ID",
    "simpleValueType": true,
    "help": "M4W Campaign identifier"
  },
  {
    "type": "TEXT",
    "name": "sessionQualityScore",
    "displayName": "Session Quality Score",
    "simpleValueType": true,
    "help": "Quality score for the current session (0-100)"
  },
  {
    "type": "SELECT",
    "name": "qualityTier",
    "displayName": "Quality Tier",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "high",
        "displayValue": "High Quality"
      },
      {
        "value": "medium",
        "displayValue": "Medium Quality"
      },
      {
        "value": "low",
        "displayValue": "Low Quality"
      }
    ],
    "simpleValueType": true,
    "help": "Traffic quality tier classification"
  },
  {
    "type": "TEXT",
    "name": "engagementTime",
    "displayName": "Engagement Time (seconds)",
    "simpleValueType": true,
    "help": "Time user spent engaged with content"
  },
  {
    "type": "TEXT",
    "name": "pageDepth",
    "displayName": "Page Depth",
    "simpleValueType": true,
    "help": "Number of pages viewed in session"
  },
  {
    "type": "CHECKBOX",
    "name": "enableDebug",
    "checkboxText": "Enable Debug Mode",
    "simpleValueType": true,
    "help": "Log events to console for debugging"
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const log = require('logToConsole');
const sendPixel = require('sendPixel');
const getTimestamp = require('getTimestamp');
const encodeUriComponent = require('encodeUriComponent');
const JSON = require('JSON');

// Get template data
const eventName = data.eventName || 'quality_traffic_event';
const trafficSource = data.trafficSource || '';
const trafficMedium = data.trafficMedium || '';
const campaignId = data.campaignId || '';
const qualityScore = data.sessionQualityScore || '0';
const qualityTier = data.qualityTier || 'medium';
const engagementTime = data.engagementTime || '0';
const pageDepth = data.pageDepth || '1';
const enableDebug = data.enableDebug || false;

// Create metrics object
const metrics = {
  event: eventName,
  timestamp: getTimestamp(),
  traffic_source: trafficSource,
  traffic_medium: trafficMedium,
  campaign_id: campaignId,
  quality_score: qualityScore,
  quality_tier: qualityTier,
  engagement_time: engagementTime,
  page_depth: pageDepth
};

// Debug logging
if (enableDebug) {
  log('M4W Quality Traffic Metrics:', metrics);
}

// Send metrics (example endpoint - should be configured)
const metricsData = JSON.stringify(metrics);
const endpoint = 'https://example.com/collect?data=' + encodeUriComponent(metricsData);

sendPixel(endpoint, data.gtmOnSuccess, data.gtmOnFailure);

___WEB_PERMISSIONS___

{
  "read_data_layer": {
    "keyPatterns": [
      "event",
      "traffic_source",
      "traffic_medium",
      "campaign_id",
      "quality_score",
      "quality_tier",
      "engagement_time",
      "page_depth"
    ]
  },
  "logging": {
    "environments": "debug"
  },
  "send_pixel": {
    "allowedUrls": "any"
  }
}

___TESTS___

[]

___NOTES___

This template tracks quality traffic metrics for M4W campaigns.

Key features:
- Track traffic source and medium
- Measure session quality scores
- Monitor engagement time and page depth
- Classify traffic by quality tier
- Debug mode for testing

Usage:
1. Configure the event name and tracking parameters
2. Set up traffic source and medium variables
3. Define quality scoring logic in your implementation
4. Use quality tier classification to segment traffic
5. Enable debug mode during testing

Version: 1.0
Created: 2025-11-04
