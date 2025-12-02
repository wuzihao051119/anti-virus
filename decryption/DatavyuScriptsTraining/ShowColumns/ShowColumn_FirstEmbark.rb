# Check reliability between two coders for a continuously coded pass.

# Parameters
id_column = 'ID'
trial_column = 'TrialRecode'
embark_column1 = 'FirstEmbark'
embark_column2 = 'FirstEmbark_rel'
loc1_column = 'FirstEmbark_clean'
loc2_column = 'FirstEmbark_disagree'
loc3_column = 'AllEmbarks_clean'

columns_to_show = [id_column, trial_column, embark_column1, embark_column2, loc1_column, loc2_column, loc3_column]

## Body
require 'Datavyu_API.rb'

hide_columns(*get_column_list)
show_columns(*columns_to_show)
puts("Finished.")
