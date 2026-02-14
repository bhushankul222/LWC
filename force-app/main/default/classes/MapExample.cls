public class MapExample {

    public void m1(){
        
        map<Integer, String> mapList = new map<Integer, String>();
        
        mapList.put(201, 'Kamla');
        mapList.put(202, 'Raj');
        mapList.put(201, 'Jyoti');
        mapList.put(203, 'sham');
        mapList.put(204, 'sham');
        mapList.put(205, 'Ram');
        mapList.put(206, 'Sai');
        
        System.debug('MapList== :'+mapList);
        System.debug('MapList== :'+mapList.size());
        System.debug('MapList== :'+mapList.isEmpty());

      
        Set<Integer> mapMey = mapList.keySet();
        System.debug('mapMey== :'+mapMey);
        
         List<String> mapValues = mapList.values();
        System.debug('mapValue== :'+mapValues);
        
        for(Integer co : mapMey){
        System.debug('Key ='+co  +'value= '+mapList.get(co));
            }
       System.debug('MapList== :'+mapList.containskey(205));
   
    
    
    mapList.put(207, 'bobo');
        mapList.put(208, 'demon');
        mapList.put(209, 'kk');
        
        set<Integer> intnewsetkey = mapList.keyset();
         System.debug('intnewsetkey== :'+intnewsetkey);
        
        List<String> valueList = mapList.values();
        System.debug('valueList== :'+valueList);
        
        System.debug('getId== :'+mapList.get(209));
        
        for(Integer key : mapList.keyset()){
            System.debug('Newkey== :'+key+' '+'Newvalue=:'+ mapList.get(key));
        }
        
     }
}