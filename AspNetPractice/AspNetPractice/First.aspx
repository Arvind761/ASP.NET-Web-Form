<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="First.aspx.cs" Inherits="AspNetPractice.First" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Server Date : <%Response.Write(DateTime.Now.ToShortDateString()); %>
            <br />
            Server Time : <%Response.Write(DateTime.Now.ToShortTimeString()); %>
        </div>
    </form>
</body>
</html>
