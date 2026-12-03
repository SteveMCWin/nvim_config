-- Validates a Jenkinsfile against your Jenkins server's declarative linter.
-- Needs JENKINS_URL, JENKINS_USER_ID and JENKINS_API_TOKEN in the environment.
return {
    "ckipp01/nvim-jenkinsfile-linter",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = "groovy",
    cond = function()
        return vim.env.JENKINS_URL ~= nil and vim.env.JENKINS_USER_ID ~= nil and vim.env.JENKINS_API_TOKEN ~= nil
    end,
    config = function()
        vim.keymap.set("n", "<leader>jv", function()
            require("jenkinsfile_linter").validate()
        end, { desc = "Validate Jenkinsfile" })
    end,
}
