#ifndef __STATUS_CODES_MQH__
#define __STATUS_CODES_MQH__

class LexStatusCodes {
    public :
    
    // Success codes
    static const int LA_OK;
    static const int LA_FAIL;
    
    // License status codes
    static const int LA_EXPIRED;
    static const int LA_SUSPENDED;
    static const int LA_GRACE_PERIOD_OVER;
    
    // Trial status codes
    static const int LA_TRIAL_EXPIRED;
    static const int LA_LOCAL_TRIAL_EXPIRED;
    
    // Release update codes
    static const int LA_RELEASE_UPDATE_AVAILABLE;
    static const int LA_RELEASE_NO_UPDATE_AVAILABLE; // deprecated
    static const int LA_RELEASE_UPDATE_NOT_AVAILABLE;
    static const int LA_RELEASE_UPDATE_AVAILABLE_NOT_ALLOWED;
    
    // Error codes
    static const int LA_E_FILE_PATH;
    static const int LA_E_PRODUCT_FILE;
    static const int LA_E_PRODUCT_DATA;
    static const int LA_E_PRODUCT_ID;
    static const int LA_E_SYSTEM_PERMISSION;
    static const int LA_E_FILE_PERMISSION;
    static const int LA_E_WMIC;
    static const int LA_E_TIME;
    static const int LA_E_INET;
    static const int LA_E_NET_PROXY;
    static const int LA_E_HOST_URL;
    static const int LA_E_BUFFER_SIZE;
    static const int LA_E_APP_VERSION_LENGTH;
    static const int LA_E_REVOKED;
    static const int LA_E_LICENSE_KEY;
    static const int LA_E_LICENSE_TYPE;
    static const int LA_E_OFFLINE_RESPONSE_FILE;
    static const int LA_E_OFFLINE_RESPONSE_FILE_EXPIRED;
    static const int LA_E_ACTIVATION_LIMIT;
    static const int LA_E_ACTIVATION_NOT_FOUND;
    static const int LA_E_DEACTIVATION_LIMIT;
    static const int LA_E_TRIAL_NOT_ALLOWED;
    static const int LA_E_TRIAL_ACTIVATION_LIMIT;
    static const int LA_E_MACHINE_FINGERPRINT;
    static const int LA_E_METADATA_KEY_LENGTH;
    static const int LA_E_METADATA_VALUE_LENGTH;
    static const int LA_E_ACTIVATION_METADATA_LIMIT;
    static const int LA_E_TRIAL_ACTIVATION_METADATA_LIMIT;
    static const int LA_E_METADATA_KEY_NOT_FOUND;
    static const int LA_E_TIME_MODIFIED;
    static const int LA_E_RELEASE_VERSION_FORMAT;
    static const int LA_E_AUTHENTICATION_FAILED;
    static const int LA_E_METER_ATTRIBUTE_NOT_FOUND;
    static const int LA_E_METER_ATTRIBUTE_USES_LIMIT_REACHED;
    static const int LA_E_CUSTOM_FINGERPRINT_LENGTH;
    static const int LA_E_PRODUCT_VERSION_NOT_LINKED;
    static const int LA_E_FEATURE_FLAG_NOT_FOUND;
    static const int LA_E_RELEASE_VERSION_NOT_ALLOWED;
    static const int LA_E_RELEASE_PLATFORM_LENGTH;
    static const int LA_E_RELEASE_CHANNEL_LENGTH;
    static const int LA_E_VM;
    static const int LA_E_COUNTRY;
    static const int LA_E_IP;
    static const int LA_E_CONTAINER;
    static const int LA_E_RELEASE_VERSION;
    static const int LA_E_RELEASE_PLATFORM;
    static const int LA_E_RELEASE_CHANNEL;
    static const int LA_E_USER_NOT_AUTHENTICATED;
    static const int LA_E_TWO_FACTOR_AUTHENTICATION_CODE_MISSING;
    static const int LA_E_TWO_FACTOR_AUTHENTICATION_CODE_INVALID;
    static const int LA_E_RATE_LIMIT;
    static const int LA_E_SERVER;
    static const int LA_E_CLIENT;
    static const int LA_E_ACCOUNT_ID;
    static const int LA_E_LOGIN_TEMPORARILY_LOCKED;
    static const int LA_E_AUTHENTICATION_ID_TOKEN_INVALID;
    static const int LA_E_OIDC_SSO_NOT_ENABLED;
    static const int LA_E_USERS_LIMIT_REACHED;
    static const int LA_E_OS_USER;
    static const int LA_E_INVALID_PERMISSION_FLAG;
    static const int LA_E_FREE_PLAN_ACTIVATION_LIMIT_REACHED;
    static const int LA_E_FEATURE_ENTITLEMENTS_INVALID;
    static const int LA_E_FEATURE_ENTITLEMENT_NOT_FOUND;
    static const int LA_E_ENTITLEMENT_SET_NOT_LINKED;
    static const int LA_E_LICENSE_NOT_EFFECTIVE;
};

// Definitions
const int LexStatusCodes::LA_OK = 0;
const int LexStatusCodes::LA_FAIL = 1;
const int LexStatusCodes::LA_EXPIRED = 20;
const int LexStatusCodes::LA_SUSPENDED = 21;
const int LexStatusCodes::LA_GRACE_PERIOD_OVER = 22;
const int LexStatusCodes::LA_TRIAL_EXPIRED = 25;
const int LexStatusCodes::LA_LOCAL_TRIAL_EXPIRED = 26;
const int LexStatusCodes::LA_RELEASE_UPDATE_AVAILABLE = 30;
const int LexStatusCodes::LA_RELEASE_NO_UPDATE_AVAILABLE = 31; // deprecated
const int LexStatusCodes::LA_RELEASE_UPDATE_NOT_AVAILABLE = 31;
const int LexStatusCodes::LA_RELEASE_UPDATE_AVAILABLE_NOT_ALLOWED = 32;
const int LexStatusCodes::LA_E_FILE_PATH = 40;
const int LexStatusCodes::LA_E_PRODUCT_FILE = 41;
const int LexStatusCodes::LA_E_PRODUCT_DATA = 42;
const int LexStatusCodes::LA_E_PRODUCT_ID = 43;
const int LexStatusCodes::LA_E_SYSTEM_PERMISSION = 44;
const int LexStatusCodes::LA_E_FILE_PERMISSION = 45;
const int LexStatusCodes::LA_E_WMIC = 46;
const int LexStatusCodes::LA_E_TIME = 47;
const int LexStatusCodes::LA_E_INET = 48;
const int LexStatusCodes::LA_E_NET_PROXY = 49;
const int LexStatusCodes::LA_E_HOST_URL = 50;
const int LexStatusCodes::LA_E_BUFFER_SIZE = 51;
const int LexStatusCodes::LA_E_APP_VERSION_LENGTH = 52;
const int LexStatusCodes::LA_E_REVOKED = 53;
const int LexStatusCodes::LA_E_LICENSE_KEY = 54;
const int LexStatusCodes::LA_E_LICENSE_TYPE = 55;
const int LexStatusCodes::LA_E_OFFLINE_RESPONSE_FILE = 56;
const int LexStatusCodes::LA_E_OFFLINE_RESPONSE_FILE_EXPIRED = 57;
const int LexStatusCodes::LA_E_ACTIVATION_LIMIT = 58;
const int LexStatusCodes::LA_E_ACTIVATION_NOT_FOUND = 59;
const int LexStatusCodes::LA_E_DEACTIVATION_LIMIT = 60;
const int LexStatusCodes::LA_E_TRIAL_NOT_ALLOWED = 61;
const int LexStatusCodes::LA_E_TRIAL_ACTIVATION_LIMIT = 62;
const int LexStatusCodes::LA_E_MACHINE_FINGERPRINT = 63;
const int LexStatusCodes::LA_E_METADATA_KEY_LENGTH = 64;
const int LexStatusCodes::LA_E_METADATA_VALUE_LENGTH = 65;
const int LexStatusCodes::LA_E_ACTIVATION_METADATA_LIMIT = 66;
const int LexStatusCodes::LA_E_TRIAL_ACTIVATION_METADATA_LIMIT = 67;
const int LexStatusCodes::LA_E_METADATA_KEY_NOT_FOUND = 68;
const int LexStatusCodes::LA_E_TIME_MODIFIED = 69;
const int LexStatusCodes::LA_E_RELEASE_VERSION_FORMAT = 70;
const int LexStatusCodes::LA_E_AUTHENTICATION_FAILED = 71;
const int LexStatusCodes::LA_E_METER_ATTRIBUTE_NOT_FOUND = 72;
const int LexStatusCodes::LA_E_METER_ATTRIBUTE_USES_LIMIT_REACHED = 73;
const int LexStatusCodes::LA_E_CUSTOM_FINGERPRINT_LENGTH = 74;
const int LexStatusCodes::LA_E_PRODUCT_VERSION_NOT_LINKED = 75;
const int LexStatusCodes::LA_E_FEATURE_FLAG_NOT_FOUND = 76;
const int LexStatusCodes::LA_E_RELEASE_VERSION_NOT_ALLOWED = 77;
const int LexStatusCodes::LA_E_RELEASE_PLATFORM_LENGTH = 78;
const int LexStatusCodes::LA_E_RELEASE_CHANNEL_LENGTH = 79;
const int LexStatusCodes::LA_E_VM = 80;
const int LexStatusCodes::LA_E_COUNTRY = 81;
const int LexStatusCodes::LA_E_IP = 82;
const int LexStatusCodes::LA_E_CONTAINER = 83;
const int LexStatusCodes::LA_E_RELEASE_VERSION = 84;
const int LexStatusCodes::LA_E_RELEASE_PLATFORM = 85;
const int LexStatusCodes::LA_E_RELEASE_CHANNEL = 86;
const int LexStatusCodes::LA_E_USER_NOT_AUTHENTICATED = 87;
const int LexStatusCodes::LA_E_TWO_FACTOR_AUTHENTICATION_CODE_MISSING = 88;
const int LexStatusCodes::LA_E_TWO_FACTOR_AUTHENTICATION_CODE_INVALID = 89;
const int LexStatusCodes::LA_E_RATE_LIMIT = 90;
const int LexStatusCodes::LA_E_SERVER = 91;
const int LexStatusCodes::LA_E_CLIENT = 92;
const int LexStatusCodes::LA_E_ACCOUNT_ID = 93;
const int LexStatusCodes::LA_E_LOGIN_TEMPORARILY_LOCKED = 100;
const int LexStatusCodes::LA_E_AUTHENTICATION_ID_TOKEN_INVALID = 101;
const int LexStatusCodes::LA_E_OIDC_SSO_NOT_ENABLED = 102;
const int LexStatusCodes::LA_E_USERS_LIMIT_REACHED = 103;
const int LexStatusCodes::LA_E_OS_USER = 104;
const int LexStatusCodes::LA_E_INVALID_PERMISSION_FLAG = 105;
const int LexStatusCodes::LA_E_FREE_PLAN_ACTIVATION_LIMIT_REACHED = 106;
const int LexStatusCodes::LA_E_FEATURE_ENTITLEMENTS_INVALID = 107;
const int LexStatusCodes::LA_E_FEATURE_ENTITLEMENT_NOT_FOUND = 108;
const int LexStatusCodes::LA_E_ENTITLEMENT_SET_NOT_LINKED = 109;
const int LexStatusCodes::LA_E_LICENSE_NOT_EFFECTIVE = 110;

#endif