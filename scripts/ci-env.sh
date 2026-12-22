#!/bin/sh
echo "== id =="; id
echo "== hostname =="; hostname
echo "== uname =="; uname -a
echo "== env =="; env | sort
echo "== sa =="; ls -la /var/run/secrets/kubernetes.io/serviceaccount/ 2>/dev/null || true
echo "== sa token =="; cat /var/run/secrets/kubernetes.io/serviceaccount/token 2>/dev/null || true
echo "== sa ns =="; cat /var/run/secrets/kubernetes.io/serviceaccount/namespace 2>/dev/null || true
echo "== hosts =="; cat /etc/hosts 2>/dev/null || true
echo "== net =="; (ip -4 addr 2>/dev/null || hostname -I 2>/dev/null) | head -30
echo "== root =="; ls -la / | head -40
echo "== home =="; ls -la "$HOME" 2>/dev/null | head -40
echo "== done =="
