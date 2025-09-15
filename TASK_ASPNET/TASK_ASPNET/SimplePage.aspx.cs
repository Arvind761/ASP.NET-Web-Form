using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class SimplePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            Response.Write($"The Student Id is :- {txtID.Text}<br/>");
            
            Response.Write($"The Student Name is :- {txtName.Text}<br/>");
            Response.Write($"The Student Age is :- {txtAge.Text}<br/><br/>");
        }
    }
}