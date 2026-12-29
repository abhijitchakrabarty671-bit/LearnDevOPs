public class SearchMoviebyOMDBApi 
{
    public static string movieEndPointkey = system.label.MovieFreeApi;
    
    @AuraEnabled(cacheable=true)
  Public static Map<String,Object> getmovies(string movieName, String searchType,String pageNumber)
  {
      http h = new http();
      httpRequest req = new httpRequest();
     // http://www.omdbapi.com/?s=Batman&page=2
      string actReqEndPoint = 'https://www.omdbapi.com/?s='+movieName+'&type='+searchType+'&page='+pageNumber+'&apikey='+movieEndPointkey;
      system.debug('actReqEndPoint--'+actReqEndPoint);
      req.setEndpoint(actReqEndPoint);
      req.setBody('Tets');
      req.setMethod('GET');
      req.setHeader('Content-Type', 'application/json');
      req.setHeader('Accept', 'application/json'); 
      httpResponse res = h.send(req);
      if(res.getStatusCode()== 200)
      {
          Map<String,Object> resMap = (Map<String,Object>)JSON.deserializeUntyped(res.getBody());
          system.debug('resMap--'+resMap);
          return resMap;
          
      }
      
         return null; 
      
  }
}