public class FindGrtNumBtwnThree {   
    public void m1(integer a, integer b, integer c){
        
        // Check if all numbers are equal
        if (a == b && b == c) {
            System.debug('All three numbers are equal: '+a);
        } 
        // If two numbers are equal and greater than the third
        else if (a == b && a > c) {
            System.debug('Greatest numbers are a and b: '+a);
        } 
        else if (a == c && a > b) {
            System.debug('Greatest numbers are a and c: '+a);
        } 
        else if (b == c && b > a) {
            System.debug('Greatest numbers are b and c: '+b);
        } 
        // Check which single number is greatest
        else if (a > b && a > c) {
            System.debug('Greatest number is a: ' +a);
        } 
        else if (b > a && b > c) {
            System.debug('Greatest number is b: '+b);
        } 
        else if (c > a && c > b) {
            System.debug('Greatest number is c: '+c);
        } 
        // Two numbers are equal but not the greatest
        else if (a == b && c > a) {
            System.debug('Greatest number is c: '+c);
        } 
        else if (a == c && b > a) {
            System.debug('Greatest number is b: '+b);
        } 
        else if (b == c && a > b) {
            System.debug('Greatest number is a: '+a);
        }
        
    }
}