## Parameters
column_name = 'task'
column_name = 'offtask'
column_codes = %w(cautiousentry)
reference_column_name = 'AllEmbarks_clean'

## Body
require 'Datavyu_API.rb'

task_col = get_column('task')
offtask_col = get_column('offtask')
video_col = get_column('video')

for taskcell in task_col.cells
     
    
    
    if taskcell.task == "p"  || taskcell.task == "r" || taskcell.task == "c" 

    if taskcell.task == "p" 
        puts "parent play"
    end

    if taskcell.task == "r"
        puts "self play with room view"
    end

    if taskcell.task == "c"
        puts "self play with checkboard mat view"
    end

        playdur = (taskcell.offset - taskcell.onset)

        puts "#{(playdur/60000.to_f).round(2)} minutes: free play"

        videooffdur = 0
        for videocell in video_col.cells
            if videocell.onset >= taskcell.onset && videocell.offset <= taskcell.offset
                videooffdur = videooffdur + (videocell.offset - videocell.onset)
            end
        end

        puts "#{(videooffdur/60000.to_f).round(2)} minutes (#{(videooffdur/1000.to_f).round(2)} seconds): video off"

        offtaskdur = 0
        outofchairdur = 0
        caregiverdirectdur = 0
        numdirect = 0
        caregiverinteract = 0
        interrupdur = 0
        movebodydur = 0
        nummovebody = 0
        fussdur = 0
        extratoydur = 0
        momtochair=0
        numofftask = 0

        for offtaskcell in offtask_col.cells
            if offtaskcell.onset >= taskcell.onset && offtaskcell.offset <= taskcell.offset
                
                if offtaskcell.off !="l"
                   offtaskdur = offtaskdur + (offtaskcell.offset - offtaskcell.onset)
                   numofftask = numofftask+1
                end

                if offtaskcell.off =="l"
                   momtochair = (offtaskcell.offset - offtaskcell.onset)
                end

                if offtaskcell.off == "o"
                    outofchairdur = outofchairdur + (offtaskcell.offset - offtaskcell.onset)
                end

                if offtaskcell.off == "d"
                    caregiverdirectdur = caregiverdirectdur + (offtaskcell.offset - offtaskcell.onset)
                    numdirect = numdirect + 1
                end

                if offtaskcell.off == "i"
                    caregiverinteract = caregiverinteract + (offtaskcell.offset - offtaskcell.onset)
                end

                if offtaskcell.off == "r"
                    interrupdur = interrupdur + (offtaskcell.offset - offtaskcell.onset)
                end

                if offtaskcell.off == "p"
                    movebodydur = movebodydur + (offtaskcell.offset - offtaskcell.onset)
                    nummovebody = nummovebody+1
                end

                if offtaskcell.off == "f"
                    fussdur = fussdur + (offtaskcell.offset - offtaskcell.onset)
                end

                if offtaskcell.off == "t"
                    extratoydur = extratoydur + (offtaskcell.offset - offtaskcell.onset)
                end

            end

        end

        ontaskdur = playdur - videooffdur - offtaskdur

        puts "#{(momtochair/60000.to_f).round(2)} minutes (#{(momtochair/1000.to_f).round(2)} seconds): caregiver sat down on chair and experimenter left the room"

        puts "#{(outofchairdur/60000.to_f).round(2)} minutes (#{(outofchairdur/1000.to_f).round(2)} seconds): out of chair"

        puts "#{(caregiverdirectdur/60000.to_f).round(2)} minutes (#{(caregiverdirectdur/1000.to_f).round(2)} seconds): caregiver/experimenter direction"
        puts "number of caregiver/experimenter direction: #{numdirect}"

        puts "#{(caregiverinteract/60000.to_f).round(2)} minutes (#{(caregiverinteract/1000.to_f).round(2)} seconds): caregiver interaction"

        puts "#{(movebodydur/60000.to_f).round(2)} minutes (#{(movebodydur/1000.to_f).round(2)} seconds): move body"
        puts "number of times caregiver moved baby's body: #{nummovebody} "

        puts "#{(interrupdur/60000.to_f).round(2)} minutes (#{(interrupdur/1000.to_f).round(2)} seconds): caregiver/experimenter interruption"
        
        puts "#{(fussdur/60000.to_f).round(2)} minutes (#{(fussdur/1000.to_f).round(2)} seconds): infant fuss"

        puts "#{(extratoydur/60000.to_f).round(2)} minutes (#{(extratoydur/1000.to_f).round(2)} seconds): extra toy from shelf"

        puts "#{(offtaskdur/60000.to_f).round(2)} minutes: off-task"
        puts "number of off-task episodes: #{numofftask} "

        puts "#{(ontaskdur/60000.to_f).round(2)} minutes: on-task"

        puts \
        puts \
        puts \
    end
end
