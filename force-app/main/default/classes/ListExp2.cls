public class ListExp2 {
    
    public void m1(){
        List<Integer> intList = new List<Integer>();
        
        intList.add(600);
        intList.add(800);
        intList.add(300);
        intList.add(400);
        intList.add(100);
        
        System.debug('int List'+intList);
        
        List<Integer> intList1 = new List<Integer>();
        
        intList1.addAll(intList);
        System.debug('int List'+intList1);
        
        intList1.sort();
        
        System.debug('int List'+intList1);
        
        Integer smallest = intList1[0];
        
        system.debug('This is the Smaller Number : '+smallest);
        
        Integer greatest = intList1[intList1.size()- 1];
        
        system.debug('This is the Greater Number : '+greatest);
        
        Integer index800 = intList1.indexof(800);
        system.debug('indexof(800) : '+index800);
        
        intList1.remove(4);
        system.debug('intList1 : '+intList1);
        
           List<Integer> intList2 = new List<Integer>();
      intList2 = intList1.clone();
         system.debug('intList2 : '+intList2);
        
        Boolean contains300 = intList2.contains(300);
        system.debug('contains300  : '+contains300 );
        
        intList2.clear();
        system.debug('intList2 : '+intList2);
    }
}