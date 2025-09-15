<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdoWithValidation.aspx.cs" Inherits="ExamValidationAdo.AdoWithValidation" %>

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
                    <td>EmpId: </td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="reqvId" ControlToValidate="txtId" ErrorMessage="Id is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>

                </tr>
                <tr>
                    <td>EmpName: </td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvName" ControlToValidate="txtName" ErrorMessage="Name is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>EmpJOb: </td>
                    <td>
                        <asp:DropDownList ID="slJob" runat="server">
                            <asp:ListItem Text="-select option-" Value="j1" />
                            <asp:ListItem Text="Developer" />
                            <asp:ListItem Text="Manager" />
                            <asp:ListItem Text="Clerk" />
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvJlist" ControlToValidate="slJob" InitialValue="j1" ErrorMessage="Job type Is mondatory" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>EmpSalary: </td>
                    <td>
                        <asp:TextBox ID="txtSal" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvSal" ControlToValidate="txtSal" ErrorMessage="salary is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>EGender: </td>
                    <td>
                        <asp:RadioButton ID="rdMale" runat="server" Text="Male" GroupName="gender" />
                        <asp:RadioButton ID="rdFemale" runat="server" Text="Female" GroupName="gender" />
                    </td>
                </tr>
                <tr>
                    <td>EmpDept: </td>
                    <td>
                        <asp:DropDownList ID="slDeptList" runat="server">
                            <asp:ListItem Text="-select option-" Value="d1" />
                            <asp:ListItem Text="HR" />
                            <asp:ListItem Text="IT" />
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="slDlist" ControlToValidate="slDeptList" InitialValue="d1" ErrorMessage="Dept Name is Mandatory" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>EAge: </td>
                    <td>
                        <asp:TextBox ID="txtAge" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvAge" ControlToValidate="txtAge" ErrorMessage="Age is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                   <td><asp:RangeValidator
                        ID="rgAge"
                        ControlToValidate="txtAge"
                        MinimumValue="18"
                        MaximumValue="65"
                        ErrorMessage="Age between 18 to 65"
                        ForeColor="Red"
                        runat="server">
                    </asp:RangeValidator>
                       </td>

                </tr>
                <tr>
                    <td>EPhone Number: </td>
                    <td>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPhone" ControlToValidate="txtPhone" ErrorMessage="Phone Number is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                    <td>
                        <asp:RegularExpressionValidator ID="rgPhone" ControlToValidate="txtPhone" ValidationExpression="^[0-9]{10}$" ErrorMessage="number should be 10 digit" Display="Dynamic" ForeColor="Red" runat="server"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td>EPinCode: </td>
                    <td>
                        <asp:TextBox ID="txtPin" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPin" ControlToValidate="txtPin" ErrorMessage="Pincode is Required" ForeColor="Red" Display="Dynamic" runat="server"></asp:RequiredFieldValidator></td>
                    <td>
                        <asp:RegularExpressionValidator ID="rgPin" ControlToValidate="txtPin" ValidationExpression="^[1-9][0-9]{5}$" ErrorMessage="number should be 10 digit" Display="Dynamic" ForeColor="Red" runat="server"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnSubmit" Text="Submit" runat="server" OnClick="btnSubmit_Click" />
                    </td>
                </tr>

            </table>
        </div>
    </form>
</body>
</html>
