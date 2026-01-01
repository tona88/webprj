package com.sunflower.web.controller.blog;

import java.io.IOException;

import com.sunflower.web.service.ArticleService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("blog/detail")
public class DetailController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

        int id = Integer.parseInt(req.getParameter("id"));

        req.setAttribute("article", new ArticleService().getArticle(id));
        req.getRequestDispatcher("/WEB-INF/view/blog/detail.jsp").forward(req, res);

    }
}
