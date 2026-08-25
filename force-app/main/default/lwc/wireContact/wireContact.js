import { LightningElement, api, wire } from 'lwc';

import getContactList from '@salesforce/apex/ContactController.getContactList';

import { getRecord } from 'lightning/uiRecordApi';

export default class WireContact extends LightningElement {

    @api recordId;

    @wire(getRecord, {recordId :'$recordId' , fields: ['Account.Name']})
    record;

    @wire(getContactList, { accId:  '$recordId'})
        contacts;

    get name(){
        return this.record.data.fields.Name.value;
    }
}