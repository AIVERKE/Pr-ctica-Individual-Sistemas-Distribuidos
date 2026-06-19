namespace WindowsFormsApplication1
{
    partial class Form1
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Código generado por el Diseñador de Windows Forms

        private void InitializeComponent()
        {
            this.panelInicio = new System.Windows.Forms.Panel();
            this.btnAccederMeet = new System.Windows.Forms.Button();
            this.lblMeet = new System.Windows.Forms.Label();
            this.picCapturaMeet = new System.Windows.Forms.PictureBox();
            this.lblEstudiante = new System.Windows.Forms.Label();
            this.picFotoInicio = new System.Windows.Forms.PictureBox();
            this.lblTitulo = new System.Windows.Forms.Label();
            this.btnJugar = new System.Windows.Forms.Button();
            this.panelJuego = new System.Windows.Forms.Panel();
            this.lblVelocidad = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.label2 = new System.Windows.Forms.Label();
            this.label1 = new System.Windows.Forms.Label();
            this.picPaleta = new System.Windows.Forms.PictureBox();
            this.panelInicio.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.picCapturaMeet)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.picFotoInicio)).BeginInit();
            this.panelJuego.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.picPaleta)).BeginInit();
            this.SuspendLayout();
            // 
            // panelInicio
            // 
            this.panelInicio.Controls.Add(this.btnAccederMeet);
            this.panelInicio.Controls.Add(this.lblMeet);
            this.panelInicio.Controls.Add(this.picCapturaMeet);
            this.panelInicio.Controls.Add(this.lblEstudiante);
            this.panelInicio.Controls.Add(this.picFotoInicio);
            this.panelInicio.Controls.Add(this.lblTitulo);
            this.panelInicio.Controls.Add(this.btnJugar);
            this.panelInicio.Dock = System.Windows.Forms.DockStyle.Fill;
            this.panelInicio.Location = new System.Drawing.Point(0, 0);
            this.panelInicio.Name = "panelInicio";
            this.panelInicio.Size = new System.Drawing.Size(584, 361);
            this.panelInicio.TabIndex = 0;
            // 
            // lblMeet
            // 
            this.lblMeet.AutoSize = true;
            this.lblMeet.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.lblMeet.Location = new System.Drawing.Point(350, 55);
            this.lblMeet.Name = "lblMeet";
            this.lblMeet.Size = new System.Drawing.Size(99, 17);
            this.lblMeet.TabIndex = 5;
            this.lblMeet.Text = "Google Meet";
            // 
            // btnAccederMeet
            // 
            this.btnAccederMeet.Location = new System.Drawing.Point(320, 230);
            this.btnAccederMeet.Name = "btnAccederMeet";
            this.btnAccederMeet.Size = new System.Drawing.Size(220, 30);
            this.btnAccederMeet.TabIndex = 6;
            this.btnAccederMeet.Text = "Acceder a Meet";
            this.btnAccederMeet.UseVisualStyleBackColor = true;
            this.btnAccederMeet.Click += new System.EventHandler(this.btnAccederMeet_Click);
            // 
            // picCapturaMeet
            // 
            this.picCapturaMeet.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(32)))), ((int)(((byte)(33)))), ((int)(((byte)(36)))));
            this.picCapturaMeet.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.picCapturaMeet.Cursor = System.Windows.Forms.Cursors.Hand;
            this.picCapturaMeet.Location = new System.Drawing.Point(320, 80);
            this.picCapturaMeet.Name = "picCapturaMeet";
            this.picCapturaMeet.Size = new System.Drawing.Size(220, 140);
            this.picCapturaMeet.SizeMode = System.Windows.Forms.PictureBoxSizeMode.StretchImage;
            this.picCapturaMeet.TabIndex = 4;
            this.picCapturaMeet.TabStop = false;
            this.picCapturaMeet.Click += new System.EventHandler(this.btnAccederMeet_Click);
            // 
            // lblEstudiante
            // 
            this.lblEstudiante.AutoSize = true;
            this.lblEstudiante.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.lblEstudiante.Location = new System.Drawing.Point(70, 55);
            this.lblEstudiante.Name = "lblEstudiante";
            this.lblEstudiante.Size = new System.Drawing.Size(78, 17);
            this.lblEstudiante.TabIndex = 3;
            this.lblEstudiante.Text = "Estudiante";
            // 
            // picFotoInicio
            // 
            this.picFotoInicio.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.picFotoInicio.Location = new System.Drawing.Point(40, 80);
            this.picFotoInicio.Name = "picFotoInicio";
            this.picFotoInicio.Size = new System.Drawing.Size(150, 180);
            this.picFotoInicio.SizeMode = System.Windows.Forms.PictureBoxSizeMode.StretchImage;
            this.picFotoInicio.TabIndex = 0;
            this.picFotoInicio.TabStop = false;
            // 
            // lblTitulo
            // 
            this.lblTitulo.AutoSize = true;
            this.lblTitulo.Font = new System.Drawing.Font("Microsoft Sans Serif", 18F, System.Drawing.FontStyle.Bold);
            this.lblTitulo.Location = new System.Drawing.Point(225, 15);
            this.lblTitulo.Name = "lblTitulo";
            this.lblTitulo.Size = new System.Drawing.Size(134, 29);
            this.lblTitulo.TabIndex = 1;
            this.lblTitulo.Text = "Ping Pong";
            // 
            // btnJugar
            // 
            this.btnJugar.Location = new System.Drawing.Point(217, 290);
            this.btnJugar.Name = "btnJugar";
            this.btnJugar.Size = new System.Drawing.Size(150, 40);
            this.btnJugar.TabIndex = 2;
            this.btnJugar.Text = "Jugar";
            this.btnJugar.UseVisualStyleBackColor = true;
            this.btnJugar.Click += new System.EventHandler(this.btnJugar_Click);
            // 
            // panelJuego
            // 
            this.panelJuego.Controls.Add(this.lblVelocidad);
            this.panelJuego.Controls.Add(this.label4);
            this.panelJuego.Controls.Add(this.label3);
            this.panelJuego.Controls.Add(this.label2);
            this.panelJuego.Controls.Add(this.label1);
            this.panelJuego.Controls.Add(this.picPaleta);
            this.panelJuego.Dock = System.Windows.Forms.DockStyle.Fill;
            this.panelJuego.Location = new System.Drawing.Point(0, 0);
            this.panelJuego.Name = "panelJuego";
            this.panelJuego.Size = new System.Drawing.Size(584, 361);
            this.panelJuego.TabIndex = 1;
            this.panelJuego.Visible = false;
            // 
            // lblVelocidad
            // 
            this.lblVelocidad.AutoSize = true;
            this.lblVelocidad.Location = new System.Drawing.Point(12, 9);
            this.lblVelocidad.Name = "lblVelocidad";
            this.lblVelocidad.Size = new System.Drawing.Size(108, 13);
            this.lblVelocidad.TabIndex = 2;
            this.lblVelocidad.Text = "Velocidad max: 1.00x";
            // 
            // label4
            // 
            this.label4.BackColor = System.Drawing.Color.White;
            this.label4.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.label4.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.label4.Location = new System.Drawing.Point(280, 120);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(20, 20);
            this.label4.TabIndex = 5;
            this.label4.Text = "O";
            this.label4.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // 
            // label3
            // 
            this.label3.BackColor = System.Drawing.Color.White;
            this.label3.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.label3.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.label3.Location = new System.Drawing.Point(400, 100);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(20, 20);
            this.label3.TabIndex = 4;
            this.label3.Text = "O";
            this.label3.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // 
            // label2
            // 
            this.label2.BackColor = System.Drawing.Color.White;
            this.label2.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.label2.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.label2.Location = new System.Drawing.Point(120, 100);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(20, 20);
            this.label2.TabIndex = 3;
            this.label2.Text = "O";
            this.label2.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // 
            // label1
            // 
            this.label1.BackColor = System.Drawing.Color.White;
            this.label1.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.label1.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F, System.Drawing.FontStyle.Bold);
            this.label1.Location = new System.Drawing.Point(280, 50);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(20, 20);
            this.label1.TabIndex = 0;
            this.label1.Text = "O";
            this.label1.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // 
            // picPaleta
            // 
            this.picPaleta.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.picPaleta.Location = new System.Drawing.Point(217, 291);
            this.picPaleta.Name = "picPaleta";
            this.picPaleta.Size = new System.Drawing.Size(150, 60);
            this.picPaleta.SizeMode = System.Windows.Forms.PictureBoxSizeMode.StretchImage;
            this.picPaleta.TabIndex = 1;
            this.picPaleta.TabStop = false;
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(584, 361);
            this.Controls.Add(this.panelJuego);
            this.Controls.Add(this.panelInicio);
            this.KeyPreview = true;
            this.Name = "Form1";
            this.Text = "Ping Pong";
            this.FormClosing += new System.Windows.Forms.FormClosingEventHandler(this.Form1_FormClosing);
            this.Load += new System.EventHandler(this.Form1_Load);
            this.KeyDown += new System.Windows.Forms.KeyEventHandler(this.Form1_KeyDown);
            this.panelInicio.ResumeLayout(false);
            this.panelInicio.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.picCapturaMeet)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.picFotoInicio)).EndInit();
            this.panelJuego.ResumeLayout(false);
            this.panelJuego.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.picPaleta)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Panel panelInicio;
        private System.Windows.Forms.PictureBox picFotoInicio;
        private System.Windows.Forms.Label lblTitulo;
        private System.Windows.Forms.Button btnJugar;
        private System.Windows.Forms.Panel panelJuego;
        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.Label label4;
        private System.Windows.Forms.PictureBox picPaleta;
        private System.Windows.Forms.Label lblVelocidad;
        private System.Windows.Forms.PictureBox picCapturaMeet;
        private System.Windows.Forms.Label lblMeet;
        private System.Windows.Forms.Label lblEstudiante;
        private System.Windows.Forms.Button btnAccederMeet;
    }
}
