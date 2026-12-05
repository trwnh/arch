#!/bin/bash

# nginx web
systemctl restart nginx
echo "Restarted nginx"

# quassel irc
cat /etc/letsencrypt/live/trwnh.com/{privkey.pem,fullchain.pem} > /srv/quassel/quasselCert.pem
chown -R quassel:quassel /srv/quassel/quasselCert.pem
chmod 400 /srv/quassel/quasselCert.pem
systemctl restart quassel
echo "Done with Quassel"

# mumble voip
cp /etc/letsencrypt/live/trwnh.com/fullchain.pem /srv/mumble/certs/trwnh.com.crt
cp /etc/letsencrypt/live/trwnh.com/privkey.pem /srv/mumble/certs/trwnh.com.key
chown -R mumble:mumble /srv/mumble
chmod 400 /srv/mumble/certs/trwnh.com.crt
chmod 400 /srv/mumble/certs/trwnh.com.key
systemctl restart mumble
echo "Done with Mumble"

# prosody xmpp
/usr/bin/prosodyctl --root cert import /etc/letsencrypt/live
systemctl restart prosody
echo "Done with Prosody"

# coturn stun/turn
cp /etc/letsencrypt/live/trwnh.com/fullchain.pem /srv/coturn/certs/trwnh.com.crt
cp /etc/letsencrypt/live/trwnh.com/privkey.pem /srv/coturn/certs/trwnh.com.key
chown -R turnserver:turnserver /srv/coturn
chmod 400 /srv/coturn/certs/trwnh.com.crt
chmod 400 /srv/coturn/certs/trwnh.com.key
systemctl restart turnserver
echo "Done with coturn"

echo "All tasks successful!"
