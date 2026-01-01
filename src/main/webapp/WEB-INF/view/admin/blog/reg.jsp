<%@ page language="java" pageEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        .container{
            background-color:#f2f2f2;
            padding : 25px;
            margin:0 auto;
            width:70%;
           
        }
        input[type=text],input[type=file],textarea{
            width:100%;
            margin-top:8px;
            margin-bottom:12px;
            padding:6px;
            border:1px solid #ccc;
            border-radius: 4px; 
            resize:vertical;
        }
        input[type=submit]{
            float:right;
            padding:4px 20px;
            cursor:pointer;
        
        }
        .row{
            overflow:hidden;
            /* background-color: orange; */

        }

    </style>
    <title>Regist Article</title>
</head>
<body>
    <header>

    </header>
    <main>
        <div class="container">
            <form action="reg" method="post" enctype="multipart/form-data">
                <label for="title">제목</label>
                <input type="text" placeholder="제목을" 입력하세요="" name="title">
                <label for="file"> 파일 업로드</label>
                <input type="file" name="file"/><input type="file" name="file"/>
                <label for="content">내용</label>
                <textarea name="content" style="height:300px"></textarea>
                <label for="">
                    <input type="checkbox" name="pub"/>게시글 공개하기
                </label>
                <div class="row">
                    <input type="submit" value="등록">
                </div>
            </form>
        </div>
    </main>
    <footer>

    </footer>
</body>
</html>