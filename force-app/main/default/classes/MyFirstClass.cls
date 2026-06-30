// Create a class called customUser and give it properties that we'd expect from a typical user.
// Have a method called describeUser which prints out information about the user.
// Have another method called resetPassword that prints out the message, "sending password reset to :this.email"

public with sharing class MyFirstClass {
    public MyFirstClass() {
      // Get the 5 oldest accounts
      User[] oldAccounts = [SELECT Id, Description FROM User ORDER BY CreatedDate ASC LIMIT 5];
      // loop through them and update the Description field
      for (Account acct : oldAccounts) {
          acct.Description = 'Heritage Account';
      }
      // save the change you made
      update oldAccounts;
    
    }
}