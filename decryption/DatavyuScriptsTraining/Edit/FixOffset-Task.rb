# Insert column to code falltype.

## Parameters
column_name = 'task'
#reference_column_name = 'FirstEmbark_clean'

## Body
require 'Datavyu_API.rb'

#ref_col = get_column(reference_column_name)
task_col = get_column(column_name)


task_col.cells.each do |rc|
        rc.offset = rc.onset + 2000
end

set_column(task_col)
