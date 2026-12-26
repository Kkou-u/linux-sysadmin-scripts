# Linux cheat sheet

Commands for the first minutes of looking into a server.

## Services

```bash
systemctl status nginx          # is it running?
sudo systemctl restart nginx
journalctl -u nginx --since "1 hour ago"
```

## Disk and memory

```bash
df -h                           # free space per filesystem
du -xh /var | sort -h | tail    # what is using the space
free -h
```

## Processes

```bash
ps aux --sort=-%cpu | head
top
kill <pid>                      # ask politely before using kill -9
```

## Network

```bash
ip -br address                  # addresses per interface
ss -tulpn                       # listening ports
ping -c 4 example.com
curl -I https://example.com     # response headers
```

## Logs

```bash
tail -f /var/log/syslog
grep -i error /var/log/syslog | tail
```

## Users and permissions

```bash
id <user>
sudo usermod -aG <group> <user>
chmod 640 file
chown user:group file
```
