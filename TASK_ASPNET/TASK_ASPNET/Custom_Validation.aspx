<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Custom_Validation.aspx.cs" Inherits="TASK_ASPNET.Custom_Validation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Custom Validation</title>
    <script>
        function CustomValidation(source, args) {

            if (txtNum.value % 2 != 0) {
                args.IsValid = true;
            }
            else {
                var label = document.getElementById('<%=lblMsg.ClientID%>');
                label.innerText = '';
                args.IsValid = false;
            }

          <%--  let num = document.getElementById('<%=txtNum.ClientID%>').value;
            if (num % 2 != 0) {
                args.IsValid = true;
            }
            else {
                var label = document.getElementById('<%=lblMsg.ClientID%>');
                label.innerText = '';
                args.IsValid = false;
            }--%>
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">Custom Validator</h1>
            <table align="center">
                
                <tr>
                    <td>Enter A Number: </td>
                    <td><asp:TextBox ID="txtNum" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:CustomValidator ID="cvNum" runat="server" ControlToValidate="txtNum" ClientValidationFunction="CustomValidation" ErrorMessage="Number Should be Even Number." ForeColor="Red" OnServerValidate="cvNum_ServerValidate"></asp:CustomValidator></td>
                </tr>
                <tr>
                    <td></td>
                    <td><asp:button  ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click"/></td>
                </tr>
            </table>
            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
