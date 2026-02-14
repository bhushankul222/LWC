public class ListExample {
    
    public void m1(){
        
        List<Integer> intList = new List<Integer>();
        
        intList.add(100);    
        intList.add(500);
        intList.add(20);
        intList.add(300);
        intList.add(150);
        
        Integer Total = 0;
        
        for(Integer intg : intList){
            
            Total += intg;
            
        }
        System.debug('Total Sum==='+Total);
        System.debug('List of Integer ==='+intList);
        System.debug('Size of List ==='+intList.Size()); 
    }         
}    






/*  public void m1(){

List<String> strList = new List<String>();

strList.add('Hello');    
strList.add('World');
strList.add('This');
strList.add('is');
strList.add('Apex');

String concatenatedString = '';

for(String str : strList){
concatenatedString += str + ' ';
}

System.debug('Concatenated String === ' + concatenatedString);
System.debug('Size of List === ' + strList.size()); 
}
}

*/





/*        
public void m1(){
List<String> strList = new List<String>();

strList.add('Hello');
strList.add('WOrld');
strList.add('This');
strList.add('is');
strList.add('Apex');


String ConcanatedString = '';

for(String str : strList){
ConcanatedString += str + ' ';
}
if(!strList.isEmpty()){
System.debug('ConcanatedString='+ConcanatedString);
System.debug('Size of String List='+strList.size());
}
else{
System.debug('String List is Blank');
}

}
}
*/