# This makes it so only the first interactive shell launched in this session will
# add the keys (and optionally prompt for a passphrase)

# Only add agents on interactive sessions, in case a passphrase is required
# Without this, sourcing this file in a graphical environment may fail
if status is-interactive
	# Query the idendities currently represented by the agent
	# This returns 1 when there are no identities
	ssh-add -l > /dev/null

	# If there are currently no identities, add them now
	if test $status -gt 0
		ssh-add
	end
end
