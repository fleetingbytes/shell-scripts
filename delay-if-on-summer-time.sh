#!/usr/bin/env sh

# My cron jobs are triggered according to my local time (Europe/Berlin) which
# is either +0100 or +0200 ahead of UTC.  In winter, my standard time zone
# offset is +0100, in summer it is +0200 (daylight saving time, DST).  When I
# need to create a cron job triggered at a certain UTC time, I set the job's
# time with my standard time zone offset (+0100) in mind.
#
# For example, for something to run at five minutes after midnight UTC (00:05),
# I set my cron job to run at 1am (01:05). But during summer I need this job to
# be delayed an extra hour. This is what this wrapper script is for. It will
# delay the given command by one hour if we have daylight saving time.

# This is not always portable to another hemisphere or time zone yet. That's a
# future optimization. Some zones offset DST only by 30 minues, and also there
# is some extra steps to be done for time zones with negative offset.

# "date -j ..." below will output the time zone offset in June (6th month)
# which is assumed to be in the DST period.
DST_OFFSET="$(date -j -f "%m" "06" "+%z")"

# The DST delay could also be calculated, but I'm not going to bother now.
DST_DELAY="1h" 

[ $(date "+%z") = "$DST_OFFSET" ] && sleep "$DST_DELAY"

exit 0
