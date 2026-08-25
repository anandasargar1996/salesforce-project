import { LightningElement } from 'lwc';

import templetOne from './templeteOne.html';
import templetTwo from './templeteTwo.html';

export default class MultipleRendering extends LightningElement {

    templetOne = true;

    render(){
        return this.templetOne ? templetOne : templetTwo;
    }

    switchTemplete(){
        this.templetOne = this.templetOne === true ? false : true;
    }

}