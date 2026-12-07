-- Dec 7 2026: the Discord badge for members who asked for it. Run in Supabase > SQL Editor.
-- Only adds it to people who don't have it yet, and lists who got it.
update players
set awards = array_append(coalesce(awards, '{}'), 'discord')
where lower(username) in (
  'dukeflame','boogiejuice','btwb','cocaine','aidan_s','wes_h','ice12121','sickrippa','boutaabag','kevtheedev',
  'cammed.chris','eevethepuppygirl','mara','ripboo','waytofadded','dexxter','420weedsetd','mariahmariee','jrep',
  'aroig0614','floppydabz','dmoney','sidneyy.brooks','snotty','jewbear2121'
)
and not ('discord' = any(coalesce(awards, '{}')))
returning username;
