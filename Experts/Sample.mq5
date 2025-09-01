//+------------------------------------------------------------------+
//|                                                   CryptlexEA.mq5 |
//|                  Example Expert Advisor using Cryptlex           |
//+------------------------------------------------------------------+
#include <Cryptlex/LexActivator.mqh>
#include <Cryptlex/LexTypes.mqh>

//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+

int activate()
 {
   int status;
   
   status = CLexActivator::SetLicenseKey("PASTE_LICENCE_KEY");
   if (status != LexStatusCodes::LA_OK)
   {
      Print("Error code: ", status);
      return (INIT_FAILED);
   }
   
   status = CLexActivator::SetActivationMetadata("key1", "value1");
   if (status != LexStatusCodes::LA_OK)
   {
      Print("Error code: ", status);
      return (INIT_FAILED);
   }
   
   status = CLexActivator::ActivateLicense();
   if (status == LexStatusCodes::LA_OK || status == LexStatusCodes::LA_EXPIRED || status == LexStatusCodes::LA_SUSPENDED)
   {
      Print("License activated successfully: ", status, "\n");
   }
   else 
   {
      Print("License activation failed: ", status, "\n");
   }
   
   return(INIT_SUCCEEDED);
 }

int activateTrial()
  {
     int status;
   
     status = CLexActivator::SetTrialActivationMetadata("key1", "value1");
     if (status != LexStatusCodes::LA_OK)
     {
        Print("Error code: ", status);
        return (INIT_FAILED);
     }
   
     status = CLexActivator::ActivateTrial();
     if (status == LexStatusCodes::LA_OK)
     {
        Print("Product activated successfully\n");
     }
     else if (status == LexStatusCodes::LA_TRIAL_EXPIRED)
     {
        Print("Prodcut Trial has expired\n");
     }
     else
     {
        Print("Product trial activation failed: ", status, "\n");
     }
   
     return(INIT_SUCCEEDED);
  }
  
int OnInit()
  {
    int status;

   // status = CLexActivator::SetProductFile("ABSOLUTE_PATH_OF_PRODUCT.DAT_FILE");
   status = CLexActivator::SetProductData("PASTE_CONTENT_OF_PRODUCT.DAT_FILE"");
   if (status != LexStatusCodes::LA_OK)
   {
      Print("Error code = ", status);
      return(INIT_FAILED);
   }

   status = CLexActivator::SetProductId("PASTE_PRODUCT_ID", LA_USER);
   if (status != LexStatusCodes::LA_OK)
   {
      Print("Error code = ", status);
      return(INIT_FAILED);
   }
   
   status = CLexActivator::SetReleaseVersion("1.2.3");
   if (status != LexStatusCodes::LA_OK)
   {
      Print("Error code = ", status);
      return(INIT_FAILED);
   }
    
   status = CLexActivator::IsLicenseGenuine();
   if (status == LexStatusCodes::LA_OK)
   {
      uint expiryDate = 0;
      CLexActivator::GetLicenseExpiryDate(expiryDate);
      int daysLeft = (expiryDate - TimeLocal()) / 86400;
      Print("Days left: ", daysLeft, "\n");
      Print("License is genuinely activated!\n");
   }
   else if (status == LexStatusCodes::LA_EXPIRED)
   {
      Print("License is genuinely activated but has expired!\n");
   }
   else if (status == LexStatusCodes::LA_SUSPENDED)
   {
      Print("License is genuinely activated but has been suspended!\n");
   }
   else if (status == LexStatusCodes::LA_GRACE_PERIOD_OVER)
   {
      Print("License is genuinely activated but grace period is over!\n");
   }
   else
   {
     int trialStatus;
      trialStatus = CLexActivator::IsTrialGenuine();
      if (trialStatus == LexStatusCodes::LA_OK)
      {
         uint trialExpiryDate = 0;
         CLexActivator::GetTrialExpiryDate(trialExpiryDate);
         int daysLeft = (trialExpiryDate - TimeLocal()) / 86400;
         Print("Trial days left: ", daysLeft, "\n");   
      }
      else if (trialStatus == LexStatusCodes::LA_TRIAL_EXPIRED)
      {
         Print("Trial has expired\n");
         
         if (activate() == INIT_FAILED)
         {
            return INIT_FAILED;
         }
      }
      else
      {
         Print("Either trial has not started or has been tampered\n");
         
         if (activateTrial() == INIT_FAILED)
         {
            return INIT_FAILED;
         }
      }
    }  
    return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
//---
   
  }
//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
  {
//---
   
  }
//+------------------------------------------------------------------+

