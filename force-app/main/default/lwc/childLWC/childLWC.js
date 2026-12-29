import { LightningElement ,api} from 'lwc';
export default class ChildLWC extends LightningElement {
    @api childMsg;
     @api message
    onchangeHandeler(event)
    {
this.childMsg = event.target.value;
    }
 handleButtonClick() {
 const event = new CustomEvent('childevent', {
 detail: this.childMsg
 });
 this.dispatchEvent(event);
 }
 Vartemcheck;
 
@api
AbhitesteventFromChildLWC(value)
{
this.Vartemcheck =value;
console.log('this.Vartemchec : ',this.Vartemcheck);
}
}