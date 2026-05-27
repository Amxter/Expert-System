namespace ComputerFixExpertSystem.Presentation
{
    partial class QuestionsScreen
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.ctrlQuestion1 = new ComputerFixExpertSystem.Presentation.ctrlQuestion();
            this.label1 = new System.Windows.Forms.Label();
            this.SuspendLayout();
            // 
            // ctrlQuestion1
            // 
            this.ctrlQuestion1.BackColor = System.Drawing.Color.MistyRose;
            this.ctrlQuestion1.Location = new System.Drawing.Point(12, 140);
            this.ctrlQuestion1.Name = "ctrlQuestion1";
            this.ctrlQuestion1.Size = new System.Drawing.Size(730, 273);
            this.ctrlQuestion1.TabIndex = 0;
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Font = new System.Drawing.Font("Segoe UI Light", 36F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.label1.Location = new System.Drawing.Point(82, 54);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(591, 65);
            this.label1.TabIndex = 1;
            this.label1.Text = "Computer Fix Expert System";
            // 
            // QuestionsScreen
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(767, 425);
            this.Controls.Add(this.label1);
            this.Controls.Add(this.ctrlQuestion1);
            this.Name = "QuestionsScreen";
            this.Text = "Form1";
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private ctrlQuestion ctrlQuestion1;
        private System.Windows.Forms.Label label1;
    }
}

