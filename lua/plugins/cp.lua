return {
	'xeluxee/competitest.nvim',
	dependencies = 'MunifTanjim/nui.nvim',
	config = function()
		require('competitest').setup({
			-- C++ compile and run commands (fixed modifiers)
			compile_command = {
				cpp = { exec = 'g++', args = { '-std=c++20', '-O2', '$(FNAME)', '-o', '$(FNOEXT)' } },
			},
			run_command = {
				cpp = { exec = './$(FNOEXT)' },
			},

			-- Path to your C++ template file
			template_file = {
				cpp = vim.fn.stdpath("config") .. "/templates/cpp.cpp",
			},

			-- File & Directory structure when receiving problems/contests
			received_problems_path = '$(CWD)/$(PROBLEM).cpp',
			received_contests_directory = '$(CWD)/$(CONTEST)',
			received_contests_problems_path = '$(PROBLEM).cpp',

			-- UI popup customization for running test cases
			runner_ui = {
				interface = 'popup',
				show_nu = true,
			},
			popup_ui = {
				total_height = 0.8,
				total_width = 0.8,
			},
		})
	end,
}
