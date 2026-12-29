import { LightningElement } from 'lwc';
import MealDB from "@salesforce/resourceUrl/MealDB";
export default class MealDBLWC extends LightningElement {

    searchKey;
    hablechnage(event)
    {
        this.searchKey = event.target.value;
        console.log('INPUT : ',this.searchKey);
    }
    handleClick()
    {
 let mycustomev= new CustomEvent('searchmeal',{detail: this.searchKey

 })
 this.dispatchEvent(mycustomev);
 console.log(' custom event fire ');
    }

}