//using System;
//using System.Collections.Generic;
//using System.ComponentModel;
//using System.Data;
//using System.Drawing;
//using System.Linq;
//using System.Text;
//using System.Threading.Tasks;
//using System.Windows.Forms;

//namespace ComputerFixExpertSystem.Presentation
//{
//    public partial class ctrlQuestion : UserControl
//    {

//        public Action OnAnswered;

//        public void SetQuestion(string question)
//        {
//            lblQuestion.Text = question;
//            questionAnswered = false;
//        }

//        private void SetAnswer(bool answer)
//        {
//            if (questionAnswered)
//                return;
//            Answer = answer;
//            questionAnswered = true;
//        }


//        public bool questionAnswered = false;

//        public bool Answer { get; private set; }

//        public ctrlQuestion()
//        {
//            InitializeComponent();
//        }

//        private void btnYes_Click(object sender, EventArgs e)
//        {
//            SetAnswer(true);
//            OnAnswered?.Invoke();
//        }

//        private void btnNo_Click(object sender, EventArgs e)
//        {
//            SetAnswer(false);
//            OnAnswered?.Invoke();
//        }



//    }
//}


using System;
using System.Windows.Forms;

namespace ComputerFixExpertSystem.Presentation
{
    public partial class ctrlQuestion : UserControl
    {

        public Action OnAnswered;

        public void SetQuestion(string question)
        {
            // ✅ إضافة: حماية من cross-thread
            if (InvokeRequired) { Invoke(new Action<string>(SetQuestion), question); return; }
            lblQuestion.Text = question;
            questionAnswered = false;
        }
        private void SetAnswer(bool answer)
        {
            if (questionAnswered)
                return;
            Answer = answer;
            questionAnswered = true;
        }


        public bool questionAnswered = false;

        public bool Answer { get; private set; }

        public ctrlQuestion()
        {
            InitializeComponent();
        }

        private void btnYes_Click(object sender, EventArgs e)
        {
            SetAnswer(true);
            OnAnswered?.Invoke();
        }

        private void btnNo_Click(object sender, EventArgs e)
        {
            SetAnswer(false);
            OnAnswered?.Invoke();
        }



    }
}