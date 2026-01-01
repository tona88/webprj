package com.sunflower.web.controller.blog;


import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import com.sunflower.web.service.ArticleService;

@WebServlet("/blog/list")
public class ListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException{

            int page = 1;
            if(req.getParameter("p") != null && ! req.getParameter("p").equals(""))
                page= Integer.parseInt(req.getParameter("p"));
            
            String field_ = req.getParameter("f");
            String field = "title";
            if(field_ != null && ! field_.equals(""))
                field = field_;

            String query_ = req.getParameter("q");
            String query = "";
            if(query_ != null && ! query_.equals(""))
                query = query_;

            ArticleService articleService = new ArticleService();
            req.setAttribute("articles", articleService.getPublicArticles(field,query,page));
            req.setAttribute("count",articleService.getArticleCount());
            req.getRequestDispatcher("/WEB-INF/view/blog/list.jsp").forward(req, res);
        

    }

}
