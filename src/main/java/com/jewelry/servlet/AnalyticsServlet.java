package com.jewelry.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.AnalyticsDAO;
import com.jewelry.model.Analytics;
import com.jewelry.service.BusinessAdvisorService;

@WebServlet("/analytics")
public class AnalyticsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            AnalyticsDAO analyticsDAO = new AnalyticsDAO();

            Analytics analytics = analyticsDAO.getAnalytics();

            BusinessAdvisorService advisorService =
                    new BusinessAdvisorService();

            List<String> insights =
                    advisorService.generateInsights(analytics);

            request.setAttribute("analytics", analytics);
            request.setAttribute("insights", insights);

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("analytics.jsp");

            dispatcher.forward(request, response);

        } catch (Exception e) {

            System.out.println("Analytics Servlet Error:");
            e.printStackTrace();

            response.sendRedirect("error.jsp");
        }
    }
}