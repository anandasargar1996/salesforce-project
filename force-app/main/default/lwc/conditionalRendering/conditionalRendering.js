import { LightningElement } from 'lwc';

export default class ConditionalRendering extends LightningElement {

    checked1 = false;

    clickChange(event){
        this.checked1 = event.target.checked;
    }
}