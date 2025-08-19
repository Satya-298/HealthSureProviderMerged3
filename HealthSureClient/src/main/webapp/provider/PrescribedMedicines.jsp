<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>

<html>
<head>
    <title>Prescribed Medicines</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 20px;
            padding: 0px;
        }
        
        .container {
            background-color: white;
            border: 1px solid #ccc;
            padding: 30px;
            margin-bottom: 20px;
            border-radius: 6px;
            max-width: 1200px;
            margin: 40px auto;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        .message-container ul {
            list-style-type: none;
            background-color: #ffe6e6;
            color: #c62828;
            padding: 0.5rem 1rem;
            margin-bottom: 0.5rem;
            border-radius: 0.5rem;
            font-weight: 500;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        }	
    
        .heading {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #2563eb;
            margin-bottom: 25px;
            margin-top: 25px;
        }

        .btn {
            background-color: #4b5563;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-right: 10px;
        }

        .btn:hover {
            background-color: #1f2937;
        }
        
        .btn-primary {
            background-color: #2563eb;
        }
        
        .btn-primary:hover {
            background-color: #1d4ed8;
        }

        .center-wrapper {
            display: flex;
            justify-content: center;
            overflow-x: auto;
        }
        
        .results-table {
            border-collapse: collapse;
            min-width: 1000px;
            background-color: white;
            text-align: center;
        }
        
        th, td {
            padding: 12px 10px;
            border: 1px solid #ccc;
        }
        
        th {
            background-color: #1a237e;
            color: white;
            font-weight: 600;
            position: sticky;
            top: 0;
            z-index: 10;
            border-right: 1px solid #2d38a0;
        }
        
        th:last-child {
            border-right: none;
        }
        
        .pagination-panel {
            text-align: center;
            margin-top: 20px;
        }
        
        .sort-header {
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .sort-icons {
            display: inline-flex;
            flex-direction: column;
            margin-left: 5px;
        }
        
        .sort-icon {
            font-size: 0.7em;
            line-height: 1;
            cursor: pointer;
            color: white;
            text-decoration: none !important;
        }
        
        .sort-icon:hover {
            color: #b3e5fc;
            text-decoration: none !important;
        }
        
        .btn:disabled {
            background-color: #d1d5db;
            color: #9ca3af;
            cursor: not-allowed;
        }
        
        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(255, 255, 255, 0.8);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            backdrop-filter: blur(2px);
        }
        
        .loading-content {
            text-align: center;
            color: #2563eb;
            font-weight: bold;
            font-size: 1.2rem;
        }
        
        .loading-spinner {
            border: 8px solid #f3f3f3;
            border-top: 8px solid #3498db;
            border-radius: 50%;
            width: 30px;
            height: 30px;
            animation: spin 1s linear infinite;
            margin: 0 auto 15px;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        /* Disabled form during loading */
        .form-disabled {
            opacity: 0.7;
            pointer-events: none;
        }
        
        a {
            text-decoration: none !important;
        }
        
        .sort-icons a {
            text-decoration: none !important;
            border-bottom: none !important;
        }
        
        .info-text {
            margin-bottom: 15px;
            font-size: 14px;
            color: #4b5563;
        }
    </style>
    
    <script>
        window.addEventListener('load', function () {
            // Remove any underlines from sorting icons
            document.querySelectorAll('.sort-icon').forEach(icon => {
                icon.style.textDecoration = 'none';
                icon.addEventListener('mouseover', function() {
                    this.style.textDecoration = 'none';
                });
                icon.addEventListener('mouseout', function() {
                    this.style.textDecoration = 'none';
                });
            });
        });
        
        function showLoading() {
            document.getElementById("loadingOverlay").style.display = "flex";
            document.getElementById("medicineForm").classList.add("form-disabled");
        }
        
        function hideLoading() {
            document.getElementById("loadingOverlay").style.display = "none";
            document.getElementById("medicineForm").classList.remove("form-disabled");
        }
        
        // Handle AJAX responses to hide loading when complete
        if (window.jsf) {
            jsf.ajax.addOnEvent(function(data) {
                if (data.status === "complete") {
                    hideLoading();
                }
            });
        }
    </script>
</head>
<body>
<f:view>

    <jsp:include page="/navbar/NavProvider.jsp" />

    <h:form id="medicineForm" styleClass="container">
    
        <div class="message-container">
            <h:messages globalOnly="true" layout="list" />
        </div>

        <!-- Title -->
        <div class="heading">
            Prescribed Medicines for Prescription ID
            <h:outputText value="#{medicalHistoryController.selectedPrescription.prescriptionId}" />
        </div>

        <!-- Back Button -->
        <div style="margin-bottom: 20px;">
            <h:commandButton value="Back to Prescriptions"
                             action="#{medicalHistoryController.backToPrescription}"
                             styleClass="btn btn-primary"
                             immediate="true" 
                             onclick="showLoading()" />
        </div>

        <!-- Total Records -->
        <h:outputText value="Total Records: #{medicalHistoryController.totalMedicineRecords}" styleClass="info-text"/>

        <!-- Medicines Table -->
        <div class="center-wrapper">
            <h:dataTable value="#{medicalHistoryController.paginatedMedicines}" var="med"
                         styleClass="results-table"
                         rendered="#{not empty medicalHistoryController.allMedicines}">

                <!-- Prescribed ID -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Prescribed ID" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('prescribedId')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'prescribedId' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('prescribedId')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'prescribedId' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.prescribedId}" />
                </h:column>

                <!-- Medicine Name -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Medicine Name" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('medicineName')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'medicineName' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('medicineName')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'medicineName' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.medicineName}" />
                </h:column>

                <!-- Dosage -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Dosage" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('dosage')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'dosage' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('dosage')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'dosage' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.dosage}" />
                </h:column>

                <!-- Type -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Type" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('type')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'type' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('type')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'type' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.type}" />
                </h:column>

                <!-- Duration -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Duration" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('duration')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'duration' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('duration')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'duration' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.duration}" />
                </h:column>

                <!-- Start Date -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Start Date" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('startDate')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'startDate' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('startDate')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'startDate' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.startDate}">
                        <f:convertDateTime pattern="dd-MM-yyyy" />
                    </h:outputText>
                </h:column>

                <!-- End Date -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="End Date" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByAsc('endDate')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'endDate' and medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortMedicinesByDesc('endDate')}" 
                                               rendered="#{!(medicalHistoryController.medicineSortColumn eq 'endDate' and not medicalHistoryController.medicineSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{med.endDate}">
                        <f:convertDateTime pattern="dd-MM-yyyy" />
                    </h:outputText>
                </h:column>

            </h:dataTable>
        </div>

        <!-- Pagination Controls -->
        <h:panelGroup layout="block" styleClass="pagination-panel">
            <h:commandButton value="First" 
                            action="#{medicalHistoryController.goToFirstMedicinePage}" 
                            disabled="#{medicalHistoryController.medicineCurrentPage == 1}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:commandButton value="Previous" 
                            action="#{medicalHistoryController.previousMedicinePage}" 
                            disabled="#{medicalHistoryController.medicineCurrentPage == 1}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:outputText value="Page #{medicalHistoryController.medicineCurrentPage} of #{medicalHistoryController.medicineTotalPages}" />
            <h:commandButton value="Next" 
                            action="#{medicalHistoryController.nextMedicinePage}" 
                            disabled="#{medicalHistoryController.medicineCurrentPage == medicalHistoryController.medicineTotalPages}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:commandButton value="Last" 
                            action="#{medicalHistoryController.goToLastMedicinePage}" 
                            disabled="#{medicalHistoryController.medicineCurrentPage == medicalHistoryController.medicineTotalPages}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
        </h:panelGroup>

    </h:form>
    
    <div id="loadingOverlay" class="loading-overlay" style="display: none;">
        <div class="loading-content">
            <div class="loading-spinner"></div>
            <div>Loading...</div>
        </div>
    </div>
    
    <jsp:include page="/footer/Footer.jsp" />
    
</f:view>
</body>
</html>