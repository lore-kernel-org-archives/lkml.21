Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512047;
	b=gdrc5dG6R06awOr3g2tvblCg2lJ4aTom1DoUvl0s0nmwBNpeRhKZ4MVKOKQBUL95zhSk
	 bauBqbSQRlR+SSHMMWRZd1KivqFqubb+4bNHeo3fW365tlfq7WBwxIehp54bbN/5JTn2Q
	 H695fq7GwBzI7OwIuDslnTaot9VPxW0oBcjPnsQskODDCGyvR+RT/XKmbYhC2lT0ke3bM
	 f+X4iPeZcc+y2mgrrr2JHK/zoTH1xpnKVcGRnUHrrYlJVhCVTkOMcp+52j7c6JgS1TQTp
	 B4kG/ySrUTiyspvJ4AmwmlxkFnVYjtMGF0gYIDy1amWYvjYLZ8eNwAHLVGFZUraXI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512047;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/5ZKYxGFS7EgkmirjP1ekPE1j4TpkdMsoLPIhBvD0sQ=;
	b=LTIa4zoJ3JeWGzM+tPzUJ45w8BZaZrQ4FfBkLbKCoBn6mWzDfA+nLZMBmLskUVCYP1Dx
	 Tc7ELjnKf3y/SPCZQP1Yf/URnxUpKssQsZ/emAV7Eclw5M2R7F9W1c3W35sW92cStx2Jy
	 NlvoHbcPYnvRX0eZx2XLeQ8iqlXLZVrgXRAI8B/07NwQTxQj4+7rhXf55ug90o3NXJGSy
	 AJOcAQUdd8BYhY8/vDehgJPOSN4Q9fagswbqmAnX+VaZXvEuue9Cp0d+rcd2AqyOjL/HF
	 WrrS08f+XUY062K1h5eo1nTcAcqoqtMowIM10Dx47865Xyoo6GmkKkTpyrL/WxL0Lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1E0606A682;
	Tue, 29 Dec 2026 02:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1E0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAD3R2OeHTNr44QeAQ--.38111S2;
	Tue, 29 Dec 2026 10:40:30 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Francois Romieu <romieu@fr.zoreil.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Hillf Danton <hdanton@sina.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v4] net: sis190: fix lost TX queue wakeup between xmit and
 completion
Date: Tue, 29 Dec 2026 02:40:30 -0000
Message-ID: <179851203077.207009.14027593771425007674@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowAD3R2OeHTNr44QeAQ--.38111S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GFW3Jw48tFyUAF1ruF4DJwb_yoW3WFykpF
	W8Ga98Zw4vqan3Zw4xtF42qFyagas3Wr93Cr4fC3yFvw1akr1UuFy0kFW3Xr47CrWkW34r
	Xr4Fyrsru34UJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7Cj
	xVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7IU56T5tUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

sis190_start_xmit() and sis190_tx_interrupt() run concurrently
without a shared lock and coordinate TX queue stop/wake through
tp->cur_tx, tp->dirty_tx, and the queue XOFF bit. Three issues in
this handshake can stall TX until dev_watchdog fires
sis190_tx_timeout() or corrupt the TX ring on a false wakeup:

1. Stale queue_stopped snapshot in sis190_tx_interrupt() (reachable
   even under sequential consistency):
   sis190_tx_interrupt() computes queue_stopped =3D (pending =3D=3D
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

3. No entry ring-full guard against lockless false wakeups:
   As documented in include/net/netdev_queues.h, lockless queue
   waking does not prevent a delayed netif_wake_queue() from waking
   a ring that was concurrently refilled. Because sis190_start_xmit()
   only checks desc->status & OWNbit at entry, a false wakeup when
   the NIC has cleared OWNbit on an unreclaimed slot can overwrite
   tp->Tx_skbuff[entry] (leaking the skb and DMA mapping) and break
   the (tp->cur_tx - NUM_TX_DESC) =3D=3D dirty_tx equality test; if
   OWNbit is still set, that branch calls netif_stop_queue(dev)
   without a barrier or re-check.

Fix the handshake on both sides:
- In sis190_tx_interrupt(), drop the pre-reclaim queue_stopped
  snapshot, mark lockless tp->cur_tx and tp->dirty_tx accesses with
  READ_ONCE()/WRITE_ONCE(), issue smp_mb() after publishing
  tp->dirty_tx, and wake the queue if netif_queue_stopped(dev) and
  (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC.
- Add sis190_tx_avail() and use netif_subqueue_maybe_stop(dev, 0,
  sis190_tx_avail(tp), 1, 1) (which performs stop,
  smp_mb__after_atomic(), and re-check) both at the start of
  sis190_start_xmit() (returning NETDEV_TX_BUSY before touching
  Tx_skbuff[] or desc->status) and after advancing tp->cur_tx with
  WRITE_ONCE().

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (main stop/wake changes from Sometimes 2 7 to Never 0 8;
entry false-wakeup stop/wake gives Never 0 6) and by cross-compiling
drivers/net/ethernet/sis/sis190.o with W=3D1 for arm64 and riscv64 SMP
(disassembly confirms dmb ish / fence rw,rw on both stop paths and
the completion wake path). Not tested on real sis190 hardware.
AI assistance was used for review triage and drafting.

Fixes: 890e8d0a3ded ("[PATCH] sis190: resurrection")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v4:
- Add sis190_tx_avail() and an entry netif_subqueue_maybe_stop()
  check in sis190_start_xmit() so lockless false wakeups on a full
  ring return NETDEV_TX_BUSY cleanly instead of overwriting
  unreclaimed Tx_skbuff[] entries or hitting the unprotected OWNbit
  stop branch (addressed Sashiko AI review).
- Use netif_subqueue_maybe_stop() on the post-xmit stop path as well
  and mark all lockless tp->cur_tx / tp->dirty_tx accesses in the
  handshake with READ_ONCE()/WRITE_ONCE().
- Clarify the commit message to distinguish the pre-patch
  sis190_start_xmit() store-load hole from the smp_mb() needed by
  the newly added netif_queue_stopped() check in
  sis190_tx_interrupt().

Changes in v3:
- Fix the completion side in sis190_tx_interrupt() by dropping the
  stale pre-reclaim queue_stopped snapshot and checking
  netif_queue_stopped(dev) after smp_mb().

Link: https://lore.kernel.org/netdev/179810094455.2581819.8787085895799823873=
@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179790806013.1290947.7903106532099804083=
@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1650924786462437855=
@otcaix.iscas.ac.cn/

 drivers/net/ethernet/sis/sis190.c | 46 +++++++++++++++++++++++--------------=
--
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis=
190.c
index ed5276d49..29a2b9405 100644
--- a/drivers/net/ethernet/sis/sis190.c
+++ b/drivers/net/ethernet/sis/sis190.c
@@ -35,6 +35,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
 #include <asm/irq.h>
+#include <net/netdev_queues.h>
=20
 #define PHY_MAX_ADDR		32
 #define PHY_ID_ANY		0x1f
@@ -688,15 +689,9 @@ static void sis190_tx_interrupt(struct net_device *dev,
 {
 	struct net_device_stats *stats =3D &dev->stats;
 	u32 pending, dirty_tx =3D tp->dirty_tx;
-	/*
-	 * It would not be needed if queueing was allowed to be enabled
-	 * again too early (hint: think preempt and unclocked smp systems).
-	 */
-	unsigned int queue_stopped;
=20
 	smp_rmb();
-	pending =3D tp->cur_tx - dirty_tx;
-	queue_stopped =3D (pending =3D=3D NUM_TX_DESC);
+	pending =3D READ_ONCE(tp->cur_tx) - dirty_tx;
=20
 	for (; pending; pending--, dirty_tx++) {
 		unsigned int entry =3D dirty_tx % NUM_TX_DESC;
@@ -721,9 +716,11 @@ static void sis190_tx_interrupt(struct net_device *dev,
 	}
=20
 	if (tp->dirty_tx !=3D dirty_tx) {
-		tp->dirty_tx =3D dirty_tx;
-		smp_wmb();
-		if (queue_stopped)
+		WRITE_ONCE(tp->dirty_tx, dirty_tx);
+		/* Pairs with netif_subqueue_maybe_stop() in sis190_start_xmit(). */
+		smp_mb();
+		if (netif_queue_stopped(dev) &&
+		    (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC)
 			netif_wake_queue(dev);
 	}
 }
@@ -1177,15 +1174,31 @@ static int sis190_close(struct net_device *dev)
 	return 0;
 }
=20
+static u32 sis190_tx_avail(struct sis190_private *tp)
+{
+	u32 used =3D tp->cur_tx - READ_ONCE(tp->dirty_tx);
+
+	return used < NUM_TX_DESC ? NUM_TX_DESC - used : 0;
+}
+
 static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
 				     struct net_device *dev)
 {
 	struct sis190_private *tp =3D netdev_priv(dev);
 	void __iomem *ioaddr =3D tp->mmio_addr;
-	u32 len, entry, dirty_tx;
+	u32 len, entry;
 	struct TxDesc *desc;
 	dma_addr_t mapping;
=20
+	/*
+	 * Lockless wakeups can race with a full ring; stop and re-check
+	 * before touching Tx_skbuff[] or the next descriptor.
+	 * Pairs with smp_mb() in sis190_tx_interrupt().
+	 */
+	if (unlikely(!netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp),
+						1, 1)))
+		return NETDEV_TX_BUSY;
+
 	if (unlikely(skb->len < ETH_ZLEN)) {
 		if (skb_padto(skb, ETH_ZLEN)) {
 			dev->stats.tx_dropped++;
@@ -1233,19 +1246,14 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *=
skb,
 			desc->status |=3D cpu_to_le32(EXTEN | BSTEN); /* gigabit HD */
 	}
=20
-	tp->cur_tx++;
+	WRITE_ONCE(tp->cur_tx, tp->cur_tx + 1);
=20
 	smp_wmb();
=20
 	SIS_W32(TxControl, 0x1a00 | CmdReset | CmdTxEnb);
=20
-	dirty_tx =3D tp->dirty_tx;
-	if ((tp->cur_tx - NUM_TX_DESC) =3D=3D dirty_tx) {
-		netif_stop_queue(dev);
-		smp_rmb();
-		if (dirty_tx !=3D tp->dirty_tx)
-			netif_wake_queue(dev);
-	}
+	/* Pairs with smp_mb() in sis190_tx_interrupt(). */
+	netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp), 1, 1);
 out:
 	return NETDEV_TX_OK;
 }

