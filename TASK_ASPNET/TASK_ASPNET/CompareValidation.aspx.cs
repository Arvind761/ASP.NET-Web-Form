using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class CompareValidation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                txtEmail.Focus();


        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (IsValid)
                txtLabel.Text = $"Data saved in Database:";
            else
                txtLabel.Text = $"Data Save Failed beacuase validation:";

        }
    }
}