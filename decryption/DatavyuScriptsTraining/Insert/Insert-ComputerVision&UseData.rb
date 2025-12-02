# Insert column to code falltype.

## Parameters
column_name = 'computervision'
column_codes = %w(videopreset)
reference_column_name = 'task'

## Body
require 'Datavyu_API.rb'

ref_col = get_column(reference_column_name)

ncol = new_column(column_name, *(column_codes))
ref_col.cells.each do |rc|
    if rc.task == "p" || rc.task == "c" || rc.task == "r"
    ncell = ncol.new_cell(rc)
    ncell.onset = rc.onset
    ncell.offset = rc.offset
    ncell.videopreset = rc.task
    end
end

set_column(ncol)

## Parameters
column_name = 'usedata'
column_codes = %w(playdata)
reference_column_name = 'task'

## Body
require 'Datavyu_API.rb'

ref_col = get_column(reference_column_name)

ncol = new_column(column_name, *(column_codes))
ref_col.cells.each do |rc|
    if rc.task == "p" || rc.task == "c" || rc.task == "r"
        ncell = ncol.new_cell(rc)
        ncell.onset = rc.onset
        ncell.offset = rc.offset
        ncell.playdata = rc.task
        end
end

set_column(ncol)
