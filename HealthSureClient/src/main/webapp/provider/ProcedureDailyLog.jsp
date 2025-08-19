<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>

<html>
<head>
    <title>Procedure Daily Logs</title>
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
            min-width: 800px;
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
        
        .procedure-info {
            margin-bottom: 20px;
            background-color: #f8fafc;
            padding: 15px;
            border-radius: 6px;
            border-left: 4px solid #2563eb;
        }
        
        .procedure-info h3 {
            margin-top: 0;
            color: #1e40af;
            border-bottom: 1px solid #e2e8f0;
            padding-bottom: 10px;
        }
        
        .panel-grid {
            width: 100%;
            border-collapse: collapse;
        }
        
        .panel-grid td {
            padding: 8px;
            border: none;
        }
        
        .panel-grid td:first-child {
            font-weight: bold;
            width: 120px;
            color: #374151;
        }
        
        hr {
            border: 0;
            height: 1px;
            background: #e5e7eb;
            margin: 20px 0;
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
            document.getElementById("logForm").classList.add("form-disabled");
        }
        
        function hideLoading() {
            document.getElementById("loadingOverlay").style.display = "none";
            document.getElementById("logForm").classList.remove("form-disabled");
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

    <h:form id="logForm" styleClass="container">
        <div class="message-container">
            <h:messages globalOnly="true" layout="list" />
        </div>
        
        <h2 class="heading">Procedure Daily Log</h2>
        
        <!-- Back Button -->
        <div style="margin-bottom: 20px;">
            <h:commandButton value="Back to Prescriptions"
                             action="#{medicalHistoryController.backToMedicalProcedure}"
                             styleClass="btn btn-primary"
                             immediate="true" 
                             onclick="showLoading()" />
        </div>
        
        <div class="procedure-info">
            <h3>Procedure Details</h3>
            <h:panelGrid columns="2" cellpadding="5" styleClass="panel-grid">
                <h:outputText value="Procedure ID:" />
                <h:outputText value="#{medicalHistoryController.medicalProcedure.procedureId}" />

                <h:outputText value="Diagnosis:" />
                <h:outputText value="#{medicalHistoryController.medicalProcedure.diagnosis}" />

                <h:outputText value="Recipient:" />
                <h:outputText value="#{medicalHistoryController.medicalProcedure.recipient.firstName} #{medicalHistoryController.medicalProcedure.recipient.lastName}" />
            </h:panelGrid>
        </div>

        <hr/>

        <h3 style="color: #1e40af;">Daily Logs</h3>
        <div class="info-text">
            <h:outputText value="Total Records: #{medicalHistoryController.totalLogRecords}"/>
        </div>

        <!-- Logs Table -->
        <div class="center-wrapper">
            <h:dataTable value="#{medicalHistoryController.paginatedLogs}" var="log"
                         styleClass="results-table"
                         rendered="#{not empty medicalHistoryController.paginatedLogs}">
            
                <!-- Date Column -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Date" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortLogsByAsc('logDate')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'logDate' and medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortLogsByDesc('logDate')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'logDate' and not medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{log.logDate}">
                        <f:convertDateTime pattern="yyyy-MM-dd" />
                    </h:outputText>
                </h:column>

                <!-- Notes Column -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Notes" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortLogsByAsc('notes')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'notes' and medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortLogsByDesc('notes')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'notes' and not medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{log.notes}" />
                </h:column>

                <!-- Vital Signs Column -->
                <h:column>
                    <f:facet name="header">
                        <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                            <h:outputText value="Vital Signs" />
                            <h:panelGroup styleClass="sort-icons">
                                <h:commandLink action="#{medicalHistoryController.sortLogsByAsc('vitals')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'vitals' and medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▲</h:commandLink>
                                <h:commandLink action="#{medicalHistoryController.sortLogsByDesc('vitals')}" 
                                               rendered="#{!(medicalHistoryController.logSortColumn eq 'vitals' and not medicalHistoryController.logSortAscending)}" 
                                               styleClass="sort-icon">▼</h:commandLink>
                            </h:panelGroup>
                        </h:panelGroup>
                    </f:facet>
                    <h:outputText value="#{log.vitals}" />
                </h:column>
            </h:dataTable>
        </div>

        <!-- Pagination Controls -->
        <h:panelGroup layout="block" styleClass="pagination-panel">
            <h:commandButton value="First" 
                            action="#{medicalHistoryController.goToFirstLogPage}" 
                            disabled="#{medicalHistoryController.logCurrentPage == 1}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:commandButton value="Previous" 
                            action="#{medicalHistoryController.goToPreviousLogPage}" 
                            disabled="#{medicalHistoryController.logCurrentPage == 1}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:outputText value="Page #{medicalHistoryController.logCurrentPage} of #{medicalHistoryController.totalLogPages}" />
            <h:commandButton value="Next" 
                            action="#{medicalHistoryController.goToNextLogPage}" 
                            disabled="#{medicalHistoryController.logCurrentPage == medicalHistoryController.totalLogPages}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
            <h:commandButton value="Last" 
                            action="#{medicalHistoryController.goToLastLogPage}" 
                            disabled="#{medicalHistoryController.logCurrentPage == medicalHistoryController.totalLogPages}" 
                            styleClass="btn" 
                            onclick="showLoading()" />
        </h:panelGroup>

        <br/>
        <h:commandButton value="Back to Procedures" 
                        action="MedicalProcedureSearch?faces-redirect=true" 
                        styleClass="btn btn-primary"
                        onclick="showLoading()" />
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