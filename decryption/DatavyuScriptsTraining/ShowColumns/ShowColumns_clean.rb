# Check reliability between two coders for a continuously coded pass.

# Parameters
id_column = 'ID'
trial_column = 'TrialRecode'
embark_column = 'AllEmbarks_clean'
embark_column1 = 'FirstEmbark_clean'
embark_column2 = 'SecondEmbark_clean'
loc1_column = 'Location1_clean'
loc2_column = 'Location2_clean'
loc4_column = 'Location4_clean'
touch_column = 'hftouch_clean'
cautiousemb_column = 'CautiousEmbark_clean'

columns_to_show = [id_column, trial_column, embark_column, embark_column1, embark_column2, loc1_column, loc2_column, loc4_column, touch_column, cautiousemb_column]

## Body
require 'Datavyu_API.rb'

hide_columns(*get_column_list)
show_columns(*columns_to_show)
puts("Finished.")
