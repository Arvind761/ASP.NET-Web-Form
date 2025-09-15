using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace ExamValidationAdo
{
    public partial class AdoWithValidation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string gender = "";

            if (rdMale.Checked) gender = "Male";
            if (rdFemale.Checked) gender = "Female";
            string str = $"Data Source=DESKTOP-H468LH3\\SQLEXPRESS;Initial Catalog=ASPWITHADO;Integrated Security=True";
            SqlConnection con = new SqlConnection(str);
            
            string query = $"insert into Emp(EmpId, EmpName, EmpJob, EmpSalary, EGender, EDept, Eage, EPhoneNumber, EPincode) values({txtId.Text},'{txtName.Text}','{slJob.SelectedItem.Text}',{txtSal.Text},'{gender}','{slDeptList.SelectedItem.Text}',{txtAge.Text},'{txtPhone.Text}','{txtPin.Text}')";
            SqlCommand cmd=new SqlCommand(query, con);
            con.Open();
            if (cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Data Inserted');</script>");
            }
            else
            {
                Response.Write("<script>alert('Data not Inserted');</script>");
            }
            con.Close();





        }
    }
}