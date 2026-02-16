NB. Help addon 
cocurrent 'phelp'
helpf =: freads '~addons/general/help/help.txt' NB. Read text; TODO later: JMF map will need splitting

NB. Look for section in boxed y.
NB.      combine cutL on find ### from helpf copied where LC search term for section 
section =: [: ; (<;.1~  '###'&E.)@(".@'helpf') ([ #~ (+./@:E. 0{::<;._2)&tolower~) each ]

NB. Look for entry with y='term' or y= 'section';'term'. Second form limits to section having the section term in the header.
NB.            comb cutR on find ---@section first copied where LC search  search term
entry   =: _2 ([: ; (<;.2~ '---'&E.)@section@{.  ([ #~ +./@:E.&tolower~)each {:)@{. boxopen 

post =: ] NB. TODO NYI postprocessing based on x. (e.g. limitation, references)
pre  =: ] NB. TODO NYI preprocessing of search term, e.g. _ -> all and '' -> 'General';'Help'
help =: [ post entry@pre

help_z_ =: help_phelp_ NB. export as global in the z locale.
