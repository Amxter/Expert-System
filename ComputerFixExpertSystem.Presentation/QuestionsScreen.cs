
using System;
using System.Windows.Forms;

namespace ComputerFixExpertSystem.Presentation
{
    public partial class QuestionsScreen : Form
    {
        PrologEngine _prolog; // ✅ فصل التعريف عن الإنشاء

        public QuestionsScreen()
        {
            InitializeComponent();

            // ✅ إنشاء بعد InitializeComponent عشان السياق يكون جاهز
            _prolog = new PrologEngine(
                @"C:\Program Files\swipl\bin\swipl.exe",
                @"C:\Users\omarm\Downloads\ComputerFixExpertSystem\PrologProject.pl");

            _prolog.OnOuputRecieved += (question) =>
            {
                ctrlQuestion1.SetQuestion(question);
            };
            ctrlQuestion1.OnAnswered += () =>
            {
                _prolog.ProvideInput(ctrlQuestion1.Answer ? "y." : "n.");
            };
            this.Load += async (sender, e) => await _prolog.Run();
        }
    }
}
