-- Filetype detection so DevOps LSPs (helm_ls, ansiblels, docker_compose_language_service, groovyls) attach.

local function in_helm_chart(path)
    return vim.fs.find("Chart.yaml", { path = vim.fs.dirname(path), upward = true })[1] ~= nil
end

vim.filetype.add({
    filename = {
        ["Jenkinsfile"] = "groovy",
        ["docker-compose.yml"] = "yaml.docker-compose",
        ["docker-compose.yaml"] = "yaml.docker-compose",
        ["compose.yml"] = "yaml.docker-compose",
        ["compose.yaml"] = "yaml.docker-compose",
    },
    extension = {
        jenkinsfile = "groovy",
    },
    pattern = {
        -- Jenkinsfile.prod, Jenkinsfile-release, ...
        [".*/Jenkinsfile[%.%-_].*"] = "groovy",
        [".*/docker%-compose[%.%-_].*%.ya?ml"] = "yaml.docker-compose",
        -- Helm templates (only inside a chart)
        [".*/templates/.*%.ya?ml"] = function(path)
            if in_helm_chart(path) then return "helm" end
        end,
        [".*/templates/.*%.tpl"] = "helm",
        -- Ansible
        [".*/playbooks/.*%.ya?ml"] = "yaml.ansible",
        [".*/roles/.*/tasks/.*%.ya?ml"] = "yaml.ansible",
        [".*/roles/.*/handlers/.*%.ya?ml"] = "yaml.ansible",
    },
})
