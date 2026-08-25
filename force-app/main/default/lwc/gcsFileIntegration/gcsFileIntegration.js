import { LightningElement, track } from 'lwc';
import uploadFileApex from '@salesforce/apex/GCSIntegration.uploadFile';
import downloadFileApex from '@salesforce/apex/GCSIntegration.downloadFile';

export default class GcsFileIntegration extends LightningElement {
    @track fileContent;
    @track fileName;
    @track downloadFileName;
    @track statusMessage;

    handleFileChange(event) {
        let file = event.target.files[0];
        this.fileName = file.name;
        let reader = new FileReader();
        reader.onload = () => {
            this.fileContent = reader.result;
        };
        reader.readAsText(file);
    }

    uploadFile() {
        uploadFileApex({ bucketName: 'salesforce-060226', fileName: this.fileName, fileContent: this.fileContent })
            .then(result => {
                this.statusMessage = 'Upload successful: ' + result;
            })
            .catch(error => {
                this.statusMessage = 'Error: ' + error.body.message;
            });
    }

    handleDownloadChange(event) {
        this.downloadFileName = event.target.value;
    }

    downloadFile() {
        downloadFileApex({ bucketName: 'salesforce-060226', fileName: this.downloadFileName })
            .then(result => {
                this.statusMessage = 'Downloaded content: ' + result;
            })
            .catch(error => {
                this.statusMessage = 'Error: ' + error.body.message;
            });
    }
}