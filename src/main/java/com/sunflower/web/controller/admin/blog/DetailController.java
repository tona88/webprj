package com.sunflower.web.controller.admin.blog;

import java.io.IOException;

import com.sunflower.web.service.ArticleService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/blog/detail")
public class DetailController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

        int id = Integer.parseInt(req.getParameter("id"));
        ArticleService articleService = new ArticleService();

        req.setAttribute("article", articleService.getArticle(id));
        req.setAttribute("prevArticle",articleService.getPrevArticle(id));
        req.setAttribute("nextArticle",articleService.getNextArticle(id));
        
        req.getRequestDispatcher("/WEB-INF/view/admin/blog/detail.jsp").forward(req, res);

    }
}
