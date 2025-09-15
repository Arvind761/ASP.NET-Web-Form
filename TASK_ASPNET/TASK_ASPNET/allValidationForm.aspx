<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="allValidationForm.aspx.cs" Inherits="TASK_ASPNET.allValidationForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>Enter Name:</td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvName" runat="server" ErrorMessage="Name is Mandatory" Display="Dynamic" ControlToValidate="txtName" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>Enter Phone Number:</td>
                    <td>
                        <asp:TextBox ID="txtNubmer" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPhone" runat="server" ErrorMessage="Phone Number is Mandatory" Display="Dynamic" ControlToValidate="txtNubmer" ForeColor="Red"></asp:RequiredFieldValidator></td>
                    <td>
                        <asp:RegularExpressionValidator ID="rnvPhone" ControlToValidate="txtNubmer" ValidationExpression="^[0][6-9]\d{9}$|^[6-9]\d{9}$" ErrorMessage="Phone Number Should be 10 digits" ForeColor="Red" Display="Dynamic" runat="server"></asp:RegularExpressionValidator></td>
                </tr>

                <tr>
                    <td>Enter Your Age:</td>
                    <td>
                        <asp:TextBox ID="txtAge" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvAge" runat="server" ErrorMessage="Age is Mandatory" Display="Dynamic" ControlToValidate="txtAge" ForeColor="Red"></asp:RequiredFieldValidator></td>
                    <td>
                        <asp:RangeValidator ID="rnvAge" ErrorMessage="Enter Age between 18 to 65" ForeColor="Red" ControlToValidate="txtAge" MinimumValue="18" MaximumValue="65" Type="Integer" runat="server" Display="Dynamic"></asp:RangeValidator></td>
                </tr>
                <tr>
                    <td>Enter Pincode:</td>
                    <td>
                        <asp:TextBox ID="txtPin" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPin" runat="server" ErrorMessage="Pincode is Mandatory" Display="Dynamic" ControlToValidate="txtPin" ForeColor="Red"></asp:RequiredFieldValidator></td>
                    <td>
                        <asp:RegularExpressionValidator ID="rgvPin" ControlToValidate="txtPin" ValidationExpression="\d{6,6}" ErrorMessage="Enter Pincode Format" ForeColor="Red" Display="Dynamic" runat="server"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" /></td>
                </tr>

            </table>
            <asp:Label ID="txtLabel" runat="server" align="center"></asp:Label>
        </div>
    </form>
</body>
</html>
