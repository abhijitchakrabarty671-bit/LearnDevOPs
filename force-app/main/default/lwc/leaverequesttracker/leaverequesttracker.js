import { LightningElement,wire,track,api } from 'lwc';
import getLeaveList from "@salesforce/apex/LeaveTrackerHelper.getLeaveList";
import createLeave from "@salesforce/apex/LeaveTrackerHelper.createLeave";
export default class Leaverequesttracker extends LightningElement {

    @track leavelist=[];
    @api recordId;

    /* actions = [
    { label: 'Show details', name: 'show_details' },
    { label: 'Delete', name: 'delete' },
];*/

columnsList= [
    { label: 'REQ-ID', fieldName: 'Name' },
    { label: 'To Date', fieldName: 'To_Date__c', type: 'date' },
    { label: 'From Date', fieldName: 'From_Date__c', type: 'date' },
    { label: 'Leave status', fieldName: 'Leave_Status__c', type: 'text' },
    { label: 'Manager Comment', fieldName: 'Manager_Comment__c', type: 'text' },
      { label: 'Reason for leave', fieldName: 'Reason_for_leave__c', type: 'text' }
    /*{
        type: 'action',
        typeAttributes: { rowActions: actions },
    },*/
];


    @wire (getLeaveList,{conId :'$recordId'})
wiregetdata({data,error})
{
if(data){
this.leavelist = data;
console.log('leavelist : ',JSON.stringify(this.leavelist));
}
else if(error)
{
console.error('OUTPUT : ',error);
}

    }





}