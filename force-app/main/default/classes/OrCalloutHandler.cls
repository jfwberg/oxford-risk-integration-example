public with sharing class OrCalloutHandler {

    /**
     * @description Method to execute an API callout to get the clients details
     *              for an existing client
     * @param clientId the Oxford Risk Client Id
     * @return      The API success response
     */
    public static String getClientDetailsResponse(String clientId){

        // Setup callout
        utl.Rst callout = new utl.Rst(OrConstant.NAMED_CREDENTIAL_NAME, false)
            .setMockResponseIdentifier(OrConstant.MCK_CLIENT_RESPONSE)
            .setEndpoint('/clients?ref=' + clientId)
            .setHandleSfEndpoint(false)
            .setHandleSfResponse(false)
            .call()
        ;

        // Handle the callout
        return handleResponse(callout);
    }


    /**
     * @description Method to execute an API callout to get the clients details
     *              for an existing client
     * @param clientId the Oxford Risk Client Id
     * @return      The API success response
     */
    public static String getClientAnalysesResponse(String clientId){

        // Setup callout
        utl.Rst callout = new utl.Rst(OrConstant.NAMED_CREDENTIAL_NAME, false)
            .setMockResponseIdentifier(OrConstant.MCK_CLIENT_ANALYSES)
            .setEndpoint('/clients/' + clientId + '/availableAnalyses')
            .setHandleSfEndpoint(false)
            .setHandleSfResponse(false)
            .call()
        ;

        // Handle the callout
        return handleResponse(callout);
    }


    /**
     * @description Method to execute an API callout to get the clients details
     *              for an existing client
     * @param clientId the Oxford Risk Client Id
     * @return      The API success response
     */
    public static String getClientAnalysesResponse(String clientId, String analysesType){

        // Setup callout
        utl.Rst callout = new utl.Rst(OrConstant.NAMED_CREDENTIAL_NAME, false)
            .setMockResponseIdentifier(OrConstant.MCK_CLIENT_ANALYSES_DETAIL)
            .setEndpoint('/clients/' + clientId + '/analyses/' + analysesType)
            .setHandleSfEndpoint(false)
            .setHandleSfResponse(false)
            .call()
        ;

        // Handle the callout
        return handleResponse(callout);
    }


    /**
     * @description Method to handle the API response
     */
    private static String handleResponse(utl.Rst callout){
        switch on callout.getResponse().getStatusCode() {
            when  200{
                return callout.getResponse().getBody();
            }
            when 404{
                throw new StringException('Endpoint not found: ' + callout.getRequest().getEndpoint());
            }
            when else {
                try{
                    // Parse the error response
                    Map<String,Object> response = (Map<String,Object>) JSON.deserializeUntyped(callout.getResponse().getBody());

                    // If the error response does not contain message throw the generic error
                    throw new StringException(
                        response.containsKey('message') ?
                        String.valueOf(response.get('message')) :
                        'Unknown API Error JSON Format: ' + callout.getResponse().getBody()
                    );
                }catch(JSONException e){
                    throw new StringException('Unknown API response: ' + callout.getResponse().getBody());
                } 
            }
        }
    }
}