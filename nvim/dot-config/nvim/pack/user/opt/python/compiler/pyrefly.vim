if exists("current_compiler") | finish | endif
let current_compiler = "pyrefly"

let s:cpo_save = &cpo
set cpo&vim

CompilerSet makeprg=pyrefly\ check\ --output-format\ min-text\ --color\ never
CompilerSet errorformat=%tRROR\ %f:%l:%c-%k:\ %m,
      \%tRROR\ %f:%l:%c-%e:%k:\ %m,
      \%-G\ INFO\ %.%#

let &cpo = s:cpo_save
unlet s:cpo_save
