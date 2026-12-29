import { LightningElement, wire,track } from 'lwc';
import getCaseesRelatedWithUser from '@salesforce/apex/LWCscenarioQuestion.getCaseesRelatedWithUser';
import  {getObjectInfo}  from "lightning/uiObjectInfoApi";
import {getPicklistValues} from 'lightning/uiObjectInfoApi';
import status_field from '@salesforce/schema/Lead.Status';
import Lead_obj from '@salesforce/schema/Lead';

export default class LwcPractiseQuestion extends LightningElement {

    dataList = [];
    valueofUser ='';
    valueodStatus;
   @track useroptions =[];
    statusoptions = [];

    
    columnsList = [
        { label: 'Lead Name', fieldName: 'Name' },
        { label: 'Status', fieldName: 'Status' },
        { label: 'Owner', fieldName: 'OwnerName' } 
    ];
    

@wire(getObjectInfo,{objectApiName:Lead_obj})
   objectInfo;

   @wire(getPicklistValues,{
    recordTypeId : '$objectInfo.data.defaultRecordTypeId',
    fieldApiName : status_field
   })statusInfo({data,error}){
   if(data)
   {
    this.statusoptions = data.values.map(currentitem =>({
          label : currentitem.label,
        value : currentitem.value
   
    })
    ) 
    console.log('statusoptions : ',this.statusoptions); 
   }
   }
    @wire(getCaseesRelatedWithUser)
    wiredCases({ data, error }) {
        if (data) {
            // Since 'Owner.Name' is nested, we must flatten it
            this.dataList = data.map(record => ({
                ...record,
                OwnerName: record.Owner?.Name || '',
                OwnerId: record.OwnerId
            }));
            console.log('Returned data from Apex:', data);
            this.buildUserOptions();
          
        } else if (error) {
            console.error('Error retrieving cases:', error);
        }
    }
 /*  buildUserOptions ()
  {
    const UserList = this.dataList.map(user => user.ownerId);
    const uniqueUser = [...new Set(UserList)];
this.userOptions = uniqueUser.map(currentitems =>{
    let ownerwihname = this.dataList.find(uservar =>uservar.ownerId ===currentitems);
   // let ownername = ownerwihname.Owner;
    return {
        label : ownerwihname.OwnerName,
        value : currentitems
    }
})
    
  } */
  buildUserOptions() {
    // Step 1: Extract all ownerIds
    const userList = this.dataList.map(user => user.OwnerId); // Make sure it's "OwnerId", not "ownerId" unless your variable is lowercased

    // Step 2: Remove duplicates using Set
    const uniqueUserIds = [...new Set(userList)];

    // Step 3: Map unique users to label/value format
    this.userOptions = uniqueUserIds.map(userId => {
        let ownerWithName = this.dataList.find(userRecord => userRecord.OwnerId === userId);
        return {
            label: ownerWithName.OwnerName,
            value: userId
        };
    });
      console.log('User Options:', JSON.stringify(this.userOptions));
}

    
}