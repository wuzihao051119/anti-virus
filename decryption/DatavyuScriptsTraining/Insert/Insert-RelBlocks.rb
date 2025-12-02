# Create Reliability blocks for babyloc and posture coding.
# Select a block that is 25% of duration of 'r' or 'c' cells in task column

require 'Datavyu_API.rb'
# Sorts cells in order of ascending duration

begin
	debug = true
	#### Parameters to modify ####
	ref_column_name = 'usedata'

	rel_column_name = "rel_blocks"
	rel_fraction = 0.25
	#rel_minimum_time = 2.5*60*1000  # if the fraction yields a lower time than this, use this instead
	##### End Parameters 	####

	# check if rel blocks column already exists
	rel_col = getVariable(rel_column_name)
	
	if rel_col.nil?
		
		# Create rel blocks column
		rel_col = createVariable(rel_column_name,'rel')

		# Fetch the reference column
		ref_col = getVariable(ref_column_name)
		if ref_col.nil?
			puts "Error : no column named #{ref_column_name}"
			return
		end

		# Fetch the reference cell from the reference column
		ref_cells = ref_col.cells.select{ |x| x.playdata == 'r' || x.playdata == 'c'}
		# Check to make sure we have a reference cell
		if ref_cells.length == 0
			puts "No valid reference cell!"
			return
		end

		for ref_cell in ref_cells
			# Get the duration of the reference cell
			total_time = ref_cell.offset-ref_cell.onset
			puts "Total time : #{total_time}" if debug

			# Calculate the rel blocks time.  Again, set a minimum of 'rel_minimum_time'
			rel_time = (rel_fraction * total_time).round
			#rel_time = [rel_time,rel_minimum_time].max
			#rel_minimum_time if rel_time<rel_minimum_time

			puts "Rel_time : #{rel_time}" if debug

			# Create the rel block cell.
			# We choose a random onset time (but ensure that the offset does not exceed the task offset)
			nc = rel_col.make_new_cell
			nc.ordinal = 1
			r = rand((1-rel_fraction) * total_time)
			onset = r+ref_cell.onset
			offset = onset + rel_time
			nc.onset = onset
			nc.offset = offset
		end

		# Set the column
		setColumn(rel_col)
	else
		puts "Warning: #{rel_column_name} already exists. Did not create new rel_blocks."
		return
	end

end
