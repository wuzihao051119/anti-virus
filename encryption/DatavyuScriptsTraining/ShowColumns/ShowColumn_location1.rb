# Check reliability between two coders for a continuously coded pass.

# Parameters
id_column = 'ID'
trial_column = 'TrialRecode'
embark_column1 = 'Location1'
embark_column2 = 'Location1_rel'
loc1_column = 'Location1_clean'
loc2_column = 'Location1_comments'

columns_to_show = [id_column, trial_column, embark_column1, embark_column2, loc1_column, loc2_column]

## Body
require 'Datavyu_API.rb'

hide_columns(*get_column_list)
show_columns(*columns_to_show)
puts("Finished.")
