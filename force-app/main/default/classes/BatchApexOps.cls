public with sharing class BatchApexOps {

    // Try to add 500 Jobs. This will throw System.AsyncException: You've exceeded the limit of 100 jobs in the flex queue for org.
    public static void Add_500_Jobs()
    {
        for(Integer i = 1 ; i <= 500; i++)
        {
            Database.executeBatch(new BatchApexclass());
        }
    }
}