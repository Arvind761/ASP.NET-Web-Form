using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ExamValidation
{
    public partial class StudentRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Unnamed_Click(object sender, EventArgs e)
        {
            if (IsValid)
            {
                string gender = "";
                if (txtMale.Checked)
                {
                    gender = "Male";
                }
                if (txtFemale.Checked)
                {
                    gender = "Female";
                }
                lblMsg.Text = $"Name : {txtName.Text}<br/> Gender : {gender}<br/> Course : {slCourse.SelectedItem.Text}<br/> EmailId : {txtEmail.Text}<br/> Age : {txtAge.Text}<br/> Password : {txtPwd.Text}<br/> Confirm Password : {txtCPwd.Text}<br/> City : {ddlcity.SelectedItem.Text}<br/> Pincode : {txtPin.Text}<br/>  Date : {txtDate.Text}<br/> Phone No. : {txtPhone.Text}<br/> ";
            }
        }
    }
}