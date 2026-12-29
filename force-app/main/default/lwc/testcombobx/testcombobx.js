import { LightningElement,wire ,track} from 'lwc';
import  {MessageContext,publish } from 'lightning/messageService';
import learnLMSLWC from '@salesforce/messageChannel/learnLMSLWC__c';
export default class Testcombobx extends LightningElement {

    AccountPhone;
    AccountEmail;
    AccountName;
      @track inputValues = {};
@wire(MessageContext) messageContext;

handleonchange(event)
{
const fieldName = event.target.name;
        const fieldValue = event.target.value;

        this.inputValues[fieldName] = fieldValue;
        console.log('inputValues : ',JSON.stringify(this.inputValues));
        if (fieldName == 'AccountName')
        {
            this.AccountName = fieldValue;
            console.log('AccountName : ',this.AccountName);
        }
}
handleClick(){
    this.AccountName = this.inputValues.AccountName;
    console.log('submit AccountName : ',this.AccountName);
     this.hanlePublish();

}
hanlePublish()
{
     this.payload = this.inputValues;
publish(this.messageContext,learnLMSLWC,this.payload);
}
childMesaage;
property1 = false;
handleChildEvent(event) {
  this.childMesaage = event.detail;
 console.log('childMesaage : ',this.childMesaage);
 /* if(this.childMesaage !=null)
 {
    this.property1 = true;
    
 } */
 }
}