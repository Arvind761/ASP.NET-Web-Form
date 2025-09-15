using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class Login : System.Web.UI.Page
    {
        static int count = 0;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if(txtname.Text=="admin" && txtPwd.Text== "admin")
            {
                Response.Redirect("Success.aspx");

            }
            else
            {
                txtLabel.Text=$"invalid Username and password";
                count++;

            }
            if (count > 3)
            {
                txtname.ReadOnly = true;
                txtPwd.ReadOnly = true;
                btnLogin.Enabled = false;
                txtLabel.Text=$"u reached your maximum limit try again after some time";

            }
            

        }
    }
}