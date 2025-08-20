package com.freshFoods.model;

public class Restaurant {
	
	private int restaurantId;
	private String restaurantName;
	private String cuisineType;
	private int deliveryTime;
	private String restaurantAddress;
	private double rating;
	private boolean isActive;
	private String image;
	
	
	public Restaurant() {
		
	}


	public Restaurant(int restaurantId, String restaurantName, String cuisineType, int deliveryTime, String restaurantAddress,
			 double rating, boolean isActive, String image) {
		super();
		this.restaurantId = restaurantId;
		this.restaurantName = restaurantName;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.restaurantAddress = restaurantAddress;
//		this.adminUserId = adminUserId;
		this.rating = rating;
		this.isActive = isActive;
		this.image = image;
	}


	
	
	public Restaurant(String restaurantName, String cuisineType, int deliveryTime, String restaurantAddress, int adminUserId,
			double rating, boolean isActive, String imagePath) {
		super();
		this.restaurantName = restaurantName;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.restaurantAddress = restaurantAddress;
//		this.adminUserId = adminUserId;
		this.rating = rating;
		this.isActive = isActive;
		this.image = image;
	}


	public int getRestaurantId() {
		return restaurantId;
	}


	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}


	public String getRestaurantName() {
		return restaurantName;
	}


	public void setRestaurantName(String restaurantName) {
		this.restaurantName = restaurantName;
	}


	public String getCuisineType() {
		return cuisineType;
	}


	public void setCuisineType(String cuisineType) {
		this.cuisineType = cuisineType;
	}


	public int getDeliveryTime() {
		return deliveryTime;
	}


	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}


	public String getRestaurantAddress() {
		return restaurantAddress;
	}


	public void setRestaurantAddress(String restaurantAddress) {
		this.restaurantAddress = restaurantAddress;
	}


//	public int getAdminUserId() {
//		return adminUserId;
//	}
//
//
//	public void setAdminUserId(int adminUserId) {
//		this.adminUserId = adminUserId;
//	}


	public double getRating() {
		return rating;
	}


	public void setRating(double rating) {
		this.rating = rating;
	}


	public boolean isActive() {
		return isActive;
	}


	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}


	public String getImage() {
		return image;
	}


	public void setImage(String image) {
		this.image = image;
	}


	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", restaurantName=" + restaurantName + ", cuisiveType="
				+ cuisineType + ", deliveryTime=" + deliveryTime + ", restaurantAddress=" + restaurantAddress + ", rating=" + rating + ", isActive=" + isActive + ", image=" + image + "]";
	}
	
	
	
	

}
