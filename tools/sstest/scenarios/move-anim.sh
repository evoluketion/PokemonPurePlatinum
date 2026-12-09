DESCRIPTION="Route 201 by Sandgem: get into a wild battle and keep using moves, playing SSTEST_ANIM_MOVE's animation (default Psychic, which swaps the background) for every move"
SAVE="route201-grass.sav"
SECONDS_TO_RUN=70
DUMP_EVERY=10
# Down two tiles and back up - a battle starts by frame 1800 with this save.
WALK=""
for start in $(seq 1500 80 1780); do
    WALK+="$start:32:0x80,$((start + 40)):32:0x40,"
done
# A keeps going through the battle: FIGHT, then whichever move the cursor
# is on - they all play the same animation.
SSTEST_ENV=(
    SSTEST_AUTO="40:0:0x1"
    SSTEST_KEYS="${WALK%,}"
    SSTEST_ANIM_MOVE="${SSTEST_ANIM_MOVE:-94}"
)
