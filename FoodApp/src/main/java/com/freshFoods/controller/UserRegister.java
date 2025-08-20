package com.freshFoods.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.freshFoods.dao.UserDAO;
import com.freshFoods.daoimpl.UserDAOImpl;
import com.freshFoods.model.User;

/**
 * Servlet implementation class UserRegister
 */

public class UserRegister extends HttpServlet {
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String userName = req.getParameter("userName");
		String email = req.getParameter("email");
		String phonenumber = req.getParameter("phonenumber");
		String password = req.getParameter("password");
		String cpassword = req.getParameter("cpassword");
	
		if ( email.isEmpty() || userName.isEmpty() || password.isEmpty() || phonenumber.isEmpty()) {
			
			resp.sendRedirect("loginfail.jsp");
			return;
			
		}
		
		if(password.equals(cpassword)) {
			User u =new User(userName, email, phonenumber, password);
			
			UserDAO userDAO = new UserDAOImpl();
			int status = userDAO.addUser(u);
			
			if(status==1) {
				resp.sendRedirect("login.jsp");
			}
			else {
				resp.sendRedirect("loginfail.jsp");
			}
		}
		else {
			resp.sendRedirect("loginfail.jsp");
		}
		
		
	}

}
