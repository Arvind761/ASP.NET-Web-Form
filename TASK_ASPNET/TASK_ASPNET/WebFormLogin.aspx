<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebFormLogin.aspx.cs" Inherits="TASK_ASPNET.WebFormLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">Employee Login</h1>
            <table align="center">
                <tr>
                    <td>Enter Employee Name: </td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is mandatory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>Select Gender: </td>
                    <td>
                        <asp:RadioButton ID="slctMale" GroupName="gender" runat="server" Text="Male" />
                        <asp:RadioButton ID="slctFemale" GroupName="gender" runat="server" Text="Female" />
                    </td>
                </tr>
                <tr>
                    <td>Enter Mobile Number: </td>
                    <td>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>

                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Mobile Number is mandatory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator></td>
                     <td><asp:RegularExpressionValidator ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" runat="server" ErrorMessage="Number should be 10 digit" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td>Select Department: </td>
                    <td>
                        <asp:DropDownList ID="slctDept" runat="server">
                            <asp:ListItem Text="Select Department" Value="D1" />
                            <asp:ListItem Text="HR"/>
                            <asp:ListItem Text="Admin"/>
                            <asp:ListItem Text="Developer"/>
                        </asp:DropDownList>

                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvDept" runat="server" ControlToValidate="slctDept" ErrorMessage="Please select a Country" ForeColor="red" Display="Dynamic" InitialValue="D1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Enter Email ID: </td>
                    <td>
                        <asp:TextBox TextMode="Email" ID="txtEmail" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is mandatory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        <asp:RegularExpressionValidator ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" runat="server" ErrorMessage="Number should be 10 digit" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator></td>                                 
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" /></td>
                </tr>
            </table>
            <asp:Label ID="lblMsg" runat="server"></asp:Label>
            
        </div>
    </form>
</body>
</html>
