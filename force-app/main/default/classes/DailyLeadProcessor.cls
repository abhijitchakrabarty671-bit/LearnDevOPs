public class DailyLeadProcessor implements Schedulable {
    public void execute(SchedulableContext ctx) {
       List<Lead> leadlist = [Select id ,name,LeadSource from lead where LeadSource = '' limit 200 ] ;
         List<Lead> leadlist1 = New  List<Lead>();
        For(Lead l :leadlist)
        {
            l.LeadSource = 'Dreamforce';
            leadlist1.add(l);
        }
        Update leadlist1;
    }


}