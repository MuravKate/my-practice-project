using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Windows.Forms;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace prak
{
    static class Program
    {
        /// <summary>
        /// Главная точка входа для приложения.
        /// </summary>
        [STAThread]
        static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            bool isConnected = false;
            string ConnStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;
            try
            {
                using (MySqlConnection conn = new MySqlConnection(ConnStr))
                {
                    conn.Open();
                    isConnected = true;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось подключиться к базе данных! \nБудет открыто окно настроек. \n\nДетали ошибки: " + ex.Message, "Ошибка");
            }
            if (isConnected)
            {
                Application.Run(new magazin());
            }
            else
            {
                Application.Run(new SettingsForm());
            }
        }
    }
}
