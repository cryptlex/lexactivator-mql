#include "LexActivatorNative.mqh"
#include "LexTypes.mqh"
#include "LexStatusCodes.mqh"

#define LA_USER 1u
#define LA_SYSTEM 2u
#define LA_ALL_USERS 3u
#define LA_IN_MEMORY 4u


class CLexActivator {
    public:

    static int SetProductFile(const string filepath) {
        ushort inBuf[];
        StringToShortArray(filepath, inBuf);
        return ::SetProductFile(inBuf);
    }

    static int SetProductData(const string data) {
        ushort inBuf[];
        StringToShortArray(data, inBuf);
        return ::SetProductData(inBuf);
    }

    static int SetProductId(const string productId, uint flags) {
        ushort inBuf[];
        StringToShortArray(productId, inBuf);
        return ::SetProductId(inBuf, flags);
    }

    static int SetDataDirectory(const string directoryPath){
        ushort inBuf[];
        StringToShortArray(directoryPath, inBuf);
        return ::SetDataDirectory(inBuf);
    }

    static int  SetDebugMode(uint enable){
        return ::SetDebugMode(enable);
    }

    static int SetCustomDeviceFingerprint(const string fingerprint) {
        ushort inBuf[];
        StringToShortArray(fingerprint, inBuf);
        return ::SetCustomDeviceFingerprint(inBuf);
    }

    static int SetLicenseKey(const string licenseKey) {
        ushort inBuf[];
        StringToShortArray(licenseKey, inBuf);
        return ::SetLicenseKey(inBuf);
    }

    static int SetLicenseUserCredential(const string email, const string password) {
        ushort inEmail[];
        StringToShortArray(email, inEmail);
        ushort inPassword[];
        StringToShortArray(password, inPassword);
        return ::SetLicenseUserCredential(inEmail, inPassword);
    }

    // static int SetLicneseCallback()

    static int SetActivationLeaseDuration(long leaseDuration) {
        return ::SetActivationLeaseDuration(leaseDuration);
    }

    static int SetActivationMetadata(const string key, const string value) {
        ushort inKey[];
        StringToShortArray(key, inKey);
        ushort inValue[];
        StringToShortArray(value, inValue);
        return ::SetActivationMetadata(inKey, inValue);
    }

    static int SetTrialActivationMetadata(const string key, const string value) {
        ushort inKey[];
        StringToShortArray(key, inKey);
        ushort inValue[];
        StringToShortArray(value, inValue);
        return ::SetTrialActivationMetadata(inKey, inValue);
    }

    static int SetAppVersion(const string appVersion) {
        ushort inBuf[];
        StringToShortArray(appVersion, inBuf);
        return ::SetAppVersion(inBuf);
    }

    static int SetReleaseVersion(const string releaseVersion) {
        ushort inBuf[];
        StringToShortArray(releaseVersion, inBuf);
        return ::SetReleaseVersion(inBuf);
    }

    static int SetReleasePublishedDate(int releasePublishedDate) {
        return ::SetReleasePublishedDate(releasePublishedDate);
    }

    static int SetReleasePlatform(const string releasePlatform) {
        ushort inBuf[];
        StringToShortArray(releasePlatform, inBuf);
        return ::SetReleasePlatform(inBuf);
    }

    static int SetReleaseChannel(const string releaseChannel) {
        ushort inBuf[];
        StringToShortArray(releaseChannel, inBuf);
        return ::SetReleasePlatform(inBuf);
    }

    static int SetOfflineActivationRequestMeterAttributeUses(const string name, int uses) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        return ::SetOfflineActivationRequestMeterAttributeUses(inBuf, uses);
    }

    static int SetNetworkProxy(const string proxy) {
        ushort inBuf[];
        StringToShortArray(proxy, inBuf);
        return ::SetNetworkProxy(inBuf);
    }

    static int SetCryptlexHost(const string host) {
        ushort inBuf[];    
        StringToShortArray(host, inBuf);
        return ::SetCryptlexHost(inBuf);
    }

    static int SetTwoFactorAuthenticationCode(const string twoFactorAuthenticationCode) {
        ushort inBuf[];
        StringToShortArray(twoFactorAuthenticationCode, inBuf);
        return ::SetTwoFactorAuthenticationCode(inBuf);
    }

    static int SetCacheMode(int enable) {
        return ::SetCacheMode(enable);
    }

    static int GetProductMetadata(const string key, string &value) {
        ushort inBuf[];
        StringToShortArray(key, inBuf);
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetProductMetadata(inBuf, outBuf, bufSize);
        if (status == 0) // need to add status codes and exceptions later
            value = ShortArrayToString(outBuf);
        else
            value = "";
        return status;
    }

    static int GetLicenseEntitlementSetName(string &name, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseEntitlementSetName(outBuf, bufSize);
        if (status == 0)
            name = ShortArrayToString(outBuf);
        else
            name = "";
        return status;
    }

    static int GetLicenseEntitlementSetDisplayName(string &displayName, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseEntitlementSetDisplayName(outBuf, bufSize);
        if (status == 0)
            displayName = ShortArrayToString(outBuf);
        else
            displayName = "";
        return status;
    }

    static int GetFeatureEntitlements(FeatureEntitlement &featureEntitlements[]) {
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetFeatureEntitlementsInternal(outBuf, bufSize);
        if (status == 0) {
            string json = ShortArrayToString(outBuf);
            if (false == DeserializeFeatureEntitlements(json, featureEntitlements)) {
                Print("Deserialize FeatureEntitlements failed\n");
            }
        } else {
            ZeroMemory(featureEntitlements);
        }
        return status;
    }
    
    static int GetFeatureEntitlement(const string featureName, FeatureEntitlement &featureEntitlement) {
        ushort inBuf[];
        StringToShortArray(featureName, inBuf);
        ushort outBuf[];
        int bufSize = 1024;
        ArrayResize(outBuf, bufSize);
        int status = ::GetFeatureEntitlementInternal(inBuf, outBuf, bufSize);
        if (status == 0) {
            string json = ShortArrayToString(outBuf);
            if (false == DeserializeFeatureEntitlement(json, featureEntitlement)) {
                Print("Deserialize FeatureEntitlement failed\n");
            }
        } else {
            ZeroMemory(featureEntitlement);
        }
        return status;
    }

    static int GetLicenseMetadata(const string key, string &value) {
        ushort inBuf[];
        StringToShortArray(key, inBuf);
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseMetadata(inBuf, outBuf, bufSize);
        if (status == 0)
            value = ShortArrayToString(outBuf);
        else
            value = "";
        return status;
    }

    static int GetLicenseMeterAttribute(const string name, long &allowedUses, ulong &totalUses, ulong &grossUses) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        int status = ::GetLicenseMeterAttribute(inBuf, allowedUses, totalUses, grossUses);
        if (status == 0) {
            //todo
        }
        return status;
    }

    static int GetLicenseKey(string &licenseKey, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseKey(outBuf, bufSize);
        if (status == 0)
            licenseKey = ShortArrayToString(outBuf);
        else
            licenseKey = "";
        return status;
    }

    // todo: return is not unambiguos, should we just pass ref to int
    static int GetLicenseAllowedActivations(long & allowedActivations) {
        int status = ::GetLicenseAllowedActivations(allowedActivations);
        if (status != 0) {
            allowedActivations = 0; 
         } 
        return status;
    }

    static int GetLicenseTotalActivations(uint &totalActivations) {
        int status = ::GetLicenseTotalActivations(totalActivations);
        if (status != 0) totalActivations = 0; 
        return status;
    }

    static int GetLicenseAllowedDeactivations(long &allowedDeactivations) {
        int status = ::GetLicenseAllowedDeactivations(allowedDeactivations);
        if (status != 0) allowedDeactivations = 0;
        return status;
    }

    static int GetLicenseTotalDeactivations(uint &totalDeactivations) {
        int status = ::GetLicenseTotalDeactivations(totalDeactivations);
        if (status != 0) totalDeactivations = 0; 
        return status;
    }

    static int GetLicenseCreationDate(uint &creationDate) {
        int status = ::GetLicenseCreationDate(creationDate);
        if (status != 0) creationDate = 0;
        return status;
    }

    static int GetLicenseActivationDate(uint &activationDate) {
        int status = ::GetLicenseActivationDate(activationDate);
        if (status != 0) activationDate = 0; 
        return status;
    }

    static int GetActivationCreationDate(uint &activationCreationDate) {
        int status = ::GetActivationCreationDate(activationCreationDate);
        if (status != 0) activationCreationDate = 0; 
        return status;
    }

    static int GetActivationLastSyncedDate(uint &activationLastSyncedDate) {
        int status = ::GetActivationLastSyncedDate(activationLastSyncedDate);
        if (status != 0) activationLastSyncedDate = 0; 
        return status;
    }

    static int GetLicenseExpiryDate(uint &expiryDate) {
        int status = ::GetLicenseExpiryDate(expiryDate);
        if (status != 0) expiryDate = 0;
        return status;
    }

    static int GetLicenseMaintenanceExpiryDate(uint &maintenanceExpiryDate) {
        int status = ::GetLicenseMaintenanceExpiryDate(maintenanceExpiryDate);
        if (status != 0) maintenanceExpiryDate = 0; 
        return status;
    }

    static int GetLicenseMaxAllowedReleaseVersion(string &maxAllowedReleaseVersion, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseMaxAllowedReleaseVersion(outBuf, bufSize);
        if (status == 0)
            maxAllowedReleaseVersion = ShortArrayToString(outBuf);
        else
            maxAllowedReleaseVersion = "";
        return status;
    }

    static int GetLicenseUserEmail(string &email, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseUserEmail(outBuf, bufSize);
        if (status == 0)
            email = ShortArrayToString(outBuf);
        else
            email = "";
        return status;
    }

    static int GetLicenseUserName(string &name, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseUserName(outBuf, bufSize);
        if (status == 0)
            name = ShortArrayToString(outBuf);
        else
            name = "";
        return status;
    }

    static int GetLicenseUserCompany(string &company, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseUserCompany(outBuf, bufSize);
        if (status == 0)
            company = ShortArrayToString(outBuf);
        else
            company = "";
        return status;
    }

    static int GetLicenseUserMetadata(const string key, string &value) {
        ushort inBuf[];
        StringToShortArray(key, inBuf);
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseUserMetadata(inBuf, outBuf, bufSize);
        if (status == 0)
            value = ShortArrayToString(outBuf);
        else
            value = "";
        return status;
    }

    static int GetLicenseOrganizationName(string &organizationName, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseOrganizationName(outBuf, bufSize);
        if (status == 0)
            organizationName = ShortArrayToString(outBuf);
        else
            organizationName = "";
        return status;
    }

    static int GetLicenseOrganizationAddress(OrganizationAddress &organizationAddress) {
        ushort outBuf[];
        int bufSize = 1024;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseOrganizationAddressInternal(outBuf, bufSize);
        if (status == 0) {
            string json = ShortArrayToString(outBuf);
            if (false == DeserializeOrganizationAddress(json, organizationAddress)) {
                Print("Deserialize organizationAddress failed\n");
            }
        } else {
            ZeroMemory(organizationAddress);
        }
        return status;
    }
    static int GetUserLicenses(UserLicense &userLicenses[]) {
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetUserLicensesInternal(outBuf, bufSize);
        if (status == 0) {
            string json = ShortArrayToString(outBuf);
            if (false == DeserializeUserLicenses(json, userLicenses)) {
                Print("Deserialize UserLicenses failed\n");
            }
        } else {
            ZeroMemory(userLicenses);
        }
        return status;
    }

    static int GetLicenseType(string &licenseType, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLicenseType(outBuf, bufSize);
        if (status == 0)
            licenseType = ShortArrayToString(outBuf);
        else
            licenseType = "";
        return status;
    }

    static int GetActivationId(string &id, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetActivationId(outBuf, bufSize);
        if (status == 0)
            id = ShortArrayToString(outBuf);
        else
            id = "";
        return status;
    }

    static int GetActivationMetadata(const string key, string &value) {
        ushort inBuf[];
        StringToShortArray(key, inBuf);
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetActivationMetadata(inBuf, outBuf, bufSize);
        if (status == 0)
            value = ShortArrayToString(outBuf);
        else
            value = "";
        return status;
    }

    static int GetActivationMode(string &initialMode, string &currentMode) {
        ushort initialBuf[];
        int initialBufSize = 256;
        ArrayResize(initialBuf, initialBufSize);
        ushort currentBuf[];
        int currentBufSize = 256;
        ArrayResize(currentBuf, currentBufSize);
        int status = ::GetActivationMode(initialBuf, initialBufSize, currentBuf, currentBufSize);
        if (status == 0) {
            initialMode = ShortArrayToString(initialBuf);
            currentMode = ShortArrayToString(currentBuf);
        } else {
            initialMode = "";
            currentMode = "";
        }
        return status;
    }

    static int GetActivationMeterAttributeUses(const string name, uint &uses) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        int status = ::GetActivationMeterAttributeUses(inBuf, uses);
        if (status != 0) uses = 0;
        return status;
    }

    static int GetServerSyncGracePeriodExpiryDate(uint &expiryDate) {
        int status = ::GetServerSyncGracePeriodExpiryDate(expiryDate);
        if (status != 0) expiryDate = 0;
        return status;
    }

    static int GetTrialActivationMetadata(const string key, string &value) {
        ushort inBuf[];
        StringToShortArray(key, inBuf);
        ushort outBuf[];
        int bufSize = 4096;
        ArrayResize(outBuf, bufSize);
        int status = ::GetTrialActivationMetadata(inBuf, outBuf, bufSize);
        if (status == 0)
            value = ShortArrayToString(outBuf);
        else
            value = "";
        return status;
    }

    static int GetTrialExpiryDate(uint &trialExpiryDate) {
        int status = ::GetTrialExpiryDate(trialExpiryDate);
        if (status != 0) trialExpiryDate = 0; 
        return status;
    }

    static int GetTrialId(string &trialId, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetTrialId(outBuf, bufSize);
        if (status == 0)
            trialId = ShortArrayToString(outBuf);
        else
            trialId = "";
        return status;
    }

    static int GetLocalTrialExpiryDate(uint &trialExpiryDate) {
        int status = ::GetLocalTrialExpiryDate(trialExpiryDate);
        if (status != 0) trialExpiryDate = 0;
        return status;
    }

    static int GetLibraryVersion(string &libraryVersion, uint length) {
        ushort outBuf[];
        int bufSize = 256;
        ArrayResize(outBuf, bufSize);
        int status = ::GetLibraryVersion(outBuf, bufSize);
        if (status == 0)
            libraryVersion = ShortArrayToString(outBuf);
        else
            libraryVersion = "";
        return status;
    }
// todo
    //static int CheckForReleaseUpdate() {}

    static int AuthenticateUser(const string email, const string password) {
        ushort inEmail[];
        StringToShortArray(email, inEmail);
        ushort inPassword[];
        StringToShortArray(password, inPassword);
        return ::AuthenticateUser(inEmail, inPassword);
    }

    static int AuthenticateUserWithIdToken(const string idToken) {
        ushort inBuf[];
        StringToShortArray(idToken, inBuf);
        return ::AuthenticateUserWithIdToken(inBuf);
    }

    static int ActivateLicense() {
        // todo: add status codes
        return ::ActivateLicense();
    }

    static int ActivateLicenseOffline(const string filePath) {
        ushort inBuf[];
        StringToShortArray(filePath, inBuf);
        return ::ActivateLicenseOffline(inBuf);
    }

    static int GenerateOfflineActivationRequest(const string filePath) {
        ushort inBuf[];
        StringToShortArray(filePath, inBuf);
        return ::GenerateOfflineActivationRequest(inBuf);
    }

    static int DeactivateLicense() {
        return ::DeactivateLicense();
    }

    static int GenerateOfflineDeactivationRequest(const string filePath) {
        ushort inBuf[];
        StringToShortArray(filePath, inBuf);
        return ::GenerateOfflineDeactivationRequest(inBuf);
    }

    static int IsLicenseGenuine() {
        return ::IsLicenseGenuine();
    }

    static int IsLicenseValid() {
        return ::IsLicenseValid();
    }

    static int ActivateTrial() {
        return ::ActivateTrial();
    }

    static int ActivateTrialOffline(const string filePath) {
        ushort inBuf[];
        StringToShortArray(filePath, inBuf);
        return ::ActivateTrialOffline(inBuf);
    }

    static int GenerateOfflineTrialActivationRequest(const string filePath) {
        ushort inBuf[];
        StringToShortArray(filePath, inBuf);
        return ::GenerateOfflineTrialActivationRequest(inBuf);
    }

    static int IsTrialGenuine() {
        return ::IsTrialGenuine();
    }

    static int ActivateLocalTrial(uint trialLength) {
        return ::ActivateLocalTrial(trialLength);
    }

    static int IsLocalTrialGenuine() {
        return ::IsLocalTrialGenuine();
    }

    static int ExtendLocalTrial(uint trialExtensionLength) {
        return ::ExtendLocalTrial(trialExtensionLength);
    }

    static int IncrementActivationMeterAttributeUses(const string name, uint increment) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        return ::IncrementActivationMeterAttributeUses(inBuf, increment);
    }

    static int DecrementActivationMeterAttributeUses(const string name, uint decrement) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        return ::DecrementActivationMeterAttributeUses(inBuf, decrement);
    }

    static int ResetActivationMeterAttributeUses(const string name) {
        ushort inBuf[];
        StringToShortArray(name, inBuf);
        return ::ResetActivationMeterAttributeUses(inBuf);
    }

    static int Reset() {
        return ::Reset();
    }
};