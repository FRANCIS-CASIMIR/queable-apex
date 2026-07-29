public with sharing class EnqueTwiceWithSameSignature {
    // Attempts to Enque two jobs with Same DuplicateSignature
    // Expecting DuplicateMessageException

    public static void enqueueDuplicateJobs() {

        AsyncOptions options = new AsyncOptions();
        // Add some minimum delay so that the first job is not dequed before the second job enqued.
        options.MinimumQueueableDelayInMinutes = 1;
        options.DuplicateSignature = QueueableDuplicateSignature.Builder()
                                     .addId(UserInfo.getUserId())
                                     .addString('MyQueueable')
                                     .build();
    
        try{
            System.enqueueJob(new AddLoyaltyProgramMembers(),options);
            System.enqueueJob(new AddLoyaltyProgramMembers(),options);
        }
        catch(DuplicateMessageException ex){
            System.debug(ex.getMessage());
            Assert.areEqual('Attempt to enqueue job with duplicate queueable signature',ex.getMessage());
        }
    }
}