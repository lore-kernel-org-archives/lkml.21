Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100958;
	b=2ZwuyUeB6wQhTI+gt4WCYKSq6q2T9089o0SZJHfBoGwUzqw8UcPxP8mkX2tHSIm9wORi
	 3YVfO9jWySWKGj/VpyQnvFb4LHsPjgDtV1uDn3AwdNdajVRj7bgIjUhi22JsnwI7/jprX
	 h+ru8Z9yk/t4pcrE9LQ2pi48cOx+nAlNWfD001zLC7LBlDQTGpKT+kKWud0DT2h6Z89mK
	 LpKUzDdv+LPvwsuD43exCfvmvTLg8qgSDZMqu1KE+iWy7nemyW7jXVaaKif5jyJ9aTQrv
	 sw2g5sVqDq0bIx1+MHKHV95VQ1se9OGErUAtI+abSibmqudNevNi3Sz3WYR7mH2RVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100958;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=vF0NefNTUR9AK1F5Cmpt6e4GJLp1r4LQHQQjJT1kQUM=;
	b=ia+bC9OEzt6Gv8vB1owyDqpB6BBbGfd0M2/bkY+WGWHugLIeC+o6n6VJlXBhUnSf+B1n
	 Exy525D676NcubjQy60s9J0skrb5srOkBB5q4cypppc59tZ62HJkJHr+OwTmSZ4lq6ZzH
	 lLmG2614SQnJXNUN23+5DI43x0gVoW06zMaw7pchcz2Amq5hUK9nz3nChp/Ye561s6jfF
	 Y6ihOcWKbCVd20GJZwj8+Z1FUNNrIQnwofN4ugryHkC7T6MzCtsT9i7LaE9IM57QIJIJZ
	 DxSIy5lJpUSk7GI8Qt7lkG7xFnVKjs4K+OW4I7pp6BHpAjK86nRoBYNb/CF6LPIXGFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE87606A686;
	Thu, 24 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE87606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn817Q1yxrzS_HAA--.7075S3;
	Thu, 24 Dec 2026 16:29:06 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Kevin Brace <kevinbrace@bracecomputerlab.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: via-rhine: pair full memory barriers on TX queue
 stop and wake
Date: Thu, 24 Dec 2026 08:29:04 -0000
Message-ID: <179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABn817Q1yxrzS_HAA--.7075S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJFy5KF45AFyfKF4UZw17GFg_yoWrGrWrpr
	4DGFnrAF1kJw1fJ3WIyF4xWFy5Kan5tF97GryFk34fZr1rCr47ur1rKrW5ta1UJr97XFy3
	Zw15Za97uFZxJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07bcPEhUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In rhine_start_tx(), netif_stop_queue() sets __QUEUE_STATE_DRV_XOFF
via set_bit(), followed by smp_rmb() and a re-check of
rhine_tx_queue_full(rp) which loads rp->dirty_tx. On the NAPI
completion side, rhine_tx() publishes rp->dirty_tx = dirty_tx,
issues smp_wmb(), calls netdev_completed_queue(), and then tests
netif_queue_stopped(dev).

Neither barrier orders its preceding store before its following load:
- smp_rmb() in rhine_start_tx() does not order the XOFF store before
  the rp->dirty_tx load on weakly ordered architectures (arm64,
  powerpc, riscv).
- smp_wmb() in rhine_tx() does not order the rp->dirty_tx store
  before the netif_queue_stopped() load on any architecture, including
  x86 TSO, whenever CONFIG_BQL is disabled (or bytes_compl is zero),
  because netdev_completed_queue() does not execute an smp_mb() then.

This leaves a store-buffering race where rhine_start_tx() observes
the stale rp->dirty_tx and keeps the queue stopped while rhine_tx()
observes XOFF clear and skips netif_wake_queue(). If no further TX
completions arrive, TX stalls until dev_watchdog fires
rhine_tx_timeout() and resets the chip.

Fix both sides of the stop/wake handshake:
- Replace smp_rmb() with smp_mb__after_atomic() after
  netif_stop_queue() in rhine_start_tx().
- Replace smp_wmb() with smp_mb() after storing rp->dirty_tx in
  rhine_tx().

On x86, set_bit() is already a full barrier so the stop side
generates identical code, while the completion side gains the missing
store-load ordering when CONFIG_BQL=n.

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (both-sides barriers change the lost-wakeup outcome from
Sometimes to Never) and by cross-compiling via-rhine.o for arm64
(both CONFIG_BQL=y and CONFIG_BQL=n) and riscv64 SMP (disassembly
confirms dmb ishld/dmb ishst -> dmb ish and fence r,r/fence w,w ->
fence rw,rw on both sides). Not tested on real via-rhine hardware.
AI assistance was used for review triage and drafting.

Fixes: 3a5a883a8a66 ("via-rhine: close SMP transmit races.")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Fix the completion side as well (smp_wmb() -> smp_mb() in
  rhine_tx()) so the race is closed when CONFIG_BQL=n or bytes_compl
  is zero.
- Add barrier pairing comments, Fixes tag, racing-access description,
  and clean kernel changelog formatting.
- Verified with arm64 (CONFIG_BQL=y and CONFIG_BQL=n) and riscv64
  Kbuild builds plus LKMM herd7.

Link: https://lore.kernel.org/netdev/179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn/

 drivers/net/ethernet/via/via-rhine.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
index dbbbaf7f2..9f6f43c1d 100644
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -1868,7 +1868,8 @@ static netdev_tx_t rhine_start_tx(struct sk_buff *skb,
 	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
 	if (rhine_tx_queue_full(rp)) {
 		netif_stop_queue(dev);
-		smp_rmb();
+		/* Pairs with smp_mb() in rhine_tx(). */
+		smp_mb__after_atomic();
 		/* Rejuvenate. */
 		if (!rhine_tx_queue_full(rp))
 			netif_wake_queue(dev);
@@ -1989,8 +1990,11 @@ static void rhine_tx(struct net_device *dev)
 	}
 
 	rp->dirty_tx = dirty_tx;
-	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
-	smp_wmb();
+	/*
+	 * Pity we can't rely on the nearby BQL completion implicit barrier.
+	 * Pairs with smp_mb__after_atomic() in rhine_start_tx().
+	 */
+	smp_mb();
 
 	netdev_completed_queue(dev, pkts_compl, bytes_compl);
 

