using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Threading;
using System.Windows.Forms;

namespace WindowsFormsApplication1
{
    public partial class Form1 : Form
    {
        private const float VelocidadMaxima = 3.0f;
        private const float IncrementoVelocidad = 0.05f;
        private const int IntervaloJuego = 30;
        private const int PasoPaleta = 8;
        private const int MargenPaleta = 10;

        private class Pelota
        {
            public Label Control;
            public int VelocidadX;
            public int VelocidadY;
            public float MultiplicadorVelocidad;
        }

        private List<Pelota> pelotas;
        private bool juegoActivo;
        private Thread hiloJuego;

        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            pelotas = new List<Pelota>
            {
                new Pelota { Control = label1 },
                new Pelota { Control = label2 },
                new Pelota { Control = label3 },
                new Pelota { Control = label4 }
            };

            CargarFotoEstudiante();
            CargarCapturaMeet();
            ReiniciarEstadoJuego();
        }

        private void CargarFotoEstudiante()
        {
            string rutaFoto = ObtenerRutaArchivo("FotoEstudiante", "foto_estudiante.jpg");
            if (!File.Exists(rutaFoto))
                return;

            Image foto = Image.FromFile(rutaFoto);
            picPaleta.Image = foto;
            picFotoInicio.Image = foto;
        }

        private string ObtenerRutaArchivo(string claveConfig, string nombrePorDefecto)
        {
            string rutaConfigurada = ConfigurationManager.AppSettings[claveConfig];
            if (string.IsNullOrEmpty(rutaConfigurada))
                return Path.Combine(Application.StartupPath, nombrePorDefecto);

            if (Path.IsPathRooted(rutaConfigurada))
                return rutaConfigurada;

            return Path.Combine(Application.StartupPath, rutaConfigurada);
        }

        private void CargarCapturaMeet()
        {
            string rutaCaptura = ObtenerRutaArchivo("CapturaMeet", "captura_meet.jpg");
            if (!File.Exists(rutaCaptura))
                return;

            picCapturaMeet.Image = Image.FromFile(rutaCaptura);
        }

        private void ReiniciarEstadoJuego()
        {
            if (pelotas == null)
                return;

            int[][] velocidades = new int[][]
            {
                new[] { 4, 3 },
                new[] { -3, 4 },
                new[] { 3, -4 },
                new[] { -4, -3 }
            };

            for (int i = 0; i < pelotas.Count; i++)
            {
                pelotas[i].VelocidadX = velocidades[i][0];
                pelotas[i].VelocidadY = velocidades[i][1];
                pelotas[i].MultiplicadorVelocidad = 1.0f;
            }

            juegoActivo = false;
            ActualizarEtiquetaVelocidad();
        }

        private void PosicionarPaletaInferior()
        {
            picPaleta.Left = (panelJuego.ClientSize.Width - picPaleta.Width) / 2;
            picPaleta.Top = panelJuego.ClientSize.Height - picPaleta.Height - MargenPaleta;
        }

        private void PosicionarPelotasIniciales()
        {
            int[][] posiciones = new int[][]
            {
                new[] { panelJuego.Width / 2, 50 },
                new[] { 120, 100 },
                new[] { 400, 100 },
                new[] { 280, 120 }
            };

            for (int i = 0; i < pelotas.Count; i++)
            {
                pelotas[i].Control.Left = posiciones[i][0];
                pelotas[i].Control.Top = posiciones[i][1];
            }
        }

        private void btnAccederMeet_Click(object sender, EventArgs e)
        {
            string url = ConfigurationManager.AppSettings["MeetUrl"];
            if (string.IsNullOrEmpty(url))
            {
                MessageBox.Show("Configure la URL de Meet en App.config.", "Meet",
                    MessageBoxButtons.OK, MessageBoxIcon.Information);
                return;
            }

            Process.Start(url);
        }

        private void btnJugar_Click(object sender, EventArgs e)
        {
            panelInicio.Visible = false;
            panelJuego.Visible = true;
            ReiniciarEstadoJuego();

            PosicionarPaletaInferior();
            PosicionarPelotasIniciales();

            juegoActivo = false;
            if (hiloJuego != null && hiloJuego.IsAlive)
                hiloJuego.Join(500);

            juegoActivo = true;
            hiloJuego = new Thread(EjecutarJuego);
            hiloJuego.IsBackground = true;
            hiloJuego.Start();
        }

        private void EjecutarJuego()
        {
            while (juegoActivo)
            {
                if (IsDisposed)
                    break;

                try
                {
                    Invoke((MethodInvoker)ActualizarJuego);
                }
                catch (ObjectDisposedException)
                {
                    break;
                }

                Thread.Sleep(IntervaloJuego);
            }
        }

        private void ActualizarJuego()
        {
            foreach (Pelota pelota in pelotas)
            {
                pelota.Control.Left += (int)(pelota.VelocidadX * pelota.MultiplicadorVelocidad);
                pelota.Control.Top += (int)(pelota.VelocidadY * pelota.MultiplicadorVelocidad);
                ProcesarColisiones(pelota);
            }

            ActualizarEtiquetaVelocidad();
        }

        private Rectangle ObtenerRectanguloPelota(Pelota pelota)
        {
            return new Rectangle(pelota.Control.Left, pelota.Control.Top,
                pelota.Control.Width, pelota.Control.Height);
        }

        private Rectangle ObtenerRectanguloPaleta()
        {
            return new Rectangle(picPaleta.Left, picPaleta.Top, picPaleta.Width, picPaleta.Height);
        }

        private void ProcesarColisiones(Pelota pelota)
        {
            Rectangle rectPelota = ObtenerRectanguloPelota(pelota);
            int anchoArea = panelJuego.ClientSize.Width;
            int sueloY = picPaleta.Top;

            if (rectPelota.Top <= 0)
            {
                pelota.Control.Top = 0;
                pelota.VelocidadY = Math.Abs(pelota.VelocidadY);
            }

            if (rectPelota.Left <= 0)
            {
                pelota.Control.Left = 0;
                pelota.VelocidadX = Math.Abs(pelota.VelocidadX);
            }
            else if (rectPelota.Right >= anchoArea)
            {
                pelota.Control.Left = anchoArea - pelota.Control.Width;
                pelota.VelocidadX = -Math.Abs(pelota.VelocidadX);
            }

            rectPelota = ObtenerRectanguloPelota(pelota);
            Rectangle rectPaleta = ObtenerRectanguloPaleta();

            if (rectPelota.IntersectsWith(rectPaleta))
            {
                if (pelota.VelocidadY > 0)
                    pelota.Control.Top = rectPaleta.Top - pelota.Control.Height;
                else
                    pelota.Control.Top = rectPaleta.Bottom;

                pelota.VelocidadY = -pelota.VelocidadY;
                AumentarVelocidad(pelota);
            }
            else if (rectPelota.Bottom >= sueloY)
            {
                pelota.Control.Top = sueloY - pelota.Control.Height;
                pelota.VelocidadY = -Math.Abs(pelota.VelocidadY);
            }
        }

        private void AumentarVelocidad(Pelota pelota)
        {
            if (pelota.MultiplicadorVelocidad < VelocidadMaxima)
                pelota.MultiplicadorVelocidad += IncrementoVelocidad;
        }

        private void ActualizarEtiquetaVelocidad()
        {
            float velocidadMax = pelotas.Max(p => p.MultiplicadorVelocidad);
            lblVelocidad.Text = string.Format("Velocidad max: {0:0.00}x", velocidadMax);
        }

        private void Form1_KeyDown(object sender, KeyEventArgs e)
        {
            if (!panelJuego.Visible)
                return;

            if (e.KeyCode == Keys.Left)
                picPaleta.Left = Math.Max(0, picPaleta.Left - PasoPaleta);
            else if (e.KeyCode == Keys.Right)
                picPaleta.Left = Math.Min(panelJuego.ClientSize.Width - picPaleta.Width,
                    picPaleta.Left + PasoPaleta);
            else if (e.KeyCode == Keys.Escape)
            {
                juegoActivo = false;
                panelJuego.Visible = false;
                panelInicio.Visible = true;
            }
        }

        private void Form1_FormClosing(object sender, FormClosingEventArgs e)
        {
            juegoActivo = false;
        }
    }
}
