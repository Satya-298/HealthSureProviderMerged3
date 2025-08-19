package com.infinite.jsf.provider.controller;

import javax.faces.context.FacesContext;

import com.infinite.jsf.provider.dao.ProviderDao;
import com.infinite.jsf.provider.daoImpl.ProviderDaoImpl;
import com.infinite.jsf.provider.model.ProviderDashboardDto;

public class DashboardController {
	
	private double totalAmounts;
	private int totalAppointments;
	private int totalPatients;
	private int totalClaims;
	private ProviderDao providerDaoImpl = new ProviderDaoImpl();
	
	public double getTotalAmounts() {
		return totalAmounts;
	}

	public void setTotalAmounts(double totalAmounts) {
		this.totalAmounts = totalAmounts;
	}

	public int getTotalAppointments() {
		return totalAppointments;
	}

	public void setTotalAppointments(int totalAppointments) {
		this.totalAppointments = totalAppointments;
	}

	public int getTotalPatients() {
		return totalPatients;
	}

	public void setTotalPatients(int totalPatients) {
		this.totalPatients = totalPatients;
	}

	public int getTotalClaims() {
		return totalClaims;
	}

	public void setTotalClaims(int totalClaims) {
		this.totalClaims = totalClaims;
	}

	 public DashboardController() {
	        String providerId = (String) FacesContext.getCurrentInstance()
	                .getExternalContext()
	                .getSessionMap()
	                .get("providerId");

	        if (providerId != null) {
	            ProviderDashboardDto dashboard = providerDaoImpl.getDashboardMetrics(providerId);
	            this.totalAppointments = dashboard.getTotalAppointments();
	            this.totalPatients = dashboard.getTotalPatients();
	            this.totalClaims = dashboard.getTotalClaims();
	            this.totalAmounts = dashboard.getTotalAmounts();
	        }
	    }
}
