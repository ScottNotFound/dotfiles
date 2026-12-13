local host_file = io.open('/etc/hostname', 'r')
local hostname = host_file and host_file:read()
if host_file then
  host_file:close()
end

local laptop = hostname == 'hippocamp'

return {
  hostname = hostname,
  laptop = laptop,
  dms_profile = laptop and 'hippocamp' or 'workstation',
}
