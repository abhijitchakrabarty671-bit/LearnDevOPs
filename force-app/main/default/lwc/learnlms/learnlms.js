import { LightningElement, wire } from 'lwc';
import { MessageContext, subscribe, unsubscribe } from 'lightning/messageService';
import learnLMSLWC from '@salesforce/messageChannel/learnLMSLWC__c';

export default class Learnlms extends LightningElement {
    AccountPhone;
    AccountEmail;
    AccountName;
    subscription = null; // store subscription reference

    @wire(MessageContext) messageContext;

    connectedCallback() {
        this.handleSubscribe();
    }

    disconnectedCallback() {
        this.handleUnsubscribe();
    }

    handleSubscribe() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                learnLMSLWC,
                (lms) => {
                    console.log('Received message:', JSON.stringify(lms));
                    this.AccountName = lms.AccountName;
                    this.AccountEmail = lms.AccountEmail;
                    this.AccountPhone = lms.AccountPhone;
                }
            );
        }
    }

    handleUnsubscribe() {
        unsubscribe(this.subscription);
        this.subscription = null;
    }
    childMsg = 'File Uploaded complete from Child Compo';
    handleUploadFinished (event){
        const event2 = new CustomEvent('childevent2', {
 detail: this.childMsg
 });
 this.dispatchEvent(event2);
 }
    
}