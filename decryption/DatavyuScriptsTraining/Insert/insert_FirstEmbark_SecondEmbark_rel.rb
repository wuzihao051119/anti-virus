require 'Datavyu_API.rb'
# Create initial_grip_rel column, which randomly takes 25% of the cells already coded & adds 2 seconds to onset/offset.

col_trial = get_column("TrialRecode")
FirstEmbark_rel = new_column("FirstEmbark_rel", "point", "emb", "fall", "retreat", "fallstartplat")
SecondEmbark_rel = new_column("SecondEmbark_rel", "point", "emb", "fall", "retreat","fallstartplat")

#figure out how many rel trials to code 1/4 of trials
relnum = (col_trial.cells.length / 4.0).ceil

#shuffle all trials and take the first 'relnum' cells
pritrials = col_trial.cells.shuffle.take(relnum)

#insert rel cell for each random trial, carry over onset and trialnum
for pricell in pritrials
  relcell = FirstEmbark_rel.new_cell
  relcell.onset = pricell.onset
end

set_column(FirstEmbark_rel)
set_column(SecondEmbark_rel)
