import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

//import Name_Field from '@salesforce/schema/Contact.Name';
//import Phone_Field from '@salesforce/schema/Contact.Phone'; 

export default class WireDecoratorUse extends LightningElement {

    @api recordId;

    @wire (getRecord, {recordId: '$recordId', fields: [Contact.Name, Contact.Phone]})
    record;

    get name(){
         //return this.record.data ? getFieldValue(this.record.data, Contact.Name) : 'Not found';

        return this.record.data.fields.Name.value;
    }

    get phone(){
       //return this.record.data ? getFieldValue(this.record.data, Contact.Phone) : 'Not found';
       return this.record.data.fields.Phone.value;
    }
}