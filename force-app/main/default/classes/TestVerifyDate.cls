@IsTest
public class TestVerifyDate
 {
    @IsTest
    Public static void testClass1()
    {
      
       date asg =  Date.newInstance(2023, 11, 30);
        date dt1 = asg.addDays(30);
        VerifyDate.CheckDates(asg,dt1);
    }
     @IsTest
     Public static void testClass2()
    {
        date dt = System.Today();
        date dt1 = dt.addDays(3);
         VerifyDate.CheckDates(dt,dt1);
    }
     @IsTest
     Public static void testClass3()
    {
        date dt = System.Today();
        VerifyDate.SetEndOfMonthDate(dt);
        //date dt1 = dt.addDays(30);
    }
     @IsTest
     Public static void testClass4()
    {
      
       date asg =  Date.newInstance(2023, 11, 30);
        date dt1 = asg.addDays(30);
        VerifyDate.DateWithin30Days(dt1,asg);
    }
     @IsTest
     Public static void testClass5()
    {
      
       date asg =  Date.newInstance(2023, 11, 30);
        date dt1 = asg.addDays(30);
        VerifyDate.DateWithin30Days(asg,dt1);
    }
     @IsTest
     Public static void testClass6()
    {
      
       date asg =  Date.newInstance(2023, 11, 30);
        date dt1 = asg.addDays(3);
        VerifyDate.DateWithin30Days(asg,dt1);
    }

}