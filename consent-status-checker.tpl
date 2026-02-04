___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Consent status information (M4W)",
  "description": "Returns the current status of the selected consent as the value used by Google (denied / granted)\n\nVrátí aktuální stav vybraného souhlasu  jako hodnotu použivanou google (denied  / granted)",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "consentType",
    "displayName": "Variable Name",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "ad_storage",
        "displayValue": "ad_storage (Marketing cookie status)"
      },
      {
        "value": "analytics_storage",
        "displayValue": "analytics_storage (Analytics cookie status)"
      },
      {
        "value": "ad_user_data",
        "displayValue": "ad_user_data (User data cookie status)"
      },
      {
        "value": "ad_personalization",
        "displayValue": "ad_personalization (Personalization cookie status)"
      },
      {
        "value": "security_storage",
        "displayValue": "security_storage (Security cookie status)"
      },
      {
        "value": "personalization_storage",
        "displayValue": "personalization_storage (personalization cookie status)"
      },
      {
        "value": "functional_storage",
        "displayValue": "functional_storage (Functional cookie status)"
      }
    ],
    "simpleValueType": true,
    "help": "ad_storage | analytics_storage | ad_user_data | ad_personalization...",
    "defaultValue": "denied",
    "valueUnit": "cookie",
    "clearOnCopy": false,
    "alwaysInSummary": true
  },
  {
    "type": "CHECKBOX",
    "name": "checkboxAd",
    "checkboxText": "Take value \"ad_storage\"",
    "simpleValueType": true,
    "help": "If checked, it takes values from the ad_storage variable.",
    "clearOnCopy": false,
    "defaultValue": "False",
    "alwaysInSummary": true,
    "enablingConditions": [
      {
        "paramName": "consentType",
        "paramValue": "ad_user_data",
        "type": "EQUALS"
      },
      {
        "paramName": "consentType",
        "paramValue": "ad_personalization",
        "type": "EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const isConsentGranted = require('isConsentGranted');

// Fallback pro případ neplatného nebo chybějícího consentType
if (typeof data.consentType !== 'string' || !data.consentType.trim()) {
  return 'denied';
}

// Příprava typu souhlasu, který se bude vyhodnocovat
let typeToCheck = data.consentType.trim();

// Pokud se jedná o "ad_user_data" nebo "ad_personalization"
// a je zaškrtnutý checkbox (data.checkboxAd == true)
// a typ není dostupný (nepřístupný nebo neudělený),
// → použije se ad_storage jako náhradní zdroj
if (
  (typeToCheck === 'ad_user_data' || typeToCheck === 'ad_personalization') &&
  data.checkboxAd === true &&
  !isConsentGranted(typeToCheck)
) {
  typeToCheck = 'ad_storage';
}

// Výsledek jako text: "granted" nebo "denied"
return isConsentGranted(typeToCheck) ? 'granted' : 'denied';


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functional_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Created by Signals.cz
10/2021
