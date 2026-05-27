

using System;
using System.Diagnostics;
using System.Threading;
using System.Threading.Tasks;

namespace ComputerFixExpertSystem.Presentation
{
    public class PrologEngine
    {
        public Action<string> OnOuputRecieved;
        private TaskCompletionSource<string> _inputWaiter;
        Process _prolog;
        bool _running = false;

        public PrologEngine(string swiplPath, string projectPath)
        {
            _prolog = new Process();
            _prolog.StartInfo = new ProcessStartInfo()
            {
                RedirectStandardInput = true,
                RedirectStandardOutput = true,
                RedirectStandardError = true,          // ✅ إضافة: يمنع الـ stderr من تجميد الـ process
                CreateNoWindow = true,
                UseShellExecute = false,
                FileName = swiplPath,
                Arguments = $"-g start -t halt \"{projectPath}\""  // ✅ إضافة quotes حول المسار
            };
        }

        public void ProvideInput(string userInput)
        {
            if (!_running) return;
            if (_inputWaiter != null && !_inputWaiter.Task.IsCompleted)
                _inputWaiter?.SetResult(userInput);
        }

        private Task<string> WaitForUserInput()
        {
            _inputWaiter = new TaskCompletionSource<string>();
            return _inputWaiter.Task;
        }

        async Task ReadFromProlog()
        {
            while (!_prolog.HasExited)
            {
                string line = await _prolog.StandardOutput.ReadLineAsync();
                if (!string.IsNullOrWhiteSpace(line))
                {
                    // ✅ إضافة: Invoke عشان نحدث UI من thread صح
                    if (System.Windows.Forms.Application.OpenForms.Count > 0)
                    {
                        var form = System.Windows.Forms.Application.OpenForms[0];
                        form.Invoke(new Action(() => OnOuputRecieved?.Invoke(line)));
                    }
                }
            }
        }

        async Task WriteToProlog(string str)
        {
            await _prolog.StandardInput.WriteLineAsync(str);
            await _prolog.StandardInput.FlushAsync();
        }

        public async Task Run()
        {
            _prolog.Start();
            _prolog.BeginErrorReadLine();              // ✅ إضافة: يستهلك stderr عشان ما يتجمد
            _ = Task.Run(async () => await ReadFromProlog());
            // ✅ حذف WriteToProlog("start.") لأن -g start تشغله تلقائياً
            _running = true;
            while (!_prolog.HasExited && _running)
            {
                string userInput = await WaitForUserInput();
                if (string.IsNullOrWhiteSpace(userInput))
                    continue;
                await WriteToProlog(userInput);
            }
            _prolog.Kill();
        }

        public void Stop() => _running = false;
    }
}
