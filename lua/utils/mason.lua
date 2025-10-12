local M = {}

-- Check if a mason package is installed
M.is_installed = function(package_name)
	local registry = require("mason-registry")
	return registry.is_installed(package_name)
end

-- Get list of installed packages
M.get_installed_packages = function()
	local registry = require("mason-registry")
	return registry.get_installed_packages()
end

-- Install a package if not already installed
M.ensure_installed = function(package_name)
	local registry = require("mason-registry")
	if not registry.is_installed(package_name) then
		local pkg = registry.get_package(package_name)
		pkg:install()
		return true
	end
	return false
end

-- Update all installed packages
M.update_all = function()
	local registry = require("mason-registry")
	for _, pkg in ipairs(registry.get_installed_packages()) do
		pkg:check_new_version(function(success, result_or_err)
			if success and result_or_err.latest_version ~= pkg.spec.version then
				pkg:install()
			end
		end)
	end
end

-- Get package installation status with icons
M.get_status_icon = function(package_name)
	local registry = require("mason-registry")
	if registry.is_installed(package_name) then
		return "✓"
	else
		return "✗"
	end
end

-- Print status of all configured LSP servers and tools
M.print_status = function()
	local servers = {
		"lua_ls", "pyright", "pylsp", "ts_ls", "bashls", 
		"jsonls", "yamlls", "dockerls", "clangd", "emmet_ls", 
		"tailwindcss", "solidity_ls", "efm"
	}
	
	local tools = {
		"stylua", "luacheck", "ruff", "isort", "black", "pylint", 
		"mypy", "prettier", "eslint_d", "fixjson", "shellcheck", 
		"shfmt", "hadolint", "solhint"
	}

	print("=== LSP Servers ===")
	for _, server in ipairs(servers) do
		print(string.format("%s %s", M.get_status_icon(server), server))
	end

	print("\n=== Tools (Linters/Formatters) ===")
	for _, tool in ipairs(tools) do
		print(string.format("%s %s", M.get_status_icon(tool), tool))
	end
end

-- Create user commands for Mason utilities
M.setup_commands = function()
	vim.api.nvim_create_user_command("MasonStatus", function()
		M.print_status()
	end, { desc = "Show Mason installation status" })

	vim.api.nvim_create_user_command("MasonUpdateAll", function()
		M.update_all()
		print("Updating all Mason packages...")
	end, { desc = "Update all Mason packages" })

	vim.api.nvim_create_user_command("MasonEnsure", function(opts)
		if opts.args == "" then
			print("Usage: MasonEnsure <package_name>")
			return
		end
		local installed = M.ensure_installed(opts.args)
		if installed then
			print("Installing " .. opts.args .. "...")
		else
			print(opts.args .. " is already installed")
		end
	end, { 
		nargs = 1, 
		desc = "Ensure a Mason package is installed",
		complete = function()
			local registry = require("mason-registry")
			return vim.tbl_map(function(pkg) return pkg.name end, registry.get_all_packages())
		end
	})
end

return M