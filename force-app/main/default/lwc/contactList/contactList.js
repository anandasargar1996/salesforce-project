import { LightningElement, api, wire } from 'lwc';

import getList from '@salesforce/apex/ContactList.returnListOfContacts';

export default class ContactList extends LightningElement {

    @api id;

    //@wire (getList, {conId : '$id' })contacts;

}