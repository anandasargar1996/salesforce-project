import { LightningElement } from 'lwc';

export default class RequirementAppSample extends LightningElement {
    requirements = [
        { id: '1', name: 'Create Salesforce org connection' },
        { id: '2', name: 'Deploy source to target org' },
        { id: '3', name: 'Add component to Lightning App page ' }
    ];
}