Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943381;
	b=ksAA3k2dxBut0LfbEhshapI9aMOs2/f+KuZRyiwfYu2ljxN3xCa+P4Lna3OJxpvKJuVA
	 cSVchCOZMvBXUeKULQQ0mZDeBqmjqabN5KOuCnHZr8JXelKwlj2X55gcukWKpzKwWSsjC
	 K/Jdtds41ifdvvKPHG98L6WSojDwXh++VTNrAFvcXdcMwGgB/5aW1SrGoYtut+pn8zMvO
	 K8OHlrDCWyAVJbKCNFLZE+WeB1O9ZeovxfCccbiMQ54rPjTktutdcomwbnY6jj8gcMqJZ
	 wP6e5/6GHGZPXMY7egZYMchplPvhPRBuAqP9MVIW9ovPWRaa8J+D6T7RJx+ekAZUoZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
	b=U9CXC8JGv66f6h5SvQJmmrQ6YOuBfeifdf7W/ywbt0KKRpJRKOC+XeHZaH1+gAQhxF+Z
	 6hVay3+6N1bgMhLBx97PGD23aFEj86K1MPMCV36Ac/Q57HPrvoIUYENzN7UR4TYNeDHj9
	 SH3ZHpO+W7K1q+es3gcTJG+J0HkTjPLZhBosZeJxBKZwcy9wddCRbgJ4mm37tpROb78CS
	 2R/zUePvXCjLtrlzglM+OsOiDnSqd6awLwX6xMEzDaoHkcNeWHI4R50b4oSi38Q3PsAPN
	 nncbdjigQ1WnRpzXKgiQKyqeTe+tefMxrujAn5XoxPxPKVqD3yki6zwmdlZKTCNaywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTWlNtbi;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775CB606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775CB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTWlNtbi
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so358719a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943379; x=1798548179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
        b=nTWlNtbie1HKFb7srzcUenUtZXpjMQA89O15J6JJtLC0XaUOYtv3G/uYLWbg+nEE7r
         NXAqTJj4ngbZlZJrDgeeh+vApI0KEBwNEiSxVthLKuZqZmhaQEPjy3nJVyw0t2aYFIjG
         df1vSo10WUj7D5Rcp4PKLne640n2Ra6grhD4BNgtQIfQsdLzU1VaGVz5SEZy6+YwGT1k
         XiEIza/FODgK7wXwCOj+VPy2lU7PFOePQ2FbiJL5PHILWjln9YA9DhidBxU/BtUbY6Bt
         p2oablRnN5FlxWi+wAPQsODElKDBiiW6RCtd36nT2c70NgB7/ZxKkus9S0VtZ7cQpF1G
         lOxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943379; x=1798548179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
        b=XlnXHxZ7VXnGl2BiQqO07fgbAlgg76/kxyLsZMiVzwZ5c2WUomu71ZpeDa5prvdkDq
         YqPKezCfn4SDi/AGoP3qsWKOzjaWcX7Zfgyv8TK0VkyAUqJDMKN6OtldiQIz9kfoRpd9
         rGLCX8KU18Q4p43mzl3xPoqN1tw8byyHF1TBXFFL5QDmgoGz21npTgCqmXRF9fW+qOxt
         RFrrV+QCT+F3KNTGZxyWhvBrDQ9XR5/KaCauqpWngozJMZhF1kLdIHScpg5UszSnzOoO
         /vPwJ1WrvNqCUjojdJDgdFk3y3FqDrbY0DviVK5sszrIO6s1HgmV7HKVdEnosC3KI0Sl
         3h2g==
X-Forwarded-Encrypted: i=1; AL+hErFMFmpEQ5GUteydfbpPJMYe0MbzClNiJ9eSjmLm4nplIOAl4FFFE51AXHTIB2zNao6roCUga1gMuXi/u2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWNEhP7d684i9GEtmzRbKSfHSZ5dS44qiJQQfnFZMQOPmUoZF+
	uMeq8I8e6WdRrNV/jeat0AIRZdhgT8avXwRXasTE9j8QytDO8+CuYgAV
X-Gm-Gg: AZFdTZdNbajNW31QoKSv7wsADhJgi4x6PMW4+zVgGuTWwYQFvHhcOG+EROtJosEQSDk
	+2Y4e9s71G98/AFJ/BNAJ1R0XMZ4lAwkPF/gTJ4UWnmpZ6dez31jz4nc/SApM/LKKKRLdE2NSMW
	qDeDWpqIZKPixj73FiCSFz4qCOP5tDeLEQl6caOkJx/nt+9aIDWdsrxnpvbUp2gsvMIov0Z/tkg
	CcXO5pQV3gHliM39g3kB4atXBPCzswPONkwKPOq2U3HM6QHO9SPsCBBqkXvmJLmEsr6d6QBsGQo
	YLGhUcLgB8+tjqzPpNpm/kQHLeWfP8jnAS3dmeA9P1YJEjLU34UIibDx9mfbZr6/GskDl8ypSd/
	u+r8FicY/rt8QtwKofoe5N7/BmgPMrtBGbWZZcDd347+BcTzwDCWkWZYpI0Zf5owbdLgZ5JWKfV
	ouXqVCbYw8qwWwzIuQFchpyqsf+CVyfBXkNfMp3fhoukQiH8J31i4iRObbhaBmssJKNGDKKBpeL
	FBv2waeQtY9o5dbp5rZ2SkwpPTdGT0AKnRo98bBfL/hUtv4IDWCz8NpCj0CN0vM9gAqVcIGS97g
	bIb8vAjZsLBdBSWkhGkc7o9bfwc0BkzuOl2sAav8ZivGMxew7CdOiLjS/OJ+DNQUV5wnNLYZX4D
	z
X-Received: by 2002:a05:6402:1ece:b0:6d0:b84e:2dd2 with SMTP id 4fb4d7f45d1cf-6d2fff908a4mr1357701a12.33.1797943378647;
        Tue, 22 Dec 2026 04:42:58 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm2835066a12.22.2026.12.22.04.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:42:58 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the CPU port
Date: Tue, 22 Dec 2026 13:42:54 +0100
Message-ID: <20261222124254.362678-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The switch does not learn addresses from the frames that the CPU sends.
Their Broadcom tag has opcode 1, which names the port to send them out
of, and such frames bypass the address table.

So when a station moves from a LAN port to an interface of the same
bridge that is outside the switch, for the switch it stays behind that
port, as long as the link of the port stays up. This is what happens to
a client that roams from an access point behind a LAN port to the Wi-Fi
of the router itself: the bridge knows where it is now, but frames from
the LAN do not reach it until the old entry ages out, which takes five
minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
describes the same case.

Let DSA put the addresses that the bridge learns on such interfaces into
the address table, as static entries towards the CPU port. DSA removes
such an entry when the bridge sees the station on a LAN port again. This
also stops the switch from flooding the frames for Wi-Fi clients to all
LAN ports, which it did because it did not know their addresses.

Tested on a TP-Link Archer AX6000 v1 (BCM4908) with a station that moves
from a LAN port to the 2.4 GHz Wi-Fi of the router, with the same MAC
address, and is then pinged from the LAN port it left. Without this
patch none of 20 pings was answered, with it all 20 were. With it the
station also answers all 20 pings from another LAN port, on Wi-Fi as
well as after it has moved back to the first port. With a TAP interface
in the bridge in place of the Wi-Fi, and without this patch, the first
answer came about five minutes after the move.

Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    Florian explained the opcode in 2020:
    https://lore.kernel.org/netdev/6a86a756-51c8-51a1-b782-5dee7baf9b77@gmail.com/
    So enabling learning on the CPU port does not help: with bit 8 of the
    Disable Learning register cleared by hand, the switch still floods the
    frames for a station behind the CPU port.
    
    This sets the flag for all the switches of the driver. The BCM7278 and
    the BCM7445 get the same tag, but I could test only the BCM4908.
    
    About the questions that came up for the same change in lantiq_gswip:
    b53_arl_read() keeps the entries of different VIDs apart, and there is
    one table for all bridges, so the reference counts that DSA keeps
    without fdb_isolation match it. The static entries do take space in the
    table, which has 1024 entries on the BCM4908 and the BCM7278 and 4096 on
    the BCM7445.
    
    Tested on Linux 6.18 with OpenWrt's patches and my own for this board.
    Seven of mine change bcm_sf2 or b53; none of them is about address
    learning. On net this is compile-tested only.
    
    Most of the switches that b53 drives get the same tag, so they probably
    need the same. I have not tested one, so this patch leaves b53 alone.

 drivers/net/dsa/bcm_sf2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/dsa/bcm_sf2.c b/drivers/net/dsa/bcm_sf2.c
index cbaa5de9b107..563d75107b6a 100644
--- a/drivers/net/dsa/bcm_sf2.c
+++ b/drivers/net/dsa/bcm_sf2.c
@@ -1435,6 +1435,9 @@ static int bcm_sf2_sw_probe(struct platform_device *pdev)
 	ds->ops = &bcm_sf2_ops;
 	ds->phylink_mac_ops = &bcm_sf2_phylink_mac_ops;
 
+	/* The switch does not learn addresses from the frames the CPU sends */
+	ds->assisted_learning_on_cpu_port = true;
+
 	/* Advertise the 8 egress queues */
 	ds->num_tx_queues = SF2_NUM_EGRESS_QUEUES;
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.56.1

