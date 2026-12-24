Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100956;
	b=PNHKxlvKmWd0nmcZPIKiag6fs8UepOK2RtFfd+FRVMPXKK9zS9m4NRhHR2k1W85juqZy
	 gjBITvYlx27z+yApsoHFax5YAQDlq54nasMYgj7voTlZTkZL4FAk6+RZUttjr5uYRSo2p
	 cKmnfIG2p8tFhQpGuMjuNcmXRexlXHLYXx4NUGxxkbc5KD0HEywLu2iLLCfUvBkA/8r6F
	 RnjArq+46qghXtJcEv6Yv+yc6xdyaIJmisSF46nOhTkIFsiti+0+09AqyFUbF76BPHpKY
	 P0zBASwejKJ2//VQ5yl8gD0GdLozGVdp7Upkf3nRij2Z8KArHdQEH75Cdrq95+pBDIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1FFU0iLrm11ESk930c134i9K64UVroJM6qwpJcQ7e/E=;
	b=XJp5IaIGKoFovLw9V6wYARf7alDnBR98PAMGKVhbj+lkxO/DfcEVA+90hV04KqyFXHxV
	 PV+xX+32CjnDmDQOsehCG09LIQ4EQqzUGN4k7EMQTrUBDLFVqiS+i+MSUl4QrUq4fLvop
	 jTqK+HVuZI7ftDuGLZEFXKHxCzZ0kknUnPuKxtAznNmRrJCCijejJzy7rnrzRljjJ2eNz
	 0YeQHDJYp+ZZN2ubZ3oV+9q0iCoX8c4bsrJsEQdIPASs7fpCHlMNDmyREmws3k2rsGTkR
	 wiHWBscWSpFDd5CPH4GFuN4BwX1ZUe7uyqD3ubW6U3Ioh/yT6UXpulHnm1ToWHZv4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B95606A327;
	Thu, 24 Dec 2026 08:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn817Q1yxrzS_HAA--.7075S4;
	Thu, 24 Dec 2026 16:29:08 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Francois Romieu <romieu@fr.zoreil.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Hillf Danton <hdanton@sina.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v3] net: sis190: fix lost TX queue wakeup between xmit and
 completion
Date: Thu, 24 Dec 2026 08:29:04 -0000
Message-ID: <179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABn817Q1yxrzS_HAA--.7075S4
X-Coremail-Antispam: 1UD129KBjvJXoWxuF45Zr15tr1Uur4ktrW8JFb_yoW7JrWrpF
	WkJa4qvr1kXanYvw4xtF47JFWaga93Gr93CrZ5C3yFyw1Ykr1Uury0kay3Wr47CFWkWay8
	Zr45Aws7Z34DJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r1q6r43MxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07bIFxUUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

sis190_start_xmit() and sis190_tx_interrupt() run concurrently
without a shared lock and coordinate TX queue stop/wake through
tp->cur_tx, tp->dirty_tx, and the queue XOFF bit. Two defects in
this handshake can leave the TX queue permanently stopped until
dev_watchdog fires sis190_tx_timeout() and resets the device:

1. Stale queue_stopped snapshot in sis190_tx_interrupt() (reachable
   even under sequential consistency):
   sis190_tx_interrupt() computes queue_stopped = (pending ==
   NUM_TX_DESC) before reclaiming descriptors. If the ring holds
   NUM_TX_DESC - 1 entries when sis190_tx_interrupt() starts,
   queue_stopped is false. While the reclaim loop runs,
   sis190_start_xmit() can submit one more frame, reach NUM_TX_DESC,
   call netif_stop_queue(dev), re-read the still-unchanged
   tp->dirty_tx, and leave the queue stopped. When
   sis190_tx_interrupt() then publishes the advanced tp->dirty_tx,
   queue_stopped is false so it skips netif_wake_queue(dev). Future
   completions see pending < NUM_TX_DESC, so queue_stopped never
   becomes true again.

2. Missing store-load ordering on both sides:
   sis190_start_xmit() follows netif_stop_queue(dev) with smp_rmb()
   before re-reading tp->dirty_tx, which does not order the XOFF
   store before the tp->dirty_tx load on weakly ordered architectures
   (arm64, powerpc, riscv). On the completion side, smp_wmb() after
   publishing tp->dirty_tx does not order that store before checking
   netif_queue_stopped(dev).

Fix both sides:
- In sis190_tx_interrupt(), remove the pre-reclaim queue_stopped
  snapshot; after updating tp->dirty_tx, issue smp_mb() and wake the
  queue if netif_queue_stopped(dev) and
  (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC.
- In sis190_start_xmit(), replace smp_rmb() after netif_stop_queue()
  with smp_mb__after_atomic() to pair with smp_mb() in
  sis190_tx_interrupt().

Checking (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC preserves
the guard against waking a ring that was concurrently refilled.

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (lost-wakeup outcome changes from Sometimes to Never) and
by cross-compiling drivers/net/ethernet/sis/sis190.o for arm64 and
riscv64 SMP (disassembly confirms dmb ishld/dmb ishst -> dmb ish and
fence r,r/fence w,w -> fence rw,rw on both sides). Not tested on
real sis190 hardware. AI assistance was used for review triage and
drafting.

Fixes: 890e8d0a3ded ("[PATCH] sis190: resurrection")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v3:
- Fix the completion side in sis190_tx_interrupt() as well: drop the
  stale pre-reclaim queue_stopped snapshot, replace smp_wmb() with
  smp_mb(), and re-check netif_queue_stopped(dev) and available ring
  space after publishing tp->dirty_tx.
- Add barrier pairing comments and full SC + weak-memory analysis.
- Start a new thread per netdev guidelines and verify with arm64 and
  riscv64 Kbuild builds plus LKMM herd7.

Link: https://lore.kernel.org/netdev/179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn/

 drivers/net/ethernet/sis/sis190.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
index ed5276d49..6fcc48f18 100644
--- a/drivers/net/ethernet/sis/sis190.c
+++ b/drivers/net/ethernet/sis/sis190.c
@@ -688,15 +688,9 @@ static void sis190_tx_interrupt(struct net_device *dev,
 {
 	struct net_device_stats *stats = &dev->stats;
 	u32 pending, dirty_tx = tp->dirty_tx;
-	/*
-	 * It would not be needed if queueing was allowed to be enabled
-	 * again too early (hint: think preempt and unclocked smp systems).
-	 */
-	unsigned int queue_stopped;
 
 	smp_rmb();
 	pending = tp->cur_tx - dirty_tx;
-	queue_stopped = (pending == NUM_TX_DESC);
 
 	for (; pending; pending--, dirty_tx++) {
 		unsigned int entry = dirty_tx % NUM_TX_DESC;
@@ -722,8 +716,10 @@ static void sis190_tx_interrupt(struct net_device *dev,
 
 	if (tp->dirty_tx != dirty_tx) {
 		tp->dirty_tx = dirty_tx;
-		smp_wmb();
-		if (queue_stopped)
+		/* Pairs with smp_mb__after_atomic() in sis190_start_xmit(). */
+		smp_mb();
+		if (netif_queue_stopped(dev) &&
+		    (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC)
 			netif_wake_queue(dev);
 	}
 }
@@ -1242,7 +1238,8 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
 	dirty_tx = tp->dirty_tx;
 	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
 		netif_stop_queue(dev);
-		smp_rmb();
+		/* Pairs with smp_mb() in sis190_tx_interrupt(). */
+		smp_mb__after_atomic();
 		if (dirty_tx != tp->dirty_tx)
 			netif_wake_queue(dev);
 	}

