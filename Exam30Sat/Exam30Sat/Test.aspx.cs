using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Exam30Sat
{
    public partial class Test : System.Web.UI.Page
    {
        int score;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            score = 0;
            if (rd1b.Checked)
            {
                score++;
            }
            if (rd2b.Checked) score++;
            if (rd3d.Checked) score++;
            if (rd4c.Checked) score++;
            if (rd5a.Checked) score++;

            txtLabelT.Text = $"The Score of Out 5 is {score}";
        }
    }
}