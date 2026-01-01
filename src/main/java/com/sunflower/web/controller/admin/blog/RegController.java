package com.sunflower.web.controller.admin.blog;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Collection;

import com.sunflower.web.entity.Article;
import com.sunflower.web.service.ArticleService;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig(
    fileSizeThreshold = 1024*1024,
    maxFileSize = 1024*1024*50,
    maxRequestSize = 1024*1024*50*5
)
@WebServlet("/admin/blog/reg")
public class RegController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException,ServletException {

        req.getRequestDispatcher("/WEB-INF/view/admin/blog/reg.jsp").forward(req,res);

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException ,ServletException{

         String title = req.getParameter("title");

        String content = req.getParameter("content");

        String pub_ = req.getParameter("pub");
        boolean pub = false;
        if(pub_ != null){
            pub = true;
        }

        InputStream is = null;
        FileOutputStream fos = null;
        String realPath= req.getServletContext().getRealPath("/upload");
        File path= new File(realPath);
        if(!path.exists())
            path.mkdirs();
        Collection<Part> fileParts= req.getParts();
        StringBuilder builder = new StringBuilder();

        for(Part filePart : fileParts){
            if( ! filePart.getName().equals("file")) continue;
            if( filePart.getSize() == 0 ) continue;
            
            is = filePart.getInputStream();
            
            //전체 경로 파일명
            String fileName = filePart.getSubmittedFileName();
            String filePath = realPath+File.separator+fileName;
            builder.append(fileName);
            builder.append(",");

            fos = new FileOutputStream(filePath);
            int size = 0;
            byte[] buffer = new byte[1024];
            while((size = is.read(buffer)) != -1)
                fos.write(buffer,0,size);
            
            if(is != null) is.close();
            if(fos != null) fos.close();
            
        }
        builder.delete(builder.length()-1,builder.length());
        Article article  = new Article(title,content,"rose",pub,builder.toString());
        ArticleService articleService = new ArticleService();
        articleService.insertArticle(article);
        
        res.sendRedirect("list");
        
    }
}
    