public class FindPercClassOfStd {

    public void m1(integer sub1, integer sub2,integer sub3,integer sub4, integer sub5, integer sub6){
        
       integer TotalMark = 600;
       integer MarksObtained = sub1 + sub2 +sub3 +sub4 +sub5 +sub6 ;
         system.debug('MarksObtained'+MarksObtained);
       Decimal Result = ((Decimal)MarksObtained/TotalMark) * 100;
       Decimal percentage = Result.setScale(2);
        system.debug('Result'+percentage);
        
        if(percentage >= 80 && percentage <=100){
            system.debug('The student passed with Class I and a percentage of ' +percentage+'%' );
        }
          else if(percentage >= 60 && percentage < 80 ){
            system.debug('The student passed with Class II and a percentage of ' +percentage+'%' );
        }
                  else if(percentage >= 40 && percentage < 60 ){
            system.debug('The student passed with Class III and a percentage of ' +percentage+'%' );
        }
        
         else if(percentage < 40 ){
            system.debug('Better luck next time');
        }
    }
}