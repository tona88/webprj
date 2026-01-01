package com.sunflower.web.controller.admin.blog;

import java.io.IOException;

import com.sunflower.web.service.ArticleService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/blog/list")
public class ListController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String[] pubIds = req.getParameterValues("pub");
        String[] delIds = req.getParameterValues("del");
        String cmd = req.getParameter("cmd");
        switch (cmd) {
            case "일괄공개":
                break;
            case "일괄삭제":
                int[] ids = new int[delIds.length];
                for(int i=0; i<delIds.length; i++){
                    ids[i] = Integer.parseInt(delIds[i]);
                }
                ArticleService as = new ArticleService();
                as.deleteArticleAll(ids);
                break;
        }
        resp.sendRedirect("list");
        

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

        int page = 1;
        if (req.getParameter("p") != null && !req.getParameter("p").equals(""))
            page = Integer.parseInt(req.getParameter("p"));

        String field_ = req.getParameter("f");
        String field = "title";
        if (field_ != null && !field_.equals(""))
            field = field_;

        String query_ = req.getParameter("q");
        String query = "";  
        if (query_ != null && !query_.equals(""))
            query = query_;

        ArticleService articleService = new ArticleService();
        req.setAttribute("articles", articleService.getArticles(field, query, page));
        req.setAttribute("count", articleService.getArticleCount());
        req.getRequestDispatcher("/WEB-INF/view/admin/blog/list.jsp").forward(req, res);

    }

}
