<%@ Page Language="C#" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>Registration Page</h1>
    <input text=""></input>
   <h1>
        Date : 
        <% Response.Write(DateTime.Now.ToShortDateString());%>
        <br>
       Time: 
        <% Response.Write(DateTime.Now.ToLongTimeString());%>
    
        
    </h1>
</body>

</html>