using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class allValidationForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                txtName.Focus();

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (IsValid)
                txtLabel.Text = $"Name : {txtName.Text}<br/> Phone Number: {txtNubmer.Text} <br/> Age: {txtAge.Text}<br/> Pincode: {txtPin.Text}";
            else
            {
                txtLabel.Text = "Validation Failed!";
            }

        }
    }
}