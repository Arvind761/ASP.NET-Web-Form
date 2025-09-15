using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class checkbox : System.Web.UI.Page
    {

        string str = ConfigurationManager.ConnectionStrings["conForCheck"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            
            con = new SqlConnection(str);
            LoadData();
            

        }
        private void LoadData()
        {
            cmd = new SqlCommand($"select U_id, Uname, Ugender, Ucourse, Uhobbies from users", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            gvUser.DataSource = dr;
            gvUser.DataBind();
            con.Close();
        }
        private void Clear()
        {
            txtId.Text = txtName.Text = "";
            rdMale.Checked = false;
            rdFemale.Checked = false;
            slcousre.SelectedItem.Text = "-Select Option-";
            checkBat.Checked = false;
            checkBolly.Checked = false;
            checkCri.Checked = false;
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            if (btnInsert.Text == "Insert")
            {
                string str = "";
                if (rdMale.Checked)
                    str = "Male";
                if (rdFemale.Checked) str = "Female";
                string hobbies = "";
                if (checkCri.Checked)
                    hobbies += "Cricket, ";
                if (checkBolly.Checked)
                    hobbies += "BollyBoll, ";
                if (checkBat.Checked)
                    hobbies += "BatMinton, ";

                
                if (hobbies.Length > 0)
                    hobbies = hobbies.Substring(0, hobbies.Length - 2);
                cmd = new SqlCommand($"insert into users(U_id,Uname,Ugender,Ucourse,Uhobbies) values(@id, @name, @gen, @course, @hobbies)", con);
                cmd.Parameters.AddWithValue("@id",Convert.ToInt32(txtId.Text));
                cmd.Parameters.AddWithValue("@name", txtName.Text);
                cmd.Parameters.AddWithValue("@gen", str);
                cmd.Parameters.AddWithValue("@course", slcousre.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@hobbies", hobbies);
                
                con.Open();
                int i = cmd.ExecuteNonQuery();
                if (i > 0)
                {
                    Response.Write("<script>alert('Data Inserted');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Data not Inserted');</script>");
                }
                con.Close();
                LoadData();
                Clear();
            }
            else if (btnInsert.Text == "Update")
            {
                string str = "";
                if (rdMale.Checked)
                    str = "Male";
                if (rdFemale.Checked) str = "Female";
                string hobbies = "";
                if (checkCri.Checked)
                    hobbies += "Cricket, ";
                if (checkBolly.Checked)
                    hobbies += "BollyBoll, ";
                if (checkBat.Checked)
                    hobbies += "BatMinton, ";

                // Remove the trailing comma and space if any
                if (hobbies.Length > 0)
                    hobbies = hobbies.Substring(0, hobbies.Length - 2);

                string query = $"update users set U_id=@id,Uname=@name,Ugender=@gen,Ucourse=@course,Uhobbies=@hobbies where U_id={txtId.Text}";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", txtId.Text);
                cmd.Parameters.AddWithValue("@name", txtName.Text);
                cmd.Parameters.AddWithValue("@gen", str);
                cmd.Parameters.AddWithValue("@course", slcousre.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@hobbies", hobbies);

                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Data Updated!');</script>");

                }
                else
                {
                    Response.Write("<script>alert('Data Not Updated!');</script>");
                }
                con.Close();
                LoadData();
                Clear();
                btnInsert.Text = "Insert";

            }


        }

        protected void gvUser_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "A")
            {
                cmd = new SqlCommand($"select U_id, Uname, Ugender, Ucourse, Uhobbies from users where U_id={e.CommandArgument}", con);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtId.Text = dr["U_id"].ToString();
                    txtName.Text = dr["Uname"].ToString();
                    string gender = dr["Ugender"].ToString();
                    if (gender == "Male")
                        rdMale.Checked = true;
                    if (gender == "Female")
                        rdFemale.Checked = true;
                    slcousre.SelectedItem.Text = dr["Ucourse"].ToString();
                    string savedHobbies = dr["Uhobbies"].ToString();
                    checkCri.Checked = savedHobbies.Contains("Cricket");
                    checkBolly.Checked = savedHobbies.Contains("BollyBoll");
                    checkBat.Checked = savedHobbies.Contains("BatMinton");


                }
                else
                {
                    Response.Write("<script>alert('Data not Found!');</script>");
                }
                con.Close();
                btnInsert.Text = "Update";

            }
            else if (e.CommandName == "B")
            {
                string query = $"delete from users where U_id={e.CommandArgument}";
                cmd=new SqlCommand(query, con);
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Data Deleted!');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Data Not Deleted!');</script>");
                }
                con.Close();
                LoadData();
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            Clear();
            btnInsert.Text = "Insert";
        }

        
    }
}