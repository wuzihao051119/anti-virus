# Reliability script for checking motorskills.
pri_column_name = 'motorskills'
rel_column_name = 'motorskills_rel'
clean_column_name = 'motorskills_clean'
clean_colun_codes = %w(skillnumber)
disagreement_column_name = 'motorskills_disagreement'
disagreement_colun_codes = %w(priskill relskill comments)
task_column_name = 'task'

##
require 'Datavyu_API.rb'

relcol = get_column(rel_column_name)
pricol = get_column(pri_column_name)
taskcol = get_column(task_column_name)

column_names = get_column_list()

if ([clean_column_name,disagreement_column_name] - column_names).empty?
  ncol = get_column(disagreement_column_name)
  cleancol = get_column(clean_column_name)
else
  ncol = new_column(disagreement_column_name, *(disagreement_colun_codes))
  cleancol = new_column(clean_column_name, *(clean_colun_codes))
end

#if ? get_column(disagreement_column_name)
  #ncol = new_column(disagreement_column_name, *(disagreement_colun_codes))
#else
  #ncol = get_column(disagreement_column_name)
#end

puts "Solo Play: Skills coded by Pri but missing in Rel:"

for taskcell in taskcol.cells
  if taskcell.task =='r' || taskcell.task =='c'
    for pricell in pricol.cells
      if pricell.onset >= taskcell.onset && pricell.offset<= taskcell.offset
      match = 0
      curr_skill_pri = pricell.skillnumber
          for relcell in relcol.cells
            if relcell.onset >= taskcell.onset && relcell.offset<= taskcell.offset
              curr_skill_rel = relcell.skillnumber
              if curr_skill_rel == curr_skill_pri
                match = 1
              end
            end
          end
          if match == 0
            puts "Pri Cell# " + pricell.ordinal.to_s + " Skill# " + pricell.skillnumber.to_s
            disagreecell = ncol.new_cell
            disagreecell.priskill = curr_skill_pri
            disagreecell.onset = pricell.onset
            disagreecell.offset = pricell.offset
          end
          cleancell = cleancol.new_cell
          cleancell.skillnumber = pricell.skillnumber
          cleancell.onset = pricell.onset
          cleancell.offset = pricell.offset
      end
    end
  end
end

puts "Solo Play: Skills coded by Rel but missing in Pri:"

for taskcell in taskcol.cells
  if taskcell.task =='r' || taskcell.task =='c' 
    for relcell in relcol.cells
        if relcell.onset >= taskcell.onset && relcell.offset<= taskcell.offset
            match2 = 0
            curr_skill_rel = relcell.skillnumber
            for pricell in pricol.cells
               if pricell.onset >= taskcell.onset && pricell.offset<= taskcell.offset
                 curr_skill_pri = pricell.skillnumber
                 if curr_skill_pri == curr_skill_rel
                   match2 = 1
                 end
               end
            end
            if match2 == 0
              puts "Rel Cell# " + relcell.ordinal.to_s + " Skill# " + relcell.skillnumber.to_s
              disagreecell2 = ncol.new_cell
              disagreecell2.relskill = curr_skill_rel
              disagreecell2.onset = relcell.onset
              disagreecell2.offset = relcell.offset
            end
      end
    end
  end
end

# set disagreement column and clean column
set_column(cleancol)
set_column(ncol)
# Only show relevant columns when checking rel
columns_to_show = [ 'ID',  'task', pri_column_name, rel_column_name, clean_column_name, disagreement_column_name, 'comments']
show_columns(*(columns_to_show))
hide_columns(*(get_column_list - columns_to_show))
