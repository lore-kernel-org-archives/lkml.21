Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100954;
	b=PxxpwG/xXIuNL4CtDi9ZW5QacXzXWA3Dvm5cbV/qs7FKZg6LdZeXuEMbtiEodlVL2muJ
	 CnMm0tAr1C2k0hNfdd5O9UNWQZphaju2FxCWNvC7cGDPpZ5qYv6F20mwcJ5RY6i87N2oK
	 /koD882v69upT1uKyc50Lf2BHFEbs6goXnpV0QwH2fWV7wxhl9KISQMIzIm/hAwJnwgkY
	 LAYmV7Cs74aZ+D39qdcFcXPQE+qGFbF4BhcE6Vn0XBh+uKKVBdKT4TnWg8hrD52YGAx6d
	 PTQ6rB1eHPNM6ycqNhYR2qnHbcuEdk4TPFu0xQEtM8yvCtPdbp2elHjPwMcoFdSzPEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100954;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bEM6wbmTioobvGD7wexy+uPU0tgvn/X0n3Peah1Yfwg=;
	b=njrBPoYZkNtw336RvduHLoGUdePwFxHMwtCNFaujdLMBO5nFmH5HgfdHSTvMRW0vEcjn
	 cZ40Fs/WhsO6gRUdF0FmuQG6b0hW99/XNZwjwgex9fTQZTkxCqOVxNyc/RaeD9e3VaE6s
	 HWItUeMTNz3lh1t3hzcGWJK9D9H1iwQaesVLaG8seA54Raatj8OH0nZ0pjuGkunX9SLy7
	 tef19SCGOoykCARuthbhCnpKP80NPdNAgmO8qsLo+gTqXaii5rZKT6aiOjnFQCnsf6Ysm
	 h8JwhRh5ab1QSdu/ONleAh/9RSG1bZjY5jeEzGpff5rsgp5Kws/qHnHR135G45CXf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071A9606A31A;
	Thu, 24 Dec 2026 08:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn817Q1yxrzS_HAA--.7075S2;
	Thu, 24 Dec 2026 16:29:04 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Guo-Fu Tseng <cooldavid@cooldavid.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH net v2] net: jme: pair full memory barriers on TX queue stop and wake
Date: Thu, 24 Dec 2026 08:29:04 -0000
Message-ID: <179810094454.2581819.15035146297755516847@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABn817Q1yxrzS_HAA--.7075S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGFy3Kw45uw1UAr17Kw4fGrg_yoWrGr4kpr
	WDGa42qws7tr48G398tF4xXFy5Wa1rtas5Wrs5C3yfCw1YkFyFvFy8KFW5AFWUGr1kArWU
	CF4DZrZ5urn8JrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUyiZcUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In jme_stop_queue_if_full(), netif_stop_queue() sets
__QUEUE_STATE_DRV_XOFF via an unordered atomic bitop, followed by
smp_wmb() and a re-read of txring->nr_free. On the completion side,
jme_tx_clean_tasklet() updates txring->nr_free via the unordered
non-value-returning atomic_add() and then calls
jme_wake_queue_if_stopped(), which issues smp_wmb() before reading
netif_queue_stopped(jme->dev).

Because smp_wmb() only orders stores against later stores, neither
side orders its store before its subsequent load on weakly ordered
architectures (such as arm64, powerpc, and riscv):

  CPU0 (jme_stop_queue_if_full)        CPU1 (jme_tx_clean_tasklet)
  netif_stop_queue(dev) /* XOFF=1 */   atomic_add(cnt, &txring->nr_free)
  smp_wmb()                            smp_wmb()
  atomic_read(&txring->nr_free) == 0   netif_queue_stopped(dev) == false

If that completion retires the last in-flight descriptor, the wakeup
is lost and the TX queue stays stopped until dev_watchdog invokes
jme_tx_timeout() and resets the device. On x86, set_bit() and
atomic_add() carry LOCK prefixes, so this reordering does not occur
there.

Fix both sides of the Dekker pair:
- Place smp_mb__after_atomic() immediately after netif_stop_queue()
  in jme_stop_queue_if_full() to order setting XOFF before re-reading
  txring->nr_free.
- Replace smp_wmb() with smp_mb() in jme_wake_queue_if_stopped() to
  order the preceding atomic_add() on txring->nr_free before loading
  the stopped state in netif_queue_stopped().

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (both-sides barriers change the lost-wakeup outcome from
Sometimes to Never) and by cross-compiling drivers/net/ethernet/jme.o
for arm64 and riscv64 SMP (both barriers change from dmb ishst /
fence w,w to dmb ish / fence rw,rw). Not tested on real jme hardware.
AI assistance was used for review triage and drafting.

Fixes: 95252236e73e ("jme: JMicron Gigabit Ethernet Driver")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Fix the wake side as well (smp_wmb() -> smp_mb() in
  jme_wake_queue_if_stopped()) and move smp_mb__after_atomic()
  immediately after netif_stop_queue() in jme_stop_queue_if_full().
- Add barrier pairing comments, Fixes tag, architecture/symptom details,
  and remove non-kernel formatting from the commit message.
- Verified with arm64 and riscv64 Kbuild object builds and LKMM herd7.

Link: https://lore.kernel.org/netdev/179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn/

 drivers/net/ethernet/jme.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/jme.c b/drivers/net/ethernet/jme.c
index acb4d41f5..997127c4a 100644
--- a/drivers/net/ethernet/jme.c
+++ b/drivers/net/ethernet/jme.c
@@ -1399,7 +1399,8 @@ jme_wake_queue_if_stopped(struct jme_adapter *jme)
 {
 	struct jme_ring *txring = &(jme->txring[0]);
 
-	smp_wmb();
+	/* Pairs with smp_mb__after_atomic() in jme_stop_queue_if_full(). */
+	smp_mb();
 	if (unlikely(netif_queue_stopped(jme->dev) &&
 	atomic_read(&txring->nr_free) >= (jme->tx_wake_threshold))) {
 		netif_info(jme, tx_done, jme->dev, "TX Queue Waked\n");
@@ -2171,8 +2172,9 @@ jme_stop_queue_if_full(struct jme_adapter *jme)
 	smp_wmb();
 	if (unlikely(atomic_read(&txring->nr_free) < (MAX_SKB_FRAGS+2))) {
 		netif_stop_queue(jme->dev);
+		/* Pairs with smp_mb() in jme_wake_queue_if_stopped(). */
+		smp_mb__after_atomic();
 		netif_info(jme, tx_queued, jme->dev, "TX Queue Paused\n");
-		smp_wmb();
 		if (atomic_read(&txring->nr_free)
 			>= (jme->tx_wake_threshold)) {
 			netif_wake_queue(jme->dev);

