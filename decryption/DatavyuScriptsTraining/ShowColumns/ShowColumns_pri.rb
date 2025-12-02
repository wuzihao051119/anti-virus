# Check reliability between two coders for a continuously coded pass.

# Parameters
id_column = 'ID'
trial_column = 'TrialRecode'
embark_column1 = 'FirstEmbark'
embark_column2 = 'SecondEmbark'
loc1_column = 'Location1'
loc2_column = 'Location2'
loc4_column = 'Location4'
touch_column = 'hftouch'
cautiousemb_column = 'CautiousEmbark'

columns_to_show = [id_column, trial_column, embark_column1, embark_column2, loc1_column, loc2_column, loc4_column, touch_column, cautiousemb_column]

## Body
require 'Datavyu_API.rb'

hide_columns(*get_column_list)
show_columns(*columns_to_show)
puts("Finished.")
