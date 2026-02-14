@RestResource(urlMapping='/getCaseInfo/*')
global class MyFirstWebService {

    @HttpGet
    global static Case getCase(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        String urlId = req.requestURI.subString(req.requestURI.lastIndexof('/')+1);
        Case Id =[SELECT ID,ContactId,status from Case where Id=: urlId];
        return Id;
    }
}