import { LightningElement, track } from 'lwc';
import hasFiles from '@salesforce/apex/PropertyFileController.hasFiles';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class PropertyCreate extends LightningElement {

    @track recordId;
    fileUploaded = false;

    // After save
    handleSuccess(event) {
        this.recordId = event.detail.id;

        // Check if file exists immediately
        this.checkFiles();
    }

    handleUploadFinished(event) {
        console.log('Files uploaded:', event.detail.files);
        this.fileUploaded = true;

        this.showToast('Success', 'Image uploaded successfully', 'success');
    }

    checkFiles() {
        hasFiles({ recordId: this.recordId })
            .then(result => {

                if (!result) {
                    this.showToast(
                        'Error',
                        'You must upload at least one image. This property is incomplete.',
                        'error'
                    );
                } else {
                    this.showToast(
                        'Success',
                        'Property created successfully with image',
                        'success'
                    );
                }

            })
            .catch(error => {
                console.error(error);
            });
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({ title, message, variant })
        );
    }
}