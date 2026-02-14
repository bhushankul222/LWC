public class CourseObjDMLEx {

    public void m1(){
        List<Course__c> courseList = [Select id,Name,course_fee__c,duration__c from Course__c];
        List<Course__c> DeletCourse = new List<Course__c>();
        system.debug('courseList=='+courseList);
        system.debug('DeletCourse=='+DeletCourse);
        
        for(Course__c co: courseList){
            if(co.course_fee__c == null){
                DeletCourse.add(co);
                system.debug('DeletCourse=='+DeletCourse);
            }
        }
        
        delete DeletCourse ;
    }
}