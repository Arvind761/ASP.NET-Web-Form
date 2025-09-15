using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspNetPractice
{
    public partial class Submission : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Response.Write("First time page Load");
                int a = 1;
                a = a + 1;
                Response.Write($"Number is : {a}");
            }
            else
            {
                Response.Write("Button clicked ");
                int a = 10;
                a = a + 1;
                Response.Write($"Number is : {a}");

            }

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {

        }
    }
}