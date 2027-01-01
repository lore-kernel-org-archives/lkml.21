Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788269;
	b=iM8jXXYYHxdVOmFIiHff634EKZ+gWhalPhmhjuYMLgb/I1FxevG9bCgCXomJApLj0BM2
	 HF8fSlJ4FJK+V6/rDRqbTX8nIsFlDTR9ieNWnw8cfv94WpaEFkRqCNBBNTeK0x0Bsvbvf
	 8DG0xNY+FLfJ8MSwUAd2RHjf92ETv6go/tyLUm7PtjwjwiGsVzBSFTXFkGmQDnl52rIiP
	 9IYf3hUqytfl7ClH04TAN5iJ0Dxt4EgBdEKH8nkdEzBDEWmKwOnVBJkENJUl0i8NyJ4j7
	 DuP6Ze/5czzEven6wCtvky5FFR8MIjL3soKm9m0jxG5k5UPApOTDrBcervwh4dNRXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788269;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=y3sZAO4FbxmdY/dsDXWH/ymOh0DU84ohr/h9bTgv4jg=;
	b=bEPaa7sjHByNPn5SWBSAQ2FB4lvGVN+zi8/9OiiBVFg1SsX3l75cDBAAohlP3BnKGlkF
	 pOgvy9o5jYa5+cfAyJSI8wZipzLkL91tFQHcWjutJV2YNkOdWhgrzPBa29OZo41ChuaZz
	 rH5vXPiwP6McWZ22tQx/ksiXCkCigFQFtL4NY7uifbdTrqb4M9lrgzPKZryECtqvUeRp9
	 KAlx0mCtczwRjCY+R6R7VuKkiKNjokRcnSBg/5XHgBZNuicWF56Z2M3XeEsYovYQsquaA
	 9lQ80QqZtAOX31Hk9U7Hm1GMHl//pQHFvTbyM803ZWOug3JvpB0ZbDhQADYBR1ouPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31CC606A31F;
	Fri,  1 Jan 2027 07:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACH5j+VVDdr73uLAQ--.23831S3;
	Fri, 01 Jan 2027 15:24:05 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: kevinbrace@bracecomputerlab.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v4] net: via-rhine: pair full memory barriers on TX queue
 stop and wake
Date: Fri, 01 Jan 2027 07:24:05 -0000
Message-ID: <179878824582.2682872.4856979697644723901@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH5j+VVDdr73uLAQ--.23831S3
X-Coremail-Antispam: 1UD129KBjvJXoW3JryrtryDuF1UGFWUWrWktFb_yoW7CFyrp3
	yDGF1DAr1vq3sxt3WIyF1xur4agan5KFy7WryF9w1fZr4UJrsruF4rKrWYvw4UAr93XrWf
	uw1UAa97Xas8J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_GF4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUy3C7DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In rhine_start_tx(), netif_stop_queue() sets __QUEUE_STATE_DRV_XOFF
via set_bit(), followed by smp_rmb() and a re-check of
rhine_tx_queue_full(rp) which loads rp->dirty_tx. On the NAPI
completion side, rhine_tx() updates rp->dirty_tx, issues smp_wmb(),
calls netdev_completed_queue(), and then tests netif_queue_stopped().

Neither barrier orders its preceding store before its following load:
- smp_rmb() in rhine_start_tx() does not order the XOFF store before
  the rp->dirty_tx load on weakly ordered architectures (arm64,
  powerpc, riscv).
- smp_wmb() in rhine_tx() does not order the rp->dirty_tx store
  before the netif_queue_stopped() load on any architecture, including
  x86 TSO, when CONFIG_BQL is disabled, because
  netdev_completed_queue() is a no-op then.

This leaves a store-buffering race where rhine_start_tx() observes
the stale rp->dirty_tx and keeps the queue stopped while rhine_tx()
observes XOFF clear and skips netif_wake_queue(). If no further TX
completions arrive, TX stalls until dev_watchdog fires
rhine_tx_timeout() and resets the chip.

Fix both sides of the stop/wake handshake:
- Replace smp_rmb() with smp_mb__after_atomic() after
  netif_stop_queue() in rhine_start_tx().
- Replace smp_wmb() and netdev_completed_queue() in rhine_tx() with
  netdev_txq_completed_mb(netdev_get_tx_queue(dev, 0), pkts_compl,
  bytes_compl). This reuses the BQL completion smp_mb() when
  CONFIG_BQL=y (avoiding back-to-back full barriers on the hot path)
  and issues smp_mb() when CONFIG_BQL=n and bytes_compl is non-zero.
- Add an explicit smp_mb() fallback when pkts_compl is non-zero and
  bytes_compl is zero (for example, after TC egress vlan pop_eth
  reduces a 14-byte SOCK_RAW frame to skb->len == 0 while skb_padto()
  keeps skb->len unchanged), because netdev_txq_completed_mb() and
  netdev_tx_completed_queue() both omit smp_mb() when bytes == 0.

Pre-existing issues noted by Sashiko review in unrelated paths
(dma_map_single() failure cleanup, post-DescOwn skb dereference,
ETH_ZLEN bounce-buffer padding, ChipCmd1 locking, VLAN retry tag,
cur_tx ordering, rhine_reset_task() ordering, comments, and
READ_ONCE/WRITE_ONCE annotations) are intentionally left out of this
fix.

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58: zero-length completion batch changes from Sometimes 1 3
(v3) to Never 0 3 (v4), and main stop/wake handshake is Never 0 6
(prior v3 run).
Full via-rhine.o cross-compile was not re-run for v4; not tested on
real via-rhine hardware. AI assistance was used for review triage and
drafting.

Fixes: 3a5a883a8a66 ("via-rhine: close SMP transmit races.")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v4:
- Fall back to smp_mb() in rhine_tx() when pkts_compl != 0 and
  bytes_compl == 0, since netdev_txq_completed_mb() skips its barrier
  when bytes == 0 (addressed Sashiko AI review on v3).
- Drop the inaccurate commit-message claim that skb->len is always
  positive for queued frames.

Changes in v3:
- Replace open-coded smp_mb() + netdev_completed_queue() in rhine_tx()
  with netdev_txq_completed_mb() to avoid a redundant second full
  barrier when CONFIG_BQL=y.

Changes in v2:
- Fix the completion side as well so the race is closed when
  CONFIG_BQL=n.
- Add barrier pairing comments, Fixes tag, and clean changelog.

Link: https://lore.kernel.org/netdev/179851203060.207009.10057302332342784320@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn/

 drivers/net/ethernet/via/via-rhine.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
index dbbbaf7..3dc138d 100644
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -114,6 +114,7 @@ static const int multicast_filter_limit = 32;
 #include <asm/irq.h>
 #include <linux/uaccess.h>
 #include <linux/dmi.h>
+#include <net/netdev_queues.h>
 
 MODULE_AUTHOR("Donald Becker <becker@scyld.com>");
 MODULE_DESCRIPTION("VIA Rhine PCI Fast Ethernet driver");
@@ -1868,7 +1869,8 @@ static netdev_tx_t rhine_start_tx(struct sk_buff *skb,
 	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
 	if (rhine_tx_queue_full(rp)) {
 		netif_stop_queue(dev);
-		smp_rmb();
+		/* Pairs with netdev_txq_completed_mb() in rhine_tx(). */
+		smp_mb__after_atomic();
 		/* Rejuvenate. */
 		if (!rhine_tx_queue_full(rp))
 			netif_wake_queue(dev);
@@ -1989,10 +1991,12 @@ static void rhine_tx(struct net_device *dev)
 	}
 
 	rp->dirty_tx = dirty_tx;
-	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
-	smp_wmb();
-
-	netdev_completed_queue(dev, pkts_compl, bytes_compl);
+	/* Pairs with smp_mb__after_atomic() in rhine_start_tx(). */
+	netdev_txq_completed_mb(netdev_get_tx_queue(dev, 0),
+				pkts_compl, bytes_compl);
+	if (unlikely(pkts_compl && !bytes_compl))
+		/* netdev_txq_completed_mb() skips smp_mb() when bytes is 0. */
+		smp_mb();
 
 	/* cur_tx may be optimistically out-of-sync. See rhine_start_tx. */
 	if (!rhine_tx_queue_full(rp) && netif_queue_stopped(dev)) {

