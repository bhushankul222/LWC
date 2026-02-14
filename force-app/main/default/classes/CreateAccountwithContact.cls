public class CreateAccountwithContact {

  public static void createContact() {
       List<Account> newAcclist = [SELECT Id, Name FROM Account ORDER BY CreatedDate ASC LIMIT 1
];
      System.debug('fvds'+newAcclist);

    }
}