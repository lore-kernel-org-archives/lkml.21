Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728272;
	b=qxOMc4QnQxkD0hc0cyg7NcARcuqKgCMt3LsB9Fy7fLWk6Uu1pe+i59KRTGLkDs0RPvf4
	 N/bcrUtv/FIZyPDq/hEdcyEK6bXRxcyJmdvjT0JlbwwICRhqvLF2VMchQPR8P9h4kTK/x
	 au77EDVOssYGslLVTB9mH0X0DFARJmnzw9zh08PyIPP/MasAP3dyGzYayCT62PHnnHllh
	 77vf4PJsIw7DG2HSNaSeUcQqCsufm0ICykwf58AWSdfSeNsW2tdyf/PKSpXxSMaV+qDUi
	 LIixvVJLfgvheAD4Vi2EMXPXv59E8xfx8vaeB9ulU6E9uT76oRXs+WuVElyuuTqmtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728272;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=oCq4KQiWcfi5yFblVqZNFb3+nM2oQiKpRVeK06FFRoA=;
	b=eMcUDGOWGZ+nNGRqcqvkUUI3Np2gHF1G8Goz5rkXnG5Uqel5QKaELFkUfCWOKU2QjvMN
	 SLQlqUWVkhtmxfs68qma3yNYcFzbuiXL3pgir2M7C6w8bA3awHT+odvYOyvnATy0QBCWB
	 HXecpgVm3R/YN4zPtwipx203KPqvfTjwCXwrI+CvcxcSfRwqajJrtR55CjvMvDavs4P4I
	 yNsU5A/lfTEsv3wR3OOgB4qgpmbd0VtMthbayhxjgtzdTfqMClDXqMzODu7OQO5fUYPFa
	 eUEE4xT4QduT2vmqZQ8zJEktz3TTHRnKTA4gk3/LcTtqnsOMl8r3ZPDbPZiq7vCwE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C9B606A31F;
	Thu, 31 Dec 2026 14:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABnV5A6ajZrl4A4AA--.24624S3;
	Thu, 31 Dec 2026 22:44:10 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: romieu@fr.zoreil.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: hdanton@sina.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v5] net: sis190: fix lost TX queue wakeup between xmit and
 completion
Date: Thu, 31 Dec 2026 14:44:10 -0000
Message-ID: <179872825012.3164963.4075560631934696169@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABnV5A6ajZrl4A4AA--.24624S3
X-Coremail-Antispam: 1UD129KBjvJXoW3GFW3Jw48tFyUCF47KF48Zwb_yoWDJrW8pF
	W8Ga98Ar4vqan3Zw4xtF47WFyFgas3Wry3Crs5C3yrZw15Kr1j9FyIkaySqr47CrWku348
	Xr4Fyrsru34UJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUtVW8ZwCY02Avz4vE14v_Xryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUyHGHUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

sis190_start_xmit() and sis190_tx_interrupt() run concurrently
without a shared lock and coordinate TX queue stop/wake and ring
slot reuse through tp->cur_tx, tp->dirty_tx, and the queue XOFF bit.
Three issues in this handshake can stall TX until dev_watchdog fires
sis190_tx_timeout() or corrupt the TX ring on a false wakeup:

1. Stale queue_stopped snapshot in sis190_tx_interrupt() (reachable
   even under sequential consistency):
   sis190_tx_interrupt() computes queue_stopped = (pending ==
   NUM_TX_DESC) before reclaiming descriptors. If the ring holds
   NUM_TX_DESC - 1 entries when sis190_tx_interrupt() starts,
   queue_stopped is false. While the reclaim loop runs,
   sis190_start_xmit() can queue one more frame, reach NUM_TX_DESC,
   call netif_stop_queue(dev), re-read the unchanged tp->dirty_tx,
   and leave the queue stopped. When sis190_tx_interrupt() then
   publishes tp->dirty_tx, queue_stopped is false so it skips
   netif_wake_queue(dev).

2. Missing store-load ordering on the stop/wake handshake:
   In sis190_start_xmit(), smp_rmb() after netif_stop_queue(dev)
   does not order the XOFF store before re-reading tp->dirty_tx on
   weakly ordered architectures (arm64, powerpc, riscv). Once
   sis190_tx_interrupt() replaces the stale snapshot with a
   post-reclaim netif_queue_stopped(dev) check, smp_mb() is also
   required after publishing tp->dirty_tx to order that store before
   checking XOFF.

3. No entry ring-full guard or acquire/release slot-reuse ordering:
   As documented in include/net/netdev_queues.h, lockless queue
   waking does not prevent a delayed netif_wake_queue() from waking
   a ring that was concurrently refilled. Because sis190_start_xmit()
   only checks desc->status & OWNbit at entry, a false wakeup when
   the NIC has cleared OWNbit on an unreclaimed slot can overwrite
   tp->Tx_skbuff[entry] (leaking the skb and DMA mapping) and break
   the (tp->cur_tx - NUM_TX_DESC) == dirty_tx equality test; if
   OWNbit is still set, that branch calls netif_stop_queue(dev)
   without a barrier or re-check. In addition, advertising reclaimed
   slots via tp->dirty_tx must use release/acquire ordering so
   sis190_unmap_tx_skb()'s memset(desc, 0) and Tx_skbuff[entry] =
   NULL complete before sis190_start_xmit() reads desc->status or
   reuses the slot.

Fix the handshake on both sides:
- In sis190_tx_interrupt(), drop the pre-reclaim queue_stopped
  snapshot, read tp->cur_tx with READ_ONCE(), publish tp->dirty_tx
  with smp_store_release() (ordering descriptor and Tx_skbuff
  cleanup before making slots visible), issue smp_mb(), and wake
  the queue if netif_queue_stopped(dev) and
  (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC.
- Add sis190_tx_avail() using smp_load_acquire(&tp->dirty_tx) and
  use netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp), 1, 1)
  both at the start of sis190_start_xmit() (logging the ring-full
  race per Documentation/networking/driver.rst and returning
  NETDEV_TX_BUSY before touching Tx_skbuff[] or desc->status) and
  after advancing tp->cur_tx with WRITE_ONCE(). Reword the OWNbit
  check message to reflect a descriptor/index mismatch rather than
  a full ring.

Pre-existing issues noted by Sashiko review in unrelated paths
(cur_tx release/acquire ordering, tx_timeout, remove_one,
rx_interrupt dma_rmb(), dma_map_single() failure handling, and
half-duplex descriptor status updates) are intentionally left out
of this fix.

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58: slot-reuse stale OWNbit changes from Sometimes 1 3 (v4)
to Never 0 3 (v5), Tx_skbuff clobber from Sometimes 1 2 (v4) to
Never 0 2 (v5), and stop/wake handshake Never 0 5 (v5). Disassembly
of the isolated barrier helpers confirmed stlr/dmb ish/ldar on
arm64 and fence rw,w / fence rw,rw / fence r,rw on riscv64.
Full sis190.o cross-compile was not re-run for v5; not tested on
real sis190 hardware.
AI assistance was used for review triage and drafting.

Fixes: 890e8d0a3ded ("[PATCH] sis190: resurrection")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v5:
- Publish tp->dirty_tx with smp_store_release() (keeping smp_mb()
  after it) and read it with smp_load_acquire() in sis190_tx_avail()
  so slot cleanup (memset(desc, 0) and Tx_skbuff[entry] = NULL) is
  ordered before sis190_start_xmit() reads desc->status or reuses
  the slot (addressed Sashiko AI review on v4).
- Move the "BUG! Tx Ring full when queue awake!" log to the entry
  netif_subqueue_maybe_stop() guard per Documentation/networking/driver.rst
  and reword the OWNbit branch to report a descriptor/index mismatch.

Changes in v4:
- Add sis190_tx_avail() and an entry netif_subqueue_maybe_stop()
  check in sis190_start_xmit() so lockless false wakeups on a full
  ring return NETDEV_TX_BUSY cleanly instead of overwriting
  unreclaimed Tx_skbuff[] entries or hitting the unprotected OWNbit
  stop branch.
- Use netif_subqueue_maybe_stop() on the post-xmit stop path as well
  and mark lockless tp->cur_tx / tp->dirty_tx accesses in the
  handshake with READ_ONCE()/WRITE_ONCE().
- Clarify the commit message to distinguish the pre-patch
  sis190_start_xmit() store-load hole from the smp_mb() needed by
  the newly added netif_queue_stopped() check in
  sis190_tx_interrupt().

Changes in v3:
- Fix the completion side in sis190_tx_interrupt() by dropping the
  stale pre-reclaim queue_stopped snapshot and checking
  netif_queue_stopped(dev) after smp_mb().

Link: https://lore.kernel.org/netdev/179851203077.207009.14027593771425007674@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn/

 drivers/net/ethernet/sis/sis190.c | 53 ++++++++++++++++++++++++---------------
 1 file changed, 33 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
index ed5276d..7df14ae 100644
--- a/drivers/net/ethernet/sis/sis190.c
+++ b/drivers/net/ethernet/sis/sis190.c
@@ -35,6 +35,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
 #include <asm/irq.h>
+#include <net/netdev_queues.h>
 
 #define PHY_MAX_ADDR		32
 #define PHY_ID_ANY		0x1f
@@ -688,15 +689,9 @@ static void sis190_tx_interrupt(struct net_device *dev,
 {
 	struct net_device_stats *stats = &dev->stats;
 	u32 pending, dirty_tx = tp->dirty_tx;
-	/*
-	 * It would not be needed if queueing was allowed to be enabled
-	 * again too early (hint: think preempt and unclocked smp systems).
-	 */
-	unsigned int queue_stopped;
 
 	smp_rmb();
-	pending = tp->cur_tx - dirty_tx;
-	queue_stopped = (pending == NUM_TX_DESC);
+	pending = READ_ONCE(tp->cur_tx) - dirty_tx;
 
 	for (; pending; pending--, dirty_tx++) {
 		unsigned int entry = dirty_tx % NUM_TX_DESC;
@@ -721,9 +716,12 @@ static void sis190_tx_interrupt(struct net_device *dev,
 	}
 
 	if (tp->dirty_tx != dirty_tx) {
-		tp->dirty_tx = dirty_tx;
-		smp_wmb();
-		if (queue_stopped)
+		/* Ensure descriptor and Tx_skbuff cleanup completes first. */
+		smp_store_release(&tp->dirty_tx, dirty_tx);
+		/* Pairs with netif_subqueue_maybe_stop() in sis190_start_xmit(). */
+		smp_mb();
+		if (netif_queue_stopped(dev) &&
+		    (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC)
 			netif_wake_queue(dev);
 	}
 }
@@ -1177,15 +1175,35 @@ static int sis190_close(struct net_device *dev)
 	return 0;
 }
 
+static u32 sis190_tx_avail(struct sis190_private *tp)
+{
+	/* Pairs with smp_store_release() in sis190_tx_interrupt(). */
+	u32 used = tp->cur_tx - smp_load_acquire(&tp->dirty_tx);
+
+	return used < NUM_TX_DESC ? NUM_TX_DESC - used : 0;
+}
+
 static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
 				     struct net_device *dev)
 {
 	struct sis190_private *tp = netdev_priv(dev);
 	void __iomem *ioaddr = tp->mmio_addr;
-	u32 len, entry, dirty_tx;
+	u32 len, entry;
 	struct TxDesc *desc;
 	dma_addr_t mapping;
 
+	/*
+	 * Lockless wakeups can race with a full ring; stop and re-check
+	 * before touching Tx_skbuff[] or the next descriptor.
+	 * Pairs with smp_mb() in sis190_tx_interrupt().
+	 */
+	if (unlikely(!netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp),
+						1, 1))) {
+		netif_err(tp, tx_err, dev,
+			  "BUG! Tx Ring full when queue awake!\n");
+		return NETDEV_TX_BUSY;
+	}
+
 	if (unlikely(skb->len < ETH_ZLEN)) {
 		if (skb_padto(skb, ETH_ZLEN)) {
 			dev->stats.tx_dropped++;
@@ -1202,7 +1220,7 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
 	if (unlikely(le32_to_cpu(desc->status) & OWNbit)) {
 		netif_stop_queue(dev);
 		netif_err(tp, tx_err, dev,
-			  "BUG! Tx Ring full when queue awake!\n");
+			  "BUG! Tx descriptor still owned by device!\n");
 		return NETDEV_TX_BUSY;
 	}
 
@@ -1233,19 +1251,14 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
 			desc->status |= cpu_to_le32(EXTEN | BSTEN); /* gigabit HD */
 	}
 
-	tp->cur_tx++;
+	WRITE_ONCE(tp->cur_tx, tp->cur_tx + 1);
 
 	smp_wmb();
 
 	SIS_W32(TxControl, 0x1a00 | CmdReset | CmdTxEnb);
 
-	dirty_tx = tp->dirty_tx;
-	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
-		netif_stop_queue(dev);
-		smp_rmb();
-		if (dirty_tx != tp->dirty_tx)
-			netif_wake_queue(dev);
-	}
+	/* Pairs with smp_mb() in sis190_tx_interrupt(). */
+	netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp), 1, 1);
 out:
 	return NETDEV_TX_OK;
 }

