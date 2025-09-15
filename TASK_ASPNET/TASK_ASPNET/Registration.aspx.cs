using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void txtSubmit_Click(object sender, EventArgs e)
        {
            int sub1 = Convert.ToInt32(txtSub1.Text);
            int sub2 = Convert.ToInt32(txtSub2.Text);
            int sub3 = Convert.ToInt32(txtSub3.Text);
            if (sub1 >= 35&& sub2>=35 && sub3>=35)
            {
                txtLabel.Text = $"Pass  ";
                int avg = (sub1 + sub2 + sub3) / 3;
                if (avg <= 100 && avg >= 80)
                {
                    txtLabel.Text += "Grade A";
                }
                else if (avg <= 79 && avg >= 70)
                {
                    txtLabel.Text += "Grade B";
                }
                else if (avg <= 69 && avg >= 60)
                {
                    txtLabel.Text += "Grade C";
                }
                else
                {
                    txtLabel.Text += "Grade D";
                }
            }
            else
            {
                txtLabel.Text = $"Fail  ";
            }
            

        }

        protected void txtReset_Click(object sender, EventArgs e)
        {
            txtId.Text=txtName.Text=txtSub1.Text=txtSub2.Text= txtSub3.Text = "";
        }
    }
}