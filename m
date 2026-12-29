Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542396;
	b=QKmbem9kkHk0b5X3EDWQx7Gp4CpgjVmZovQgF5NMJf/jHa0fmYZkiCJkp+5xOHtt1qxm
	 GAhaRIybiNf859St0obv5ssxCp8nB1bxl+k+BsypvciQKWKSgLkLFGkTHW2zISqVnETDL
	 a3ByB3AMC9CZc41/F6xbNmc3JgUIMJWwgMR6M/mn2I25zmVBIh1D6AMkvI+Woz8H1JxqV
	 kG5Qtw/brpk9dc/nJg6PZ/uuoGlVXh0DG/m5l3uz/uto73s8bb9FOBjxeKFdBxRhW66fy
	 Y+qk53wp2+tEtvv3+QSmy/iJFnSJsKgBbwu7je2/3m6iF1xFU48NqrpLYoglVnfcsNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VgpwYXBsnqKzjzoE8uZJi0oRzm6pjyCxa7b+kHx26s8=;
	b=Y+YE4zjPL2eyWFCHA/QV3w1NeNnYMBHVs6onmcnVYVspmGeGYB+NXD7Lg2nVTfh99KpV
	 ehhHkZqsjYqK+J0wNDGN/Yo/LeixE8H9gy4BMfgGW2H7G1AZGkravnCmFRqmlL3Pvb8iI
	 63UjaLk4jMNMuRPPW5DWtFZEjnwNm3oIRiBZED/DWSRzqkryzJczmV3dKj6sE75+K6kT3
	 79NUPzosS8ebLU+5lSORyZuI9zJ4QZeKYgtpzXvontAjxzqJrZMBkMHtQ+HgUhVaksd6h
	 NN+j7virHp2KNnBIGPle+W2texUnjT3UISdzVb/iu8vY60nuZDlZ0QTzzgP6pv2cqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a11D65g8;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474ED606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a11D65g8
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e785b41fso953091066b.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542395; x=1799147195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgpwYXBsnqKzjzoE8uZJi0oRzm6pjyCxa7b+kHx26s8=;
        b=a11D65g8HEgfwuASmPIx9huAvoNk9bU3IpKlChqvBxH7JbgF7WakAcJ5jZl0g43mAL
         JPovlDzD+AJrPFCP6JX2eFEvIITBvoPoSyAyNaTXmDO9XqJRmgmXPzPTTrwaiITExe0u
         1LPvlo3KpGbDLAXGlt/bhkgdoBXHZBPG/cHZNQXuXC/GsD1N++RQG2CK293YyXv/Urv7
         YrfzgGEB9cepM6RBIEh5sqNZZUoRSAXPIrdofawrFUm0spUcmeIQa9+oCc/8srLiInFB
         de54/UbHsSEu4+R1Uzw6GO8d5FEX5/LJjD8Fehs1dQqYQ/AWoTRI4mLGShW23Y6IKOxf
         8vpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542395; x=1799147195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgpwYXBsnqKzjzoE8uZJi0oRzm6pjyCxa7b+kHx26s8=;
        b=r7n2pXu6GDjkA8WEUDk+hoZHmCT++2hZmmBQL3S6r0uBo0TZkWBqBnfcAZf33voFZf
         yNukfpYniC3TVGWI6DyF0t7uRg9sn8Vd84W09l7mwq+CiphwAEC/tt1MFz5HrHej50ZK
         ngdn/Hs+KfNFAeQdWD2+5o/suqeh89Y2au9AidzrcXTKpEg95LaytlVQORm/AUPYnjWb
         j7MqvZ4/jT4yYqDqwHHFckmDZZ6NRrWedGiDjtNugF+xvr1v8rprA5MpDD1RUX5ttGgC
         DMAkt+ztyVnih2KQBvAIly5t3VgYRVwZnLWmI906AY4IuMyp4jO/Hx7h23mr2LuBTN53
         id/g==
X-Forwarded-Encrypted: i=1; AL+hErG0xGmu/3iuJkrX6Wmspc1CJhRZlVFAw2Aya0DeFEkXnfbsuT2XHq0dLU8tMllsSrYeML18Cc6d0wt74EQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuUE11vAOcX662d36Q/AxHWKmPMbmIsrLvtLM/ZftZRKnJ1iE3
	ONzbwHQakX/MTeNM0oaREn5XT/EihD9gbjxhXO2rWHEBwK+fljM6rVZh
X-Gm-Gg: AZFdTZeyT/5MoL7zRmVbJwTYtW7VOwW8Z2ltQPAK4kFcCDhi0hTSDTeylreQxSvBrs5
	W4rMvlcTvT1xeTj9FgocXXHpgF2wTAJWvREZGSHZNlFPh6lyWnN/Te0fZtVPSYVY/G1ApHZ7/Gu
	2vvOP4L/DORVTt8gIaYdUyC2ER1ubs+HoMINaZaHmmJcqLHif0QNQSk3GhSa8GY5hNjDo98ZQ6i
	7tZb8kphKFck34syx7h8BcjuVnh5umITMGp/YzsJbdJ5UxGaUJgYDh7Mv1ueqG+HqDdnTWlpNMM
	kMVEzJZfAxxZkOQR+kok2fZRMYt8mBRNd5zQ9U/ZOElHnXKitypFNmmRK8dDenDqxcKHTHWvnZW
	cV53kpSlFhZsZ9y51CzIQDctmH8vjxtmOhNOAy6rXdjFJj7GxoTTQpYLS95QvwXDrWP7dD4b7DR
	jtEwObg4vZqwDti7rGUbz8NIqZyqxwIgUiR9gx6MZQqK986DtIGGO1BmsoPrjFfBzA/93CDUtHi
	q7LDJAWZROGYoWQI8pvOm7id/1IPsmDxXM9GJW10mgzN0R4AmAlj0HrlvIlq8qUlPKfF8+owvzl
	shse8WBHlt051qWab127F68JrR2MqTnhAErzrQDV1rj5awKpXlzcDJ/bFe6+b5qdVa0Zn3ljOiD
	k
X-Received: by 2002:a17:907:2d1f:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c59ea7be77amr1406701266b.13.1798542394235;
        Tue, 29 Dec 2026 03:06:34 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm853359166b.52.2026.12.29.03.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:06:33 -0800 (PST)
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
Subject: [PATCH net v3] net: dsa: b53: enable assisted learning on the CPU port
Date: Tue, 29 Dec 2026 12:06:32 +0100
Message-ID: <20261229110632.660606-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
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
b53_setup_port() turns learning off on the CPU port, but turning it on
is not enough: with the bit of the CPU port in the Disable Learning
register cleared by hand, a BCM4908 still flooded the frames for a
station behind the CPU port.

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

Set assisted_learning_on_cpu_port in b53_switch_alloc(), which bcm_sf2
uses as well, and clear it in b53_setup() for the BCM5325 and the
BCM5365, and for a switch without Broadcom tags. According to Jonas
Gorski, the first two cannot turn learning off, so their CPU port should
learn by itself; I could not test that. In the bridge setup that
Documentation/networking/dsa/b53.rst has for a switch without tags, a
VLAN interface on the conduit is a port of the bridge, and the bridge
learns the stations behind the LAN ports on it. DSA would add them all
as entries towards the CPU port, and they would lose their connection. A
switch without tags keeps the old behaviour, including the problem above.

This was found by chance in the driver code, while working on OpenWrt
support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
user on GitHub. It was then reproduced on that router, which has LAN
ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
from a LAN port to a TAP interface in the bridge, with the same MAC
address, and is then pinged from the port it left. Without this patch,
none of 15 pings was answered on the BCM53134, and on the BCM4908 the
first answer came about five minutes after the move. With it, all 15
were answered on both.

The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
use Broadcom tags on the BCM53134, which is behind a port of the
BCM4908; mainline does not use them there. With the tags off and the
bridge set up as in b53.rst, a station on the BCM53134 reached the
router with this patch (15 of 15 pings), but not with the flag set for
every switch (0 of 15). No selftests were run.

Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    v3, from Jonas Gorski's review:
     - leave out the BCM5325 and the BCM5365, which cannot turn learning off
     - the comment in b53_switch_alloc() says that the driver turns it off
     - dropped the part about opcode 1 from the description. It says now
       only what I measured: turning learning on for the CPU port of the
       BCM4908 is not enough. So the Fixes tags still name the commits since
       which the CPU sends tagged frames to a bridged switch, and not
       f9b3827ee66c, which turned learning off on the CPU port of b53.
     - tested again on both switches, with the same results
    The BCM5365 part is only from the review. b53_port_set_learning() and
    b53_br_flags_pre() skip just the BCM5325 today; that would be a separate
    patch.
    v2: https://lore.kernel.org/netdev/20261226201728.857489-1-kudzo51@gmail.com/
     - set the flag in b53_switch_alloc(), which covers b53 and bcm_sf2,
       instead of in bcm_sf2 only (Jonas Gorski)
     - do not set it for a switch without Broadcom tags
     - tested on a BCM53134, too
     - dropped Florian's Reviewed-by, because this is a different patch
    v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gmail.com/
    
    I could test only these two switches. On net this is compile-tested only.
    Jonas, if you have a BCM5325 or a BCM5365, could you test this there,
    with a station that moves from a LAN port to a bridge port outside the
    switch? I would like to wait for your Tested-by before this goes in.
    
    In the first test on the BCM53134, the kernel without this patch had v1,
    so the flag was set for the BCM4908 only.
    
    When the conduit is a port of another DSA switch and is in the bridge
    itself, without a VLAN interface, the flag did no harm in my test. It
    even solved the problem there: after the move, 15 of 15 pings were
    answered with the flag, and 0 of 15 with v2. v3 does not change that; I
    did not run this setup again. b53 cannot tell these setups apart, so it
    is off for all of them.
    
    bcm_sf2 does not use b53_setup(), so the flag stays set there. Its CPU
    port gets Broadcom tags.
    
    On the BCM63xx each hash bucket holds one entry. If another station is
    in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the switch
    keeps flooding, as before.

 drivers/net/dsa/b53/b53_common.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 686d5eaf0bbe..3c01f271c649 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1406,6 +1406,15 @@ static int b53_setup(struct dsa_switch *ds)
 	 */
 	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
 
+	/* Without tags, the conduit or a VLAN interface on it is a port of the
+	 * bridge, which learns the stations behind the user ports there. Do
+	 * not let DSA point them to the CPU port. The BCM5325 and the BCM5365
+	 * cannot turn learning off, so their CPU port should not need this.
+	 */
+	if (dev->tag_protocol == DSA_TAG_PROTO_NONE || is5325(dev) ||
+	    is5365(dev))
+		ds->assisted_learning_on_cpu_port = false;
+
 	/* The switch does not tell us the original VLAN for untagged
 	 * packets, so keep the CPU port always tagged.
 	 */
@@ -3479,6 +3488,9 @@ struct b53_device *b53_switch_alloc(struct device *base,
 	 */
 	ds->vlan_filtering_is_global = true;
 
+	/* b53_setup_port() turns learning off on the CPU port */
+	ds->assisted_learning_on_cpu_port = true;
+
 	mutex_init(&dev->reg_mutex);
 	mutex_init(&dev->stats_mutex);
 	mutex_init(&dev->arl_mutex);

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

