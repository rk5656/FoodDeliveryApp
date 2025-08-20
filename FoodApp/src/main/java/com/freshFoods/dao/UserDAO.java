package com.freshFoods.dao;

import java.util.ArrayList;

import com.freshFoods.model.User;



public interface UserDAO {
	
	int addUser(User u);
	ArrayList<User> getAllUsers();
	User getUser(String email);
	int updateUser(User u);
	int deleteUser(String email);

}
