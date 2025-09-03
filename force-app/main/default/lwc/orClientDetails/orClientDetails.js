/**
 * @author         Justus van den Berg (jfwberg@gmail.com)
 * @date           September 2025
 * @copyright      (c) 2025 Justus van den Berg
 * @license        MIT (See LICENSE file in the project root)
 * @description    LWC JS Class
 */
// Lightning stuff
import { api, LightningElement } from "lwc";

// Apex methods
import getClientDetails          from '@salesforce/apex/OrLwcController.getClientDetails';
import getClientAnalyses         from '@salesforce/apex/OrLwcController.getClientAnalyses';
import getClientAnalysesDetails  from '@salesforce/apex/OrLwcController.getClientAnalysesDetails';

// Main class
export default class OrClientDetails extends LightningElement {

    // The record Id
    @api recordId;

    // Component configuration
    title        = 'Oxford Risk Information';
    iconName     = 'standard:med_rec_recommendation';

    // Loading indicator for the spinner
    loading      = false;

    // Error details
    hasError     = false;
    errorMessage = null;

    // Lightning Datatable details
    ldtLoaded    = false;
    ldt          = {};

    // Lightning Datatable details
    analysesTypeLoaded   = false;
    analysesTypeOptions  = []
    analysesTypeSelected = null;

    // Details for the analyses table
    analysesLdtLoaded = false;
    analysesLdt       = {};


    /** **************************************************************************************************** **
     **                                           GETTER METHODS                                             **
     ** **************************************************************************************************** **/
    get ldtVisible(){
        return !this.hasError && this.ldtLoaded;
    }

    get analysesTypeVisible(){
        return !this.hasError && this.analysesTypeLoaded;
    }

    get analysesLdtVisible(){
        return !this.hasError && this.analysesLdtLoaded;
    }


    /** **************************************************************************************************** **
     **                                         LIFECYCLE HANDLERS                                           **
     ** **************************************************************************************************** **/
    connectedCallback(){
        this.handleGetClientDetails();
    }


    /** **************************************************************************************************** **
     **                                            APEX HANDLERS                                             **
     ** **************************************************************************************************** **/
    handleGetClientDetails(){
        try{
            this.loading = true;

            getClientDetails({
                recordId : this.recordId
            })
            .then((apexResponse) => {

                this.resetError();
                this.ldt = apexResponse;
                this.ldtLoaded = true;
                
            })
            .catch((error) => {
                this.handleError(error);
            })
            .finally(()=>{
                this.loading   = false;
                
                // On success get the available analyses for the client
                if(!this.hasError && this.ldtLoaded){
                    this.handleGetClientAnalyses();
                }
            });
        }catch(error){
            this.handleError(error);
            this.loading = false;
        }
    }


    handleGetClientAnalyses(){
        try{
            this.loading = true;

            getClientAnalyses({
                recordId     : this.recordId
            })
            .then((apexResponse) => {
                this.analysesTypeOptions = [...new Set(apexResponse)]
                    .filter(Boolean)
                    .map(v => ({ label: String(v), value: String(v) }))
                ;
            })
            .catch((error) => {
                this.handleError(error);
            })
            .finally(()=>{
                this.loading            = false;
                this.analysesTypeLoaded = true;
            });
        }catch(error){
            this.handleError(error);
            this.loading = false;
        }
    }


    handleGetClientAnalysesDetails(){
        try{
            this.loading = true;

            // Reset existing table data
            this.analysesLdtLoaded = false;
            this.analysesLdt       = {};

            getClientAnalysesDetails({
                recordId     : this.recordId,
                analysesType : this.analysesTypeSelected
            })
            .then((apexResponse) => {
                
                this.resetError();
                
                // Load the table data
                this.analysesLdt       = apexResponse;
                this.analysesLdtLoaded = true;
            })
            .catch((error) => {
                this.handleError(error);
            })
            .finally(()=>{
                this.loading   = false;
            });
        }catch(error){
            this.handleError(error);
            this.loading = false;
        }
    }


    /** **************************************************************************************************** **
     **                                           CHANGE HANDLERS                                            **
     ** **************************************************************************************************** **/
    handleAnalysesTypeChange(event){
        
        this.analysesTypeSelected = event.target.value;

        // Update the data table
        this.handleGetClientAnalysesDetails()
    }


    /** **************************************************************************************************** **
     **                                           SUPPORT METHODS                                            **
     ** **************************************************************************************************** **/
    /**
     * Basic error handling method for both javscript and apex errors
     */
    handleError(error){
        this.hasError     = true;
        this.errorMessage = (error.body) ? error.body.message : error.message;
    }

    /**
     * Method to reset the error window
     */
    resetError(){
        this.hasError     = false;
        this.errorMessage = null;
    }
}