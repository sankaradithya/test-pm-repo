import { LightningElement, api, wire } from 'lwc';
import { loadScript } from 'lightning/platformResourceLoader';
import jsPDFLib from '@salesforce/resourceUrl/jsPDF';

import { getRecord } from 'lightning/uiRecordApi';

// Fields
import PROPERTY from '@salesforce/schema/Lease_Agreement__c.Property__c';
import TENANT from '@salesforce/schema/Lease_Agreement__c.Tenant__c';
import RENT from '@salesforce/schema/Lease_Agreement__c.Agreed_Monthly_Rent__c';
import START from '@salesforce/schema/Lease_Agreement__c.Start_Date__c';
import END from '@salesforce/schema/Lease_Agreement__c.End_Date__c';

export default class LeaseAgreementPdf extends LightningElement {

    @api recordId;

    jsLoaded = false;



    record;
    error;

    // Load jsPDF
    renderedCallback() {
        if (this.jsLoaded) return;

        this.jsLoaded = true;

        loadScript(this, jsPDFLib)
            .then(() => {
                console.log('jsPDF loaded');
            })
            .catch(error => {
                console.error('Error loading jsPDF', error);
            });
    }

    // Fetch record data
    @wire(getRecord, {
        recordId: '$recordId',
        fields: [PROPERTY, TENANT, RENT, START, END]
    })
    wiredRecord({ data, error }) {
        if (data) {
            this.record = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.record = undefined;
        }
    }

    // Generate PDF
    generatePdf() {

       // 🔴 STOP if data not ready
    if (!this.record || !this.record.data) {
        console.error('Record data not loaded yet');
        return;
    }

    if (!window.jspdf) {
        console.error('jsPDF not loaded');
        return;
    }

    const { jsPDF } = window.jspdf;
    const doc = new jsPDF();

    const fields = this.record.data.fields;

    const property = fields.Property__c?.value || '';
    const tenant = fields.Tenant__c?.value || '';
    const rent = fields.Agreed_Rent__c?.value || '';
    const startDate = fields.Start_Date__c?.value || '';
    const endDate = fields.End_Date__c?.value || '';

    doc.setFontSize(18);
    doc.text('Lease Agreement', 70, 20);

    doc.setFontSize(12);
    doc.text(`Property: ${property}`, 20, 40);
    doc.text(`Tenant: ${tenant}`, 20, 50);
    doc.text(`Rent: ${rent}`, 20, 60);
    doc.text(`Start Date: ${startDate}`, 20, 70);
    doc.text(`End Date: ${endDate}`, 20, 80);

    doc.save('LeaseAgreement.pdf');
    }

    get isDataNotReady() {
    return !this.record || !this.record.data;
}
}