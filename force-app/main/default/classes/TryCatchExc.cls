public class TryCatchExc {
    
    public void m1(){
        integer a=100;
        integer b=0;
        system.debug('a==='+a);
        system.debug('b==='+b);
        try{
            
        integer c= a/b ;
        
            system.debug('c==='+c);
        }
        catch(Exception e){
          system.debug('catch block'+e);
        }
        finally{
        system.debug('end the code');
        }
    }
}