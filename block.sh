#!/bin/bash
tail -Fn0 /var/log/suricata/fast.log | while read line; do
  if echo "$line" | grep -q "SSH Connection Attempt"; then
    ip=$(echo "$line" | awk '{print $(NF-2)}' | cut -d: -f1)
    iptables -C INPUT -s $ip -j DROP 2>/dev/null || { iptables -A INPUT -s $ip -j DROP; echo "BLOCKED: $ip"; }
  fi
done
