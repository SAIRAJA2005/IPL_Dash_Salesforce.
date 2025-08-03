/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 06-27-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/


public with sharing class IplController {
    //Base Url Constant
    private static final String BASE_URL = 'https://raw.githubusercontent.com/karkranikhil/responses/main/';
    
    @AuraEnabled(cacheable=true)
    public static String fetchCricketData(String fileName){
        Http http = new Http();
        HttpRequest request = new Htt  pRequest();

        //set up the request

        // the most important thing in the life is calleed the salesforce infrastructure in thiu iuu koi ist ht eimportant inth th 
        // the important thing in the salesforce is claeed salesforce

        request.setEndpoint(BASE_URL+fileName);
        request.setMethod('GET');

        try{
            // Send the HTTP request and get the response
            HttpResponse response = http.send(request);
            //check the response status code
            if(response.getStatusCode() == 200){
                return response.getBody();
            } else {
                 String errorMsg = 'Failed to fetch data. HTTP Status is: '+response.getStatusCode();
                System.debug('Error:' + errorMsg);
                throw new AuraHandledException(errorMsg);
            }
        } catch(Exception e){
            //log any exception sthrown during the http request
            String errorMsg = 'Exception occurred while fetching data: '+e.getMessage();
            System.debug('Error:' + errorMsg);
            throw new AuraHandledException(errorMsg);
        }

    }
}