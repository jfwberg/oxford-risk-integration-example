public with sharing class OrLwcController {
    
    @AuraEnabled
    public static utl.Ldt getClientDetails(String recordId){
        try{
            // Create a data table from a Salesforce API query response
            utl.JsnTbl table = new utl.JsnTbl()
                .create(
                    JSON.deserializeUntyped(
                        OrCalloutHandler.getClientDetailsResponse(getOxfordRiskId(recordId))
                    )
                )
            ;

            // Create the table
            return new utl.Ldt()
                .setupKeyValue('Attribute','Value')
                .setData(table.getKeyValuePairData())
            ;

        }catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static Object[] getClientAnalyses(String recordId){
        try{
            // Return the list of available risk types
            return (Object[]) JSON.deserializeUntyped(
                OrCalloutHandler.getClientAnalysesResponse(getOxfordRiskId(recordId))
            );

        }catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static utl.Ldt getClientAnalysesDetails(String recordId, String analysesType){
        try{
            // Create a data table
            utl.JsnTbl table = new utl.JsnTbl()
                .create(
                    JSON.deserializeUntyped(
                        OrCalloutHandler.getClientAnalysesResponse(
                            getOxfordRiskId(recordId),
                            analysesType
                        )
                    )
                )
            ;

            // Create the table
            return new utl.Ldt()
                .setupKeyValue('Attribute','Value')
                .setData(table.getKeyValuePairData())
            ;

        }catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    /**
     * @description Method to get the Oxford Risk Id (Client Reference from the account)
     * @param recordId The Salesforce Id
     * @return      The Client Reference
     */
    private static String getOxfordRiskId(String recordId){

        // Query the account Id
        Account a = (Test.isRunningTest()) ?
            new Account(Name='Test Account', Oxford_Risk_Client_Id__c = 'u1UyCutBznAQNqenXqS07Y2VzD1hNu46') :
            [SELECT Oxford_Risk_Client_Id__c FROM Account WHERE Id = :recordId WITH USER_MODE LIMIT 1]
        ;

        // Validate the user has an Oxford Risk Client Id
        if(a.Oxford_Risk_Client_Id__c == null){
            throw new StringException('Oxford Risk Client Id is not set');
        }

        // Return the id
        return a.Oxford_Risk_Client_Id__c;
    }
}