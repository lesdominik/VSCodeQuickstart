@RestResource(urlMapping='/webinars/*')
global class MyRESTService {
    
    @HttpGet
    global static void getWebinars() {
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        String webinarIds = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        
        if (String.isEmpty(webinarIds)) {
            Webinar_c webinars = [SELECT Id, Name, Description__c FROM Webinar__c];

            if (webinars == null) {
                res.statusCode = 404;
                res.responseBody = Blob.valueOf('Webinars not found');
                return;
            }

            res.statusCode = 200;
            res.responseBody = Blob.valueOf(JSON.serialize(webinars));
            return;
        }

        Webinar__c webinar = [SELECT Id, Name, Description__c FROM Webinar__c WHERE Id = :webinarIds];

        if (webinar == null) {
            res.statusCode = 404;
            res.responseBody = Blob.valueOf('Webinar not found');
            return;
        }

        res.statusCode = 200;
        res.responseBody = Blob.valueOf(JSON.serialize(webinar));
    }

    @HttpPost
    global static void post() {

    }

    @HttpDelete
    global static deleteData() {

    }
}