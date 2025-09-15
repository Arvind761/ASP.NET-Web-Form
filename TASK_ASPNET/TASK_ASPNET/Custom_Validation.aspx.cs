using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace TASK_ASPNET
{
    public partial class Custom_Validation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtNum.Focus();
            }

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (IsValid)
            {
                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = $"Your data saved in Database";

            }
            else
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = $"Your Custom validation not proper work";
            }

        }

        protected void cvNum_ServerValidate(object source, ServerValidateEventArgs args)
        {
            int num = Convert.ToInt32(txtNum.Text);
            if (num % 2 != 0)
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}