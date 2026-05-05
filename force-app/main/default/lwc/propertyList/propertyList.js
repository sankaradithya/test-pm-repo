import { LightningElement, track } from 'lwc';
import getProperties from '@salesforce/apex/PropertyController.getProperties';

export default class PropertyList extends LightningElement {

    @track properties;
    page = 1;

    minPrice;
    maxPrice;
    status;
    furnishing;
    distance;

    latitude;
    longitude;

    statusOptions = [
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' }
    ];

    furnishingOptions = [
        { label: 'Furnished', value: 'Furnished' },
        { label: 'Semi-Furnished', value: 'Semi-Furnished' },
        { label: 'Unfurnished', value: 'Unfurnished' }
    ];

    connectedCallback() {
        this.getUserLocation();
        this.fetchProperties();
    }

    // 🔴 Get User Location
    getUserLocation() {
        if (navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(position => {
                this.latitude = position.coords.latitude;
                this.longitude = position.coords.longitude;
            });
        }
    }

    fetchProperties() {
        getProperties({
            minPrice: this.minPrice,
            maxPrice: this.maxPrice,
            status: this.status,
            furnishing: this.furnishing,
            userLat: this.latitude,
            userLong: this.longitude,
            distanceKm: this.distance,
            pageNumber: this.page
        })
        .then(result => {
            this.properties = result;
        })
        .catch(error => {
            console.error(error);
        });
    }

    // Handlers
    handleMinPrice(event) { this.minPrice = event.target.value; }
    handleMaxPrice(event) { this.maxPrice = event.target.value; }
    handleStatus(event) { this.status = event.detail.value; }
    handleFurnishing(event) { this.furnishing = event.detail.value; }
    handleDistance(event) { this.distance = event.target.value; }

    nextPage() {
        this.page++;
        this.fetchProperties();
    }

    previousPage() {
        if (this.page > 1) {
            this.page--;
            this.fetchProperties();
        }
    }
}