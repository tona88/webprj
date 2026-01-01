<%@ page language="java" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상세보기</title>
    <style>
        .container{
            width:70%;
            /* background-color: orange; */
            margin:0px auto;
            
        }
        .row, .buttons{
            display:flex;
            /* padding:4px 0px; */
        }
        .row{
            border-top:1px solid #ccc;
        }
        .last{
            border-bottom : 1px solid #cccc;
        }
        label{
            padding:6px 12px;
            width:80px;
            background-color:rgb(225, 227, 226);
        }
        .txt{
            flex:1;
            padding:6px 12px;
            /* background-color:beige */
        }
        .content{
            min-height: 300px;
            border-top:1px solid #cccc;
            border-bottom : 1px solid #ccc;
            padding:12px;
        }
        .buttons{
            display:flex;
            justify-content: center;
            margin-top:12px;
            margin-bottom : 12px;
        }
        .buttons a{
            text-decoration: none;
            color:white;
            background-color:green;
            margin-left:4px;
            margin-right:4px;
            padding:4px;
            border-radius: 4px;
            cursor:pointer;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <label>제목</label>
            <div class="txt">${article.title}</div>
        </div>
        <div class="row">
            <label>작성일</label>
            <div class="txt"><fmt:formatDate value="${article.createAt}" pattern="MMM dd, yyyy hh:mm:ss"/></div>
        </div>

        <div class="row">
            <label>작성자</label><div class="txt">${article.writer}</div>
            <label class="lb">조회수</label><div class="txt">${article.hit}</div>
        </div>
        <div class="row">
            <label>첨부파일</label>
            <div class="txt">
                <c:forTokens var="file" items="${article.files}" delims="," varStatus="st">
                    <c:set var="style" value="" />
                    <c:if test="${fn:endsWith(file,'zip')}">
                        <c:set var="style" value="font-weight:bold;color:red" />
                    </c:if>
                    <a download href="/upload/${file}" style="${style}">${fn:toUpperCase(file)}</a>
                    <c:if test="${not st.last}">
                        /
                    </c:if>
                </c:forTokens>
            </div>
        </div>
        <div class="content">
            ${article.content}
        </div>
        <div class="buttons">
            <a href="list">목록</a>
            <a href="update">수정</a>
            <a href="삭제">삭제</a>
        </div>

        <div class="row">
            <label for="">다음글</label>
            <c:if test="${ nextArticle eq null}">
                <div class="txt">다음글이 없습니다.</div>
            </c:if>
            <c:if test = "${nextArticle ne null}">
                <div class="txt">${nextArticle.title}</div>
            </c:if>
        </div>
        <div class="row last">
            <label>이전글</label>
            <c:if test="${ prevArticle eq null}">
                <div class="txt">이전 글이 없습니다.</div>
            </c:if>
            <c:if test = "${prevArticle ne null}">
                <div class="txt">${$prevArticle.title}</div>
            </c:if>
        </div>
    </div>
</body>
</html>