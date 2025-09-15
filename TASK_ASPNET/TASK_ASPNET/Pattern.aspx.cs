using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class Pattern : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPattern_Click(object sender, EventArgs e)
        {
            int row = Convert.ToInt32(txtNum.Text);
            for (int i = 1; i <= row; i++) {
            for(int j = 0; j <i; j++)
                {
                    txtLabel.Text += $"*";
                }
                txtLabel.Text += "<br/>";
            
                    
             }
        }
    }
}