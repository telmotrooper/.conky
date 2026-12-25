local command = assert(io.popen('LC_ALL=C conky -v 2>/dev/null'))
local version_output = command:read('*a')
command:close()

local major, minor, patch = version_output:match('^conky (%d+)%.(%d+)%.(%d+)')
assert(major, 'Could not determine the Conky version')
major, minor, patch = tonumber(major), tonumber(minor), tonumber(patch)

local function conky_version_at_least(minimum_major, minimum_minor, minimum_patch)
	if major ~= minimum_major then
		return major > minimum_major
	end
	if minor ~= minimum_minor then
		return minor > minimum_minor
	end
	return patch >= minimum_patch
end

return conky_version_at_least
