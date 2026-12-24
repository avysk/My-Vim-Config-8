setlocal makeprg=(echo\ 'obnc-dir:\ %:h';\ env\ OBNC_IMPORT_PATH=%:h\ obnc\ -o\ %:t:r\ %)
setlocal errorformat=%Dobnc-dir:\ %f,obnc-compile:\ %f:%l:%c:\ %m,obnc-compile:\ %f:%l:\ %m,%f:%l:%c:\ %m,%f:%l:\ %m
setlocal commentstring=(*\ %s\ *)
