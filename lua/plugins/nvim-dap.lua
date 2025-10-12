return {
	"rcarriga/nvim-dap-ui",
	dependencies = {
		"nvim-neotest/nvim-nio",
		{
			"mfussenegger/nvim-dap",
			config = function()
				local dap, dapui = require("dap"), require("dapui")
				dap.listeners.before.attach.dapui_config = function()
					dapui.open()
				end
				dap.listeners.before.launch.dapui_config = function()
					dapui.open()
				end
				dap.listeners.before.event_terminated.dapui_config = function()
					dapui.close()
				end
				dap.listeners.before.event_exited.dapui_config = function()
					dapui.close()
				end

				-- Python debugging configuration
				require("dap-python").setup("~/.virtualenvs/debugpy/bin/python")

				-- Django debugging configuration
				table.insert(dap.configurations.python, {
					type = "python",
					request = "launch",
					name = "Django",
					program = "${workspaceFolder}/manage.py",
					args = {"runserver", "--noreload"},
					console = "integratedTerminal",
				})

				-- Django test debugging
				table.insert(dap.configurations.python, {
					type = "python",
					request = "launch",
					name = "Django Test",
					program = "${workspaceFolder}/manage.py",
					args = {"test"},
					console = "integratedTerminal",
				})
			end,
		},
		"mfussenegger/nvim-dap-python", -- Python debugging support
	},
	config = function()
		require("dapui").setup()
	end,
	keys = {
		{ "<F5>", function() require("dap").continue() end, desc = "Debug: Continue" },
		{ "<F10>", function() require("dap").step_over() end, desc = "Debug: Step Over" },
		{ "<F11>", function() require("dap").step_into() end, desc = "Debug: Step Into" },
		{ "<F12>", function() require("dap").step_out() end, desc = "Debug: Step Out" },
		{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: Toggle Breakpoint" },
		{ "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, desc = "Debug: Conditional Breakpoint" },
		{ "<leader>dr", function() require("dap").repl.open() end, desc = "Debug: Open REPL" },
	},
}
