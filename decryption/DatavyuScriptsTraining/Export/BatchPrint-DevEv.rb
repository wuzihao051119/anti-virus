require 'Datavyu_API.rb'

begin

	#Set filepath to where all your files to print are
	filedir = File.expand_path("~/Desktop/Datavyu") + "/"
	filenames = Dir.new(filedir).entries.sort

	#Set output filepath
	dir = File.expand_path("~/Desktop") + "/"
	$out_file = File.new(dir + "/DevEvData.txt", "w")
	out_file = $out_file

	#Print variable names at the top of the output file
	out_file.syswrite("file" + "\t" + "subjsess" + "\t" + "subj" + "\t" + "sess" + "\t" + "sex" + "\t" + "agegroup" + "\t" + "bdate" + "\t" + "tdate" + "\t" +
		"race"  + "\t" + "ethnicity"  + "\t" + "weight1" + "\t" + "weight2" + "\t" + "height1"  + "\t" +
		"height2"  + "\t" + "rightleg1"  + "\t" + "rightleg2" + "\t" +  "leftleg1"  + "\t" +
		"leftleg2"  + "\t" + "locomotor"  + "\t" + "QA" + "\t" + 
		"task_task" + "\t" + "task_onset" + "\t" + "task_offset" + "\t" +
		"computervision_videopreset" + "\t" + "computervision_onset" + "\t" + "computervision_offset" + "\t" +
		"usedata_playdata" + "\t" + "usedata_onset" + "\t" + "usedata_offset" + "\t" +
		"\r\n")


		#Begin loop over files
		for file in filenames
			if file.include?(".opf") and file[0].chr != '.'

				puts "LOADING DATABASE: " + filedir+file
				$db,proj = load_db(filedir+file)
				puts "SUCCESSFULLY LOADED"
        rowcount = 0
				#Get file variables
				id = getVariable("ID")
				task = getVariable("task")
				computervision = getVariable("computervision")
				usedata = getVariable("usedata")
				columns = getColumnList() #This is how you get the list of columns; it's just another list you can grab

				for idcell in id.cells
					for taskcell in task.cells
						for computervisioncell in computervision.cells
							if computervisioncell.onset >= taskcell.onset && computervisioncell.offset <= taskcell.offset
								for usedatacell in usedata.cells
									if usedatacell.onset >= computervisioncell.onset && usedatacell.offset <= computervisioncell.offset
										out_file.syswrite(file + "\t" + idcell.subjsess + "\t" + idcell.subj + "\t" + idcell.sess + "\t" + idcell.sex + "\t" +
											idcell.agegroup + "\t" + idcell.bdate + "\t" + idcell.tdate + "\t" +
											idcell.race  + "\t" + idcell.ethnicity  + "\t" + idcell.weight1 + "\t" + idcell.weight2 + "\t" + idcell.height1  + "\t" +
											idcell.height2  + "\t" + idcell.rightleg1  + "\t" + idcell.rightleg2 + "\t" +  idcell.leftleg1  + "\t" +
											idcell.leftleg2  + "\t" + idcell.locomotor  + "\t" + idcell.qa + "\t" + 
											taskcell.task + "\t" + taskcell.onset.to_s + "\t" + taskcell.offset.to_s + "\t" +
											computervisioncell.videopreset + "\t" + computervisioncell.onset.to_s + "\t" + computervisioncell.offset.to_s + "\t" +
											usedatacell.playdata + "\t" + usedatacell.onset.to_s + "\t" + usedatacell.offset.to_s + "\t" +
											"\r\n")
											rowcount = rowcount+1
										end
									end
								end
							end
						end

						if rowcount == 0
							out_file.syswrite(file + "\t" + idcell.subjsess + "\t" + idcell.subj + "\t" + idcell.sess + "\t" + idcell.sex + "\t" +
											idcell.agegroup + "\t" + idcell.bdate + "\t" + idcell.tdate + "\t" +
											idcell.race  + "\t" + idcell.ethnicity  + "\t" + idcell.weight1 + "\t" + idcell.weight2 + "\t" + idcell.height1  + "\t" +
											idcell.height2  + "\t" + idcell.rightleg1  + "\t" + idcell.rightleg2 + "\t" +  idcell.leftleg1  + "\t" +
											idcell.leftleg2  + "\t" + idcell.locomotor  + "\t" + idcell.qa + "\t" + 
											taskcell.task + "\t" + taskcell.onset.to_s + "\t" + taskcell.offset.to_s + "\t" +
											"" + "\t" + "" + "\t" + "" + "\t" +
											"" + "\t" + "" + "\t" + "" + "\t" +
											"\r\n")
											rowcount = rowcount +1
						end


					end
					# Print how many rows we printed vs how many trial cells they were, so we can see if they match
					puts "Printed " + rowcount.to_s + " rows of data for " +file
				end
			end
			puts "Finished."
			out_file.flush()
			out_file.close()
		end
