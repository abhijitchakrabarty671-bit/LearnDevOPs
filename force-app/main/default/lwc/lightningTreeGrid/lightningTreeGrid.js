import { LightningElement,track,wire } from 'lwc';

import getAccwithCon from '@salesforce/apex/AccountCsvController.getAccWithCon';
export default class LightningTreeGrid extends LightningElement {

    @track gridData =[];

    @wire(getAccwithCon)
 wiredresuit({data,error}) {
    if(data)
    {
        this.formatedData (data);
        console.log('formatedData : ',JSON.stringify(data));
//this.gridData = data;
    }
 if(error)
{

}
    }

     gridColumns = [
        { label: 'Name', fieldName: 'Name', sortable: true },
       // { label: 'Type', fieldName: 'Type', sortable: true },
        { label: 'Phone', fieldName: 'Phone', sortable: true }
        
    ];

    nestedChild = [
        {
            Name : 'salesforce',
            Phone : '44444444'
        }
        ,
        {
            Name : 'Abhijit',
            Phone : '6296967457'

        }
    ];

   
   formatedData(result)
   {
this.gridData=result.map(item=>{
    const {Contacts,...accounts} =item
//return {...accounts ,"_children":Contacts}
if (Contacts && Contacts.length > 0) {

    const updatedCon = Contacts.map(contChild=>{
        return {...contChild,
                _children: this.nestedChild}
    })
            return {
                ...accounts,
                _children: updatedCon
            };
        }

        // Return account only (no _children)
        return {
            ...accounts
        };
   
   });

   console.log('gridData : ',this.gridData);
   }
  
}