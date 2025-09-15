<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRegistration.aspx.cs" Inherits="ExamValidation.StudentRegistration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">

        <div>
            <h1>Registration Form</h1>
            <table>
                <tr>
                    <td>Enter The Name&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvName" ControlToValidate="txtName" runat="server" ErrorMessage="Name is Mandatory" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Select Gender&nbsp;</td>
                    <td>
                        <asp:RadioButton ID="txtMale" GroupName="gender" Text="Male" runat="server" />
                        <asp:RadioButton ID="txtFemale" GroupName="gender" Text="FeMale" runat="server" />
                    </td>
                    <td>
                        
                </tr>
                <tr>
                    <td>Select Course&nbsp;</td>
                    <td>
                        <asp:DropDownList ID="slCourse" runat="server">
                            <asp:ListItem Text="-Select Option-" Value="C1" />
                            <asp:ListItem Text="Java" />
                            <asp:ListItem Text="DotNet" />
                            <asp:ListItem Text="Python" />
                        </asp:DropDownList>

                        &nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvCourse" ControlToValidate="slCourse" runat="server" ErrorMessage="Select is mantory" ForeColor="Red" Display="Dynamic" InitialValue="C1"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Enter Email ID&nbsp;</td>
                    <td>
                        <asp:TextBox TextMode="Email" runat="server" ID="txtEmail"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvEmail" ControlToValidate="txtEmail" runat="server" ErrorMessage="Email is mantory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Enter Age&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvAge" ControlToValidate="txtAge" runat="server" ErrorMessage="Age is mantory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                   <td> <asp:RangeValidator ID="rnvAge" ControlToValidate="txtAge" MinimumValue="18" MaximumValue="50" ErrorMessage="Age Must be Between 18 To 50" Type="Integer" Display="Dynamic" ForeColor="Red" runat="server"></asp:RangeValidator></td>
                </tr>
                <tr>
                    <td>Enter Password&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtPwd" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPwd" ControlToValidate="txtPwd" runat="server" ErrorMessage="Password is mantory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Enter Confirm Password&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtCPwd" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvCPwd" ControlToValidate="txtCPwd" Text="*" runat="server" ErrorMessage="Confirm password is mantory" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                    <td><asp:CompareValidator ID="cmpVPwd" ControlToCompare="txtPwd" ControlToValidate="txtCPwd" ErrorMessage="cp should be Match" ForeColor="Red" runat="server" Display="Dynamic"></asp:CompareValidator></td>
                </tr>
                <tr>
                    <td>Select city&nbsp;</td>
                    <td>
                        <asp:DropDownList ID="ddlcity" runat="server">
                            <asp:ListItem Text="-Select Option-" Value="D1" />
                            <asp:ListItem Text="Noida" />
                            <asp:ListItem Text="Delhi" />
                            <asp:ListItem Text="Hyderbad" />
                        </asp:DropDownList>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvCity" ControlToValidate="ddlcity" runat="server"  ErrorMessage="City Field Mandatory" InitialValue="D1" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Enter Pin code&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtPin" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPin" ControlToValidate="txtPin" runat="server" ErrorMessage="Pincode is Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                    <td><asp:RegularExpressionValidator ID="rgvPin" ControlToValidate="txtPin" ValidationExpression="\d{6}" ErrorMessage="pincode Should be 6 digit" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" runat="server"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td>Enter Date &nbsp;</td>
                    <td>
                        <asp:TextBox TextMode="Date" ID="txtDate" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvDate" ControlToValidate="txtDate" runat="server" ErrorMessage="Date is Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>&nbsp;</td>
                </tr>
                <tr>
                    <td>Enter Mobile No.&nbsp;</td>
                    <td>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>&nbsp;</td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvPhone" ControlToValidate="txtPhone" runat="server" ErrorMessage="Phone No. is Required" Display="Dynamic" ForeColor="red"></asp:RequiredFieldValidator>&nbsp;</td>
                    <td><asp:RegularExpressionValidator ID="rgvPhone" ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Phone no. should be 10 digit" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" runat="server" EnableClientScript="true"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button runat="server" Text="Submit" OnClick="Unnamed_Click"></asp:Button>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
            
            <asp:Label ID="lblMsg" runat="server"></asp:Label>



        </div>
    </form>
</body>
</html>
