public class ApexCalloutDemo {
    
    public static void getallObjects(){        
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        
        req.setEndpoint('https://api.restful-api.dev/objects/7');
        req.setMethod('GET');
        
        HttpResponse res = http.send(req);
       
		if(res.getStatusCode() == 200){
            System.debug('Response Body: ' + res.getBody());
        }else{
            System.debug('Error: ' + res.getStatus());
        }
    }

}