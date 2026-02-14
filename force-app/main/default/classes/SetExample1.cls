public class SetExample1 {

    Public Void m1(){
        
        Set<Integer> intSet = new Set<Integer>();
        
        intSet.add(100);
        intSet.add(50);
        intSet.add(200);
        intSet.add(50);
        intSet.add(150);
        intSet.add(100);
        
        System.debug('Intset-==:'+intSet);
        
        Set<Integer> intSet1 = new Set<Integer>();
        
        intSet1.addAll(intSet);
        System.debug('intSet1-==:'+intSet1);
        
        Set<Integer> intSet2 = new Set<Integer>();
    //     intSet1.add(4000);
        intSet2 =  intSet1.Clone();
        System.debug('intSet2-==:'+intSet2);
        
        intSet2.remove(200);
        System.debug('intSet2-==:'+intSet2);
        
       
        System.debug('intSet2 contains 50-==:'+intSet2.contains(50));
        
        System.debug('intSet2 contains 50-==:'+intSet.containsAll(intSet2));
    }
}