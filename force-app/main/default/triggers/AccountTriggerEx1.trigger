trigger AccountTriggerEx1 on Account (before insert ,before update) {
if((trigger.isbefore) && (trigger.isinsert) || (trigger.isupdate))
{
    for(Account acc: trigger.new){
       if (acc.Industry == 'Banking' || acc.Industry == 'Healthcare')
       {
           acc.Rating = 'Hot' ;
       }
    }
}
}