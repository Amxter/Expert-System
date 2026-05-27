:- set_prolog_flag(encoding, utf8).
:- dynamic yes/1, no/1.

:- initialization(set_stream(current_output, buffer(line))).

% =================================================
% ENTRY POINT
% =================================================

start :-
    flush_output,
    clear_memory,
    run_diagnosis,
    clear_memory,
    halt.

% =================================================
% DIAGNOSIS ENGINE
% =================================================

run_diagnosis :-
    diagnose(Problem), !,
    advice_text(Problem, Advice),
    format('RESULT: ~w|~w~n', [Problem, Advice]),
    flush_output.

run_diagnosis :-
    write('RESULT: unknown|Sorry, the system does not know this problem. Please take your computer to a repair shop.'), nl,
    flush_output.

% =================================================
% DIAGNOSES (TOTAL 20 PROBLEMS WITH DETAILED QUESTIONS)
% =================================================

% 1. Power Supply Failure
diagnose(broken_power_supply) :-
    ask('Does the computer NOT turn on at all'),
    ask('Are there NO lights on the computer case'),
    ask('Is the power cable plugged into the wall').

% 2. RAM Memory Failure
diagnose(ram_memory_problem) :-
    ask('Does the computer turn on'),
    ask('Is the screen completely black'),
    ask('Does the computer make continuous beeping sounds').

% 3. CPU Overheating
diagnose(cpu_is_too_hot) :-
    ask('Does the computer turn on'),
    ask('Does the computer shut down by itself after a few minutes'),
    ask('Does the cooling fan inside make a very loud noise').

% 4. Hard Drive Mechanical Failure
diagnose(broken_hard_drive) :-
    ask('Does the computer turn on'),
    ask('Is the operating system stuck on the loading logo screen'),
    ask('Does the hard drive make strange clicking or scratching sounds').

% 5. OS Freeze / Input Lock
diagnose(system_is_frozen) :-
    ask('Is the screen showing a picture'),
    ask('Is it true that the mouse cursor cannot move'),
    ask('Does the keyboard NOT respond to any keys').

% 6. Dedicated Graphics Card Failure
diagnose(graphics_card_problem) :-
    ask('Does the computer turn on'),
    ask('Is the screen completely black'),
    ask('Are the internal cooling fans spinning normally').

% 7. Battery/Charger Issue
diagnose(battery_is_empty) :-
    ask('Does the laptop turn off immediately when you remove the cable'),
    ask('Is the battery percentage stuck at 0 percent').

% 8. Router Connection Issue
diagnose(no_internet_connection) :-
    ask('Is the screen showing a picture'),
    ask('Do websites refuse to load in your browser'),
    ask('Does your internet router show a blinking red light').

% 9. Liquid Damage on Peripheral
diagnose(water_on_keyboard) :-
    ask('Is the screen showing a picture'),
    ask('Do some buttons on the keyboard type wrong letters'),
    ask('Was water, coffee, or juice spilled on the keyboard recently').

% 10. Malware / Ransomware Infection
diagnose(virus_infection) :-
    ask('Is the screen showing a picture'),
    ask('Is the computer running very slow for no clear reason'),
    ask('Do strange pop-up windows and ads open by themselves').

% 11. CMOS Battery Failure
diagnose(cmos_battery_dead) :-
    ask('Does the computer turn on'),
    ask('Is the time and date wrong every time you boot the PC'),
    ask('Do you see a Checksum Error on the initial black screen').

% 12. Audio Driver Corruption
diagnose(audio_driver_corrupted) :-
    ask('Is the screen showing a picture'),
    ask('Is there NO sound coming out of the speakers at all'),
    ask('Is there a red X mark over the volume icon in the taskbar').

% 13. Bluetooth Adapter Disabled
diagnose(bluetooth_not_working) :-
    ask('Is the screen showing a picture'),
    ask('Are you unable to connect your wireless headphones or mouse'),
    ask('Is the Bluetooth toggle icon completely missing from your settings').

% 14. CPU Fan Failure
diagnose(cpu_fan_broken) :-
    ask('Does the computer shut down by itself after a few minutes'),
    ask('Do you see a CPU Fan Error message right after turning it on').

% 15. Windows Update Loop
diagnose(windows_update_loop) :-
    ask('Is the screen showing a picture'),
    ask('Is the PC stuck on a screen saying Preparing Windows or Working on updates'),
    ask('Has it been stuck on this update screen for more than 2 hours').

% 16. Monitor Power Issue
diagnose(monitor_power_off) :-
    ask('Does the computer tower turn on with lights and fans'),
    ask('Is the screen completely black'),
    ask('Is the small LED light on the monitor completely turned off').

% 17. Bad Display Cable
diagnose(bad_display_cable) :-
    ask('Does the computer tower turn on with lights and fans'),
    ask('Is the screen showing a No Signal message on it'),
    ask('Is the display cable firmly connected to the correct graphics card port').

% 18. Low Disk Space
diagnose(low_disk_space) :-
    ask('Is the screen showing a picture'),
    ask('Do you constantly receive low storage space notifications'),
    ask('Are you unable to save new files or install small programs').

% 19. Sticky Keys Enabled
diagnose(sticky_keys_active) :-
    ask('Is the screen showing a picture'),
    ask('Does the PC make a high beep noise when you press Shift, Ctrl, or Alt'),
    ask('Do keys behave strangely as if they are constantly held down').

% 20. Overheating Graphics Card
diagnose(gpu_overheating) :-
    ask('Does the computer turn on'),
    ask('Do heavy video games crash or freeze after 5 to 10 minutes of playing'),
    ask('Do you see strange colorful lines or dots on the screen during games').


% =================================================
% ADVICE (20 RESOLUTIONS)
% =================================================

advice_text(broken_power_supply, 'Try a different wall plug, check the rear switch, or replace the power supply unit (PSU).').
advice_text(ram_memory_problem, 'Turn off the PC, open the case, remove the RAM sticks, clean the gold contacts with an eraser, and put them back firmly.').
advice_text(cpu_is_too_hot, 'Turn off the PC, clean the heavy dust inside the cooling fan, and apply new thermal paste on top of the CPU.').
advice_text(broken_hard_drive, 'Your hard drive is failing. Back up your important data immediately and replace it with a new SSD drive.').
advice_text(system_is_frozen, 'Press and hold the physical power button on your computer case for 5 seconds to force a clean restart.').
advice_text(graphics_card_problem, 'Re-seat the graphics card inside the motherboard, check its power cables, or reinstall the GPU drivers.').
advice_text(battery_is_empty, 'Your laptop battery is dead or degraded. Keep the charger connected or purchase a replacement battery.').
advice_text(no_internet_connection, 'Unplug the power cable of your internet router, wait 30 seconds, plug it back in, and check your ethernet cables.').
advice_text(water_on_keyboard, 'Unplug the keyboard immediately, flip it upside down to dry for 24 hours, or use an external USB keyboard.').
advice_text(virus_infection, 'Disconnect from the internet, install a trusted anti-virus application, and run a Full System Scan immediately.').
advice_text(cmos_battery_dead, 'Open the computer case, look at the motherboard, and replace the small silver coin-shaped CR2032 battery.').
advice_text(audio_driver_corrupted, 'Right-click the Start menu, open Device Manager, expand Audio, right-click your audio device, and select Update Driver.').
advice_text(bluetooth_not_working, 'Go to Device Manager, check if Bluetooth is disabled, or download the latest Bluetooth driver from your laptop manufacturer website.').
advice_text(cpu_fan_broken, 'Open the case and check if the CPU fan cable is loose. If the fan does not spin at all, replace it immediately to prevent CPU damage.').
advice_text(windows_update_loop, 'Force shutdown your computer twice. On the third boot, Windows will enter Recovery Mode. Choose Advanced Options and uninstall the latest update.').
advice_text(monitor_power_off, 'Check the power brick of the monitor. Make sure the power cable is firmly connected to both the monitor back and the wall outlet.').
advice_text(bad_display_cable, 'Unplug the HDMI or DisplayPort cable from both ends and plug it back in tightly. If it fails, try a brand new cable.').
advice_text(low_disk_space, 'Open Storage Settings, run Storage Sense, clear your Recycle Bin, and delete old downloads or unused large games.').
advice_text(sticky_keys_active, 'Press the Shift key 5 times rapidly to turn off Sticky Keys, or disable it fully inside the Windows Accessibility settings menu.').
advice_text(gpu_overheating, 'Download a hardware monitor app to check GPU temperatures. Clean the dust from the graphics card fans and improve case airflow.').


% =================================================
% Q&A ENGINE (FIXED FOR C# WPF INTEGRATION)
% =================================================

ask(Question) :-
    ( yes(Question) -> true
    ; no(Question)  -> fail
    ; ask_user(Question)
    ).

ask_user(Question) :-
    format('QUESTION: ~w?~n', [Question]),
    flush_output,
    read_line_to_codes(current_input, Codes),
    atom_codes(Response, Codes),
    ( (Response == yes ; Response == y ; Response == 'yes' ; Response == 'y') ->
        assertz(yes(Question))
    ;
        assertz(no(Question)),
        fail
    ).

% =================================================
% MEMORY
% =================================================

clear_memory :-
    retractall(yes(_)),
    retractall(no(_)).