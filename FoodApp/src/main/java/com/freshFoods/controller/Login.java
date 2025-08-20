package com.freshFoods.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.freshFoods.dao.UserDAO;
import com.freshFoods.daoimpl.UserDAOImpl;
import com.freshFoods.model.User;

/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email =req.getParameter("email");
		String password = req.getParameter("password");
		
		UserDAO userDAO = new UserDAOImpl();
		User user = userDAO.getUser(email);
		
		if(user!= null && user.getPassword().equals(password)) {
			
			HttpSession session = req.getSession();
			session.setAttribute("UserLoginDetails", user);
			
			resp.sendRedirect("GetAllRestaurant");
		}
		else {
			req.setAttribute("errorMessage","Invalid Email or Password");														
			req.getRequestDispatcher("loginfail.jsp").forward(req, resp);
		}
	}
}
