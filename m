Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363734;
	b=XMzqxi/tv/CLhQxFk2ibsUaekiZDJ2m3Y0Qjq3Mug76nM5OhmafmnzFdsM+M+cubLwoW
	 kHWbBKgDZbjIAOq0FdKEy87/Jk+hvjWjdInkWkurjpMWOSw1Ddr8fBvluPe/obuvCIH8b
	 efd6QaeLk28V4zDEOxPy9WaPXTIWbWoJksi/IwOvzCyRlAWIy1IFaC7O6v1uLPxF0yEB7
	 ecsq2+/sfgpZFp/J2+skAdSRh+plCYzmLgE88P1/dVTYbhV4X/hvV/Fya2Gtiu4/YUwEi
	 twoDechpNciBG7GESHNiyX5C9axqGFE3vKbd4WSE85Qinj6eRlZVQAd8dVahWFSgg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
	b=D9nQtggw+01/MpDv1Wp2bxx4trXlKfmGQXx6A/BXISlqNZapuTbuH9kMCAA99lq+xVTM
	 zJGZ8Kyiim623nv3ogLNvXxslXojp469GNZ7bIt76E/f0VavvbXdmE5Xjvhcixg8UVh9x
	 5O3kcp/a7VWpa79pLujFomvyMYnSxeTzGlBUDyXd2C9lKrzd2dv8kNJr8yMF4MN2WICyE
	 M5+OBlLQvFgt8lDePatGgDtdDmzSfWuHleHj3ZJaKsNwmLtKwEuZDhLQWE/5KfUWYBMur
	 y3353GAlLH8ruvivUP8dTQEhTgL4mxR34hL2fDT0wpQab9UqP3UHibppYzoerXhlNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EB6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so5280454c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363733; x=1798968533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=UIBMdMU4TiN7etcyJL0Yb2/4ZvNGrlrkfsJGz63yBAtwRTpNdD63PkqdeRG4Yn30NN
         SHqrETitpTxAtFaRTNJ+OlKwBhYEYeKdcyKmmoW4CUrOW69C3Kz6TQVt+5CVT9Wwq2+H
         tXskkdmSlOiTSKsqPOPZFFm8ZfsEb8sntsmk2Tn7UbrG1wOpAg1bZhAkkSIlVGnHZYNC
         QrUCDR0yaRryjk7iWjOsD0NX7X/w0z0ywJejuHmGjsbFTNCamLs382vBJPB9AtsEu7Iy
         2VgmlXgWv6sSb95gon3X0mIS0y8m8GPSvawy6MNsR+TfqtYeEvxeqHNaeor27EvvFHS3
         ydJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363733; x=1798968533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=LBJe8BfE69zj6I3IslRb/jM3VbG7anFVaI9gPTTtEmLBBa0QiATByk/WE2b0sM6k2+
         HJS2a0m3n016jLMmOMX/zsNOUojm4msiKRvvaASg5KDBjEP84edKeJprsrXDP84ARmIo
         l7XaJkRFBcL3yPwI1x7lZNUz1/ryTRhsFYWBz0yBtS59Vf3xNamR0yBBjNCIqVrrJ4Ee
         N8a1dVbP6eN4YSn345pJNlHxOVRV+RMPh4AhhgQsk4tuFps8EmHFUIBU0w8MSgCZiDKy
         G4hJyutlXBLnZ1ujKPzXttjdS6Yob+Yeg9tvXfzi5gbYSW8TLOxv9qguRWi81Eb+SKzH
         Fn4A==
X-Forwarded-Encrypted: i=1; AL+hErFqm43zG1hFJoeY5ncznPmv57p8cJXG5Kr+dC/rmlUWXovMYR5feIcrtmVVOc1SQ1yqcvOMjtdg/KM0ODY=@vger.kernel.org
X-Gm-Message-State: AB4q+uERsP7G/yAfNkqpvKdY+6JzNDJJs9viOP7QKey7O5QhYzDmcm15
	AdYDPynKCwHlILr5F+kKjt8kEG43pxWKfjm9HIfOCJNFdqYiF6/PECmP
X-Gm-Gg: AZFdTZeajWTyJOfZshc+sSmMhqy6mg8+nYoKkctbhzExJxNxE8bzVmV6WtrWVQ+Tj6I
	8vT09fAtls7YF7J5tkpo0XyMzxNr3BlulEdtgQjMxFehBVElf3oF6EdVyzwD1tXE78Yd5b+3drk
	YqJv1LiObr1EBUSZ4OR7eUvdfk0KkLonpH41gdxx3zA6lfNoyzgGdp9JDf31gSoCGkMyZLVe9zB
	oDtDlay65QkWp/LRBD2a/lNMqVcJDc8BS8Zu0FH1u6r28kVRPZpAkmj98N5N+inydMXAtSL4BaB
	aHxQHiFt9J5eFdTgEPiZJmfH9GDmGldsi7pGSuRr7JeZlEzYiOhh64HLH5yIPDAd2rON47luORn
	kp/RsFU5kvge+SsIocYB5tfEDhQQLKHwHH47Oqub8hOERDXilAdxkMvIKo/Prxxq0LiAndRVl8I
	uxGe4jHnvpRdFm7ah7UJUEEe351VDSt1zH+IqK/h4sS/QJXx8vD/KLe8r5C5Dif6VMaaa5kmneW
	GRF24Zl+Ofh1dcI+SABfiTQ1JO5I8RUUjGbw7JJa5ohqK4bAXRq9Yh67QYmyahxbV1zuYhSZXGr
	F1YMGVKD9H/Xs5redIuXjfM229Se5JWkxb5IjBsNabzFlkTcgpBiXBIPjtddwR3FwfqlteXjcno
	7xz6BtQPK3tFsPoLivpYcIphQVNrkEBeh9s6I8ZBakau7
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr23574035eec.6.1798363732543;
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm41851943eec.25.2026.12.27.01.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy
Date: Sun, 27 Dec 2026 01:28:28 -0800
Message-ID: <20261227092827.19088-2-bestswngs@gmail.com>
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

IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
U16_MAX and store it directly in dev->needed_headroom and
dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
tailroom reservation on every locally generated skb, and when
LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset and leaves skb_network_offset(skb) negative (-65536). In
neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
encryption encapsulation while rejecting excessive reservations at
device creation. Found with LLM-assisted review, reproduced on an
unmodified kernel in QEMU, and tested against netkit headroom/tailroom
reproducers and tools/testing/selftests/net selftests.

Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
Cc: stable@vger.kernel.org
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
    skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
  - Update Fixes tag to commit b9ed315d3c4c
v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/

 drivers/net/netkit.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 0753c0b531c6..edc07d646e1e 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -25,6 +25,9 @@
 #define NETKIT_NUM_RX_QUEUES_REAL 1
 #define NETKIT_NUM_TX_QUEUES_REAL 1
 
+#define NETKIT_HEADROOM_MAX       1024
+#define NETKIT_TAILROOM_MAX       1024
+
 struct netkit {
 	__cacheline_group_begin(netkit_fastpath);
 	struct net_device __rcu *peer;
@@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
 	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
 	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
 	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
-	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
-	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
+	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
+	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
 	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

