Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637862;
	b=aFhqFvL/ko6TqbvGQ2ZAo5BSeeYtJm+78FSZv+cgo56l2q+BrCHG6Ef8ds1DEzyn1R/f
	 bUcRX+4JjG1eE0QXC7OontnTM5cYqm58qvDXiQbRpHQ+/X95FMTMZ9HAXL0yxN8sgzfBW
	 gWPv5tnBMPVUq9eIqK4N5fVoo82Bkw+15FSvlVBZdVtxadbgcGuvCTd3YHQmWWoDZeeR1
	 52VfxU846g0SgDfTl70q9GpfQ6rVTsjgOE5eSCqlr810LhlNyuAQlS8cW3CWkdrkgx0MI
	 gzRdHgt70tQ2qp3sozjwbNS+yyTO9bHx8XZri5CsDxyFx6lJi0Ll6gBtbAiZaRzZAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
	b=r8c9wXaLB9IFVMgp0gbeNYxvveOsgkWdELfnjytk11big23IcAEn4ATXmgjuWpYtlz2n
	 ddwgQVf77lWSoVZCk+mwlrmtLY5L2ZxW8HIuZfYn+DpDAaRrTKmdixUB2JR8OGuElGjLd
	 ew7tf7q9aP8zaH7ddSkKRmqrvfIEC8grWKwgUYPnJUZXhtqQlCAp3nsS1PvbNdegd8zsR
	 dONBGj+WIbi25NtEH9/00mdyTgwqnCmAP0uB+/YMLQt6ovFsQvBesyPbGvVhhLL62Eipl
	 iH6PzOcFN0VbKzBghJe5KtRWXrvY+NBC6S3mpOJGJ2hVnoZOZ3f1ckgAYuYq9ccg4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh17fSnI;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442B1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh17fSnI
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598e3634b5so1231033666b.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637861; x=1799242661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
        b=Zh17fSnIP6gRT1A0/IM7ae6H+Opp/e5F6JTq0IsC69IElXyBHlfsfjg0vqRz1Et+kN
         xlg01ud2vKkE0ri7KvsQqNM9llm1ulKnx099dQv9HURPSZ44z4j3xHDgev6/Ne7CtynH
         yhZ/7gDU4cv/zZeF97gYkMY11xj5YGe/kwnY1LT45zXTnMMZ7x64heFb49wMmkCO4iTG
         /+puS87I7kdDEq+KNjcnvlM6KQL9OqeyCI7dU/FDEioCpD+QtG8FfapBK4ixHm5qA6R/
         5h1Uqk4e8KyrXl2nSAZPk3UU9MSOSUVe94eaOygSGtzshQ70uWo9MELvpdIvQ65t3cjV
         JQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637861; x=1799242661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
        b=IXIs0VIDV8Got6ktOBV6v2IpkuHKnlaoAKLptx6MIU10L0yS6OQSsOb+y7kN2Urk4L
         qQOPN8V/qk45Pc/ATALcCc8+DU4AiaMSti947bTcf8bBo2QZk2xmf0Uyqoirl1GduClZ
         5fVPlEVQDhWkV5WyMTw756ZL4/t0pBvHXmhpV6Swz+cYBvDGg++YzHUGoMkoV2gIRQU0
         iYknX/ejBSXYbWSFKGls9W4CNNXe7IB5LUgYKc/5jBZsWqBZRPWs5hPV+d/1SSlqfiR/
         I3w5s8BPpyd254EzpZRMnkhmG53Sy7UlQ6ICm4d1weeiLT4DTJsJhc+uAQm4Dd0z4PYH
         pRDA==
X-Forwarded-Encrypted: i=1; AL+hErF9SHATyramd9Ly2er8dODda4BEtkkJ3TBstkyz41z/s6BNNvLsf1VtWRQNfRaggTSdsf0rIWeVfFk6Aq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHad7IxB2hobNtpEQEcn+Ufp/rKoqcEHY+P72Ag7AN+btIHo2J5
	VlnXBJE5ymL6eCJ3CmJEoM/C4IiPVv0y54KVj90prxUckN7CXmpERwNxVNr0n7BauPc=
X-Gm-Gg: AZFdTZefEREozMd9R7k85IOAM6MP6fEY5JBD66szfyhkllqgN4YKClQVjdgpXbJ/v3h
	5RYpsl8a5+oFuc3pQPmxO0USvumbOGWqaB7Z3eln7IZSCofsl/q3GqR5AO8vpAJ7YafwJOPZcto
	dYFRgYQXGyZUKI6htTZzirwPVw8vv5jTnTskXbTrdl4sLygioVRRKac1j6E1w7f7gT6QuTibxg3
	fMb7Tl1Hf2Ece0DnP/rtIixPK3SNlLjmLFz79Mp4BR/6FI51BuiF2ytcWrv3K8BzTrCOYVM2hb3
	HPEVvpLXOr7TWaC1+ffkaeCpLWApvklhLAY6vMiWWe3UQdPAcUfJ9vNorRfySZNSYnTwCzJdD3X
	7QeGKyox+lKXO5yLmIHzS8TvnDCRZii4YU7CdBoSptmRrVaPKHsC8LLWvQq4xNc/VuFQZ0q3vmu
	Q6DUrBnVUrDQREATzaPlhx6ItMtKUqSSK0xeAXXWNf5ILC4eZL0uhyjGXtZAfPXAinAmHuJQJtA
	mOpKIBEkG9+iqnBy4Uro1wG8pN+A5IRO81o0t32QCvGgjW689pgfaTVHdehcvpMpQdr0bXzxQHB
	VK4fZ+fIyYTRjaPGz9Gemj9n6xO3YnRieYc0g4Lv8nxHSuCN/Y7zXc7zJgk2s+47WCMLIIVa8J0
	bdqtoxvY38h4NTtc9ofQcrA==
X-Received: by 2002:a17:907:180a:b0:c59:a638:7769 with SMTP id a640c23a62f3a-c59ea8264e0mr1455044366b.34.1798637860337;
        Wed, 30 Dec 2026 05:37:40 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f6e3sm990794466b.8.2026.12.30.05.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:39 -0800 (PST)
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
Subject: [PATCH net v4] net: dsa: b53: enable assisted learning on the CPU port
Date: Wed, 30 Dec 2026 14:37:38 +0100
Message-ID: <20261230133738.403552-1-kudzo51@gmail.com>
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

Set assisted_learning_on_cpu_port in the setup function of b53 and of
bcm_sf2, but not for a switch without Broadcom tags. In the bridge setup
that Documentation/networking/dsa/b53.rst has for it, a VLAN interface
on the conduit is a port of the bridge, and the bridge learns the
stations behind the LAN ports on it. DSA would add them all as entries
towards the CPU port, and they would lose their connection. Such a
switch keeps the old behaviour, including the problem above. So do the
BCM5325 and the BCM5365, which I could not test.

The problem also stays when a station moves to a port of another DSA
switch tree in the same bridge. DSA does not pass that on to the first
tree.

b53 has one address table for all bridges. With this patch, if one of
them learns an address on an interface outside the switch, and a station
behind a LAN port of another one has the same address in the same VLAN,
the other LAN ports do not reach that station until the first bridge
forgets the address. mt7530, ksz9477, lan937x and yt921x also use
assisted learning without FDB isolation.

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
    v4, from the Sashiko review of v3:
     - set the flag in b53_setup() and bcm_sf2_sw_setup(), instead of
       setting it in b53_switch_alloc() and clearing it in b53_setup() only.
       So bcm_sf2 without tags keeps the old behaviour, too.
     - the BCM5325 and the BCM5365 stay as they are because I could not test
       them, and no longer because they should learn by themselves. So this
       does not have to wait for a test on them any more.
     - describe what this does not solve, and what happens with the same
       address in two bridges. I tried that on the BCM4908: none of 10 pings
       from another LAN port was answered while the second bridge had the
       address, and all 10 before and after that.
     - tested again on both switches, with the same results. Up to v3 the
       kernel for the tests had an earlier version of a fix that is not
       merged, for the way DSA counts these entries when an address moves.
       Now it does not:
       https://patchwork.kernel.org/project/netdevbpf/patch/bf1624a8295e435bfbe75534f51c9c87809378c7.1794696609.git.julius@bairaktaris.de/
       The race that it is about exists for all drivers with assisted
       learning, so with this patch for b53 and bcm_sf2 as well. I did not
       repeat the tests without this patch.
     - dropped Florian's Reviewed-by, because the code has moved
    v3: https://lore.kernel.org/netdev/20261229110632.660606-1-kudzo51@gmail.com/
     - leave out the BCM5325 and the BCM5365 (Jonas Gorski)
     - dropped the part about opcode 1 from the description. It says now
       only what I measured: turning learning on for the CPU port of the
       BCM4908 is not enough. So the Fixes tags still name the commits since
       which the CPU sends tagged frames to a bridged switch, and not
       f9b3827ee66c, which turned learning off on the CPU port of b53.
    v2: https://lore.kernel.org/netdev/20261226201728.857489-1-kudzo51@gmail.com/
     - cover b53 and bcm_sf2, instead of bcm_sf2 only (Jonas Gorski)
     - do not set the flag for a switch without Broadcom tags
     - tested on a BCM53134, too
    v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gmail.com/
    
    I could test only these two switches. On net this is compile-tested only.
    
    In the first test on the BCM53134, the kernel without this patch had v1,
    so the flag was set for the BCM4908 only.
    
    When the conduit is a port of another DSA switch and is in the bridge
    itself, without a VLAN interface, the flag did no harm in my test for
    v2. It even solved the problem there: after the move, 15 of 15 pings were
    answered with the flag, and 0 of 15 without it. b53 cannot tell these
    setups apart, so it is off for all of them.
    
    On the BCM63xx each hash bucket holds one entry. If another station is
    in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the switch
    keeps flooding, as before.

 drivers/net/dsa/b53/b53_common.c | 10 ++++++++++
 drivers/net/dsa/bcm_sf2.c        |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 686d5eaf0bbe..4e3a1b6e00b9 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1406,6 +1406,16 @@ static int b53_setup(struct dsa_switch *ds)
 	 */
 	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
 
+	/* b53_setup_port() turns learning off on the CPU port, so let DSA tell
+	 * the switch which stations are behind it. Not without tags: then the
+	 * conduit or a VLAN interface on it is a port of the bridge, which
+	 * learns the stations behind the user ports there. Not tested on the
+	 * BCM5325 and the BCM5365.
+	 */
+	ds->assisted_learning_on_cpu_port =
+		dev->tag_protocol != DSA_TAG_PROTO_NONE &&
+		!is5325(dev) && !is5365(dev);
+
 	/* The switch does not tell us the original VLAN for untagged
 	 * packets, so keep the CPU port always tagged.
 	 */
diff --git a/drivers/net/dsa/bcm_sf2.c b/drivers/net/dsa/bcm_sf2.c
index c46b378e7150..5c8010aa877f 100644
--- a/drivers/net/dsa/bcm_sf2.c
+++ b/drivers/net/dsa/bcm_sf2.c
@@ -1103,6 +1103,10 @@ static int bcm_sf2_sw_setup(struct dsa_switch *ds)
 	unsigned int port;
 	int ret;
 
+	/* As in b53_setup() */
+	ds->assisted_learning_on_cpu_port =
+		priv->dev->tag_protocol != DSA_TAG_PROTO_NONE;
+
 	ret = b53_mirror_init(ds);
 	if (ret)
 		return ret;

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.98.0

