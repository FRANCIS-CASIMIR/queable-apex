public with sharing class AddLoyaltyProgramMembers implements Queueable{

    // This class will be Qued 5 times - each instance will create 10000 LPMs
    public void execute(QueueableContext context) {
        List<LoyaltyProgramMember> lpmList = new List<LoyaltyProgramMember>();
        for(Integer i = 1; i <= 10000; i++)
        {
            LoyaltyProgramMember lpm = new LoyaltyProgramMember(MembershipNumber ='LPM'+i,ContactId='0039I00000RdNEyQAN',EnrollmentDate=Date.today(),MemberStatus='Active',ProgramId='0lp9I0000000OITQA2');
            lpmList.add(lpm);
        }

        insert as System lpmList;
    }
}