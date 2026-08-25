import { api, LightningElement } from 'lwc';

export default class Child extends LightningElement {
    @api
    checkUpperCase = 'Default Value';

   /* @api
    get itemName(){
        return this.checkuppercase;
    }
    set itemName(value){
        this.checkuppercase = value;
    }*/
}