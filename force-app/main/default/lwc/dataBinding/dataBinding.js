import { LightningElement } from 'lwc';

export default class DataBinding extends LightningElement {

    //greetings = 'World';

    /*changeInput(event){
        this.greetings = event.target.value;
    }*/

    /*firstName = '';
    lastName = '';

    changeInput(event){
        const field = event.target.name;

        if(field === 'fname'){
            this.firstName = event.target.value;
        } else if(field === 'lname'){
            this.lastName = event.target.value;
        }              
    }

    get getFullName(){
        return `${this.firstName} ${this.lastName}`.toUpperCase();
    }*/

        greeting = '';
        greetings = '';

        updateChange(event){
            var mp = this.template.querySelectorAll('lightning-input');
            mp.forEach(function(element){
               if(element.name == 'fname'){
                    this.greeting = element.value;
               }else if(element.name == 'lname'){
                this.greetings = element.value;
               }
            },this);
            
            
        }
}