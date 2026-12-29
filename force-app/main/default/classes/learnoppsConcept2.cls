public class learnoppsConcept2 extends learnOopsConcept//(extends for enhance the proprty of parent class)
{
 public static  void callinheritence()
 {
     system.debug('called from child /sub class');
  //   learnOopsConcept  testInheritence = new learnOopsConcept();
   //  testInheritence.learnInheritance();
     
 }
    public static void callpolymorphismMethod()
    {
  //   learnOopsConcept  testInheritence = new learnOopsConcept();
   //  testInheritence.polymorphismMethod('from child class');   
    }
     public  override void OverridepolymorphismMethod()//  for override method name is same as parent class method name
 {
// using the override keyword in the child class replaces the parent method's
//  functionality. When the method is called on a child object, the child version runs."
     system.debug('called from child /sub class');
   //  System.debug('Called from Child / Sub class');

        // Calling parent version using "super"
        super.OverridepolymorphismMethod();
     
 }
    public override  void  LearnAbstractMethod(){
        system.debug('do some thing');
    }
}