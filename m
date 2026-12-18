Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612692;
	b=ajzUo18SNmzH4EsljVkJF/9hprHtIvd7E+mcBv1fLmnkYdwR47EoUH4Shjlkk+fOYznl
	 rkJx3xpt1bGX2g2GJmuEoh0twKHwbUsLAs6aa+3HDfy+FB/kfsDJ2JwMnuoMi1JXcLc6r
	 NNci+QoXHMN8OdCOSAYimewSdkHVJ3Cs+EefqmsGHew0oeCi1R7Pg83rIGQJUg/QbVoDW
	 QtkXQGWQLNnGqDrvRWOIBmhX4UyG+XfCYAhtdGWKEo/4s122aiS6SICywc/36qZFMg3dF
	 P9Fpps0STLoA0G++IFQM9JT/xEovojKepmNW4UvijIhIf60DW/zNi6nqvqWjpBe/jLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
	b=s6BGEgozUN+OdC/D9eKvqmJ5JmWc2iXhNaoRKXv3GS7OMddrkmRE53lV4/RDawSxVao9
	 T8x1xQPoCdl+iN3K8nw/KBYOAg1pJlFMWL/OjtE+vzw225McObtYQo4HE3rTrz8HJaU2F
	 9kO7gh9tKPHLfvsuUUc6k8LKXXNm8AV87e5Bt+T/WuKV2WJzL3IFNEUpuzzlJbrkZqWG2
	 dxp3HGZ0L138oRxD+e1im8BF+uGEyBsQmQr2ef3tetWWqrpQuSyTvV2zS34nWIYsbQGm8
	 06kfKnc2qLRQTZamYYF9HFcd7DQcfCNcWHgZW+HXlKip3QtW63yIP4NZKXpDkPkWmIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=GPzXV3oP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3769B606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3769B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=GPzXV3oP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1003544a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797612691; x=1798217491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=GPzXV3oPbo7uuVgbQrEeon9I2VdcF2o29z2mFSBnG4j1yq8c5kTIK4SMbJ+GcCc/k5
         3HruPUoT/7iAMqc79TJsRhqC5SkPds3hkv+BeKUO25T5Kn7e/LoGBkSQF00UGXcQ3UcV
         bXqbOUsg6+s/7mvyMt4ZVhBFFOwBDiaWkHr+fTuNj5ayLy2TSSz/7FcKDRxq+bzzv0N2
         VejnEhI+MvPkyqGaQwTNkuP2RcqUsYLWH7Xsd8vISldvq+QFS2XXUGeS0Bz8jIEp6TM8
         9XCWSTclSRSXS2v7sb0aGbwoNLBTz4r3AooRbQl+KwZ+6jTwUFnA9n3cLn+ok/MeZDn2
         1NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612691; x=1798217491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=OF6DVSd0V0ZF5IOQlgppWLx+sdtClOEyQZQPYDRLYTMxI2Z+UuHWGsVbFuhRldpySy
         FIEnuN2vg19plHQwWp/jb1LK5dgUmZI0DndQVDhDnDlK87tV9sEy5DCYxHAmxzcCz9AB
         PUgw9ycujB74zsA4A+eNuqe5nP4UxeFdtICVHeuR/H2UqnOu/gLUt5oZGeTgIKZNfyqS
         DRxFuRNgwo+2FXbN46keFg0imrEcHsT7hSGNoPNRcNsreoWChxlItRBRLxV268AZ7yRg
         29WF3+NaymWptIBOY/T3f1KV2G/s4OgkSbPe/YRwacQTtPucR78K9sNGW4m59r9EnVGg
         l33g==
X-Forwarded-Encrypted: i=1; AL+hErGND3l0r5iJmOtyZPUlY4tsBBSQJKcaPkZBYAbF1XyXImfvnOoN/QrYObMCrQ/DY/kmoM7Gg7XGBQIJu5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDRjUESRcQlZgyiivJJOI8Ho6SaxtTXLH5ddEd5gPuCwGgUrcb
	k2BobVeeR9YOxGICjDW5z/bh46ZXSRshtvUU4Ol0gttTReRUdBS/SxrLkWAq+0EpMNVW
X-Gm-Gg: AZFdTZcJ24OEsVI2WC20ya+yD/BjRrjAZ8Yb0PK/mlLHzfSelykF979reJhpPN6pqON
	MlY2wPS1I5iGJekFxIlBZ5Rx7xSIi4BelINM+pbuGCeaXP3mTFabrQpKlRLMj5B3iN3sily/0x4
	eqoLTjpHdiZZ8BTqMAmVEezcrrmCU8gundB1B5z6zF6oahj2c3zxM7I3qcJvgFKpfUJ+XBSkYXL
	NbJiv8tZJbGZ958DbpwDQHVt4MkYB6fouYhipoQoGHQxsmy0g+yrPFEGUTYtfmDG0b9ahnWU4+h
	SG/PYkRluNcyMnXoWbnXT43RhD1yQssZgC9dEx9DGL9Qw5IvKIlde32Gh5Oy55CE4JlWxuBP0bN
	ewGLhZwaLekKX/WjIIyDNRsFGJK5XbmAxAL2CgTHQBKueJiAH6A/v2EsTWGWhi+Cw4JXW9Cr6Hk
	yV7Ozvz2c0jiGIs19xxGYMnxYlIRROghfSzFeVjQXY3QGmtSJteBNCuutLA3GuxA/+fJitB/4gx
	kykreZfLM3gYjIFKwRV+AJf25UBiMbKU4ayNYsQ9bYdutaAOinzYwNXsha7RgNnI4FJd0xbyV0z
	h77+CXoSG0Wok3Z2vHP0ZmyTm9h9c3ily+HHvUo57RVLSQ==
X-Received: by 2002:a17:90b:2552:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9701fa4bemr5230653a91.63.1797612691494;
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm299523a91.7.2026.12.18.08.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-use-after-free of a saved skb's route
Date: Fri, 18 Dec 2026 16:51:25 +0000
Message-ID: <20261218165125.3027985-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

IP-TFS keeps received packets until the drop timer fires: an
out-of-order packet in the reorder window (xtfs->w_saved), and the
first part of an inner packet that spans outer packets
(xtfs->ra_newskb).  These skbs keep the route of the outer packet: the
outer skb itself, or a copy made by iptfs_alloc_skb().  Each also holds
the state through its secpath, so deleting the SA does not free them.

If the network namespace is torn down first, the timer frees them after
struct net is gone.  An IPv6 route's dst_ops is net->ipv6.ip6_dst_ops,
so dst_destroy() reads ops->destroy and ops->kmem_cachep from the freed
struct net:

  BUG: KASAN: slab-use-after-free in dst_destroy+0x76/0x180 net/core/dst.c:113
  Read of size 8 at addr ff110000254b3530 by task swapper/0/0
   dst_destroy net/core/dst.c:113
   dst_destroy_rcu net/core/dst.c:133
   rcu_do_batch kernel/rcu/tree.c:2650
  Freed by task 13:
   kmem_cache_free mm/slub.c:6770
   net_complete_free net/core/net_namespace.c:530
   cleanup_net net/core/net_namespace.c:722
  The buggy address is located 3376 bytes inside of
   freed 9984-byte region [ff110000254b2800, ff110000254b4f00)

A user in a user namespace can trigger this with an IP-TFS SA on
loopback in a network namespace of their own.

IP-TFS input does not use the route, and xfrm_input() drops it from the
inner packets before gro_cells_receive().  Drop it when the packet
enters iptfs_input(), with the same skb_valid_dst() test, so no saved
skb holds a route.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested on ipsec/master 481815c2a56c with KASAN: our fuzzer's program, and
a variant that leaves a partial inner packet, reported every time before
the fix (also as an unprivileged user) and never in 12 runs after it;
inner packets are still delivered.  Mainline and net-next report too.
Separate from "xfrm: iptfs: fix KASAN use-after-free read of a saved
skb's device" (2026-12-17), which misses the partial inner packet; the
two touch neighbouring lines and git am -3 merges them cleanly.

 net/xfrm/xfrm_iptfs.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index a0df08490fb3..9c1fcdcb420a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -10,6 +10,7 @@
 #include <linux/kernel.h>
 #include <linux/icmpv6.h>
 #include <linux/skbuff_ref.h>
+#include <net/dst_metadata.h>
 #include <net/gro.h>
 #include <net/icmp.h>
 #include <net/ip6_route.h>
@@ -1753,6 +1754,14 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
 	struct sk_buff *next;
 
+	/* This packet, or a partial inner packet copied from it, can wait for
+	 * the drop timer until after its network namespace is freed, and its
+	 * route points into that namespace.  IP-TFS does not use the route,
+	 * and xfrm_input() drops it from the inner packets anyway: drop it now.
+	 */
+	if (skb_valid_dst(skb))
+		skb_dst_drop(skb);
+
 	/* Fast path for no reorder window. */
 	if (xtfs->cfg.reorder_win_size == 0) {
 		iptfs_input_ordered(x, skb);
-- 
2.53.0

