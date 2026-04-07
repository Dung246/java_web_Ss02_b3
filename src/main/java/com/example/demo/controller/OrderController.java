package com.example.demo.controller;

import com.example.demo.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet("/orders")
public class OrderController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Order> orders = new ArrayList<>();
        orders.add(new Order("ORD001", "Laptop Dell", 25000000, new Date()));
        orders.add(new Order("ORD002", "Chuột không dây", 500000, new Date()));
        orders.add(new Order("ORD003", "Bàn phím cơ", 1200000, new Date()));

        request.setAttribute("orders", orders);

        synchronized (request.getServletContext()) {
            Integer count = (Integer) request.getServletContext().getAttribute("totalViewCount");
            if (count == null) count = 0;
            count++;
            request.getServletContext().setAttribute("totalViewCount", count);
        }

        request.getRequestDispatcher("/orders.jsp").forward(request, response);
    }
}