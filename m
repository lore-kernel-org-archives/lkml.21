Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489039;
	b=fP/mQndaHDuz8R+LJL9PRe93mV8poVk31QpV5Agmk+i29E8YXXEdBuVHaGkXZK/pRLSs
	 SuY62mgQ+orbiE7l2B9gNJDKy2GFev98//In1eMEfhVDoH9I97OVwdBivGtL2uP1bQZtY
	 VBUU1c3Gc4iYva5xkD9YRk941yJVN3anrZoI5yup2CaogtqIEN1qJ0GpDEsfR9q3L0XQ7
	 TcsQQlK4Tn1Xa39Mx3o5qTl+FqSrpIn4QlKxEmac1mM6pAxu2TPkKbECvWLhDTAfDW0ci
	 Eyotett0+reL62B0brrwnwODbFdfg3JCUERIWjy8bD/+Nn2+zeuqJjQIYQ2K56btW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
	b=CzPNcwtXvKEVpofnLh/Y+tYDIGHO+hBOrYbXvy2nqugrDh8taMWlGxT/P3dJJmcWCslg
	 gN4xPt6BVqTOAmZuDRXH6sbsgu4zHVH2E98uJn4w3HMTLgF4ZuTlgZ0mGfLJLgSXLz16J
	 qbVp+KGxi6SaYMW+5geDv9htYi2m5LlCCrPMdXpLxT8SK5A/jPcTxD6xLaQk7gpRRt1Dn
	 9ceIrnffeKEIonL38FJb95i+PNGMYeH6eZmJsDIEeIe2+SsQqdF6jVvB9GMd/Cros6EpU
	 A5ATJ7f5kD29sYJKTrP9dopFwTiMv2S3gNkQo08g9chl9TujjSZlCqhBd1KdsJZM9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=rJiMiM4f;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14766606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14766606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=rJiMiM4f
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso266867a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797489038; x=1798093838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
        b=rJiMiM4fv0Ey1DjFrn0aaAqy3KszhVDAZeUr6PfWBCYexrt29Y24E7uZf7th02P0E2
         V9DgHMUZ8jkVU4lwkmnlxxqzMfxpBtfvG7KS98e3EQRDbzvmLM7J7KtnRt+TAF8tSdWt
         VoZmzDE2e/iRX7ebi//MhXNFDDYRWcCQe1HNKiQCuzkabR4V7BHwimEbfvY7yMxEjpFj
         owWkZ+XjV4yzOvSONEMuJLQ0IFzU/PoWAWG8yZMgKnXaUtiqKbxPRLlkFlYL1r+W/b1K
         DR5NmHyTBwTktWAn4xF3b/bHjvtEhaiasYm2dZDrh9o22rKrNrB93nDJhbWIm+lQYYT9
         6YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489038; x=1798093838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
        b=MKkyAUmwl0PfxrGVTL/ueQkFNNlqrjL2bBONfL1pcYXHCnPHsjkxs0ZKjtPknlZyRR
         IuWuH6ds4DSBoePxWyxLo5oC4yBBOCoDq/YfmvgN7u88JefLUM7ObLy2sKLmSSZwaMbl
         ziXSICryzsFw0f2kbELfA0nrFUtPnlVQocf/aRHQKykOXLotArwupAWchfO7JnRaEHMn
         MWZn4zK5pl8eBQqP1U09OSC3ITjsi+e5jYTiWdQHjKdt1N2gyG6Yfc7gzpFuRYcpOokZ
         1mWcSRBiSV2cjLstSAKzHp2KfJTaDtLyHY64up6zmQ5a7L/ST3gaMXvIVmSbzu0rQmrP
         3TCg==
X-Forwarded-Encrypted: i=1; AL+hErHES/7HSXILM4vDoJxY05l3K5kjhb+69IHhbDITirdO3SojQLsQ6JTqwku9w673LPfSl083+C/o/PRbvJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM9rDDYB+w0FY2EeiX/p8n3MAjoZS+ksnyrsyUxiFEO/CuCWhl
	jeP22EgMtvUBKpX5OaPnolaPEtexfr2EGcGXWpM/dgqoZuDXVT0MEu6W/N5bZ2UTSjKn
X-Gm-Gg: AZFdTZdD+r6X59VPGZlENazLHRjNX5BN9dr4VfK9vhTN8bZsJbecZ7WR9KX7kzmeovZ
	dNSJ8861omaXylu6arcKdkD7DsGnlhX6PXRMJdPXO6ye+Tx0pStCDgITJBzSdIy2EFZ4V4+U6Ep
	Io79rvE6uMoU7OX7+eKEa964v10z5IvfPfGP6qBtIHJsdlJp+v/t3NoKD743U2AfmnKmNXnW7Kj
	2KM4Trj7pwuy+/u3z8RIHDP9S+piik7IwPh9K1DWe9sBGzJbZye3di0nniQ8Xwquse94O8Jpij2
	Kn6Zywj4KghHommsf7v6zTreP5P3CiclFY2hQzBGAqoEpahuyc8vVlKTo0NhGMciVlzcIT6HjSR
	5xYetr0VUAJR/odBvfbVAcmyxlPcGakozoCyxQyQYWhKzdM5orAeBAatyZgyxftD7tvJ2AhSqsM
	/TXYp42ytAOTEQrKIyoQvmjIOKsXFwDZ6ANC4SUFOvKVTT04HL20bXKHX8L81ONE9dcX7ZhE7ZJ
	0OokJ1Ufcu1ID4wm/7J0tzL5gB0J9/wEPgcZdGGdCfng0bUitkcgX94xKHR+TcxPx+xI0kLO0+o
	d0RkbIh5bq8twCkQQdndSlhX8fu1OojV83bXdfCwQWem0w==
X-Received: by 2002:a17:90a:e7cc:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b9701cc361mr676248a91.10.1797489038268;
        Wed, 16 Dec 2026 22:30:38 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm16978109a91.9.2026.12.16.22.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:37 -0800 (PST)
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
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN use-after-free read of a saved skb's device
Date: Thu, 17 Dec 2026 06:28:33 +0000
Message-ID: <20261217062833.3978601-1-piyus@presceralabs.ai>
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

With a reorder window, iptfs_input() keeps an out-of-order packet in
xtfs->w_saved until the packets before it arrive or the drop timer
fires.  The saved skb keeps skb->dev without a reference.  If the
device is unregistered in the meantime, iptfs_drop_timer() later hands
the skb to iptfs_input_ordered(), and xfrm_input() reads dev_net() of
the freed device:

  BUG: KASAN: use-after-free in xfrm_input+0xb4/0x4090
  Read of size 8 at addr ff11000023150108 by task swapper/0/0
   xfrm_input (net/xfrm/xfrm_input.c:469)
   __input_process_payload (net/xfrm/xfrm_iptfs.c:1222)
   iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1321)
   iptfs_drop_timer (net/xfrm/xfrm_iptfs.c:1729)
  page last free pid 9434 tgid 9434 ts 58132791230 stack trace:
   device_release+0x7a/0x130
   netdev_run_todo+0x77a/0xe70
   tun_chr_close+0xa1/0x1c0

Nothing stops the timer first: each saved skb holds the state through
its secpath, so iptfs_destroy_state() does not run while packets wait.

A user in a user namespace can trigger this with a tap device and an
IP-TFS SA with a reorder window.  Once the freed page is reused,
xfrm_input() goes on with a bogus struct net; we have seen it fault in
XFRM_INC_STATS().

Hold the device from the time iptfs_input() passes a packet to the
reorder window until the packet is processed or freed, as xfrm_input()
does across asynchronous crypto.  Unregistering the device then waits
for the saved packets, at most the drop time (one second by default).

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested on ipsec/master bc8667776337 with KASAN.  Our fuzzer's program
(window 5, drop time 3 s, fed from a tap it then closes) reported in 9
of 9 runs before the fix, 2 of them as uid 65534, and in none of 14
after; with a 2 ms drop time it is quiet on both kernels.  ra_newskb
also keeps skb->dev without a reference; this patch leaves it alone.
Reproducer available on request.

 net/xfrm/xfrm_iptfs.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013ebd..ec29fe9bb720 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1701,6 +1701,7 @@ static enum hrtimer_restart iptfs_drop_timer(struct hrtimer *me)
 	struct sk_buff *skb, *next;
 	struct list_head list;
 	struct xfrm_iptfs_data *xtfs;
+	struct net_device *dev;
 	struct xfrm_state *x;
 	u32 count;
 
@@ -1727,8 +1728,10 @@ static enum hrtimer_restart iptfs_drop_timer(struct hrtimer *me)
 
 	if (count) {
 		list_for_each_entry_safe(skb, next, &list, list) {
+			dev = skb->dev;
 			skb_list_del_init(skb);
 			iptfs_input_ordered(x, skb);
+			dev_put(dev);
 		}
 	}
 
@@ -1749,6 +1752,7 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 {
 	struct list_head freelist, list;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct net_device *dev;
 	struct sk_buff *next;
 
 	/* Fast path for no reorder window. */
@@ -1763,18 +1767,28 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 	INIT_LIST_HEAD(&list);
 	INIT_LIST_HEAD(&freelist);
 
+	/* A packet saved in the window can be processed after its device is
+	 * unregistered, so hold the device until the packet is processed or
+	 * freed.
+	 */
+	dev_hold(skb->dev);
+
 	spin_lock(&xtfs->drop_lock);
 	iptfs_input_reorder(xtfs, skb, &list, &freelist);
 	spin_unlock(&xtfs->drop_lock);
 
 	list_for_each_entry_safe(skb, next, &list, list) {
+		dev = skb->dev;
 		skb_list_del_init(skb);
 		iptfs_input_ordered(x, skb);
+		dev_put(dev);
 	}
 
 	list_for_each_entry_safe(skb, next, &freelist, list) {
+		dev = skb->dev;
 		skb_list_del_init(skb);
 		kfree_skb(skb);
+		dev_put(dev);
 	}
 done:
 	/* We always have dealt with the input SKB, either we are re-using it,
@@ -2758,6 +2772,7 @@ static void iptfs_destroy_state(struct xfrm_state *x)
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
 	struct sk_buff_head list;
 	struct skb_wseq *s, *se;
+	struct net_device *dev;
 	struct sk_buff *skb;
 
 	if (!xtfs)
@@ -2779,8 +2794,11 @@ static void iptfs_destroy_state(struct xfrm_state *x)
 		kfree_skb(xtfs->ra_newskb);
 
 	for (s = xtfs->w_saved, se = s + xtfs->w_savedlen; s < se; s++) {
-		if (s->skb)
+		if (s->skb) {
+			dev = s->skb->dev;
 			kfree_skb(s->skb);
+			dev_put(dev);
+		}
 	}
 
 	kfree_sensitive(xtfs->w_saved);
-- 
2.53.0

