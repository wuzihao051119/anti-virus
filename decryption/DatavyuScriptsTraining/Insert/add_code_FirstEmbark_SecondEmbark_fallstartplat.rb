# Add code 'fallstartplat' to firstEmbark, secondEmbark, FirstEmbark_rel and SecondEmbark_rel column.
require "Datavyu_API.rb"

unless get_column_list.include?('FirstEmbark')
  puts "you didn't make FirstEmbark column"
  return
end
column1 = get_column('FirstEmbark')
column1.add_code('test')
set_column(column1)

unless get_column_list.include?('SecondEmbark')
  puts "you didn't make SecondEmbark column"
  return
end
column2 = get_column('SecondEmbark')
column2.add_code('test')
set_column(column2)
