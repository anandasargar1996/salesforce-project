import { LightningElement, api } from 'lwc';

export default class TestPublicProp extends LightningElement {
    message = 'Public Property';
    @api recordId;
}