#ifndef __LEX_TYPES_MQH__
#define __LEX_TYPES_MQH__

#include "JAson.mqh"

struct ReleaseFile {
    int    Size;
    int    Downloads;
    bool   Secured;
    string Id;
    string Name;
    string Url;
    string Extension;
    string Checksum;
    string ReleaseId;
    string CreatedAt;
    string UpdatedAt;
};

struct Metadata {
   string Key;
   string Value;
};

struct Release {
    int TotalFiles;
    bool IsPrivate;
    bool Published;
    string Id;
    string CreatedAt;
    string UpdatedAt;
    string Name;
    string Channel;
    string Version;
    string Notes;
    string PublishedAt;
    string ProductId;
    string Platforms[];
    ReleaseFile Files[];
};

struct OrganizationAddress {
    string AddressLine1;
    string AddressLine2;
    string City;
    string State;
    string Country;
    string PostalCode;
};

struct FeatureEntitlement {
    string FeatureName;
    string FeatureDisplayName;
    string Value;
};

struct UserLicense {
    // The allowed activations of the license. A value of -1 indicates unlimited number of activations.
    long AllowedActivations;
    
    // The allowed activations of the license. A value of -1 indicates unlimited number of deactivations.
    long AllowedDeactivations;
    
    // The license key.
    string Key;
    
    // The license type (node-locked or hosted-floating).
    string Type;
    
    // The license metadata.
    Metadata Metadata[];
};

bool DeserializeMetadata(const string jsonText, Metadata &result)
{
   CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.Key = root.HasKey("key") ? root["key"].ToStr() : "";
    result.Value = root.HasKey("value") ? root["value"].ToStr() : "";

    return true;
}

bool DeserializeFeatureEntitlement(const string jsonText, FeatureEntitlement &result) {
    CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.FeatureName = root.HasKey("featureName") ? root["featureName"].ToStr() : "";
    result.FeatureDisplayName = root.HasKey("featureDisplayName") ? root["featureDisplayName"].ToStr() : "";
    result.Value = root.HasKey("value") ? root["value"].ToStr() : "";

    return true;
}

bool DeserializeReleaseFile(const string jsonText, ReleaseFile &result) {
    CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.Size = root.HasKey("size") ? root["size"].ToInt() : 0;
    result.Downloads = root.HasKey("downloads") ? root["downloads"].ToInt() : 0;
    result.Secured = root.HasKey("secured") ? root["secured"].ToBool() : false;
    result.Id = root.HasKey("id") ? root["id"].ToStr() : "";
    result.Name = root.HasKey("name") ? root["name"].ToStr() : "";
    result.Url = root.HasKey("url") ? root["url"].ToStr() : "";
    result.Extension = root.HasKey("extension") ? root["extension"].ToStr() : "";
    result.Checksum = root.HasKey("checksum") ? root["checksum"].ToStr() : "";
    result.ReleaseId = root.HasKey("releaseId") ? root["releaseId"].ToStr() : "";
    result.CreatedAt = root.HasKey("createdAt") ? root["createdAt"].ToStr() : "";
    result.UpdatedAt = root.HasKey("updatedAt") ? root["updatedAt"].ToStr() : "";

    return true;
}

bool DeserializeOrganizationAddress(const string jsonText, OrganizationAddress &result) {
    CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.AddressLine1 = root.HasKey("addressLine1") ? root["addressLine1"].ToStr() : "";
    result.AddressLine2 = root.HasKey("addressLine2") ? root["addressLine2"].ToStr() : "";
    result.City = root.HasKey("city") ? root["city"].ToStr() : "";
    result.State = root.HasKey("state") ? root["state"].ToStr() : "";
    result.Country = root.HasKey("country") ? root["country"].ToStr() : "";
    result.PostalCode = root.HasKey("postalCode") ? root["postalCode"].ToStr() : "";

    return true;
}

bool DeserializeRelease(const string jsonText, Release &result) {
    CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.TotalFiles = root.HasKey("totalFiles") ? root["totalFiles"].ToInt() : 0;
    result.IsPrivate = root.HasKey("isPrivate") ? root["isPrivate"].ToBool() : false;
    result.Published = root.HasKey("published") ? root["published"].ToBool() : false;
    result.Id = root.HasKey("id") ? root["id"].ToStr() : "";
    result.CreatedAt = root.HasKey("createdAt") ? root["createdAt"].ToStr() : "";
    result.UpdatedAt = root.HasKey("updatedAt") ? root["updatedAt"].ToStr() : "";
    result.Name = root.HasKey("name") ? root["name"].ToStr() : "";
    result.Channel = root.HasKey("channel") ? root["channel"].ToStr() : "";
    result.Version = root.HasKey("version") ? root["version"].ToStr() : "";
    result.Notes = root.HasKey("notes") ? root["notes"].ToStr() : "";
    result.PublishedAt = root.HasKey("publishedAt") ? root["publishedAt"].ToStr() : "";
    result.ProductId = root.HasKey("productId") ? root["productId"].ToStr() : "";

    if (root.HasKey("platforms") && root["platforms"].IsArray()) {
        CJAVal platforms = root["platforms"];
        int platformCount = platforms.Size();
        ArrayResize(result.Platforms, platformCount);
        for (int i = 0; i < platformCount; i++) {
            result.Platforms[i] = platforms[i].ToStr();
        }
    }

    if (root.HasKey("files") && root["files"].IsArray()) {
        CJAVal files = root["files"];
        int fileCount = files.Size();
        ArrayResize(result.Files, fileCount);
        for (int i = 0; i < fileCount; i++) {
            DeserializeReleaseFile(files[i].Serialize() , result.Files[i]);
        }
    }

    return true;
}

bool DeserializeUserLicense(const string jsonText, UserLicense &result) {
    CJAVal root;
    if (!root.Deserialize(jsonText) || !root.IsObject()) {
        return false;
    }

    result.AllowedActivations = root.HasKey("allowedActivations") ? root["allowedActivations"].ToInt() : -1;
    result.AllowedDeactivations = root.HasKey("allowedDeactivations") ? root["allowedDeactivations"].ToInt() : -1;
    result.Key = root.HasKey("key") ? root["key"].ToStr() : "";
    result.Type = root.HasKey("type") ? root["type"].ToStr() : "";

    if (root.HasKey("metadata") && root["metadata"].IsArray()) {
        CJAVal metadata = root["metadata"];
        int metadataCount = metadata.Size();
        ArrayResize(result.Metadata, metadataCount);
        for (int i = 0; i < metadataCount; i++) {
            DeserializeMetadata(metadata[i].Serialize(), result.Metadata[i]);
        }
    }

    return true;
}

bool DeserializeFeatureEntitlements(const string jsonText, FeatureEntitlement &result[]) {
    CJAVal root;
    if( !root.Deserialize(jsonText) || !root.IsArray()) {
        return false;
    }

    int count = root.Size();
    ArrayResize(result, count);
    for (int i = 0; i < count; i++) {
        DeserializeFeatureEntitlement(root[i].Serialize(), result[i]);
    }

    return true;
}

bool DeserializeUserLicenses(const string jsonText, UserLicense &result[]) {
    CJAVal root;
    if( !root.Deserialize(jsonText) || !root.IsArray()) {
        return false;
    }
    int count = root.Size();
    ArrayResize(result, count);
    for (int i = 0; i < count; i++) {
        DeserializeUserLicense(root[i].Serialize(), result[i]);
    }

    return true;
}


#endif // __LEX_TYPES_MQH__
