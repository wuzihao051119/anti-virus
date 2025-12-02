
## Parameters
column_name = 'milestones'
column_codes = %w(walkmm/dd/yy cruisemm/dd/yy crawlmm/dd/yy bellymm/dd/yy sitmm/dd/yy tripodmm/dd/yy proppronemm/dd/yy)

## Body
require 'Datavyu_API.rb'

ncol = new_column(column_name, *(column_codes))

set_column(ncol)

nc = ncol.make_new_cell
nc.onset = 0
nc.offset = 0

set_column(ncol)
# Only show relevant columns when checking rel
# columns_to_show = [ 'ID',  'task', ncol, 'comments']
# show_columns(*(columns_to_show))
# hide_columns(*(get_column_list - columns_to_show))