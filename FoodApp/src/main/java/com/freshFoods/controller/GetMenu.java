package com.freshFoods.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.freshFoods.daoimpl.MenuDAOImpl;
import com.freshFoods.dao.MenuDAO;
import com.freshFoods.model.Menu;
import com.freshFoods.dao.RestaurantDAO;
import com.freshFoods.daoimpl.RestaurantDAOImpl;
import com.freshFoods.model.Restaurant;


public class GetMenu extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String id=req.getParameter("resId");
		int resid=Integer.parseInt(id);
		
		RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
		Restaurant restaurant = restaurantDAO.getSpecificRestaurant(resid);
		HttpSession session = req.getSession();
		if(restaurant != null) {
			session.setAttribute("restaurantName", restaurant.getRestaurantName());
		
		MenuDAO menudao = new MenuDAOImpl();
		
		List<Menu> menulist = menudao.getAllMenu(resid);
		
		
		if(menulist!=null) {
		
		
		
		
		
		session.setAttribute("menuList", menulist);
		
		resp.sendRedirect("menu.jsp");
		}
		else{
			resp.sendRedirect("home.jsp");	
		}
		
	}
       
   

}
}
