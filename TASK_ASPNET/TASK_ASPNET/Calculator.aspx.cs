using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class Calculator : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            int num1=int.Parse(txtNum1.Text);
            int num2=int.Parse(txtNum2.Text);
            int result = 0;
            Button b=sender as Button;
            switch (b.ID)
            {
                case"btnAdd":
                    result=num1 + num2;
                    break;
                case "btnSub":
                    result = num1 - num2;
                    break;
                case "btnMul":
                    result = num1 * num2;
                    break;
                case "btnDiv":
                    result = num1 / num2;
                    break;

            }
            txtResult.Text= result.ToString();
        }
    }
}