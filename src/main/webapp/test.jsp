<%@ page language="java" pageEncoding="utf-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>


    <%
        int[] ids = new int[]{1,2,3};
        String param = "";y
        for(int i=0; i<ids.length;i++){
            param += ids[i];
            if(i < (ids.length-1)){
                param += ", ";
            }
        }
    %>
    <%=   param%>
</body>
</html>