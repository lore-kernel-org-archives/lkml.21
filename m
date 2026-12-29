Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512047;
	b=U+avEtU45CIb4CUNgr8WK16X7FO6bIMEsK06eETrgMpNdIQHuwzzdoOSMgjeCKC1zyMD
	 LU20VOEa+Tgs+j3Nq9aiAkIEQ4AbBFnJb6bYMgyMN06fN35V1uQe/lg+7LnMwrZ1SxLg3
	 4O0f9MWoKxal0jdhysJti+w2uSGVOaaY4Rbvmr5ibvwkkhLR0OXn43KeET2cCUIh3GyRg
	 Pm6ZvnWXOKYDDWlXyAHnTt7MYaL6pG4tDm+eCBGVfOpejNBS0++S4jAWvMOaiOi5J/CFq
	 3JuUGaJ95DXC4gPT0WMeWTSiDcfhY/03ZkCpBqZAMeDnH2ZtQ9vaEJ2wbTzsHgHbxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512047;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jzd7Xz7r4M9ZIPbDZWDOrW2hU9UfgRw/gYXMUtnVQ5o=;
	b=idO0esxwOnA/B1A8rT1ZXuSfbOzTKqWaOI83YecZWztd/HOLRIN7Ds3eIhPPLZjGNBmm
	 gdVLpGUyvDdyA6UTkowaqY/HlmP6nBXKjF+TnzlBrSEJjsn4OwUrN7CiMDiYrTGDfjtIp
	 RURMpWPCfd62EXIFF9XHFEsgPtyti6wNf5zhxboGhif7TPItG4oM9wkPaAGNqZq21ulfh
	 l2LuGnlP4Dth5XMBPPkss8A5Ya/l/ZrCxYJV2unAFWbMjZ+4sjeCTebVCeH5pli9p5lle
	 RkXkW6MRx5TFDbE8jkjNPQISobgHeAS1xdhB2eLyGT+eQ8z2K0vtpfnGck19F89VfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439DA606A683;
	Tue, 29 Dec 2026 02:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowACX6GOeHTNr3YQeAQ--.38642S2;
	Tue, 29 Dec 2026 10:40:30 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Kevin Brace <kevinbrace@bracecomputerlab.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v3] net: via-rhine: pair full memory barriers on TX queue
 stop and wake
Date: Tue, 29 Dec 2026 02:40:30 -0000
Message-ID: <179851203060.207009.10057302332342784320@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowACX6GOeHTNr3YQeAQ--.38642S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCFy5AFW7JrWrAF18Kw47XFb_yoWrtrWkpr
	WkGFnrAF1vq39xJ3WIyF1xur4agan5KF97GryFk34furW8ArnrWF1rKrWYyw4UJr95XrWf
	ur13Aa97u398J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7Cj
	xVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7IU5khL7UUUUU==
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
  CONFIG_BQL=3Dy (avoiding back-to-back full barriers on the hot path)
  and issues smp_mb() when CONFIG_BQL=3Dn and bytes_compl is non-zero
  (every queued frame has skb->len > 0, so bytes_compl is non-zero
  whenever dirty_tx advances).

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (lost-wakeup outcome changes from Sometimes 1 6 to
Never 0 6) and by cross-compiling drivers/net/ethernet/via/via-rhine.o
with W=3D1 for arm64 and riscv64 SMP under both CONFIG_BQL=3Dy (single
dmb ish / fence rw,rw in rhine_tx()) and CONFIG_BQL=3Dn (dmb ish /
fence rw,rw emitted when bytes_compl !=3D 0). Not tested on real
via-rhine hardware. AI assistance was used for review triage and
drafting.

Fixes: 3a5a883a8a66 ("via-rhine: close SMP transmit races.")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v3:
- Replace open-coded smp_mb() + netdev_completed_queue() in rhine_tx()
  with netdev_txq_completed_mb() to avoid a redundant second full
  barrier when CONFIG_BQL=3Dy (addressed Sashiko AI review).
- Update pairing comments and re-verify arm64/riscv64 W=3D1 builds
  (CONFIG_BQL=3Dy and CONFIG_BQL=3Dn) and LKMM herd7.

Changes in v2:
- Fix the completion side as well so the race is closed when
  CONFIG_BQL=3Dn.
- Add barrier pairing comments, Fixes tag, and clean changelog.

Link: https://lore.kernel.org/netdev/179810094455.2581819.1392440142904472339=
2@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1171271681068572098=
8@otcaix.iscas.ac.cn/

 drivers/net/ethernet/via/via-rhine.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/=
via-rhine.c
index dbbbaf7f2..2580cab30 100644
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -114,6 +114,7 @@ static const int multicast_filter_limit =3D 32;
 #include <asm/irq.h>
 #include <linux/uaccess.h>
 #include <linux/dmi.h>
+#include <net/netdev_queues.h>
=20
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
@@ -1989,10 +1991,9 @@ static void rhine_tx(struct net_device *dev)
 	}
=20
 	rp->dirty_tx =3D dirty_tx;
-	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
-	smp_wmb();
-
-	netdev_completed_queue(dev, pkts_compl, bytes_compl);
+	/* Pairs with smp_mb__after_atomic() in rhine_start_tx(). */
+	netdev_txq_completed_mb(netdev_get_tx_queue(dev, 0),
+				pkts_compl, bytes_compl);
=20
 	/* cur_tx may be optimistically out-of-sync. See rhine_start_tx. */
 	if (!rhine_tx_queue_full(rp) && netif_queue_stopped(dev)) {

