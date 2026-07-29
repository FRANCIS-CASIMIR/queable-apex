// Simple Batch Class which runs through Account Records.
public with sharing class BatchApexClass implements Database.Batchable<SObject>{
    
   public Database.QueryLocator start(Database.BatchableContext bc){
      return Database.getQueryLocator('SELECT Id From Account', AccessLevel.SYSTEM_MODE);
   }

   public void execute(Database.BatchableContext bc, List<Account> scope){
     for(Account acc : scope){
        // Do nothing..
        // Just pass time
     }
    }

   public void finish(Database.BatchableContext bc){

   }
}