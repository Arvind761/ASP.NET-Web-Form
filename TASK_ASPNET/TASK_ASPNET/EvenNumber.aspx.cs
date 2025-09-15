using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class EvenNumber : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Unnamed_Click(object sender, EventArgs e)
        {
            int n =Convert.ToInt32(txtNum.Text);
           txtLabel.Text =$"Even Number is {n}: ";
            for (int i = 0; i < n; i++)
            {
                if (i % 2 == 0)
                {
                    txtLabel.Text+=" "+i.ToString();
                }
            }

        }
    }
}