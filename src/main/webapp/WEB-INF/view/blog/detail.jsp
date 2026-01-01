<%@ page language="java" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/style.css"/>
     <link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.8.2/css/all.min.css"
  />

    <title>${article.title}</title>
</head>
<body>
      <div class="container">
                <div class="header">
                    <div class="row">
                        <h1 class="logo">/sufnfds</h1>
                        <ul class="nav">
                            <li>Java</li>
                            <li>Java Script</li>
                            <li>Database</li>
                            <li>css</li>
                        </ul>
                    </div>
                    <div class="row">
                        <span>494 post</span>
                    </div>
                </div>
                <div class="content">
                    <div class="title">
                        <h3>${article.title}</h3>
                        <c:forTokens var="file" items="${article.files}" delims="," varStatus="st">
                            <c:set var="style" value=""/>
                            <c:if test="${fn:endsWith(file,'zip')}">
                                <c:set var="style" value="font-weight:bold;color:red" />
                            </c:if>
                            <a href="${file}" style="${style}">${fn:toUpperCase(file)}</a>
                            <c:if test="${not st.last}">
                                /
                            </c:if>
                        </c:forTokens>
                    </div>
                </div>

                   <p>
                    ${article.content}
                   </p>
                </div>
                <div class="row">
                    <div class="written_date">
                      <img height="18" width="18" src="/images/time-line.svg" />
                      <span><fmt:formatDate value="${article.createAt}" pattern="MMM dd,yyyy"/></span>
                    </div>
                    <div class="hit"><span><fmt:formatNumber value="${article.hit}"/></span></div>
                    <div class="tags"><a href="">Git</a><a href="">cli</a></div>
                </div>
                <div class="footer">

                </div>
            </div>
</html>