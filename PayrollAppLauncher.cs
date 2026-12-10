using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

class PayrollAppLauncher {
    [STAThread]
    static void Main() {
        try {
            string dir = AppDomain.CurrentDomain.BaseDirectory;
            string html = Path.Combine(dir, "PayrollApp-Offline.html");
            if (!File.Exists(html)) {
                MessageBox.Show("فایل PayrollApp-Offline.html در کنار این برنامه پیدا نشد.", "Payroll App", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }
            Process.Start(new ProcessStartInfo(html) { UseShellExecute = true });
        } catch (Exception ex) {
            MessageBox.Show(ex.ToString(), "Payroll App Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
