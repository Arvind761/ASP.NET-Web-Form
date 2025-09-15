using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class PalindromeNum : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btncheckPalin_Click(object sender, EventArgs e)
        {
            int num=Convert.ToInt32(txtNum.Text);
            int m = num;
            int r = 0, revNum=0;
            while (m > 0)
            {
                r = m % 10;
                revNum = revNum * 10 + r;
                m = m / 10; 
            }
            if (num == revNum)
            {
                txtLabel.Text = $"Number is Palindrome {num}=={revNum}";
            }
            else
            {
                txtLabel.Text = $"Number is Not Palindrome {num}!={revNum}";
            }

        }
    }
}