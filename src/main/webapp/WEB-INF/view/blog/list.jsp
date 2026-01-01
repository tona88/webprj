<%@ page language="java" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <link rel="stylesheet" href="/css/style.css" />
            <title>Driming old man</title>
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
                    <div>
                        <c:forEach var="article" items="${articles}">
                            <article>
                                <h3><a href="/blog/detail?id=${article.id}">${article.title}</a>[${article.commentCount}]</h3>
                                <p>
                                    ${article.content}
                                </p>
                                <time datetime="">${article.createAt}</time>
                            </article>
                        </c:forEach>
                    </div>
                </div>
                <!-- 페이지 설정 시작 -->
                    <c:set var="page" value="${(empty param.p) ? 1 : param.p}" />
                    <c:set var="startPage" value="${page-(page-1)%5}" />
                    <c:set var="lastPage" value="${ fn:substringBefore(Math.ceil(count/10),'.')}" />
                <div class="row">
                    <ul class="pager">
                        <c:if test="${startPage gt 1}">
                            <li><a href="/blog/list?p=${startPage-1}"><b> < </b></a></li>
                        </c:if>
                        <c:if test="${startPage le 1}">
                            <li><a href="#" onclick="alert('no more page')"><b> < </b></a></li>
                        </c:if>
                        <c:forEach var="i" begin="0" end="4">
                            <c:if test="${ lastPage >= (startPage+i)}">
                                <li><a href="/blog/list?p=${startPage+i}">${startPage+i}</a></li>
                            </c:if>
                        </c:forEach>
                        <c:if test="${ startPage+4 < lastPage}">
                            <li><a href="/blog/list?p=${startPage+5}"><b>></b></a></li>
                        </c:if>
                        <c:if test="${ startPage+4 >= lastPage }">
                            <li><a href="#" onclick="alert('no more page')"><b>></b></a></li>
                        </c:if>
                    </ul>
                    <span class="pageInfo">
                        ${page} / ${lastPage}
                    </span>
                </div>
                <!-- 페이지설정 끝 -->


                <div class="footer">

                </div>
            </div>
        </body>

        </html>