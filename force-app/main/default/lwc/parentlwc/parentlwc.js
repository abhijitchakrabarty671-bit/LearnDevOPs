import { LightningElement ,track} from 'lwc';
export default class Parentlwc extends LightningElement {
    childMesaage;
handleChildEvent(event) {
  this.childMesaage = event.detail;
 console.log('childMesaage : ',this.childMesaage);
 // Do something with the data from the child component
 }

  messageFromParent;
  abhiTestSenddatatoChild;
    handleChange(event){
        this.messageFromParent = event.target.value
         console.log(' this.messageFromParent : ', this.messageFromParent);
    }
handleClick()
{
this.abhiTestSenddatatoChild =this.messageFromParent;
 console.log('abhiTestSenddatatoChild : ',this.abhiTestSenddatatoChild);
}
handlechildEventClick()
    {
       // this.template.querySelector('c-child-l-w-c').AbhitesteventFromChildLWC('testby abhi');
        const childComponent = this.template.querySelector('c-child-l-w-c');
        if (childComponent) {
            childComponent.AbhitesteventFromChildLWC('test by abhi');
        } else {
            console.error('Child component not found!');
        }

       
    
    }
     @track progressValue = 60; // Set your value dynamically

    get circleStyle() {
        const radius = 52;
        const circumference = 2 * Math.PI * radius;
        const offset = circumference - (this.progressValue / 100) * circumference;
        return `stroke-dasharray:${circumference};stroke-dashoffset:${offset}`;
    }
    

}