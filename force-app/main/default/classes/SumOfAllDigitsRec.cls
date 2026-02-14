public class SumOfAllDigitsRec {
    Public void m1(){
        List<Course__c> courseList = [select id,name,course_fee__c from Course__c];
            
            Decimal totalfee = 0;
        
            for(Course__c cours : courseList){
                if(cours.course_fee__c != null){
                   totalfee += cours.course_fee__c;
                }
            }
        system.debug('totalfee==='+totalfee);
    }
}