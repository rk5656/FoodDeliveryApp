package com.freshFoods.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.freshFoods.dao.RestaurantDAO;
import com.freshFoods.daoimpl.RestaurantDAOImpl;
import com.freshFoods.model.Restaurant;




@WebServlet("/GetAllRestaurant")
public class GetAllRestaurant extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
		ArrayList<Restaurant> restaurantList = restaurantDAO.getAllrestaurant();
		
		HttpSession session = req.getSession();
		session.setAttribute("restaurantList", restaurantList);
		resp.sendRedirect("home.jsp");
	}
	
		

}
