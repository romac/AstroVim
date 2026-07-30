local function is_metals(client) return client.name == "metals" end

local function metals(action, description)
  return {
    function() require("metals")[action]() end,
    desc = description,
    cond = is_metals,
  }
end

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    mappings = {
      n = {
        ["<Leader>M"] = { desc = "Metals", cond = is_metals },
        ["<Leader>Mi"] = metals("import_build", "Import build"),
        ["<Leader>Mc"] = metals("connect_build", "Connect build"),
        ["<Leader>Md"] = metals("disconnect_build", "Disconnect build"),
        ["<Leader>Mr"] = metals("restart_build_server", "Restart build server"),
        ["<Leader>Mb"] = metals("generate_bsp_config", "Generate BSP config"),
        ["<Leader>MS"] = metals("switch_bsp", "Switch BSP server"),
        ["<Leader>Mk"] = metals("compile_cascade", "Compile cascade"),
        ["<Leader>MK"] = metals("compile_clean", "Compile clean"),
        ["<Leader>Mx"] = metals("compile_cancel", "Cancel compilation"),
        ["<Leader>Mo"] = metals("organize_imports", "Organize imports"),
        ["<Leader>Ms"] = metals("goto_super_method", "Go to super method"),
        ["<Leader>Mh"] = metals("super_method_hierarchy", "Super method hierarchy"),
        ["<Leader>Mf"] = metals("run_scalafix", "Run Scalafix"),
        ["<Leader>MF"] = metals("run_single_scalafix", "Run one Scalafix rule"),
        ["<Leader>Mn"] = metals("new_scala_file", "New Scala file"),
        ["<Leader>MN"] = metals("new_java_file", "New Java file"),
        ["<Leader>Mp"] = metals("new_scala_project", "New Scala project"),
        ["<Leader>Mw"] = metals("quick_worksheet", "Quick worksheet"),
        ["<Leader>MW"] = metals("copy_worksheet_output", "Copy worksheet output"),
        ["<Leader>MD"] = metals("run_doctor", "Run doctor"),
        ["<Leader>MI"] = metals("info", "Metals info"),
        ["<Leader>Mt"] = metals("toggle_logs", "Toggle logs"),
        ["<Leader>Ma"] = metals("analyze_stacktrace", "Analyze stack trace"),
        ["<Leader>MT"] = metals("show_build_target_info", "Build target info"),
        ["<Leader>Mj"] = metals("show_javap", "Show javap"),
        ["<Leader>MJ"] = metals("show_javap_verbose", "Show verbose javap"),
        ["<Leader>MC"] = metals("show_cfr", "Show CFR output"),
        ["<Leader>My"] = metals("show_tasty", "Show TASTy"),
        ["<Leader>Me"] = metals("show_semanticdb_compact", "Show compact SemanticDB"),
        ["<Leader>ME"] = metals("show_semanticdb_detailed", "Show detailed SemanticDB"),
        ["<Leader>MR"] = metals("reset_workspace", "Reset workspace"),
        ["<Leader>Mm"] = metals("restart_metals", "Restart Metals"),
        ["<Leader>Mg"] = metals("scan_sources", "Scan sources"),
        ["<Leader>MZ"] = metals("find_in_dependency_jars", "Find in dependency JARs"),
        ["<Leader>M1"] = metals("start_ammonite", "Start Ammonite"),
        ["<Leader>M!"] = metals("stop_ammonite", "Stop Ammonite"),
        ["<Leader>M2"] = metals("start_scala_cli", "Start Scala CLI"),
        ["<Leader>M@"] = metals("stop_scala_cli", "Stop Scala CLI"),
      },
    },
  },
}
