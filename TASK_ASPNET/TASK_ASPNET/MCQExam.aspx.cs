using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class MCQExam : System.Web.UI.Page
    {
         int score = 0;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (rd1c.Checked) ++score;//rd1c.Checked
            if (rd2b.Checked) ++score;
            if (rd3c.Checked) ++score;
            if (rd4c.Checked) ++score;
            txtLabel.Text = "your score is " + score;

        }
    }
}