# Transfer columns from source file to destination file.

## Parameters
source_file = '~/Desktop/SOMNYS#0024_19.2.opf'
destination_file = '~/Desktop/SOMNYS#0024_19.opf'
columns_to_transfer = %w(babymovement_recode_check)

## Body
require 'Datavyu_API.rb'
source_path = File.expand_path(source_file)
dest_path = File.expand_path(destination_file)

transferVariable(source_path, dest_path, false, *columns_to_transfer)
