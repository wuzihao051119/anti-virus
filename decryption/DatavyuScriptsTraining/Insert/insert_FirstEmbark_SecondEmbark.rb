#insert initial_grip column with same onsets and offsets as trial column

require 'Datavyu_API.rb'

begin

  FirstEmbark = new_column('FirstEmbark','point','emb', 'fall','retreat', "fallstartplat")
  SecondEmbark = new_column('SecondEmbark','point','emb', 'fall','retreat', "fallstartplat")

  trial = get_column('TrialRecode')

  tr_cells = trial.cells
  fe_cells = FirstEmbark.cells

  tr_cells.each do |trcell|
    ncell = FirstEmbark.make_new_cell()
    ncell.onset = trcell.onset

end

setColumn(FirstEmbark)
setColumn(SecondEmbark)

cols_to_hide = ['NOTES','TrialRecodeOffset', 'Trial', 'RelZoneA', 'RelTrial', 'ZoneA', 'RelExplore', 'Sync']

hide_columns(*cols_to_hide)

end
