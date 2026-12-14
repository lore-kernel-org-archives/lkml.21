Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243300;
	b=VpBc9YmwaIoVNcHyPVXMXq+2+0xnrUvLxu+rZ0rdMXP40/LtmDYgMkhcAgP5SKfYC18L
	 2gKzvUP020nHh5MB5xJE9ZxC0PnkKwpmqwtvkvlF393BtfTz4mVQkF2MEz5nyLJwOfH4v
	 iXtc1qZnMNAmb/mICpIinzfqXz6WHLUuG47T4ORzKp0wPeDB/WEOUB23wH5hVOY8O49/W
	 PDGr/nSWILss8m8wIPqKGbaI5G7e4DGiyYEJUdeQvFO5NSskghYWb8X6QaowOIgeVxd1Z
	 FpSaLo1DWDUHukTuciOMFWFj4acmWFUD7zhB6WgzroCFaS05JyD0QlwubdrGN61WIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243300;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MFbQ0N08YypawfmiheXT/mV34Cipskf4/n1HJAFV7rs=;
	b=xZxaIiPC/dbE29IMack3wnKyHoDjqMPkGmAjaFBTIVDLrzoC84wSu++Q3f2W4hsjlwUG
	 FjM0nZ6LU6M3irBOY9fafd5wZbhW61PNBK+tJNGH5WmHD4GhRB8TzS0ASg1OPrnxpNNko
	 T6t7C/7KvYRTuu+DSMR7Ptfm+T9pPLtq/we9EggBXthCnM1hQsegEXLKBf9vB7o9hh1uQ
	 qV0MLSy7AkuRNwnk4rzZoEwJpp8PmP3qRNtfLs/tT61Piw020L019ivJwgqItyUdg19Om
	 bdQxuOn97LvOU5aK5WykauzdC4xsB1kyd6ItczzjzbMfKqcgODGQGp8s99XJ9VFBj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=A8DiyHMT;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2E2606A688;
	Mon, 14 Dec 2026 10:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2E2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=A8DiyHMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243292; bh=MFbQ0N08YypawfmiheXT/mV34Cipskf4/n1HJAFV7rs=;
	h=From:To:Cc:Subject:Date;
	b=A8DiyHMT1rPGfdLuCYF89fDPQPDxrwN6LTbOk9+KgO8Lek5lMwy99y67+FSrSu7rv
	 UwlUPyREdPD7kJLfHRCR74cBVuSl9FdLRQDqbVB0duTL6Lk35q1bFIXX91cqesm/h0
	 rYVezxf6P/TauaXlfqNd13qd95ijr2KQsWIyUpt0=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3AC1BA93; Mon, 14 Dec 2026 18:14:44 +0800
X-QQ-mid: xmsmtpt1797243284tad32wrxm
Message-ID: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuglNBq6ajLJBTaf0vNijHamw606b1iZcwJEzd2p7DY6Hj1zkJ1Q
	 iivazc1rG1spp04AjkwzfiTGkukbj65nKFBijuSmCL4wq61P7Y2AGWgDSzhQ8c4bInTb8aXq4uoW
	 O8t9lklCDnclQ7KzMRF4rn3yPFxGnnAc8+f/Sj9Uahs3dn5At+bn5zLHt8UOqnrCP7Q9Y5ecwf9L
	 dBVBoqjPmduRue+vxNU3ZjDL1fNNxU7G59gbhwEX7chPwtRkZKspBypaZeQn0flTsoefKT9f7EzB
	 qTHITs0OqfYd78ChXYKEgXg2r0WH96khKHoU8kY4+oxx2q+XICm+UBG86W6bmU+hMsPXTomlR4t/
	 Y1QBPfMCowHvnlSDzS9U06u75/MWh5vcDvPtWFo0rg8dUNL9NNqUGSCNKRa1N/JeMwd3a7pcuZ7M
	 FBC18JXKkKkASd3mZPG5MQbQyAayVdkoKV13xpCJmxGIWrQciAJyRfibCAI0F1z8I9qRMVC182dX
	 VNM/MZ/eSaMlfvzdJl4D+lGKr58s2yCm/1x5IMJzdPfzTI1cap39VeirOu7r0grG4nXR11F3ywkr
	 OCAlENEv6pk4fcKHuG59FLFHSX6c2k+BwWMnsKAw2/WKt9cmtuia1MPx5qa2emWa/7MyeKo+Tt+1
	 +3keXSTAN2fr6nrOCxtlGx5B9bOn+7+ncMv2y4K06E8kmgr8vcnJncjZGiYh5FgAKHvPXoGsjUUn
	 Krl3uSzzVHD5koXu5Z/gAC3DAkjY3zQ1eE9VhmVKvXknyaQoKfrUGadswJDbwy8NN3+QecoIGZi9
	 gdKuMt9+wPKmQITh/pTh2p0Utgu10uieBc43nbOo4NJoDlcIyoIo6kjfSuRtSqJ0QCOZKFPkiD44
	 xkEtgfYQq2yJvyiwlcJUtxEIYmpxdsuhMNcJBHOsWLPDUpiI7h9M7PpTS9wZdel6WsgHJcyRMw1E
	 PNiYh/rMwxarWYq2H5b2zRLldA0Zb3glxvKdH+pWZV8XH/IE4eVqizZHjI4jB3ASjW6esMlVeQTJ
	 a1j/nnjHkrqOSKwcfynMLQ/dpgQlkjeDv9O7n2j2uvM8xmEurixInVkqyDroMWccvJmWD5Z14efr
	 oBplUXK7/rILofOnU/56kkY3KgbrXEJKGty/er
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()
Date: Mon, 14 Dec 2026 18:14:42 +0800
X-OQ-MSGID: <20261214101442.109449-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In net/ipv4/devinet.c, net/ipv4/igmp.c, and net/ipv6/addrconf.c,
IFA_CACHEINFO cstamp/tstamp values are converted from jiffies to
centiseconds using:

	(cstamp - INITIAL_JIFFIES) * 100UL / HZ

On 32-bit architectures where unsigned long is 32 bits, multiplying by
100UL before dividing by HZ overflows 100x earlier than the 32-bit
jiffies wrap: after ~11.9 hours at HZ=1000, ~1.99 days at HZ=250, or
~4.97 days at HZ=100. For example, at HZ=250 after 2 days (43,200,000
jiffies), the expression wraps to 100,130 cs (~16.7 minutes) instead
of 17,280,000 cs (2 days).

Use jiffies_to_clock_t(), which converts jiffies to USER_HZ (100 Hz)
ticks without intermediate 32-bit overflow.

Fixes: 18a31e1e282f ("ipv6: Expose reachable and retrans timer values as msecs")
Fixes: 5c766d642bca ("ipv4: introduce address lifetime")
Fixes: 2c2b61d2138f ("netlink: add IGMP/MLD join/leave notifications")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/ipv4/devinet.c  | 2 +-
 net/ipv4/igmp.c     | 3 ++-
 net/ipv6/addrconf.c | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9..13819fa92c83 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -1677,7 +1677,7 @@ static size_t inet_nlmsg_size(void)
 
 static inline u32 cstamp_delta(unsigned long cstamp)
 {
-	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
+	return jiffies_to_clock_t(cstamp - INITIAL_JIFFIES);
 }
 
 static int put_cacheinfo(struct sk_buff *skb, unsigned long cstamp,
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index 52cde8782eeb..d415688b51fb 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -1517,7 +1517,8 @@ int inet_fill_ifmcaddr(struct sk_buff *skb, struct net_device *dev,
 	ifm->ifa_scope = RT_SCOPE_UNIVERSE;
 	ifm->ifa_index = dev->ifindex;
 
-	ci.cstamp = (READ_ONCE(im->mca_cstamp) - INITIAL_JIFFIES) * 100UL / HZ;
+	ci.cstamp = jiffies_to_clock_t(READ_ONCE(im->mca_cstamp) -
+				       INITIAL_JIFFIES);
 	ci.tstamp = ci.cstamp;
 	ci.ifa_prefered = INFINITY_LIFE_TIME;
 	ci.ifa_valid = INFINITY_LIFE_TIME;
diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index d9d13e78bf13..0c72d87cd401 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -99,7 +99,7 @@
 
 static inline u32 cstamp_delta(unsigned long cstamp)
 {
-	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
+	return jiffies_to_clock_t(cstamp - INITIAL_JIFFIES);
 }
 
 static inline s32 rfc3315_s14_backoff_init(s32 irt)
-- 
2.43.0

