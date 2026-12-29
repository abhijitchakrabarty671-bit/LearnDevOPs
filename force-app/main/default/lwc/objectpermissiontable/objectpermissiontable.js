import { LightningElement } from 'lwc';
import userpermission from '@salesforce/apex/Objectpermission.profilewiseobectpermission';
const columns = [
    { label: 'Label', fieldName: 'Id' },
    { label: 'Permission', fieldName: 'parentId', type: 'Text' },
    { label: 'Object', fieldName: 'SobjectType', type: 'Text' },
    { label: 'Raed', fieldName: 'PermissionsRead', type: 'Checkbox' },
    { label: 'Create', fieldName: 'PermissionsCreate', type: 'Checkbox' },
    { label: 'Delete', fieldName: 'PermissionsDelete', type: 'Checkbox' },
];

export default class Objectpermissiontable extends LightningElement {
    columnsList = columns;
    Data ;
    connectedCallback() {
        userpermission()
        .then(result => {
            console.log('Result'+JSON.stringify(result));
this.Data = result;
console.log('data'+this.data);
        })
         
    }

}