using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class WebFormLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                txtName.Focus();

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string str = "";
            if (slctMale.Checked)
            {
                str = "Male";
            }
            if (slctFemale.Checked) {
                str = "Female";
            }
            if (IsValid)
            {
                lblMsg.Text = $"Name : {txtName.Text}<br/> Gender : {str}<br/>Phone Number : {txtPhone.Text}<br/>Email ID : {txtEmail.Text}<br/>Select Department : {slctDept.Text}<br/>";

            }
            else
            {

            }

        }
    }
}