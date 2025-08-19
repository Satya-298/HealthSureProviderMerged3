<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Doctor Appointment Search</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        body {
            background-color: #f3f4f6;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        .content-container {
            padding: 24px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .form-container {
            background: white;
            padding: 60px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }

        h2 {
            text-align: center;
            color: #1d4ed8;
            margin-bottom: 24px;
        }

        .search-fields {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            margin-bottom: 20px;
        }

        .search-field {
            display: flex;
            flex-direction: column;
            min-width: 200px;
        }

        label {
            font-weight: bold;
            margin-bottom: 6px;
        }

        input[type="text"], select {
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .button-group {
            margin-top: 16px;
            display: flex;
            gap: 12px;
            justify-content: center;
        }

        .btn {
            padding: 10px 16px;
            border-radius: 6px;
            border: none;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-blue {
            background-color: #2563eb;
            color: white;
        }

        .btn-blue:hover {
            background-color: #1e40af;
        }

        .btn-gray {
            background-color: #6b7280;
            color: white;
        }

        .btn-gray:hover {
            background-color: #374151;
        }

        /* Disabled button styles */
        .btn:disabled {
            background-color: #d1d5db;
            color: #9ca3af;
            cursor: not-allowed;
        }

        .error {
            color: red;
            margin-top: 4px;
            font-size: 13px;
        }

        .message-container ul  {
            list-style-type: none;
            background-color: #ffe6e6;
            color: #c62828;
            padding: 0.5rem 1rem;
            margin-bottom: 0.5rem;
            border-radius: 0.5rem;
            font-weight: 500;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        }

        .table-wrapper {
            overflow-x: auto;
            margin-top: 20px;
            border: 1px solid #ddd;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            text-align: center;
            background-color: white;
        }

        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            white-space: nowrap;
            position: relative;
        }

        /* Updated header styles */
        th {
            background-color: #1a237e; /* Navy blue background */
            color: white; /* White text */
            font-weight: 600; /* Thicker font weight */
            padding: 12px 10px;
            position: sticky;
            top: 0;
            z-index: 10;
            border-right: 1px solid #2d38a0;
        }

        th:last-child {
            border-right: none;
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
            color: white; /* White sorting icons */
            text-decoration: none !important;
        }

        .sort-icon:hover {
            color: #b3e5fc; /* Light blue on hover */
            text-decoration: none !important;
        }

        /* Remove underline from commandLink elements */
        a {
            text-decoration: none !important;
        }

        /* Specific targeting for JSF commandLink elements */
        .sort-icons a {
            text-decoration: none !important;
            border-bottom: none !important;
        }

        .pagination-panel {
            margin-top: 24px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
        }

        .total-records {
            display: block;
            text-align: left;
            margin-bottom: 10px;
            font-weight: bold;
            color: #1d4ed8;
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

        /* Fix for table grid lines during scrolling */
        td {
            border-right: 1px solid #ddd;
        }

        td:last-child {
            border-right: none;
        }

        tr:last-child td {
            border-bottom: none;
        }

        /* Ensure table maintains structure during scrolling */
        .table-wrapper table {
            min-width: 100%;
        }
        
        /* Status specific styles */
        .status-pending {
            color: #ff9800;
            font-weight: bold;
        }
        
        .status-booked {
            color: #2196f3;
            font-weight: bold;
        }
        
        .status-cancelled {
            color: #f44336;
            font-weight: bold;
        }
        
        .status-completed {
            color: #4caf50;
            font-weight: bold;
        }
        
        /* Updated required field styling */
        .required {
            color: red;
            margin-left: 2px;
        }
        
        .label-container {
            display: flex;
            align-items: center;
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
        
        // Auto-hide success notifications after 3 seconds
        const notifications = document.querySelectorAll(".notification");
        notifications.forEach(notification => {
            setTimeout(() => {
                notification.classList.add("hide");
            }, 3000);
        });
    });
    
    function showLoading() {
        document.getElementById("loadingOverlay").style.display = "flex";
        document.getElementById("historyForm").classList.add("form-disabled");
    }
    
    function hideLoading() {
        document.getElementById("loadingOverlay").style.display = "none";
        document.getElementById("historyForm").classList.remove("form-disabled");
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

    <div class="content-container">
        <h:form id="appointmentForm" styleClass="form-container">
            <h2>Doctor Appointment Search</h2>
            
            <div class="search-fields">
                <div class="search-field">
                    <div class="label-container">
                        <h:outputLabel for="doctorId" value="Doctor ID:" />
                        <span class="required">*</span>
                    </div>
                    <h:inputText id="doctorId" value="#{appointmentController.doctorId}" />
                    <h:message for="doctorId" styleClass="error" />
                </div>

                <div class="search-field">
                    <div class="label-container">
                        <h:outputLabel for="status" value="Appointment Status:" />
                        <span class="required">*</span>
                    </div>
                    <h:selectOneMenu id="status" value="#{appointmentController.status}">
                        <f:selectItem itemLabel="-- Select Status --" itemValue="" />
                        <f:selectItem itemLabel="PENDING" itemValue="PENDING" />
                        <f:selectItem itemLabel="BOOKED" itemValue="BOOKED" />
                        <f:selectItem itemLabel="CANCELLED" itemValue="CANCELLED" />
                        <f:selectItem itemLabel="COMPLETED" itemValue="COMPLETED" />
                    </h:selectOneMenu>
                    <h:message for="status" styleClass="error" />
                </div>
            </div>

            <div class="button-group">
                <h:commandButton value="Search" action="#{appointmentController.loadAppointmentsByStatus}" 
                    styleClass="btn btn-blue" onclick="showLoading()"/>
                <h:commandButton value="Reset" action="#{appointmentController.resetForm}" styleClass="btn btn-gray" />
                <h:commandButton value="Back" action="#{appointmentController.backButton}" 
                    immediate="true" styleClass="btn btn-gray" />
            </div>

            <div class="message-container">
                <h:messages globalOnly="true" layout="list" />
            </div>

            <h:panelGroup rendered="#{not empty appointmentController.paginatedAppointments}">
                <h:outputText value="Total Records: #{appointmentController.totalRecords}" styleClass="total-records" />

                <div class="table-wrapper">
                    <h:dataTable value="#{appointmentController.paginatedAppointments}" var="a" border="1">
                        <!-- Appointment ID -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Appointment ID" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('appointmentId')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'appointmentId' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('appointmentId')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'appointmentId' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.appointmentId}" />
                        </h:column>

                        <!-- Recipient ID -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Recipient ID" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('hId')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'hId' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('hId')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'hId' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.recipient.hId}" />
                        </h:column>

                        <!-- Recipient Name -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Recipient Name" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('recipientName')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'recipientName' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('recipientName')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'recipientName' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.recipient.firstName} #{a.recipient.lastName}" />
                        </h:column>

                        <!-- Status -->
                        <h:column>
                            <f:facet name="header">
                                <h:outputText value="Status" />
                            </f:facet>
                            <h:outputText value="#{a.status}" 
                                styleClass="#{a.status == 'PENDING' ? 'status-pending' : 
                                            a.status == 'BOOKED' ? 'status-booked' : 
                                            a.status == 'CANCELLED' ? 'status-cancelled' : 
                                            'status-completed'}" />
                        </h:column>

                        <!-- Appointment Date -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Appointment Date" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('appointmentDate')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'appointmentDate' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('appointmentDate')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'appointmentDate' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.start}">
                                <f:convertDateTime pattern="dd-MM-yyyy" />
                            </h:outputText>
                        </h:column>

                        <!-- Start Time -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Start Time" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('start')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'start' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('start')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'start' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.start}">
                                <f:convertDateTime pattern="HH:mm" />
                            </h:outputText>
                        </h:column>

                        <!-- End Time -->
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="End Time" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{appointmentController.sortByAsc('end')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'end' and appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{appointmentController.sortByDesc('end')}" 
                                                       rendered="#{!(appointmentController.sortColumn eq 'end' and not appointmentController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{a.end}">
                                <f:convertDateTime pattern="HH:mm" />
                            </h:outputText>
                        </h:column>

                        <!-- Book and Cancel Buttons -->
                        <h:column rendered="#{appointmentController.status eq 'PENDING'}">
                            <f:facet name="header"><h:outputText value="Book" /></f:facet>
                            <h:commandButton value="Book" action="#{appointmentController.approve(a.appointmentId)}" 
                                styleClass="btn btn-blue" onclick="showLoading()" />
                        </h:column>

                        <h:column rendered="#{appointmentController.status eq 'PENDING'}">
                            <f:facet name="header"><h:outputText value="Cancel" /></f:facet>
                            <h:commandButton value="Cancel" action="#{appointmentController.cancel(a.appointmentId)}" 
                                styleClass="btn btn-gray" onclick="showLoading()" />
                        </h:column>
                    </h:dataTable>
                </div>

                <!-- Pagination Controls -->
                <div class="pagination-panel">
                    <h:commandButton value="First" action="#{appointmentController.goToFirstPage}" 
                        disabled="#{appointmentController.currentPage == 1}" styleClass="btn btn-gray" />
                    <h:commandButton value="Previous" action="#{appointmentController.previousPage}" 
                        disabled="#{appointmentController.currentPage == 1}" styleClass="btn btn-gray" />
                    <h:outputText value="Page #{appointmentController.currentPage} of #{appointmentController.totalPages}" />
                    <h:commandButton value="Next" action="#{appointmentController.nextPage}" 
                        disabled="#{appointmentController.currentPage == appointmentController.totalPages}" styleClass="btn btn-gray" />
                    <h:commandButton value="Last" action="#{appointmentController.goToLastPage}" 
                        disabled="#{appointmentController.currentPage == appointmentController.totalPages}" styleClass="btn btn-gray" />
                </div>
            </h:panelGroup>
        </h:form>
    </div>
    
    <div id="loadingOverlay" class="loading-overlay" style="display: none;">
        <div class="loading-content">
            <div class="loading-spinner"></div>
            <div>Searching...</div>
        </div>
    </div>
    
    <jsp:include page="/footer/Footer.jsp" />
    
</f:view>
</body>
</html>