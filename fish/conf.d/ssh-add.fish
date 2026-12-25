# This makes it so only the first interactive shell launched in this session will
# add the keys (and optionally prompt for a passphrase)

# Only add agents on interactive sessions, in case a passphrase is required
# Without this, sourcing this file in a graphical environment may fail
if status is-interactive
	# Ensure the socket variable is set, and resolves to a socket file
	if set -q SSH_AUTH_SOCK; and test -S "$SSH_AUTH_SOCK"
		# Query the identities currently represented by the agent
		# returns 1 when there are no identities
		# returns 2 if the agent can't be reached
		ssh-add -l > /dev/null
		set -l ssh_add_status $status

		# If there are currently no identities, add them now
		if test $ssh_add_status -eq 1
			ssh-add
		end
	end
end
