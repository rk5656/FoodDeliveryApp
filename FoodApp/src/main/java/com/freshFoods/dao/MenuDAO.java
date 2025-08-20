package com.freshFoods.dao;

import java.util.ArrayList;

import com.freshFoods.model.Menu;

public interface MenuDAO {


	int addMenuItem(Menu m);
	ArrayList<Menu> getAllMenu(int restaurantId);//done
	ArrayList<Menu> getMenuItem(int menuId ); //done
	ArrayList<Menu> getAllMenuItems(String itemName); //done
	
	int updateMenu(Menu m);
	int deleteMenu(String menuName);
}
