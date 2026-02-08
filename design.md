<!-- User Account & Settings -->
<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>User Account &amp; Settings</title>
<!-- Material Symbols -->
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<!-- Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<!-- Tailwind CSS -->
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<!-- Theme Configuration -->
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                    },
                    fontFamily: {
                        "display": ["Inter", "sans-serif"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
        /* Custom scrollbar hide for cleaner UI */
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .no-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark text-slate-900 dark:text-slate-100 font-display transition-colors duration-200">
<div class="relative flex h-full min-h-screen w-full flex-col overflow-x-hidden max-w-md mx-auto bg-background-light dark:bg-background-dark shadow-xl">
<!-- Top App Bar -->
<div class="sticky top-0 z-50 flex items-center bg-background-light/90 dark:bg-background-dark/90 backdrop-blur-md p-4 pb-2 justify-between border-b border-slate-200 dark:border-slate-800">
<button class="text-slate-900 dark:text-white flex size-10 shrink-0 items-center justify-center rounded-full hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors">
<span class="material-symbols-outlined">arrow_back_ios_new</span>
</button>
<h2 class="text-slate-900 dark:text-white text-lg font-bold leading-tight tracking-tight flex-1 text-center pr-10">Account</h2>
</div>
<div class="flex-1 overflow-y-auto no-scrollbar pb-8">
<!-- Premium Banner (Top as requested) -->
<div class="p-4 pt-6">
<div class="relative overflow-hidden flex items-stretch justify-between gap-4 rounded-xl bg-slate-900 dark:bg-slate-800 p-5 shadow-lg shadow-primary/10 ring-1 ring-slate-900/5 dark:ring-white/10">
<!-- Decor element -->
<div class="absolute -right-10 -top-10 h-32 w-32 rounded-full bg-primary blur-3xl opacity-20"></div>
<div class="relative z-10 flex flex-[2_2_0px] flex-col gap-4">
<div class="flex flex-col gap-1">
<div class="flex items-center gap-2 mb-1">
<span class="material-symbols-outlined text-primary text-[20px] fill-1">diamond</span>
<p class="text-white text-base font-bold leading-tight">Go Premium</p>
</div>
<p class="text-slate-400 text-sm font-normal leading-relaxed">Unlock all features, cloud sync &amp; remove ads.</p>
</div>
<button class="flex w-fit cursor-pointer items-center justify-center overflow-hidden rounded-lg h-9 px-4 bg-primary hover:bg-green-400 transition-colors text-slate-900 gap-2 text-sm font-bold leading-normal">
<span>Upgrade Now</span>
<span class="material-symbols-outlined text-[18px]">arrow_forward</span>
</button>
</div>
<div class="relative z-10 w-24 h-24 shrink-0 rounded-lg overflow-hidden bg-slate-800 border border-slate-700">
<div class="w-full h-full bg-center bg-no-repeat bg-cover" data-alt="Abstract dark premium geometric pattern" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuB2SUy_Hg0B50c-mvJtf3TyBTJZvAF6m2VPGH-DzKJl0C_ScEgFww3VymCA1hTWQGYr_QgsByNxgJ2ETSri1PWnDK4pnbwGBICfbj-OHegeiaPrH7gtZK49dhYnQKisGAxk_Q-L5_1tViZWu4W40twmRnih2TdlbVBmtZBmY9iO2aElchMTgbgQX7FtFSoAyv9-nQKtyjL5SPsLMvReDX7ymvojJkpz9dhL6xAdOBzc9_Y4_SZIoIU2V_xhkhpgVIa54hLscOPQjCd-");'></div>
</div>
</div>
</div>
<!-- Profile Section -->
<div class="px-4 pb-2">
<h3 class="text-slate-900 dark:text-slate-200 text-sm font-bold uppercase tracking-wider mb-3 ml-1 opacity-70">Profile</h3>
<div class="flex flex-col gap-4 p-4 rounded-xl bg-white dark:bg-[#152e1e] shadow-sm border border-slate-100 dark:border-slate-800">
<div class="flex items-center gap-4">
<div class="relative">
<div class="bg-center bg-no-repeat aspect-square bg-cover rounded-full h-16 w-16 ring-2 ring-primary/20 dark:ring-primary/40" data-alt="Portrait of user Alex Doe" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuArZHhKd-m9O83euuLqzAroThZfP5vAS6BEbepOfEHU-RciKtQceqWvGKjCWRMuHX9Iqywd97Mg9Yf18F6SvmG8l5DdhVG1IlMtTbCAf0KtOd2Lpvq5I7wNDT6z7wu-iUfILGnG_-i2zxI2P8tmEWshaMIPMer_QOV431sKzZtf3fJNdx-F9XTOPFf9mCwimR3ZZGz8TMU-F-La1UO6VhmEzWbZTlRFuvamHMSJFlOrkgW535rEWgqpNnl0ct2_ySvpjDJx-iXBr-Ab");'></div>
<button class="absolute bottom-0 right-0 bg-slate-900 dark:bg-black text-white rounded-full p-1 border-2 border-white dark:border-[#152e1e] flex items-center justify-center">
<span class="material-symbols-outlined text-[14px]">edit</span>
</button>
</div>
<div class="flex flex-col justify-center flex-1 min-w-0">
<p class="text-slate-900 dark:text-white text-lg font-bold leading-tight truncate">Alex Doe</p>
<p class="text-slate-500 dark:text-slate-400 text-sm font-normal truncate">alex.doe@example.com</p>
</div>
</div>
<button class="flex w-full cursor-pointer items-center justify-center rounded-lg h-10 px-4 bg-background-light dark:bg-background-dark hover:bg-slate-200 dark:hover:bg-slate-700 transition-colors text-slate-700 dark:text-slate-300 border border-slate-200 dark:border-slate-700 text-sm font-semibold leading-normal">
                        Edit Profile
                    </button>
</div>
</div>
<!-- Storage Section -->
<div class="px-4 py-4">
<h3 class="text-slate-900 dark:text-slate-200 text-sm font-bold uppercase tracking-wider mb-3 ml-1 opacity-70">Cloud Storage</h3>
<div class="flex flex-col gap-3 p-5 rounded-xl bg-white dark:bg-[#152e1e] shadow-sm border border-slate-100 dark:border-slate-800">
<div class="flex gap-6 justify-between items-center">
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary">cloud</span>
<p class="text-slate-900 dark:text-white text-base font-medium leading-normal">22.5 GB used</p>
</div>
<p class="text-slate-500 dark:text-slate-400 text-sm font-medium">50 GB Total</p>
</div>
<div class="relative w-full h-3 rounded-full bg-slate-100 dark:bg-slate-700 overflow-hidden">
<div class="absolute left-0 top-0 h-full rounded-full bg-primary" style="width: 45%;"></div>
</div>
<p class="text-slate-500 dark:text-slate-400 text-xs font-normal leading-normal text-right pt-1">45% Used</p>
</div>
</div>
<!-- Settings List -->
<div class="px-4 py-2">
<h3 class="text-slate-900 dark:text-slate-200 text-sm font-bold uppercase tracking-wider mb-3 ml-1 opacity-70">General Settings</h3>
<div class="flex flex-col rounded-xl bg-white dark:bg-[#152e1e] shadow-sm border border-slate-100 dark:border-slate-800 divide-y divide-slate-100 dark:divide-slate-700/50">
<!-- Item 1 -->
<button class="flex items-center justify-between p-4 hover:bg-slate-50 dark:hover:bg-white/5 transition-colors text-left w-full first:rounded-t-xl last:rounded-b-xl">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center w-8 h-8 rounded-full bg-blue-50 dark:bg-blue-900/30 text-blue-600 dark:text-blue-400">
<span class="material-symbols-outlined text-[20px]">notifications</span>
</div>
<span class="text-slate-900 dark:text-white font-medium text-sm">Notifications</span>
</div>
<span class="material-symbols-outlined text-slate-400 text-[20px]">chevron_right</span>
</button>
<!-- Item 2 -->
<button class="flex items-center justify-between p-4 hover:bg-slate-50 dark:hover:bg-white/5 transition-colors text-left w-full">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center w-8 h-8 rounded-full bg-purple-50 dark:bg-purple-900/30 text-purple-600 dark:text-purple-400">
<span class="material-symbols-outlined text-[20px]">palette</span>
</div>
<span class="text-slate-900 dark:text-white font-medium text-sm">Appearance</span>
</div>
<div class="flex items-center gap-2">
<span class="text-slate-400 text-xs">System</span>
<span class="material-symbols-outlined text-slate-400 text-[20px]">chevron_right</span>
</div>
</button>
<!-- Item 3 -->
<button class="flex items-center justify-between p-4 hover:bg-slate-50 dark:hover:bg-white/5 transition-colors text-left w-full first:rounded-t-xl last:rounded-b-xl">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center w-8 h-8 rounded-full bg-orange-50 dark:bg-orange-900/30 text-orange-600 dark:text-orange-400">
<span class="material-symbols-outlined text-[20px]">shield</span>
</div>
<span class="text-slate-900 dark:text-white font-medium text-sm">Security</span>
</div>
<span class="material-symbols-outlined text-slate-400 text-[20px]">chevron_right</span>
</button>
</div>
</div>
<!-- Support List -->
<div class="px-4 py-4">
<h3 class="text-slate-900 dark:text-slate-200 text-sm font-bold uppercase tracking-wider mb-3 ml-1 opacity-70">Support</h3>
<div class="flex flex-col rounded-xl bg-white dark:bg-[#152e1e] shadow-sm border border-slate-100 dark:border-slate-800 divide-y divide-slate-100 dark:divide-slate-700/50">
<button class="flex items-center justify-between p-4 hover:bg-slate-50 dark:hover:bg-white/5 transition-colors text-left w-full first:rounded-t-xl last:rounded-b-xl">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center w-8 h-8 rounded-full bg-slate-100 dark:bg-slate-700 text-slate-600 dark:text-slate-300">
<span class="material-symbols-outlined text-[20px]">help</span>
</div>
<span class="text-slate-900 dark:text-white font-medium text-sm">Help Center</span>
</div>
<span class="material-symbols-outlined text-slate-400 text-[20px]">open_in_new</span>
</button>
<button class="flex items-center justify-between p-4 hover:bg-slate-50 dark:hover:bg-white/5 transition-colors text-left w-full first:rounded-t-xl last:rounded-b-xl">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center w-8 h-8 rounded-full bg-slate-100 dark:bg-slate-700 text-slate-600 dark:text-slate-300">
<span class="material-symbols-outlined text-[20px]">description</span>
</div>
<span class="text-slate-900 dark:text-white font-medium text-sm">Privacy Policy</span>
</div>
<span class="material-symbols-outlined text-slate-400 text-[20px]">chevron_right</span>
</button>
</div>
</div>
<!-- Logout Section -->
<div class="px-4 py-6 mb-8">
<button class="w-full rounded-xl border border-red-200 dark:border-red-900/50 bg-red-50 dark:bg-red-900/20 py-3.5 flex items-center justify-center gap-2 hover:bg-red-100 dark:hover:bg-red-900/40 transition-colors group">
<span class="material-symbols-outlined text-red-600 dark:text-red-400 text-[20px] group-hover:scale-110 transition-transform">logout</span>
<span class="text-red-600 dark:text-red-400 font-semibold text-sm">Log Out</span>
</button>
<p class="text-center text-slate-400 text-xs mt-4">App Version 2.4.0</p>
</div>
</div>
</div>
</body></html>

<!-- PDF Management Tools -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>PDF Tools</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                        "card-light": "#ffffff",
                        "card-dark": "#162b1e",
                    },
                    fontFamily: {
                        "display": ["Inter", "sans-serif"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings:
            'FILL' 0,
            'wght' 400,
            'GRAD' 0,
            'opsz' 24
        }
        /* Custom scrollbar hide for cleaner mobile look */
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .no-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display text-gray-900 dark:text-white antialiased h-full">
<div class="relative flex h-full min-h-screen w-full flex-col overflow-x-hidden">
<!-- Top App Bar -->
<div class="sticky top-0 z-50 flex items-center bg-background-light/80 dark:bg-background-dark/80 backdrop-blur-md p-4 pb-2 justify-between border-b border-gray-200 dark:border-[#2a3f30]">
<button class="flex size-10 shrink-0 items-center justify-center rounded-full hover:bg-gray-200 dark:hover:bg-white/10 transition-colors">
<span class="material-symbols-outlined text-gray-900 dark:text-white">arrow_back_ios_new</span>
</button>
<h2 class="text-gray-900 dark:text-white text-lg font-bold leading-tight tracking-[-0.015em] flex-1 text-center pr-10">PDF Tools</h2>
</div>
<!-- Main Content -->
<div class="flex-1 flex flex-col p-4 pb-24">
<div class="mb-6 mt-2">
<p class="text-gray-600 dark:text-gray-300 text-base font-normal leading-relaxed text-center max-w-sm mx-auto">
                    Select a tool below to process your PDF files efficiently. All processing happens locally on your device.
                </p>
</div>
<div class="grid grid-cols-2 gap-3 w-full max-w-md mx-auto">
<!-- Merge PDF -->
<button class="group flex flex-col gap-4 rounded-xl border border-gray-200 dark:border-[#2f4b36] bg-card-light dark:bg-card-dark p-5 shadow-sm hover:shadow-md hover:border-green-600 dark:hover:border-primary transition-all duration-200 text-left">
<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 dark:bg-primary/20 group-hover:bg-green-200 dark:group-hover:bg-primary/30 transition-colors">
<span class="material-symbols-outlined text-green-700 dark:text-primary text-[28px]">merge</span>
</div>
<div class="flex flex-col gap-1">
<h3 class="text-gray-900 dark:text-white text-base font-bold leading-tight">Merge PDF</h3>
<p class="text-gray-500 dark:text-gray-400 text-xs font-medium">Combine multiple files</p>
</div>
</button>
<!-- Split PDF -->
<button class="group flex flex-col gap-4 rounded-xl border border-gray-200 dark:border-[#2f4b36] bg-card-light dark:bg-card-dark p-5 shadow-sm hover:shadow-md hover:border-green-600 dark:hover:border-primary transition-all duration-200 text-left">
<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 dark:bg-primary/20 group-hover:bg-green-200 dark:group-hover:bg-primary/30 transition-colors">
<span class="material-symbols-outlined text-green-700 dark:text-primary text-[28px]">content_cut</span>
</div>
<div class="flex flex-col gap-1">
<h3 class="text-gray-900 dark:text-white text-base font-bold leading-tight">Split PDF</h3>
<p class="text-gray-500 dark:text-gray-400 text-xs font-medium">Separate pages</p>
</div>
</button>
<!-- Compress PDF -->
<button class="group flex flex-col gap-4 rounded-xl border border-gray-200 dark:border-[#2f4b36] bg-card-light dark:bg-card-dark p-5 shadow-sm hover:shadow-md hover:border-green-600 dark:hover:border-primary transition-all duration-200 text-left">
<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 dark:bg-primary/20 group-hover:bg-green-200 dark:group-hover:bg-primary/30 transition-colors">
<span class="material-symbols-outlined text-green-700 dark:text-primary text-[28px]">compress</span>
</div>
<div class="flex flex-col gap-1">
<h3 class="text-gray-900 dark:text-white text-base font-bold leading-tight">Compress PDF</h3>
<p class="text-gray-500 dark:text-gray-400 text-xs font-medium">Reduce file size</p>
</div>
</button>
<!-- Lock PDF -->
<button class="group flex flex-col gap-4 rounded-xl border border-gray-200 dark:border-[#2f4b36] bg-card-light dark:bg-card-dark p-5 shadow-sm hover:shadow-md hover:border-green-600 dark:hover:border-primary transition-all duration-200 text-left">
<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 dark:bg-primary/20 group-hover:bg-green-200 dark:group-hover:bg-primary/30 transition-colors">
<span class="material-symbols-outlined text-green-700 dark:text-primary text-[28px]">lock</span>
</div>
<div class="flex flex-col gap-1">
<h3 class="text-gray-900 dark:text-white text-base font-bold leading-tight">Lock PDF</h3>
<p class="text-gray-500 dark:text-gray-400 text-xs font-medium">Add password security</p>
</div>
</button>
<!-- PDF to Word - Spans 2 columns for emphasis on last item -->
<button class="group col-span-2 flex flex-row items-center gap-4 rounded-xl border border-gray-200 dark:border-[#2f4b36] bg-card-light dark:bg-card-dark p-5 shadow-sm hover:shadow-md hover:border-green-600 dark:hover:border-primary transition-all duration-200 text-left">
<div class="flex h-12 w-12 shrink-0 items-center justify-center rounded-lg bg-green-100 dark:bg-primary/20 group-hover:bg-green-200 dark:group-hover:bg-primary/30 transition-colors">
<span class="material-symbols-outlined text-green-700 dark:text-primary text-[28px]">edit_document</span>
</div>
<div class="flex flex-col gap-1">
<h3 class="text-gray-900 dark:text-white text-base font-bold leading-tight">PDF to Word</h3>
<p class="text-gray-500 dark:text-gray-400 text-xs font-medium">Convert to editable document</p>
</div>
<div class="ml-auto">
<span class="material-symbols-outlined text-gray-400 dark:text-gray-500">chevron_right</span>
</div>
</button>
</div>
<!-- Quick Tip Card -->
<div class="mt-6 rounded-lg bg-blue-50 dark:bg-blue-900/20 border border-blue-100 dark:border-blue-900/30 p-4 flex gap-3 items-start max-w-md mx-auto">
<span class="material-symbols-outlined text-blue-600 dark:text-blue-400 mt-0.5">info</span>
<div>
<h4 class="text-blue-900 dark:text-blue-100 font-semibold text-sm">Did you know?</h4>
<p class="text-blue-700 dark:text-blue-300 text-xs mt-1">You can rearrange pages in the Split PDF tool before saving.</p>
</div>
</div>
</div>
<!-- Bottom Navigation -->
<div class="fixed bottom-0 w-full bg-card-light dark:bg-[#162b1e] border-t border-gray-200 dark:border-[#2a3f30] px-6 pb-6 pt-3 z-40">
<div class="flex justify-around items-end max-w-md mx-auto">
<a class="flex flex-1 flex-col items-center justify-end gap-1 group" href="#">
<div class="text-gray-400 dark:text-gray-500 group-hover:text-green-600 dark:group-hover:text-primary transition-colors flex h-7 items-center justify-center">
<span class="material-symbols-outlined">home</span>
</div>
<p class="text-gray-400 dark:text-gray-500 group-hover:text-green-600 dark:group-hover:text-primary transition-colors text-[10px] font-medium leading-normal tracking-wide">Home</p>
</a>
<a class="flex flex-1 flex-col items-center justify-end gap-1 group" href="#">
<div class="text-green-700 dark:text-primary flex h-7 items-center justify-center">
<span class="material-symbols-outlined fill-current" style="font-variation-settings: 'FILL' 1;">build</span>
</div>
<p class="text-green-700 dark:text-primary text-[10px] font-medium leading-normal tracking-wide">Tools</p>
</a>
<a class="flex flex-1 flex-col items-center justify-end gap-1 group" href="#">
<div class="text-gray-400 dark:text-gray-500 group-hover:text-green-600 dark:group-hover:text-primary transition-colors flex h-7 items-center justify-center">
<span class="material-symbols-outlined">folder_open</span>
</div>
<p class="text-gray-400 dark:text-gray-500 group-hover:text-green-600 dark:group-hover:text-primary transition-colors text-[10px] font-medium leading-normal tracking-wide">Files</p>
</a>
</div>
</div>
</div>
</body></html>

<!-- Home Dashboard -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Home Dashboard</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
          darkMode: "class",
          theme: {
            extend: {
              colors: {
                "primary": "#06f957",
                "background-light": "#f5f8f6",
                "background-dark": "#0f2316",
                // Adding custom colors requested by user as specific accents while keeping theme consistent
                "forest-green": "#2E8B57",
                "soft-cream": "#F5F5DC",
                "secondary-dark": "#1A2E22",
              },
              fontFamily: {
                "display": ["Inter", "sans-serif"]
              },
              borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
            },
          },
        }
      </script>
<style>
        body {
            font-family: 'Inter', sans-serif;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark min-h-screen text-slate-900 dark:text-white font-display overflow-x-hidden transition-colors duration-200">
<div class="relative flex flex-col w-full max-w-md mx-auto min-h-screen shadow-2xl bg-background-light dark:bg-background-dark">
<!-- Top App Bar -->
<header class="flex items-center justify-between p-5 pt-8 bg-transparent sticky top-0 z-50 backdrop-blur-md">
<div class="flex items-center gap-3">
<div class="relative w-10 h-10 rounded-full overflow-hidden border-2 border-primary/50 shadow-sm" data-alt="User profile photo avatar">
<img alt="User Avatar" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCkXWo2UkoKmjsgebdqqrEmv74C-sogA7iy8NChy23hzWXfxzDglRwRFIZR-kwsR4wiXEuuovwkySLMPwUKtwbXd0se4KLwFymXIuhJs8omSQy6OUPqH3J3zDPb2mPiOk2poXc4RwSGU7SbsVe_580CQS5OFxlYNPh9Sv14j62ZFTMkLTd8svSiQZcyEZUNM922Yil9F7UYDTkpC7hvrby12OUwKqLaUTyVDDBw9SOozjnF1GHsaoirZzLFJcjvyeJN-EAtpLoHeE51"/>
</div>
<div>
<h1 class="text-sm font-medium text-slate-500 dark:text-slate-400">Welcome back,</h1>
<h2 class="text-lg font-bold text-slate-800 dark:text-white leading-none">Alex Morgan</h2>
</div>
</div>
<button class="p-2 rounded-full hover:bg-black/5 dark:hover:bg-white/10 transition-colors">
<span class="material-symbols-outlined text-slate-700 dark:text-slate-300">settings</span>
</button>
</header>
<!-- Daily Quota Section -->
<div class="px-5 py-2">
<div class="bg-forest-green dark:bg-secondary-dark rounded-xl p-5 shadow-lg relative overflow-hidden group">
<!-- Decorative background elements -->
<div class="absolute -right-4 -top-4 w-24 h-24 bg-primary/20 rounded-full blur-2xl group-hover:bg-primary/30 transition-all duration-500"></div>
<div class="relative z-10">
<div class="flex justify-between items-center mb-3">
<span class="text-white font-semibold text-sm tracking-wide uppercase opacity-90">Daily Quota</span>
<span class="bg-white/20 backdrop-blur-sm px-2 py-0.5 rounded text-xs font-medium text-white">Reset in 4h</span>
</div>
<div class="flex items-end gap-2 mb-2">
<span class="text-3xl font-black text-white">24</span>
<span class="text-lg font-medium text-white/70 mb-1">/ 50 conversions</span>
</div>
<div class="w-full bg-black/30 h-2 rounded-full overflow-hidden">
<div class="h-full bg-primary rounded-full" style="width: 48%;"></div>
</div>
<p class="text-white/60 text-xs mt-2">You're doing great! Upgrade for unlimited access.</p>
</div>
</div>
</div>
<!-- Scrollable Content -->
<div class="flex-1 px-5 pt-8 pb-24 flex flex-col gap-8">
<!-- Core Tools Grid -->
<section>
<div class="flex items-center justify-between mb-4">
<h2 class="text-xl font-bold text-slate-800 dark:text-white">Core Tools</h2>
<a class="text-sm font-medium text-forest-green dark:text-primary hover:opacity-80 transition-opacity" href="#">View All</a>
</div>
<div class="grid grid-cols-2 gap-3">
<!-- Tool 1: Passport Photo -->
<button class="flex flex-col items-start p-4 rounded-xl bg-white dark:bg-secondary-dark border border-slate-100 dark:border-white/5 shadow-sm hover:shadow-md transition-all active:scale-95 group">
<div class="bg-blue-100 dark:bg-blue-900/30 p-2.5 rounded-lg mb-3 group-hover:bg-blue-200 dark:group-hover:bg-blue-800/40 transition-colors">
<span class="material-symbols-outlined text-blue-600 dark:text-blue-400 text-[28px]">photo_camera_front</span>
</div>
<h3 class="font-bold text-slate-800 dark:text-white text-base leading-tight mb-1">Passport Photo</h3>
<p class="text-xs text-slate-500 dark:text-slate-400 text-left">Create compliant ID photos</p>
</button>
<!-- Tool 2: Doc Scanner -->
<button class="flex flex-col items-start p-4 rounded-xl bg-white dark:bg-secondary-dark border border-slate-100 dark:border-white/5 shadow-sm hover:shadow-md transition-all active:scale-95 group">
<div class="bg-emerald-100 dark:bg-emerald-900/30 p-2.5 rounded-lg mb-3 group-hover:bg-emerald-200 dark:group-hover:bg-emerald-800/40 transition-colors">
<span class="material-symbols-outlined text-emerald-600 dark:text-emerald-400 text-[28px]">document_scanner</span>
</div>
<h3 class="font-bold text-slate-800 dark:text-white text-base leading-tight mb-1">Doc Scanner</h3>
<p class="text-xs text-slate-500 dark:text-slate-400 text-left">Scan receipts &amp; docs</p>
</button>
<!-- Tool 3: PDF Tools -->
<button class="flex flex-col items-start p-4 rounded-xl bg-white dark:bg-secondary-dark border border-slate-100 dark:border-white/5 shadow-sm hover:shadow-md transition-all active:scale-95 group">
<div class="bg-red-100 dark:bg-red-900/30 p-2.5 rounded-lg mb-3 group-hover:bg-red-200 dark:group-hover:bg-red-800/40 transition-colors">
<span class="material-symbols-outlined text-red-600 dark:text-red-400 text-[28px]">picture_as_pdf</span>
</div>
<h3 class="font-bold text-slate-800 dark:text-white text-base leading-tight mb-1">PDF Tools</h3>
<p class="text-xs text-slate-500 dark:text-slate-400 text-left">Merge, split &amp; edit</p>
</button>
<!-- Tool 4: File Converter -->
<button class="flex flex-col items-start p-4 rounded-xl bg-white dark:bg-secondary-dark border border-slate-100 dark:border-white/5 shadow-sm hover:shadow-md transition-all active:scale-95 group">
<div class="bg-amber-100 dark:bg-amber-900/30 p-2.5 rounded-lg mb-3 group-hover:bg-amber-200 dark:group-hover:bg-amber-800/40 transition-colors">
<span class="material-symbols-outlined text-amber-600 dark:text-amber-400 text-[28px]">transform</span>
</div>
<h3 class="font-bold text-slate-800 dark:text-white text-base leading-tight mb-1">File Converter</h3>
<p class="text-xs text-slate-500 dark:text-slate-400 text-left">Any format to any</p>
</button>
<!-- Tool 5: Web Tools -->
<button class="col-span-2 flex flex-row items-center p-4 rounded-xl bg-white dark:bg-secondary-dark border border-slate-100 dark:border-white/5 shadow-sm hover:shadow-md transition-all active:scale-95 group">
<div class="bg-purple-100 dark:bg-purple-900/30 p-2.5 rounded-lg mr-4 group-hover:bg-purple-200 dark:group-hover:bg-purple-800/40 transition-colors">
<span class="material-symbols-outlined text-purple-600 dark:text-purple-400 text-[28px]">language</span>
</div>
<div class="flex-1">
<h3 class="font-bold text-slate-800 dark:text-white text-base leading-tight mb-1">Web Tools</h3>
<p class="text-xs text-slate-500 dark:text-slate-400 text-left">Utilities for web developers &amp; designers</p>
</div>
<span class="material-symbols-outlined text-slate-300 dark:text-slate-600">chevron_right</span>
</button>
</div>
</section>
<!-- Premium Banner -->
<section>
<div class="relative rounded-xl overflow-hidden bg-gradient-to-br from-slate-900 to-slate-800 dark:from-black dark:to-secondary-dark p-6 shadow-xl">
<div class="absolute top-0 right-0 w-32 h-32 bg-primary/20 rounded-full blur-3xl -mr-10 -mt-10"></div>
<div class="relative z-10 flex flex-col gap-4">
<div class="flex items-start justify-between">
<div class="space-y-1">
<div class="inline-flex items-center gap-1.5 px-2 py-1 rounded bg-gradient-to-r from-amber-200 to-yellow-400 text-[10px] font-bold text-yellow-900 uppercase tracking-wider mb-2">
<span class="material-symbols-outlined text-[12px]">star</span> Premium
                                </div>
<h3 class="text-xl font-bold text-white leading-tight">Unlock Limitless Creativity</h3>
<p class="text-slate-300 text-sm max-w-[80%]">Get unlimited conversions, ad-free experience, and priority support.</p>
</div>
</div>
<div class="flex items-center justify-between mt-2">
<button class="bg-primary text-slate-900 hover:bg-white transition-colors font-bold text-sm py-2.5 px-6 rounded-lg shadow-lg shadow-primary/20">
                                Upgrade Now
                            </button>
<div class="h-10 w-10 bg-white/10 rounded-full flex items-center justify-center backdrop-blur-sm">
<span class="material-symbols-outlined text-white/70">arrow_forward</span>
</div>
</div>
</div>
<!-- Decorative image overlay -->
<div class="absolute bottom-0 right-0 w-24 h-24 opacity-20 pointer-events-none mix-blend-overlay" data-alt="Abstract geometric pattern" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuDXGi34c42LI9vwX9oMPLjihy9JaZT5ri47CufEwDbzTq_ySrqAAjjFhbitNcLhXZ0nQqjvZdff_spf1SNR7Ka4Tpcm1R7ySG4_OTxpTJSEvMR-7XnrfdZ997U6V81B15vM3aKQWHYoMtn76E4eLq8oMKcl9IjVyBObUnNztdnPrvLFofzpwgOQDMaboHCkRhN28BxY_QL9USbMM-Ayxr21Rpc8vCQvOKet9aZhmYyvtDs-Rp9xPL5tI9O_7oI9WtEElPAEhoKL0ioa'); background-size: contain; background-repeat: no-repeat; background-position: bottom right;"></div>
</div>
</section>
</div>
<!-- Bottom Navigation Bar -->
<nav class="fixed bottom-0 left-0 right-0 max-w-md mx-auto bg-white/90 dark:bg-background-dark/90 backdrop-blur-lg border-t border-slate-200 dark:border-white/5 pb-5 pt-3 px-6 z-50">
<div class="flex justify-between items-center">
<a class="flex flex-col items-center gap-1 group" href="#">
<span class="material-symbols-outlined text-forest-green dark:text-primary text-[28px] group-hover:scale-110 transition-transform">home</span>
<span class="text-[10px] font-medium text-forest-green dark:text-primary">Home</span>
</a>
<a class="flex flex-col items-center gap-1 group" href="#">
<span class="material-symbols-outlined text-slate-400 dark:text-slate-500 text-[28px] group-hover:text-slate-600 dark:group-hover:text-slate-300 transition-colors">folder_open</span>
<span class="text-[10px] font-medium text-slate-400 dark:text-slate-500 group-hover:text-slate-600 dark:group-hover:text-slate-300">Files</span>
</a>
<!-- Center Action Button -->
<div class="relative -mt-8">
<button class="h-14 w-14 rounded-full bg-forest-green dark:bg-primary shadow-lg shadow-forest-green/30 dark:shadow-primary/30 flex items-center justify-center text-white dark:text-background-dark transform transition hover:scale-105 active:scale-95">
<span class="material-symbols-outlined text-[32px]">add</span>
</button>
</div>
<a class="flex flex-col items-center gap-1 group" href="#">
<span class="material-symbols-outlined text-slate-400 dark:text-slate-500 text-[28px] group-hover:text-slate-600 dark:group-hover:text-slate-300 transition-colors">history</span>
<span class="text-[10px] font-medium text-slate-400 dark:text-slate-500 group-hover:text-slate-600 dark:group-hover:text-slate-300">History</span>
</a>
<a class="flex flex-col items-center gap-1 group" href="#">
<span class="material-symbols-outlined text-slate-400 dark:text-slate-500 text-[28px] group-hover:text-slate-600 dark:group-hover:text-slate-300 transition-colors">person</span>
<span class="text-[10px] font-medium text-slate-400 dark:text-slate-500 group-hover:text-slate-600 dark:group-hover:text-slate-300">Profile</span>
</a>
</div>
</nav>
</div>
</body></html>

<!-- Passport Photo Creator -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Passport Photo Creator</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            colors: {
              "primary": "#06f957",
              "background-light": "#f5f8f6",
              "background-dark": "#0f2316",
              "surface-light": "#ffffff",
              "surface-dark": "#1b271f",
              "secondary-dark": "#273a2d",
              "text-light": "#111813",
              "text-dark": "#ffffff",
            },
            fontFamily: {
              "display": ["Inter", "sans-serif"]
            },
            borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
          },
        },
      }
    </script>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display antialiased min-h-screen flex flex-col">
<!-- Top App Bar -->
<div class="flex items-center px-4 py-3 justify-between bg-surface-light dark:bg-background-dark border-b border-gray-200 dark:border-secondary-dark/50 sticky top-0 z-50">
<button class="flex size-10 shrink-0 items-center justify-center rounded-full active:bg-gray-200 dark:active:bg-secondary-dark text-text-light dark:text-white transition-colors">
<span class="material-symbols-outlined">arrow_back</span>
</button>
<h2 class="text-text-light dark:text-white text-lg font-bold leading-tight tracking-[-0.015em] flex-1 text-center">Passport Photo</h2>
<div class="flex size-10 items-center justify-end">
<button class="flex size-10 shrink-0 items-center justify-center rounded-full active:bg-gray-200 dark:active:bg-secondary-dark text-text-light dark:text-white transition-colors">
<span class="material-symbols-outlined">help</span>
</button>
</div>
</div>
<!-- Main Content -->
<div class="flex-1 overflow-y-auto pb-24">
<!-- Photo Upload/Preview Section -->
<div class="p-4 @container">
<div class="flex flex-col items-center justify-center rounded-2xl shadow-sm bg-surface-light dark:bg-surface-dark overflow-hidden border border-gray-100 dark:border-secondary-dark relative aspect-[3/4] w-full max-w-sm mx-auto group">
<!-- Placeholder / Empty State -->
<div class="flex flex-col items-center justify-center p-6 text-center space-y-4">
<div class="size-20 rounded-full bg-primary/10 flex items-center justify-center text-primary mb-2">
<span class="material-symbols-outlined text-[40px]">add_a_photo</span>
</div>
<h3 class="text-text-light dark:text-white text-xl font-bold">Upload your photo</h3>
<p class="text-gray-500 dark:text-gray-400 text-sm max-w-[200px]">Ensure your face is clearly visible and centered.</p>
<button class="flex w-full max-w-[200px] cursor-pointer items-center justify-center gap-2 rounded-full h-12 px-6 bg-primary text-background-dark text-base font-bold shadow-lg shadow-primary/20 hover:bg-primary/90 transition-all active:scale-95">
<span class="material-symbols-outlined">image</span>
<span>Open Gallery</span>
</button>
</div>
<!-- Overlay Grid for alignment (visual hint) -->
<div class="absolute inset-0 pointer-events-none opacity-20 dark:opacity-10 border-2 border-dashed border-text-light dark:border-white m-8 rounded-full"></div>
<div class="absolute inset-x-0 top-1/2 border-t border-dashed border-primary/30 pointer-events-none"></div>
<div class="absolute inset-y-0 left-1/2 border-l border-dashed border-primary/30 pointer-events-none"></div>
</div>
<!-- Quick Tips -->
<div class="mt-4 flex justify-center gap-6">
<div class="flex flex-col items-center gap-2">
<div class="size-10 rounded-full bg-surface-light dark:bg-secondary-dark flex items-center justify-center text-primary border border-gray-100 dark:border-transparent">
<span class="material-symbols-outlined">light_mode</span>
</div>
<span class="text-xs font-medium text-gray-600 dark:text-gray-400">Good Light</span>
</div>
<div class="flex flex-col items-center gap-2">
<div class="size-10 rounded-full bg-surface-light dark:bg-secondary-dark flex items-center justify-center text-primary border border-gray-100 dark:border-transparent">
<span class="material-symbols-outlined">face</span>
</div>
<span class="text-xs font-medium text-gray-600 dark:text-gray-400">Neutral Face</span>
</div>
<div class="flex flex-col items-center gap-2">
<div class="size-10 rounded-full bg-surface-light dark:bg-secondary-dark flex items-center justify-center text-primary border border-gray-100 dark:border-transparent">
<span class="material-symbols-outlined">visibility_off</span>
</div>
<span class="text-xs font-medium text-gray-600 dark:text-gray-400">No Glasses</span>
</div>
</div>
</div>
<!-- Size Selection -->
<div class="px-4 pt-2">
<h2 class="text-text-light dark:text-white text-lg font-bold mb-4">Select Size</h2>
<div class="flex gap-4 overflow-x-auto pb-4 no-scrollbar snap-x snap-mandatory">
<!-- Size Option 1 (Selected) -->
<div class="snap-center shrink-0 flex flex-col items-center gap-2 cursor-pointer group">
<div class="size-16 rounded-full border-2 border-primary bg-primary/10 flex items-center justify-center relative">
<span class="text-text-light dark:text-white font-bold text-sm">2x2"</span>
<div class="absolute -bottom-1 -right-1 bg-primary text-background-dark rounded-full p-0.5">
<span class="material-symbols-outlined text-[16px]">check</span>
</div>
</div>
<span class="text-sm font-medium text-text-light dark:text-white">US</span>
</div>
<!-- Size Option 2 -->
<div class="snap-center shrink-0 flex flex-col items-center gap-2 cursor-pointer group opacity-60 hover:opacity-100 transition-opacity">
<div class="size-16 rounded-full border-2 border-transparent bg-gray-200 dark:bg-secondary-dark flex items-center justify-center">
<span class="text-gray-600 dark:text-gray-300 font-medium text-xs text-center leading-tight">35x45<br/>mm</span>
</div>
<span class="text-sm font-medium text-gray-500 dark:text-gray-400">EU</span>
</div>
<!-- Size Option 3 -->
<div class="snap-center shrink-0 flex flex-col items-center gap-2 cursor-pointer group opacity-60 hover:opacity-100 transition-opacity">
<div class="size-16 rounded-full border-2 border-transparent bg-gray-200 dark:bg-secondary-dark flex items-center justify-center">
<span class="text-gray-600 dark:text-gray-300 font-medium text-xs text-center leading-tight">35x45<br/>mm</span>
</div>
<span class="text-sm font-medium text-gray-500 dark:text-gray-400">UK</span>
</div>
<!-- Size Option 4 -->
<div class="snap-center shrink-0 flex flex-col items-center gap-2 cursor-pointer group opacity-60 hover:opacity-100 transition-opacity">
<div class="size-16 rounded-full border-2 border-transparent bg-gray-200 dark:bg-secondary-dark flex items-center justify-center">
<span class="text-gray-600 dark:text-gray-300 font-medium text-xs text-center leading-tight">50x70<br/>mm</span>
</div>
<span class="text-sm font-medium text-gray-500 dark:text-gray-400">CA</span>
</div>
<!-- Size Option 5 -->
<div class="snap-center shrink-0 flex flex-col items-center gap-2 cursor-pointer group opacity-60 hover:opacity-100 transition-opacity">
<div class="size-16 rounded-full border-2 border-transparent bg-gray-200 dark:bg-secondary-dark flex items-center justify-center">
<span class="text-gray-600 dark:text-gray-300 font-medium text-xs text-center leading-tight">33x48<br/>mm</span>
</div>
<span class="text-sm font-medium text-gray-500 dark:text-gray-400">CN</span>
</div>
</div>
</div>
<!-- Settings Section -->
<div class="px-4 mt-2 space-y-3">
<div class="flex items-center gap-4 bg-surface-light dark:bg-surface-dark p-4 rounded-xl border border-gray-100 dark:border-secondary-dark/50 shadow-sm">
<div class="bg-primary/20 p-2 rounded-lg text-primary">
<span class="material-symbols-outlined">magic_button</span>
</div>
<div class="flex-1">
<p class="text-text-light dark:text-white text-base font-semibold">Remove Background</p>
<p class="text-gray-500 dark:text-gray-400 text-xs">Replace with standard white background</p>
</div>
<div class="shrink-0">
<label class="relative flex h-[31px] w-[51px] cursor-pointer items-center rounded-full border-none bg-gray-200 dark:bg-secondary-dark p-0.5 has-[:checked]:justify-end has-[:checked]:bg-primary transition-colors">
<div class="h-[27px] w-[27px] rounded-full bg-white shadow-sm"></div>
<input checked="" class="invisible absolute" type="checkbox"/>
</label>
</div>
</div>
<div class="flex items-center gap-4 bg-surface-light dark:bg-surface-dark p-4 rounded-xl border border-gray-100 dark:border-secondary-dark/50 shadow-sm opacity-50">
<div class="bg-gray-200 dark:bg-secondary-dark p-2 rounded-lg text-gray-500 dark:text-gray-400">
<span class="material-symbols-outlined">tune</span>
</div>
<div class="flex-1">
<p class="text-text-light dark:text-white text-base font-semibold">Auto-Enhance</p>
<p class="text-gray-500 dark:text-gray-400 text-xs">Adjust brightness and contrast</p>
</div>
<div class="shrink-0">
<label class="relative flex h-[31px] w-[51px] cursor-pointer items-center rounded-full border-none bg-gray-200 dark:bg-secondary-dark p-0.5 has-[:checked]:justify-end has-[:checked]:bg-primary transition-colors">
<div class="h-[27px] w-[27px] rounded-full bg-white shadow-sm"></div>
<input class="invisible absolute" type="checkbox"/>
</label>
</div>
</div>
</div>
</div>
<!-- Bottom Action Bar -->
<div class="fixed bottom-0 left-0 w-full bg-surface-light dark:bg-background-dark p-4 border-t border-gray-200 dark:border-secondary-dark/50 backdrop-blur-md bg-opacity-90 dark:bg-opacity-90">
<button class="w-full flex items-center justify-center gap-3 rounded-xl h-14 bg-[#0f4d26] hover:bg-[#156331] text-white text-lg font-bold shadow-lg shadow-[#0f4d26]/20 transition-all active:scale-[0.98]">
<span class="material-symbols-outlined">auto_awesome</span>
<span>Generate Photo</span>
</button>
</div>
</body></html>

<!-- All Tools Directory -->
<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>All Tools Directory</title>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
            extend: {
                colors: {
                "primary": "#06f957",
                "background-light": "#f5f8f6",
                "background-dark": "#0f2316",
                "surface-light": "#ffffff",
                "surface-dark": "#1a3b25", // Slightly lighter than background-dark for cards
                },
                fontFamily: {
                "display": ["Inter", "sans-serif"]
                },
                borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "2xl": "1rem", "full": "9999px"},
            },
            },
        }
    </script>
<style>
        /* Hide scrollbar for Chrome, Safari and Opera */
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        /* Hide scrollbar for IE, Edge and Firefox */
        .no-scrollbar {
            -ms-overflow-style: none;  /* IE and Edge */
            scrollbar-width: none;  /* Firefox */
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display text-[#111813] dark:text-white antialiased overflow-x-hidden transition-colors duration-200">
<div class="relative flex h-full min-h-screen w-full flex-col">
<!-- Header -->
<header class="sticky top-0 z-10 flex items-center justify-between bg-background-light/95 dark:bg-background-dark/95 px-4 py-3 backdrop-blur-md">
<button class="flex size-10 items-center justify-center rounded-full text-[#111813] dark:text-white active:bg-black/5 dark:active:bg-white/10 transition-colors">
<span class="material-symbols-outlined text-[24px]">arrow_back</span>
</button>
<h1 class="text-lg font-bold leading-tight tracking-tight flex-1 text-center pr-2">All Tools</h1>
<button class="flex size-10 items-center justify-center rounded-full text-[#111813] dark:text-white active:bg-black/5 dark:active:bg-white/10 transition-colors">
<span class="material-symbols-outlined text-[24px]">search</span>
</button>
</header>
<main class="flex-1 pb-10">
<!-- Document Processing Section -->
<section class="mt-4">
<div class="flex items-center justify-between px-4 pb-3">
<h3 class="text-xl font-bold leading-tight tracking-tight text-[#111813] dark:text-white">Document Processing</h3>
<button class="text-sm font-medium text-primary hover:text-green-600 dark:hover:text-green-400">See all</button>
</div>
<!-- Horizontal Scroll Container -->
<div class="flex gap-4 overflow-x-auto px-4 pb-4 no-scrollbar snap-x snap-mandatory">
<!-- Card 1 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Paper documents stacked neatly" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuBzamaOCSC3IlCX-hCVvIXdiBHl3gf-dHmzoipf_RME8i0Xp2GXvEL1d3zAcxx9ih5pd18YaIPULuW4SOEE3eVKXbgcyAVGsgIAJbqCUsTcjguIAFEjAutRvgxgD76qUae0lfEwOMSo92DS5YlRn-Jp7RN2gO2-qROUDKY4-M_AXJNtcbGckXDbBDJ5s2vTYNIEi3MOg68ARwp_-LeUmt9OT8OJxwKHxHzP8gca7uUwlS9StX7KYlnTrdKdyQNE_7ADb7ZaL-xhg1L2");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">document_scanner</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">OCR Scanner</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Extract text from images</p>
</div>
</div>
<!-- Card 2 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Abstract overlapping paper sheets" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuApxmnpFBlYGYL10UFMA-F0td8YrXpBoW2owACzUEfUDlacCcJ9HOuBHB4_M0LBww7781QCqihH8gOzDTcgRjfc4s1hEstNOji3GNqXhbnos5ipm8QFsez6BJ-2UCHAo82MsBSFwRtVLin8e7i3vq8ZuC3_gNQyCSYAMX1CGhh44KwoSiZQ14rGIqsTHAIJ5Qyogehz8O6EMA8TzwqIY3OEz3-eG-I-HHWct44P6SKSlrRgbsgLNjin-AswElPgNfNCS65MG_w-Qz9C");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">merge</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">PDF Merge</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Combine multiple PDFs</p>
</div>
</div>
<!-- Card 3 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Pen signing a document close up" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuAiUUJOi5Pb-58iyD-NJQhaNOoLBIpBSQBRgxAohM4q8ZUxo2DAEg1vnm_23-vUtX24yVTHX4_2hK4DcVZz_zYUhYpY578m9wYJk18Z1LWPvq7bkwOtDznvktZxdxNZJuOCRIZZI-8ROXqf25ohcl1O4eAmgp9AJ1sg6_33YMiT4mr38UYedffyFpgqFuVY2OIzKetWJdTMXQzzB64bRXSyyeqoD3bUM-W46EsI6QwcYDtyURy7tUwlCKdSlZbqmBDwtI58IYaZckmE");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">ink_pen</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">Doc Signer</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Digital signatures</p>
</div>
</div>
<!-- Card 4 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Stacks of paper organized" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuAdnmjS5gz6-rwW4jt-_9ZWWfhfeZREx2HdBr2mgGSw3FBXVYVJWa3F5xSvWNjI0Yk3YU1_eYMHPusfLa9DijZCYB7xv2QrnnQJP_DFIMrCkHYuET4X_z0vUfpQhGsnkIWE0PyLXB2h-bvnDTHm6778lmy05nZJSxCfwqArFWLe5waRvFcDZXrZrrvUnemA9LcZJ7tP0st5udIX5gtfceyOD8hIKSiDikdrB9tt-vlt_eV1pi6uVoTqSl972nJpZmLYrnYEPe8qBXAv");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">compress</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">PDF Compress</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Reduce file size</p>
</div>
</div>
</div>
</section>
<!-- Media Conversion Section -->
<section class="mt-6">
<div class="flex items-center justify-between px-4 pb-3">
<h3 class="text-xl font-bold leading-tight tracking-tight text-[#111813] dark:text-white">Media Conversion</h3>
</div>
<div class="flex gap-4 overflow-x-auto px-4 pb-4 no-scrollbar snap-x snap-mandatory">
<!-- Card 1 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Colorful abstract motion blur" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuDrLcYHZdHo1AINKYoIPmIjI9TPICdcqcSltCPJXvOC8vJCEsfpCwifAbz-XtRn7QTjQL2gy18xGcLg7TxktVfBhg136RR3q4HOt7SWq2sMaK1yamd9v03BdCBFJ3y5i40kFToh6TNbKEszVmKKzznS9TA0T9Q_SeolGaLkUUZdFGragFjDTAbmVCp0H4Zsf4zIOlMmyIdJVNKs5kD8PHHfMUIqNanPaeaFah8A8697aJegRJoTb45ZkftUlf_Q8wdteVX7fzrYHTNj");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">gif</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">Video to GIF</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Create animations</p>
</div>
</div>
<!-- Card 2 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Abstract geometric shapes" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuCyOzD3V27hwV1tLNmXMwesx61c48UbAmW9TgD1cCEFMSr1ccRJcAYxfIPYga68ACRkK4otTdLprrV_VYPsepUTbUzhxeV9P-XnMO6NUq4U5k3npFEWB6kKhZwVe5nyvNKOdUErh831vNK7rl8ZLnkALBW1hKgpBatrFdEA4a0nXcU648liEf0aKfLq5NlcSAoWAD03hx58weD1_9IM4RXtC63DUp0JOoqbQFiHnrV9AlOYdEqitIoNcqcib0aZKqjqoMBPPSxXEuyn");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">photo_size_select_large</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">Image Resizer</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Change dimensions</p>
</div>
</div>
<!-- Card 3 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Sound waves visualization" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuDOHgoW3Y22TV23o5QLImDowsPJDcDzH5oLHOmJ8fMHYar0Vm0pTlCjOYKeb19fBBH2gjZvn2RIpRRMOPuAyn2mA9JLfJ3jaiA_s7Yvi0dt1olvExf28azXvjXwIDOxl4jqfwTiKPzeeOSeV1xjnPhP7Gw4YODUA6ZrCEy6XXeygBKjjZRIqIma2cHIVuVzqP8BmCQR_m83iP1FZLxcjaIYjIriW8Fgbmpx0HFeKLAf43O_pqtT5xweZp2BfEeNNyClh8yLZPnGxOEp");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">audio_file</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">Audio Converter</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">MP4 to MP3</p>
</div>
</div>
</div>
</section>
<!-- Web Tools Section -->
<section class="mt-6">
<div class="flex items-center justify-between px-4 pb-3">
<h3 class="text-xl font-bold leading-tight tracking-tight text-[#111813] dark:text-white">Web Tools</h3>
</div>
<div class="flex gap-4 overflow-x-auto px-4 pb-4 no-scrollbar snap-x snap-mandatory">
<!-- Card 1 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Laptop screen with code" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuCKO5cljnBVG_ZTjd56eOe4wMGtvCct5mBPMEPGnsE8ANGEqhvP6kuGHuIBEMHq9KuJwE71RHC3U7SK3BZ9zFVgSpsfNCu2YUNr0-RkZg3Wkr7PV7oM2bx1if3riwwf11eoJQIU6NcUy9yx35HxE0Ix6gn0v6twuEdcb4PcZxtFYgxIhBH7aSHs1CAmX4TroysyE00vA_zDd3B10nCeOoCKV433MJ6QJbyOLml4kOZQgtp1JC7La2ILRmEJLXqHmJTXd4i9Ry2_T8yD");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">http</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">URL to PDF</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Save web pages</p>
</div>
</div>
<!-- Card 2 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="QR Code digital pattern" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuA_Ycvaad0dpdaM3cOqIjvLDqCvrOizZ1v8W0n0c3X5JRCkr3Ki3MLQNQcwYbd-kQS95GJlBYTdzFb_NZ7XkIHv9ne15qesuIAYDcN_1VP_7wZ1PyD8UCAAbIn0hyi2JDCNN_zhf6UPppDSd6ajzdxJhcuyvf7pgrM0Z9vww61CU0PjKmdcwQPqXmqEnnMBxsPd9P79aPKsM7wk9WhCtU03jwQWNRKt1QV-8Td99HFtRONteitSnCLeBqtqxJY05fsNltAWk-EO12iX");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">qr_code_2</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">QR Generator</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Make QR codes</p>
</div>
</div>
<!-- Card 3 -->
<div class="group relative flex w-[160px] flex-none snap-start flex-col gap-3 rounded-2xl bg-surface-light dark:bg-surface-dark p-3 shadow-sm shadow-black/5 transition-transform active:scale-95">
<div class="relative aspect-square w-full overflow-hidden rounded-xl bg-gray-100 dark:bg-gray-800">
<div class="absolute inset-0 bg-cover bg-center" data-alt="Network speed gauge abstract" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuC2tkNYhMbItqVHwW-qho6NtwjkSQ16svtXFN-ufaoMgdEurQ-TFLUM-8uYuBYHN1QOpgBahybdgCXlSMNBInIV0NZQtlmj7_YMNLpaA87xTX_5C9uGYLO_qS9f2J3s8ZivtgK6ETWuVmQMDpBOEc63x3CB-z1eFZV2SDrRblyF21hdUwHPBc6kQclgHG1IZZGeJLXJoDO5HKKCoFUM5hUJFt-9nXIEJYiPzp3varLIGw_gGgl4JKsTMYEisUjxCF8KJm286Og8-C8R");'></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
<div class="absolute bottom-2 left-2 flex size-8 items-center justify-center rounded-full bg-white/90 text-black backdrop-blur-sm">
<span class="material-symbols-outlined text-[20px]">speed</span>
</div>
</div>
<div class="flex flex-col gap-0.5">
<p class="font-bold text-[#111813] dark:text-white text-sm">Speed Test</p>
<p class="text-xs text-[#5f8c6e] dark:text-gray-400">Check connectivity</p>
</div>
</div>
</div>
</section>
</main>
</div>
</body></html>

<!-- Universal File Converter -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Universal File Converter</title>
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                        "surface-light": "#ffffff",
                        "surface-dark": "#1b271f",
                    },
                    fontFamily: {
                        "display": ["Inter", "sans-serif"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display text-slate-900 dark:text-white antialiased selection:bg-primary selection:text-black">
<div class="relative flex h-full min-h-screen w-full flex-col overflow-x-hidden max-w-md mx-auto shadow-2xl bg-background-light dark:bg-background-dark">
<!-- Top App Bar -->
<div class="sticky top-0 z-20 flex items-center bg-background-light/90 dark:bg-background-dark/90 backdrop-blur-md p-4 pb-2 justify-between border-b border-green-900/5 dark:border-white/5">
<button class="text-slate-900 dark:text-white flex size-10 shrink-0 items-center justify-center rounded-full hover:bg-black/5 dark:hover:bg-white/10 transition-colors">
<span class="material-symbols-outlined">arrow_back</span>
</button>
<h2 class="text-slate-900 dark:text-white text-lg font-bold leading-tight tracking-tight flex-1 text-center pr-10">File Converter</h2>
<button class="text-slate-900 dark:text-white flex size-10 shrink-0 items-center justify-center rounded-full hover:bg-black/5 dark:hover:bg-white/10 transition-colors absolute right-2">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
<!-- Main Content -->
<div class="flex flex-col p-5 gap-6 flex-1">
<!-- Upload Area -->
<div class="group relative flex flex-col items-center justify-center gap-4 rounded-xl border-2 border-dashed border-primary/50 bg-primary/5 dark:bg-primary/5 px-6 py-12 transition-all hover:border-primary hover:bg-primary/10">
<div class="flex size-16 items-center justify-center rounded-full bg-primary/20 text-green-700 dark:text-primary mb-2">
<span class="material-symbols-outlined text-4xl">cloud_upload</span>
</div>
<div class="flex flex-col items-center gap-1 text-center">
<p class="text-lg font-bold leading-tight text-slate-900 dark:text-white">Upload Files</p>
<p class="text-sm text-slate-500 dark:text-gray-400">Drag &amp; Drop or Select Files</p>
</div>
<button class="mt-2 flex cursor-pointer items-center justify-center rounded-lg bg-slate-900 dark:bg-primary px-6 py-2.5 text-sm font-bold text-white dark:text-black shadow-lg shadow-green-900/20 transition-transform active:scale-95">
<span>Select Files</span>
</button>
</div>
<!-- Conversion Options -->
<div>
<h3 class="text-slate-900 dark:text-white text-lg font-bold mb-4 px-1">Convert Options</h3>
<div class="grid grid-cols-2 gap-4">
<!-- From Dropdown -->
<div class="flex flex-col gap-2">
<label class="text-xs font-semibold uppercase tracking-wider text-slate-500 dark:text-gray-400">From</label>
<div class="relative">
<select class="w-full appearance-none rounded-lg border border-gray-200 dark:border-green-800 bg-white dark:bg-surface-dark py-3 pl-4 pr-10 text-base font-medium text-slate-900 dark:text-white focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary">
<option>JPG</option>
<option>PNG</option>
<option>HEIC</option>
</select>
<div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-3 text-slate-500 dark:text-gray-400">
<span class="material-symbols-outlined">expand_more</span>
</div>
</div>
</div>
<!-- To Dropdown -->
<div class="flex flex-col gap-2">
<label class="text-xs font-semibold uppercase tracking-wider text-slate-500 dark:text-gray-400">To</label>
<div class="relative">
<select class="w-full appearance-none rounded-lg border border-gray-200 dark:border-green-800 bg-white dark:bg-surface-dark py-3 pl-4 pr-10 text-base font-medium text-slate-900 dark:text-white focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary">
<option selected="">PDF</option>
<option>DOCX</option>
<option>SVG</option>
<option>WEBP</option>
</select>
<div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-3 text-slate-500 dark:text-gray-400">
<span class="material-symbols-outlined">expand_more</span>
</div>
</div>
</div>
</div>
</div>
<!-- Batch Mode Toggle -->
<div class="flex items-center justify-between rounded-xl bg-white dark:bg-surface-dark p-4 shadow-sm border border-gray-100 dark:border-white/5">
<div class="flex items-center gap-3">
<div class="flex items-center justify-center rounded-lg bg-green-100 dark:bg-green-900/30 p-2 text-green-700 dark:text-primary">
<span class="material-symbols-outlined">layers</span>
</div>
<div class="flex flex-col">
<p class="text-base font-semibold text-slate-900 dark:text-white">Batch Mode</p>
<p class="text-xs text-slate-500 dark:text-gray-400">Convert multiple files at once</p>
</div>
</div>
<label class="relative inline-flex cursor-pointer items-center">
<input class="peer sr-only" type="checkbox" value=""/>
<div class="peer h-6 w-11 rounded-full bg-gray-200 after:absolute after:start-[2px] after:top-[2px] after:h-5 after:w-5 after:rounded-full after:border after:border-gray-300 after:bg-white after:transition-all after:content-[''] peer-checked:bg-primary peer-checked:after:translate-x-full peer-checked:after:border-white peer-focus:outline-none dark:border-gray-600 dark:bg-gray-700"></div>
</label>
</div>
<!-- Convert Button -->
<button class="w-full rounded-xl bg-primary py-4 text-center font-bold text-black shadow-lg shadow-green-500/20 transition-all hover:bg-green-400 active:scale-[0.98]">
                Convert Now
            </button>
<!-- Recent Conversions -->
<div class="mt-2">
<div class="flex items-center justify-between mb-4 px-1">
<h3 class="text-slate-900 dark:text-white text-lg font-bold">Recent</h3>
<a class="text-sm font-medium text-primary hover:text-green-400" href="#">View All</a>
</div>
<div class="flex flex-col gap-3">
<!-- Active Processing Item -->
<div class="relative overflow-hidden rounded-xl bg-white dark:bg-surface-dark p-3 shadow-md border border-primary/30">
<div class="absolute bottom-0 left-0 h-1 bg-primary/20 w-full">
<div class="h-full bg-primary w-[60%] animate-pulse"></div>
</div>
<div class="flex items-center gap-3">
<div class="flex size-10 shrink-0 items-center justify-center rounded-lg bg-orange-100 dark:bg-orange-900/20 text-orange-600 dark:text-orange-400">
<span class="material-symbols-outlined">image</span>
</div>
<div class="flex flex-1 flex-col overflow-hidden">
<p class="truncate text-sm font-semibold text-slate-900 dark:text-white">vacation_photos.zip</p>
<div class="flex items-center gap-2 text-xs text-slate-500 dark:text-gray-400">
<span>HEIC</span>
<span class="material-symbols-outlined text-[10px]">arrow_forward</span>
<span>JPG</span>
</div>
</div>
<span class="text-xs font-bold text-primary animate-pulse">Converting...</span>
</div>
</div>
<!-- Recent Item 1 -->
<div class="group flex items-center justify-between rounded-xl bg-white dark:bg-surface-dark p-3 shadow-sm border border-gray-100 dark:border-white/5 transition-colors hover:border-primary/30">
<div class="flex items-center gap-3 overflow-hidden">
<div class="flex size-10 shrink-0 items-center justify-center rounded-lg bg-blue-100 dark:bg-blue-900/20 text-blue-600 dark:text-blue-400">
<span class="material-symbols-outlined">description</span>
</div>
<div class="flex flex-col overflow-hidden">
<p class="truncate text-sm font-semibold text-slate-900 dark:text-white">contract_signed.docx</p>
<div class="flex items-center gap-2 text-xs text-slate-500 dark:text-gray-400">
<span>DOCX</span>
<span class="material-symbols-outlined text-[10px]">arrow_forward</span>
<span>PDF</span>
<span class="ml-1 text-[10px] opacity-60">• 2m ago</span>
</div>
</div>
</div>
<button class="flex size-8 items-center justify-center rounded-full bg-gray-100 text-gray-600 hover:bg-primary hover:text-black dark:bg-white/5 dark:text-gray-400 dark:hover:bg-primary dark:hover:text-black transition-colors">
<span class="material-symbols-outlined text-lg">download</span>
</button>
</div>
<!-- Recent Item 2 -->
<div class="group flex items-center justify-between rounded-xl bg-white dark:bg-surface-dark p-3 shadow-sm border border-gray-100 dark:border-white/5 transition-colors hover:border-primary/30">
<div class="flex items-center gap-3 overflow-hidden">
<div class="flex size-10 shrink-0 items-center justify-center rounded-lg bg-red-100 dark:bg-red-900/20 text-red-600 dark:text-red-400">
<span class="material-symbols-outlined">picture_as_pdf</span>
</div>
<div class="flex flex-col overflow-hidden">
<p class="truncate text-sm font-semibold text-slate-900 dark:text-white">financial_report_Q3.pdf</p>
<div class="flex items-center gap-2 text-xs text-slate-500 dark:text-gray-400">
<span>PDF</span>
<span class="material-symbols-outlined text-[10px]">arrow_forward</span>
<span>XLSX</span>
<span class="ml-1 text-[10px] opacity-60">• 1h ago</span>
</div>
</div>
</div>
<button class="flex size-8 items-center justify-center rounded-full bg-gray-100 text-gray-600 hover:bg-primary hover:text-black dark:bg-white/5 dark:text-gray-400 dark:hover:bg-primary dark:hover:text-black transition-colors">
<span class="material-symbols-outlined text-lg">download</span>
</button>
</div>
</div>
</div>
</div>
<!-- Bottom Navigation Hint (Visual Balance) -->
<div class="h-6 w-full"></div>
</div>
</body></html>

<!-- Smart Document Scanner -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Smart Document Scanner</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                        "cream-accent": "#EBEFDC", 
                        "cream-text": "#1A211D"
                    },
                    fontFamily: {
                        "display": ["Inter"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
        /* Custom styles for the viewfinder overlay */
        .scan-overlay {
            background: rgba(15, 35, 22, 0.4);
            box-shadow: 0 0 0 9999px rgba(0, 0, 0, 0.5);
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display h-screen flex flex-col overflow-hidden">
<!-- Top Bar Controls -->
<header class="flex items-center justify-between p-4 z-20 bg-black/20 backdrop-blur-md absolute top-0 w-full left-0">
<button class="flex items-center justify-center size-10 rounded-full bg-black/40 text-white hover:bg-black/60 transition-colors">
<span class="material-symbols-outlined">flash_on</span>
</button>
<div class="flex items-center gap-2 px-3 py-1.5 rounded-full bg-black/40 backdrop-blur-sm border border-white/10">
<span class="material-symbols-outlined text-primary text-[20px]">auto_fix</span>
<span class="text-xs font-semibold text-white tracking-wide">AUTO-CAPTURE</span>
</div>
<button class="flex items-center justify-center size-10 rounded-full bg-black/40 text-white hover:bg-black/60 transition-colors">
<span class="material-symbols-outlined">settings</span>
</button>
</header>
<!-- Main Viewfinder Area -->
<main class="relative flex-1 w-full bg-gray-900 flex flex-col">
<!-- Background Image (Simulated Camera Feed) -->
<div class="absolute inset-0 w-full h-full bg-cover bg-center" data-alt="Camera view of a document on a wooden desk with a pen nearby" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuAEI9w5UmDiVNOP7_a_QXnT8jyNaEBBN3lqRo9qFpPt5KmguHjHnyV_NElQlI9LnoyAXHraeuxsIJrFQsbRxybI4pEtxzvKGmo5Q-oydF-NBF_RDSeBkjDHEDpqcszuFwR41oO4BndhJI80P7X1ZR31wUo2clKfag4KCPj44ecCwIXI8-9pqb8O2nNsd900xPQ5nZQgpRk2Akgqis6HmPEyZMLpySZDuAB5_V2c4cL1JWsLMKaosFs0kAsrGryezzMeKjGJNKGkSgHE');">
</div>
<!-- Edge Detection Overlay -->
<div class="relative w-full h-full flex items-center justify-center p-8 pointer-events-none">
<!-- The focused scanning area -->
<div class="relative w-full aspect-[3/4] max-w-sm rounded-lg border-2 border-primary/50 shadow-[0_0_0_9999px_rgba(0,0,0,0.6)]">
<!-- Corner markers -->
<div class="absolute -top-1 -left-1 w-8 h-8 border-t-4 border-l-4 border-primary rounded-tl-lg"></div>
<div class="absolute -top-1 -right-1 w-8 h-8 border-t-4 border-r-4 border-primary rounded-tr-lg"></div>
<div class="absolute -bottom-1 -left-1 w-8 h-8 border-b-4 border-l-4 border-primary rounded-bl-lg"></div>
<div class="absolute -bottom-1 -right-1 w-8 h-8 border-b-4 border-r-4 border-primary rounded-br-lg"></div>
<!-- Scanning Grid/Guides -->
<div class="w-full h-full grid grid-cols-3 grid-rows-3 opacity-20">
<div class="border-r border-b border-white"></div>
<div class="border-r border-b border-white"></div>
<div class="border-b border-white"></div>
<div class="border-r border-b border-white"></div>
<div class="border-r border-b border-white"></div>
<div class="border-b border-white"></div>
<div class="border-r border-white"></div>
<div class="border-r border-white"></div>
<div></div>
</div>
<!-- Detection Label -->
<div class="absolute bottom-4 left-0 right-0 text-center">
<span class="bg-primary/90 text-background-dark text-xs font-bold px-3 py-1 rounded-full shadow-lg backdrop-blur-sm">
                        Document Detected
                    </span>
</div>
</div>
</div>
</main>
<!-- Bottom Controls Container -->
<footer class="bg-[#111813] pt-4 pb-8 px-4 rounded-t-xl z-20 relative -mt-4">
<!-- Mode Switcher -->
<div class="flex justify-center mb-6">
<div class="flex bg-[#273a2d] p-1 rounded-xl">
<label class="cursor-pointer relative z-10 px-4 py-2">
<input checked="" class="peer sr-only" name="scan-mode" type="radio" value="single"/>
<span class="block text-sm font-medium text-[#9bbba6] peer-checked:text-background-dark transition-colors duration-200">Single Page</span>
<div class="absolute inset-0 bg-cream-accent rounded-lg shadow-sm scale-95 opacity-0 peer-checked:opacity-100 peer-checked:scale-100 transition-all duration-200 -z-10"></div>
</label>
<label class="cursor-pointer relative z-10 px-4 py-2">
<input class="peer sr-only" name="scan-mode" type="radio" value="batch"/>
<span class="block text-sm font-medium text-[#9bbba6] peer-checked:text-background-dark transition-colors duration-200">Batch Mode</span>
<div class="absolute inset-0 bg-cream-accent rounded-lg shadow-sm scale-95 opacity-0 peer-checked:opacity-100 peer-checked:scale-100 transition-all duration-200 -z-10"></div>
</label>
</div>
</div>
<!-- Action Area -->
<div class="flex items-center justify-between px-6 gap-4">
<!-- Gallery/Recent -->
<button class="group flex items-center justify-center size-12 rounded-xl bg-gray-800 border border-gray-700 overflow-hidden hover:border-cream-accent/50 transition-all">
<div class="w-full h-full bg-cover bg-center opacity-80 group-hover:opacity-100" data-alt="Thumbnail of recently scanned receipt" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuAzhkXZ3-Bbbd1ysCoWipl5I_sRHvjpktg5f9O9IDEPzivAvYsOwQiQsmv8skb0tZPXeiCfrbY0_nGR4DEohRcQQiRvB5Izd9tkfdrylKytWX8XclQGg5mTmN31U5k2yw0Rpuut9P_A2_DGmNLrxxQS6L2kctDjBRk7ZTJhV6DiAH9gx_-9wOsS4Xy3wvqFmzM20xzrwtMMO7MgPzVOWJYtcISQvsHnKR43GE9ObMz9xT_iSYhWzoKVOXs3ZWQH4SspwlRX_f2KzvtR');">
</div>
</button>
<!-- Shutter Button -->
<button class="relative flex items-center justify-center size-20 rounded-full bg-transparent border-4 border-cream-accent group active:scale-95 transition-transform">
<div class="size-16 rounded-full bg-cream-accent group-hover:bg-white transition-colors"></div>
</button>
<!-- Preview/Done (Shows count) -->
<div class="relative">
<button class="flex items-center justify-center size-12 rounded-full bg-[#273a2d] text-cream-accent hover:bg-[#344e3c] transition-colors">
<span class="material-symbols-outlined">arrow_forward</span>
</button>
<div class="absolute -top-1 -right-1 size-5 bg-primary text-background-dark text-[10px] font-bold flex items-center justify-center rounded-full border-2 border-[#111813]">
                    1
                </div>
</div>
</div>
<!-- Bottom Safe Area Spacer -->
<div class="h-4"></div>
</footer>
</body></html>

<!-- Activity History -->
<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Activity History</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                        "surface-light": "#ffffff",
                        "surface-dark": "#162f21",
                        "text-main-light": "#111813",
                        "text-main-dark": "#e8ece9",
                        "text-sub-light": "#5f8c6e",
                        "text-sub-dark": "#8cae98",
                    },
                    fontFamily: {
                        "display": ["Inter", "sans-serif"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "2xl": "1rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .material-symbols-outlined.filled {
            font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display antialiased transition-colors duration-200">
<div class="relative flex h-full min-h-screen w-full flex-col overflow-x-hidden max-w-md mx-auto shadow-2xl bg-background-light dark:bg-background-dark">
<!-- Top App Bar -->
<header class="flex items-center justify-between p-4 pb-2 sticky top-0 z-10 bg-background-light/95 dark:bg-background-dark/95 backdrop-blur-sm">
<button class="text-text-main-light dark:text-text-main-dark hover:bg-black/5 dark:hover:bg-white/10 rounded-full p-2 transition-colors">
<span class="material-symbols-outlined text-2xl">arrow_back</span>
</button>
<h2 class="text-text-main-light dark:text-text-main-dark text-lg font-bold leading-tight tracking-[-0.015em] flex-1 text-center">
                History
            </h2>
<button class="flex items-center justify-end hover:opacity-70 transition-opacity">
<p class="text-emerald-600 dark:text-primary text-base font-bold leading-normal tracking-[0.015em]">Clear</p>
</button>
</header>
<!-- Search Bar -->
<div class="px-4 py-3 sticky top-[60px] z-10 bg-background-light dark:bg-background-dark">
<label class="flex flex-col h-12 w-full">
<div class="flex w-full flex-1 items-center rounded-xl h-full bg-surface-light dark:bg-surface-dark shadow-sm border border-black/5 dark:border-white/5 transition-colors">
<div class="flex items-center justify-center pl-4 pr-2 text-text-sub-light dark:text-text-sub-dark">
<span class="material-symbols-outlined">search</span>
</div>
<input class="flex w-full min-w-0 flex-1 bg-transparent border-none text-text-main-light dark:text-text-main-dark placeholder:text-text-sub-light dark:placeholder:text-text-sub-dark focus:ring-0 text-base font-normal leading-normal h-full rounded-r-xl" placeholder="Search files by name..." value=""/>
</div>
</label>
</div>
<!-- Tabs -->
<div class="pb-2 sticky top-[120px] z-10 bg-background-light dark:bg-background-dark border-b border-[#dbe6de] dark:border-[#2a4535]">
<div class="flex px-4 justify-between gap-4 overflow-x-auto no-scrollbar">
<button class="flex flex-col items-center justify-center border-b-[3px] border-b-emerald-600 dark:border-b-primary pb-3 pt-2 px-2 min-w-[3rem]">
<p class="text-text-main-light dark:text-text-main-dark text-sm font-bold leading-normal tracking-[0.015em]">All</p>
</button>
<button class="flex flex-col items-center justify-center border-b-[3px] border-b-transparent hover:border-b-emerald-600/30 dark:hover:border-b-primary/30 pb-3 pt-2 px-2 min-w-[3rem] transition-colors">
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-medium leading-normal tracking-[0.015em]">Images</p>
</button>
<button class="flex flex-col items-center justify-center border-b-[3px] border-b-transparent hover:border-b-emerald-600/30 dark:hover:border-b-primary/30 pb-3 pt-2 px-2 min-w-[3rem] transition-colors">
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-medium leading-normal tracking-[0.015em]">Documents</p>
</button>
<button class="flex flex-col items-center justify-center border-b-[3px] border-b-transparent hover:border-b-emerald-600/30 dark:hover:border-b-primary/30 pb-3 pt-2 px-2 min-w-[3rem] transition-colors">
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-medium leading-normal tracking-[0.015em]">PDFs</p>
</button>
</div>
</div>
<!-- History List -->
<div class="flex flex-col pb-4">
<!-- Date Header -->
<div class="px-4 py-3">
<h3 class="text-text-sub-light dark:text-text-sub-dark text-xs font-bold uppercase tracking-wider">Today</h3>
</div>
<!-- Item 1 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-red-500">picture_as_pdf</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Project_Proposal_Final.pdf</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">10:30 AM • Completed</p>
</div>
</div>
<div class="shrink-0 text-emerald-600 dark:text-primary">
<span class="material-symbols-outlined filled">check_circle</span>
</div>
</div>
<!-- Item 2 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-blue-500">image</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Scan_Receipt_0402.jpg</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">09:15 AM • Uploaded</p>
</div>
</div>
<div class="shrink-0 text-text-sub-light dark:text-text-sub-dark">
<span class="material-symbols-outlined">cloud_done</span>
</div>
</div>
<!-- Item 3 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-purple-500">transform</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Contract_Draft_v2.docx</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">08:45 AM • Converted</p>
</div>
</div>
<div class="shrink-0 text-emerald-600 dark:text-primary">
<span class="material-symbols-outlined filled">check_circle</span>
</div>
</div>
<!-- Date Header -->
<div class="px-4 py-3 mt-2">
<h3 class="text-text-sub-light dark:text-text-sub-dark text-xs font-bold uppercase tracking-wider">Yesterday</h3>
</div>
<!-- Item 4 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-blue-600">description</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Meeting_Notes_Q1.docx</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">4:15 PM • Synced</p>
</div>
</div>
<div class="shrink-0 text-text-sub-light dark:text-text-sub-dark">
<span class="material-symbols-outlined">sync</span>
</div>
</div>
<!-- Item 5 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-orange-500">folder_zip</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Assets_Backup.zip</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">2:00 PM • Archived</p>
</div>
</div>
<div class="shrink-0 text-emerald-600 dark:text-primary">
<span class="material-symbols-outlined filled">check_circle</span>
</div>
</div>
<!-- Item 6 -->
<div class="flex items-center gap-4 px-4 py-3 justify-between hover:bg-black/5 dark:hover:bg-white/5 transition-colors cursor-pointer group">
<div class="flex items-center gap-4 overflow-hidden">
<div class="flex items-center justify-center rounded-xl bg-surface-light dark:bg-surface-dark border border-black/5 dark:border-white/5 shrink-0 size-12 shadow-sm group-hover:scale-105 transition-transform">
<span class="material-symbols-outlined text-blue-500">image</span>
</div>
<div class="flex flex-col justify-center overflow-hidden">
<p class="text-text-main-light dark:text-text-main-dark text-base font-medium leading-normal truncate w-full">Whiteboard_Session.jpg</p>
<p class="text-text-sub-light dark:text-text-sub-dark text-sm font-normal leading-normal truncate">11:20 AM • Synced</p>
</div>
</div>
<div class="shrink-0 text-text-sub-light dark:text-text-sub-dark">
<span class="material-symbols-outlined">cloud_done</span>
</div>
</div>
</div>
<!-- Bottom Spacer for mobile scrolling feel -->
<div class="h-20 w-full"></div>
</div>
</body></html>

<!-- Activity History Screen -->
<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Activity History</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#0fbd0f",
                        "background-light": "#F5F5DC", // Specific Cream theme
                        "background-dark": "#102210",
                    },
                    fontFamily: {
                        "display": ["Inter", "sans-serif"]
                    },
                    borderRadius: {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                },
            },
        }
    </script>
<style>
        body {
            font-family: 'Inter', sans-serif;
            -webkit-tap-highlight-color: transparent;
        }
        .hide-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .hide-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark font-display text-[#111811] dark:text-white">
<!-- Main Container -->
<div class="relative flex h-full min-h-screen w-full flex-col max-w-[430px] mx-auto overflow-x-hidden shadow-2xl bg-background-light dark:bg-background-dark">
<!-- iOS Style Header -->
<div class="sticky top-0 z-20 bg-background-light/80 dark:bg-background-dark/80 backdrop-blur-md px-4 pt-6 pb-2">
<div class="flex items-center justify-between mb-4">
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[28px]">history</span>
<h1 class="text-3xl font-bold tracking-tight text-[#1a2e1a] dark:text-white">History</h1>
</div>
<div class="flex items-center gap-3">
<button class="flex items-center justify-center size-10 rounded-full bg-white dark:bg-zinc-800 shadow-sm text-primary">
<span class="material-symbols-outlined">sync</span>
</button>
</div>
</div>
<!-- Search Bar -->
<div class="relative w-full group">
<div class="absolute inset-y-0 left-0 flex items-center pl-3 pointer-events-none text-primary/70">
<span class="material-symbols-outlined">search</span>
</div>
<input class="block w-full p-3 pl-10 text-sm border-none rounded-lg bg-white dark:bg-zinc-800 shadow-sm focus:ring-2 focus:ring-primary placeholder:text-zinc-400" placeholder="Search files or actions..." type="text"/>
</div>
<!-- Filter Chips -->
<div class="flex gap-2 py-4 overflow-x-auto hide-scrollbar">
<button class="flex h-9 shrink-0 items-center justify-center px-5 rounded-full bg-primary text-white text-sm font-semibold transition-colors">
                    All
                </button>
<button class="flex h-9 shrink-0 items-center justify-center px-5 rounded-full bg-white dark:bg-zinc-800 text-zinc-600 dark:text-zinc-300 text-sm font-medium hover:bg-zinc-100 border border-zinc-100 dark:border-zinc-700">
                    Images
                </button>
<button class="flex h-9 shrink-0 items-center justify-center px-5 rounded-full bg-white dark:bg-zinc-800 text-zinc-600 dark:text-zinc-300 text-sm font-medium hover:bg-zinc-100 border border-zinc-100 dark:border-zinc-700">
                    PDFs
                </button>
<button class="flex h-9 shrink-0 items-center justify-center px-5 rounded-full bg-white dark:bg-zinc-800 text-zinc-600 dark:text-zinc-300 text-sm font-medium hover:bg-zinc-100 border border-zinc-100 dark:border-zinc-700">
                    Docs
                </button>
<button class="flex h-9 shrink-0 items-center justify-center px-5 rounded-full bg-white dark:bg-zinc-800 text-zinc-600 dark:text-zinc-300 text-sm font-medium hover:bg-zinc-100 border border-zinc-100 dark:border-zinc-700">
                    Web
                </button>
</div>
</div>
<!-- Activity List -->
<div class="flex-1 px-4 space-y-3 pb-24">
<p class="text-[11px] font-bold text-primary/60 uppercase tracking-widest pl-1 mt-2">Recently Modified</p>
<!-- List Item 1 (Image) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="bg-center bg-no-repeat aspect-square bg-cover rounded-lg size-14 ring-1 ring-zinc-100 dark:ring-zinc-800" data-alt="Passport photo portrait thumbnail" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuBaXPe5Hy1DWvJzf0erlxkDVFLib5jmWMaAYvfZPU9-0dXF1ZRF7imsYQOMJ9ISHNQTDXWdtWuZDI8ro3IrxRGBMq8VR_BpCL-x_v9egCkgXBfZ1UaJ2qJ_gnU4uhJEcCmgpLY7piMnz5eeSnJPCAstupNDxC1nUGqPGWaTLrXpiDTCok_f6C2lSKh81i7OLGjgxs4sGucfRs1GArEZz6aU739iy1H7PyavCzqMf7Wz7vGX-8fMYbg0kkP9XLRrQlM85IlzjWguG5Ow");'></div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">passport_photo_v1.png</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Today • 2.4 MB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[20px]" title="Synced">cloud_done</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
<!-- List Item 2 (PDF) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="flex items-center justify-center rounded-lg bg-primary/10 dark:bg-primary/20 text-primary shrink-0 size-14">
<span class="material-symbols-outlined text-[32px]">picture_as_pdf</span>
</div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">Annual_Report_2023.pdf</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Yesterday • 15.1 MB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[20px]" title="Synced">cloud_done</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
<!-- List Item 3 (Doc) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="flex items-center justify-center rounded-lg bg-blue-50 dark:bg-blue-900/20 text-blue-600 shrink-0 size-14">
<span class="material-symbols-outlined text-[32px]">description</span>
</div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">Project_Proposal_Final.docx</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Oct 23, 2023 • 840 KB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-zinc-300 dark:text-zinc-700 text-[20px]" title="Syncing">cloud_sync</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
<p class="text-[11px] font-bold text-primary/60 uppercase tracking-widest pl-1 mt-6">Last Week</p>
<!-- List Item 4 (Web) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="flex items-center justify-center rounded-lg bg-amber-50 dark:bg-amber-900/20 text-amber-600 shrink-0 size-14">
<span class="material-symbols-outlined text-[32px]">language</span>
</div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">research_notes_link.html</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Oct 18, 2023 • 12 KB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[20px]" title="Synced">cloud_done</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
<!-- List Item 5 (Image) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="bg-center bg-no-repeat aspect-square bg-cover rounded-lg size-14 ring-1 ring-zinc-100 dark:ring-zinc-800" data-alt="Landscape landscape thumbnail image" style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuCQff82-7pbCpzeRY8iy7M8Ga0xmT0gSY8_qJoB5aKWcDEzeIlZxe3GBKU5J0rqHDlQSWgdCXw82u_9Q1qwL9JgcBEIeR7UNUD0DgaPahFpAmWugYHOMJPJ-bu_yQej4VCAV3w8shNaUSKxeZA0XCIwHD9I7PV4jJUfQddvMagDL1BfjDoRbLMF9W64rS0O0z262ezCZmAere7s9JDU2vA9eCl4CxkoKvTT54MjoN0vhPgucW_K2tz8o_lzjNQYuosMKcHf3gnq3TVl");'></div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">landscape_render_02.jpg</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Oct 17, 2023 • 8.7 MB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[20px]" title="Synced">cloud_done</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
<!-- List Item 6 (PDF) -->
<div class="flex items-center gap-3 bg-white dark:bg-zinc-900 p-3 rounded-xl shadow-sm border border-primary/5">
<div class="flex items-center justify-center rounded-lg bg-primary/10 dark:bg-primary/20 text-primary shrink-0 size-14">
<span class="material-symbols-outlined text-[32px]">picture_as_pdf</span>
</div>
<div class="flex flex-col flex-1 min-w-0">
<p class="text-[#111811] dark:text-zinc-100 text-base font-semibold truncate">Client_Agreement.pdf</p>
<p class="text-zinc-500 dark:text-zinc-400 text-[13px] font-normal">Oct 16, 2023 • 2.1 MB</p>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-[20px]" title="Synced">cloud_done</span>
<button class="text-zinc-400 hover:text-primary transition-colors">
<span class="material-symbols-outlined">more_vert</span>
</button>
</div>
</div>
</div>
<!-- Tab Bar (iOS style) -->
<div class="fixed bottom-0 left-0 right-0 max-w-[430px] mx-auto bg-white/90 dark:bg-zinc-900/90 backdrop-blur-xl border-t border-zinc-200 dark:border-zinc-800 px-6 py-3 flex justify-between items-center z-30">
<button class="flex flex-col items-center gap-1 text-zinc-400 transition-colors">
<span class="material-symbols-outlined">home</span>
<span class="text-[10px] font-medium">Home</span>
</button>
<button class="flex flex-col items-center gap-1 text-zinc-400 transition-colors">
<span class="material-symbols-outlined">folder</span>
<span class="text-[10px] font-medium">Files</span>
</button>
<button class="flex flex-col items-center gap-1 text-primary transition-colors">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">history</span>
<span class="text-[10px] font-bold">History</span>
</button>
<button class="flex flex-col items-center gap-1 text-zinc-400 transition-colors">
<span class="material-symbols-outlined">settings</span>
<span class="text-[10px] font-medium">Settings</span>
</button>
</div>
</div>
</body></html>

<!-- Grouped History View -->
<!DOCTYPE html>

<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Grouped History View</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#06f957",
                        "background-light": "#f5f8f6",
                        "background-dark": "#0f2316",
                    },
                    fontFamily: {
                        "display": ["Inter"]
                    },
                    borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                },
            },
        }
    </script>
<style>
        body {
            font-family: 'Inter', sans-serif;
            -webkit-tap-highlight-color: transparent;
        }
        .ios-blur {
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background-light dark:bg-background-dark text-slate-900 dark:text-slate-100 font-display">
<!-- Main Container -->
<div class="relative flex min-h-screen w-full flex-col max-w-[430px] mx-auto shadow-2xl bg-background-light dark:bg-background-dark overflow-x-hidden">
<!-- Header (Darker Forest Green Header) -->
<header class="sticky top-0 z-50 bg-[#06140b] dark:bg-[#040a06] px-4 pt-12 pb-4 shadow-md">
<div class="flex items-center justify-between mb-4">
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-primary text-2xl">arrow_back_ios</span>
<h1 class="text-xl font-bold tracking-tight text-white">Activity History</h1>
</div>
<button class="bg-primary/10 hover:bg-primary/20 px-4 py-1.5 rounded-full transition-colors">
<span class="text-primary text-sm font-semibold">Select</span>
</button>
</div>
<!-- Search Bar -->
<div class="relative">
<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
<span class="material-symbols-outlined text-slate-400 text-lg">search</span>
</div>
<input class="block w-full pl-10 pr-3 py-2.5 bg-[#1a2e21] border-none rounded-xl text-sm text-white placeholder-slate-400 focus:ring-1 focus:ring-primary focus:bg-[#233b2a]" placeholder="Search documents, photos..." type="text"/>
</div>
</header>
<!-- History Content -->
<main class="flex-1 px-4 py-2 space-y-6">
<!-- Section: Today -->
<section>
<div class="flex items-center justify-between mb-3 px-1">
<h2 class="text-xs font-bold uppercase tracking-widest text-primary/70">Today</h2>
<span class="text-[10px] text-slate-500 font-medium">4 ITEMS</span>
</div>
<div class="space-y-2">
<!-- Item 1 -->
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 hover:border-primary/30 transition-all cursor-pointer">
<div class="size-10 flex items-center justify-center bg-primary/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-primary">picture_as_pdf</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Monthly_Report_Q3.pdf</h3>
<p class="text-xs text-slate-400">Edited • 2h ago</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">2.4 MB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
<!-- Item 2 -->
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 hover:border-primary/30 transition-all cursor-pointer">
<div class="size-10 flex items-center justify-center bg-blue-500/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-blue-400">image</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Logo_Draft_v2.png</h3>
<p class="text-xs text-slate-400">Photo Edited • 14:20</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">5.1 MB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
<!-- Item 3 -->
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 hover:border-primary/30 transition-all cursor-pointer">
<div class="size-10 flex items-center justify-center bg-orange-500/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-orange-400">transform</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Invoice_Export.csv</h3>
<p class="text-xs text-slate-400">Converted • 11:05</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">42 KB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
</div>
</section>
<!-- Section: Yesterday -->
<section>
<div class="flex items-center justify-between mb-3 px-1">
<h2 class="text-xs font-bold uppercase tracking-widest text-slate-500">Yesterday</h2>
<span class="text-[10px] text-slate-500 font-medium">2 ITEMS</span>
</div>
<div class="space-y-2">
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 transition-all">
<div class="size-10 flex items-center justify-center bg-primary/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-primary">description</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Meeting_Notes.docx</h3>
<p class="text-xs text-slate-400">Stationary Applied • Oct 23</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">1.2 MB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 transition-all">
<div class="size-10 flex items-center justify-center bg-purple-500/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-purple-400">folder_zip</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Project_Assets.zip</h3>
<p class="text-xs text-slate-400">Archived • Oct 23</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">128 MB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
</div>
</section>
<!-- Section: Last Week -->
<section>
<div class="flex items-center justify-between mb-3 px-1">
<h2 class="text-xs font-bold uppercase tracking-widest text-slate-500">Last Week</h2>
<span class="text-[10px] text-slate-500 font-medium">1 ITEM</span>
</div>
<div class="space-y-2 pb-24">
<div class="flex items-center gap-3 p-3 bg-white/5 dark:bg-white/5 rounded-xl border border-white/5 opacity-80">
<div class="size-10 flex items-center justify-center bg-slate-500/20 rounded-lg shrink-0">
<span class="material-symbols-outlined text-slate-400">draft</span>
</div>
<div class="flex-1 min-w-0">
<h3 class="text-sm font-semibold truncate">Old_Template_Backup.doc</h3>
<p class="text-xs text-slate-400">Saved • Oct 18</p>
</div>
<div class="text-right shrink-0">
<p class="text-[11px] font-bold text-slate-300">856 KB</p>
<span class="material-symbols-outlined text-slate-600 text-lg">chevron_right</span>
</div>
</div>
</div>
</section>
</main>
<!-- Bottom Batch Actions Bar (Visible during selection) -->
<!-- Note: Shown as visible for UI demonstration as per Variant 2 focus -->
<div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-full max-w-[430px] p-4 bg-[#06140b]/90 ios-blur border-t border-white/10 rounded-t-3xl z-50">
<div class="flex items-center justify-around gap-4">
<button class="flex flex-col items-center gap-1 group">
<div class="size-11 flex items-center justify-center bg-white/5 rounded-full group-hover:bg-red-500/20 transition-colors">
<span class="material-symbols-outlined text-slate-300 group-hover:text-red-400">delete</span>
</div>
<span class="text-[10px] font-medium text-slate-400 group-hover:text-red-400">Delete</span>
</button>
<button class="flex flex-col items-center gap-1 group">
<div class="size-11 flex items-center justify-center bg-white/5 rounded-full group-hover:bg-primary/20 transition-colors">
<span class="material-symbols-outlined text-slate-300 group-hover:text-primary">ios_share</span>
</div>
<span class="text-[10px] font-medium text-slate-400 group-hover:text-primary">Export</span>
</button>
<button class="flex flex-col items-center gap-1 group">
<div class="size-11 flex items-center justify-center bg-white/5 rounded-full group-hover:bg-primary/20 transition-colors">
<span class="material-symbols-outlined text-slate-300 group-hover:text-primary">folder_open</span>
</div>
<span class="text-[10px] font-medium text-slate-400 group-hover:text-primary">Move</span>
</button>
<button class="flex flex-col items-center gap-1 group">
<div class="size-11 flex items-center justify-center bg-white/5 rounded-full group-hover:bg-primary/20 transition-colors">
<span class="material-symbols-outlined text-slate-300 group-hover:text-primary">more_horiz</span>
</div>
<span class="text-[10px] font-medium text-slate-400 group-hover:text-primary">More</span>
</button>
</div>
<!-- Selection Count Bubble -->
<div class="absolute -top-3 left-1/2 -translate-x-1/2 px-3 py-1 bg-primary text-background-dark text-[10px] font-bold rounded-full shadow-lg shadow-primary/20">
                2 ITEMS SELECTED
            </div>
</div>
<!-- Selection Overlay Visual Aid (Checkbox indicators) -->
<!-- In a real app, these would be toggled. Here they are styled into the items implicitly -->
<style>
            /* Simple demo style for selected state on first two items */
            section:first-of-type .space-y-2 > div:nth-child(1),
            section:first-of-type .space-y-2 > div:nth-child(2) {
                border-color: rgba(6, 249, 87, 0.4);
                background-color: rgba(6, 249, 87, 0.05);
            }
        </style>
</div>
</body></html>