Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667944;
	b=jeH9OrMsN4Eo85OK5UWqZJCNQT0vnfjVpf4zHDp8xHo+M3PxGQKQBqk13kcmvGK8n5H0
	 K8YtT5nLsdlxYpJRL/k2/zBLIude5Tm/p9mSlSnsKlROlBo8eaxKffycdPO5M8frZ2R37
	 kxyFtPBXeqX9UjzqzQkKVw3KncCXWP7grlAJgrvdrU+sNwfWprrm+/dHw98YrmTnR73ti
	 lOhWUKLgURtDbXwM/BK2h0A8cpnsiggFF31AtFV2jVVHyEycIm9PM8R39btV4TUCZQA2t
	 ORcMEqiONb5h0ljNIRzi1RYKV7c/7DLtl/lkyE8Ra9OVHRp1wksnguWT6pmmvouzRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KPgvuY4O2I/YFuS1yn4GtAM3WUO9DSOlpa4YCbc+KNI=;
	b=1D1a0OkrieRAQIuf1qABaQ/eSPABbPMOIlXuRV0cYE+BC0+ou5Olm+RERH3ANtomGvd+
	 OULwlmugeXyyxHKiLMJTUcS+ulSgz78LnvcX5sTE37HH1pyjc221ZQyfT/OhNzCeDhhog
	 LGsKKTH7yI8aXv2qhCIYPa99RcB8y3Ya4wq88uHfjBv2epYDsftnDBcispc0xCFyZOE7E
	 O/tCzxxeXZ8Ki1SLsa5vv2wY2QwV0+e8eRgJ3Q+NodcCYCtoGWiYw4EyeJjyYM7r8DVw3
	 NqpmwmIf0y/p3oE/fht7el0G5dpuTzpLXW1pVElS+Hi3M4g/CwwZ5IN7ZDiliyWVwDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqjpFyzg;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE61606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqjpFyzg
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9248f394562so88586506d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798667943; x=1799272743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPgvuY4O2I/YFuS1yn4GtAM3WUO9DSOlpa4YCbc+KNI=;
        b=AqjpFyzg2I9tQw+rj7VehBO2vei75EFA2mu1Yztqqm0eGtzpZXJVyqpdObT1B94N8X
         2JTy2qyknAyEYBXhBJno4NOYLEAXMQ2q+hTPdAqOBSIu0gM5augZOHlnN+42+/k1LPDd
         p4gpHIHStC3Czt33QoGTOiffN4+mKHZjxEUWrHl5gvUY6u++6C25BDkkYtF9Ba9d2AdQ
         oBSYf0bRgeH/pVE9uvBp1PXCUT6jgdKNtuLxnI4f+UzXPhkQ8zo3yhUXLHuucaRAXPMc
         0cIPLWncQ4tZenDk2vlmOQ4vQsC9Lnw8nybsdc7jDWhJW7g4rU/XfKoNi/kjs4RuxpLi
         NqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667943; x=1799272743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPgvuY4O2I/YFuS1yn4GtAM3WUO9DSOlpa4YCbc+KNI=;
        b=fSJvtJOa14DRhfs6g5few5xsAppPyjfSEN/szaEJl/fOe0CDIVYGL7hVQAJ7NfYtEY
         iaheRs/xd57ipJm1WydG3K14OUFhdb4zRQa+YoxIFlDWRMps3IppZqZCgowCF8+7z0Sh
         BlL+hvO0ujtivCGw00ZKdZOHBMu0WdUhTratVMEH0zipN1lJr/Plv+7NsL9NGBhBQ5Pw
         ZdvzTViRL/q0pOV05q9CQKXfmNLqI4d3shAAH3c+pwxYalkstBzYyM6etooToalUDNM4
         T0sd1Xc60e2ntT4578J2jLr6OSUYp7tMQDHT1xtkTMY/b9hGJRCNUAEzXiNagY5N0EL/
         9Skg==
X-Forwarded-Encrypted: i=1; AL+hErGK7DTU5sSFzGP2jgIpPkMOilacL//rlBPq8NvHt+d/zSHKlgLWIpuBkuy2SoNnq2B4nCXe3fHSqDiEjJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0vx9gC6wlQriEqsB0tVm1Pr8q7zQtd5dCsKy8dX0b5YzJgtJa
	qecVIcySZazsLnrIvlmU2V20f776FIlJTPP7UhfL0R3DPnu/givANeY=
X-Gm-Gg: AZFdTZeExEOKEIhZYStT+BAYe7eOV3pypJt6gdNSk/f6h0VFSNkLN5guRfVdrYj6Qsd
	BVOouF3gxjozpL7ihPlYtbW0i8ZBRb5x10nGTwUkKleCNVm4JLQFiXYRO221vxdsM/7Z8ig0qDi
	KJOQbvadnbKL5fmH3Wr/MNyvUVXHhalh9FL1cv7DwGuixjXT6I25lo51YxAqa9gZTXgrv0IIFzN
	1z7lBWye24ilQndprerNrR9xTAGSrR2RcHhmOlwbBpoHGwg15NkmQjQPRnmdXz0Lo07IYAAy1WV
	8lkZnAddAprzZpgT4K2nsmw77troSeu8jer2Z9CQMbyiWmj9iwuLiC5XieCWn/KvRjYeaf74I5v
	K5tzC750VgSmTE97hrk8r9BjYggOa1xB1oD/a2QkgPQNPaoC3emUphLeBoSw1SMewlatdKYvl1K
	k2i/tZcgqPZvGjIif6RAFBk4pa9+YgMvQuoAllEAbCfkxhizNOZSST9RkbQjmgaOSEnL14uURTg
	yQl+Dlz/J5TQuI9Mi0mhsktQQly8yrU1SA41Dn9hcAcimEjVqPGSIBMo4GLtnciPEbL1OlCz7h/
	Ze/fNjUTFpW5lTBWLjNehpSZ0TeB6Z7+8kD5iu3dhham3FELJVsMR9BloBrzxadfc/iDKR8mA6v
	auSE4D5L9+DzBSP0Sl+xs3zZ19jh3g+mnueCOe8jmVkncaHX/KZB5iD+hzhwqYSSqxUytuTyhvr
	+HUbHV7EyiS9k=
X-Received: by 2002:a05:6214:4599:b0:924:8922:77a5 with SMTP id 6a1803df08f44-9249fcfdcc7mr437417726d6.22.1798667942992;
        Wed, 30 Dec 2026 13:59:02 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm177914486d6.38.2026.12.30.13.59.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 13:59:02 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: netdev@vger.kernel.org
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Myeonghun Pak <mhun512@gmail.com>
Subject: [PATCH net] net/packet: order fanout num_members accesses against array updates
Date: Wed, 30 Dec 2026 16:58:54 -0500
Message-ID: <20261230215854.80288-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

__fanout_link() stores the new socket in f->arr[] before it increments
f->num_members, with an smp_wmb() in between. packet_rcv_fanout() reads
f->num_members with READ_ONCE(), and nothing orders this read against
the later load from f->arr[].

Most fanout modes compute the array index from num, so the load from
f->arr[] depends on it. In PACKET_FANOUT_ROLLOVER mode (or with
PACKET_FANOUT_FLAG_ROLLOVER), fanout_demux_rollover() only compares the
index with num. This is a control dependency, which does not order two
loads. A weakly ordered CPU may see the new f->num_members, but the old
f->arr[1]:

  CPU 0 (__fanout_link)              CPU 1 (packet_rcv_fanout)
  ---------------------              -------------------------
  // num_members == 1
  f->arr[1] = sk
  smp_wmb()
  f->num_members++  // 1 -> 2
                                     num = READ_ONCE(f->num_members) // 2
                                     fanout_demux_rollover()
                                       // no room in f->arr[0]
                                       if (++i == num)  // 1 != 2
                                       po_next = f->arr[1]  // old value

The old value can be a socket that has left the group. __fanout_unlink()
does not clear the last entry, and packet_release() frees the socket
after synchronize_net(), so this is a use-after-free.

Use smp_store_release() in __fanout_link() and smp_load_acquire() in
packet_rcv_fanout(). Also use WRITE_ONCE() for the decrement in
__fanout_unlink(), which races with the same lockless read. It needs no
ordering, because a socket that a reader may still find in the array is
freed only after synchronize_net().

Found by code inspection. x86 does not reorder the two loads. On arm64
the problem did not show up in normal builds either: both compilers
tested turn the two comparisons in fanout_demux_rollover() into
conditional selects, so that the array index depends on num after all.
Nothing requires a compiler to do this.

Reproduced in an arm64 VM on an Apple M4 Pro, with a test build that
keeps both comparisons as branches. A user-space program adds sockets to
rollover groups and closes them again while packets arrive on lo, with
rcu_expedited set to make the closes faster:

  BUG: KASAN: slab-use-after-free in fanout_demux_rollover+0x454/0x904 [af_packet]
  Read of size 8 at addr ffff0000052c64d8 by task init/76
  Call trace:
   fanout_demux_rollover+0x454/0x904 [af_packet]
   packet_rcv_fanout+0xf8/0x3ec [af_packet]
   deliver_skb+0x100/0x198
   __netif_receive_skb_core+0xbb8/0x1490
   process_backlog+0x1d8/0x48c
   net_rx_action+0x33c/0x6f8
  Freed by task 89:
   kfree+0xd0/0x2d4
   __sk_destruct+0x2f4/0x3d0
   sk_free+0x40/0x88
   packet_release+0x880/0x908 [af_packet]
   sock_close+0x14/0x20

In 1.4 million joins, 32 sockets were read after they had been freed.
With this patch there was no report in 1.1 million joins.

Also tested on x86-64 with psock_fanout from the selftests, and with
sockets that join and leave rollover groups under traffic.

The patch, the tests and this changelog were written with AI assistance.

Fixes: 77f65ebdca50 ("packet: packet fanout rollover during socket overload")
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 net/packet/af_packet.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 5aa539d04..6632f0ab7 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -1500,10 +1500,12 @@ static int packet_rcv_fanout(struct sk_buff *skb, struct net_device *dev,
 			     struct packet_type *pt, struct net_device *orig_dev)
 {
 	struct packet_fanout *f = pt->af_packet_priv;
-	unsigned int num = READ_ONCE(f->num_members);
 	struct net *net = read_pnet(&f->net);
 	struct packet_sock *po;
-	unsigned int idx;
+	unsigned int num, idx;
+
+	/* Pairs with smp_store_release() in __fanout_link() */
+	num = smp_load_acquire(&f->num_members);
 
 	if (!net_eq(dev_net(dev), net) || !num) {
 		kfree_skb(skb);
@@ -1559,8 +1561,8 @@ static void __fanout_link(struct sock *sk, struct packet_sock *po)
 
 	spin_lock(&f->lock);
 	rcu_assign_pointer(f->arr[f->num_members], sk);
-	smp_wmb();
-	f->num_members++;
+	/* Pairs with smp_load_acquire() in packet_rcv_fanout() */
+	smp_store_release(&f->num_members, f->num_members + 1);
 	if (f->num_members == 1)
 		dev_add_pack(&f->prot_hook);
 	spin_unlock(&f->lock);
@@ -1581,7 +1583,7 @@ static void __fanout_unlink(struct sock *sk, struct packet_sock *po)
 	rcu_assign_pointer(f->arr[i],
 			   rcu_dereference_protected(f->arr[f->num_members - 1],
 						     lockdep_is_held(&f->lock)));
-	f->num_members--;
+	WRITE_ONCE(f->num_members, f->num_members - 1);
 	if (f->num_members == 0)
 		__dev_remove_pack(&f->prot_hook);
 	spin_unlock(&f->lock);

base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
-- 
2.47.1

