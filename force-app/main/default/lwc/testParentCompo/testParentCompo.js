import { LightningElement, api } from 'lwc';

export default class TestParentCompo extends LightningElement {

    @api getResponse = [];   // Array of meals
    @api getmeals = false;   // Boolean from parent

    openModal = false;       // Controls modal visibility
    selectedMeal = null;     // Stores the meal clicked

    connectedCallback() {
        // Allow meals to load
        this.getmeals = true;
    }

    // When user clicks on "Recipe"
    handleClickrecipe(event) {
        let id = event.target.dataset.id; 
        console.log('dataset : ',JSON.stringify(event.target.dataset));
        console.log('Open Modal for Meal ID:', id);

        // Find the clicked meal
        this.selectedMeal = this.getResponse.find(
            (meal) => meal.idMeal === id
        );

        // Show modal
        this.openModal = true;
    }

    // Close the modal
    hideModalBox() {
        this.openModal = false;
    }
}