Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600505;
	b=bRz5rAfwSsC7ooYvYXXuBh5+daxT3x3PDT4pSy/zhuN68wyyQ7gjgxSRmliwqmCZB2Xo
	 nd/dizJBM08Ac2brDl5R2BktSun4iN7aobEtPOVezBg/msFH+4E9vIVseTGnxxr2xRQ2D
	 U4F0hAJDAgrGvMOHcDhop8Wk9NHVF6Eyia2sThbOJAW7EVA1ZbPJOgPBceLBvpp3L2nI3
	 1C+8vT/+w5B9pbx0ODPG8ws7NfBw9V+GjHZ92NdGEbm2iaTU/D2dFLmsaIwsLdqPC7vh8
	 z9Mg0IiazRNh2ts6AmNHEu+7aVXdCfoym+XNXE6lUWIufFwGf9qdxKFjhHNPjX17BuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600505;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9+TuOZZi4CMcMBVt7r1UozQhM+WbXeO5MF8KdbmXTn0=;
	b=HUZ9CHU4Wck9T/ZbcUw/o/UBw3c6iluMXz5Pf8Z9FkA4k/4ao4jH0Xpl34pGnzFmXlaI
	 hS3hP0Yipt/BgZl0e6jb38J4Y6ra7a3fzUBNIGi8eF0xlYrFZD7WBs8r0WwqtnRCdCznE
	 8UdIxRIfIoo6lL4Wwc3GYjpSEkSTQfu/Dxyr7RI/+BFkQ3tzki4fPvFeJuC7OxmsoxHtd
	 iCezfYF1f4Ai2Oz0OezLX/yX1NuhsHbAF3i0YuKj3MxLPmrVfbVL9WFISrnv21mqMIpRK
	 pfeUW3FHiZJEV9ZhzFHVY4ejM3NxZlK40GnoHRWbHJsnkPyUf5TLEB3Wn63IDBfPBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DFE606A31F;
	Wed, 30 Dec 2026 03:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowAC34oskdzRr0bYhAA--.5008S2;
	Wed, 30 Dec 2026 11:14:44 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH net v3] tipc: order bearer initialization before b->up publication
Date: Wed, 30 Dec 2026 03:14:44 -0000
Message-ID: <179860048441.101655.288244749553059806@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowAC34oskdzRr0bYhAA--.5008S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAr1rAr4DGw47AF4kXryrJFb_yoWrCF4Upa
	17KF1ftrWUJrZ09ws7tFZ7u34xKrWFqFW3Cr95Wa4rZws5tF93tF48Waya9a4UCr4vqa98
	Xw10g3sxCryDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Yb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7Cj
	xVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r48MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCT
	nIWIevJa73UjIFyTuYvjxUkeyIDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In tipc_enable_bearer(), m->enable_media() publishes the newly allocated
struct tipc_bearer pointer to concurrent RX paths early via RCU:
- tipc_enable_l2_media() executes rcu_assign_pointer(dev->tipc_ptr, b)
  (for Ethernet and InfiniBand media), and
- tipc_udp_enable() executes rcu_assign_pointer(ub->bearer, b).

Only after m->enable_media() returns does tipc_enable_bearer() initialize
b->identity, b->tolerance, b->min_win, b->max_win, b->domain, b->priority,
b->refcnt, the discoverer, and the monitor, before setting bit 0 of b->up
and publishing tn->bearer_list[bearer_id].

Because tipc_enable_bearer() publishes b->up using
test_and_set_bit_lock(0, &b->up) -- which provides acquire semantics
rather than release semantics -- and the early-RCU RX readers
tipc_l2_rcv_msg() and tipc_udp_recv() check b->up with plain
test_bit(0, &b->up), a weakly ordered CPU (e.g., ARM64 or RISC-V) can
observe b->up set before the bearer fields written after enable_media()
become visible, allowing tipc_rcv() to read uninitialized fields such as
b->identity.

Add smp_mb__before_atomic() before test_and_set_bit_lock(0, &b->up) in
tipc_enable_bearer() (preserving the existing lock-acquire bitop paired
with clear_bit_unlock() while adding release ordering for prior bearer
initialization) and switch tipc_l2_rcv_msg() and tipc_udp_recv() to
test_bit_acquire(0, &b->up).

Other test_bit(0, &b->up) callers do not share this early-publication
window:
- tipc_bearer_xmit_skb(), tipc_bearer_xmit(), and tipc_bearer_bc_xmit()
  obtain b via bearer_get() -> rcu_dereference(tn->bearer_list[bearer_id]),
  which is already ordered by rcu_assign_pointer(tn->bearer_list[bearer_id], b)
  after all bearer fields are initialized.
- tipc_crypto_xmit_complete() receives b from tx_ctx created along those
  same bearer_get() transmit paths.
- tipc_crypto_rcv_complete() receives b from rx_ctx created in tipc_rcv(),
  which is only reached after tipc_l2_rcv_msg() or tipc_udp_recv() has
  already executed test_bit_acquire(0, &b->up).

Discovered by static analysis (BarrierCheck) and manual code inspection of
net/tipc/.

Fixes: 0d051bf93c06 ("tipc: make bearer packet filtering generic")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v3:
- Explain the early RCU publication window via m->enable_media()
  (dev->tipc_ptr and ub->bearer) and why only tipc_l2_rcv_msg() and
  tipc_udp_recv() require test_bit_acquire() while bearer_get() / crypto
  readers are already ordered.
- Add a barrier-pairing comment above smp_mb__before_atomic() to document
  the pairing and satisfy checkpatch.pl MEMORY_BARRIER.
- Document discovery method and resend as a fresh thread per Jakub
  Kicinski's request.

 net/tipc/bearer.c    | 4 +++-
 net/tipc/udp_media.c | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
index bad8a513d91ce..c4e7f68d9b210 100644
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -395,6 +395,8 @@ static int tipc_enable_bearer(struct net *net, const char *name,
 		return -ENOMEM;
 	}
 
+	/* Pairs with test_bit_acquire() in tipc_l2_rcv_msg() and tipc_udp_recv() */
+	smp_mb__before_atomic();
 	test_and_set_bit_lock(0, &b->up);
 	rcu_assign_pointer(tn->bearer_list[bearer_id], b);
 	if (skb)
@@ -714,7 +716,7 @@ static int tipc_l2_rcv_msg(struct sk_buff *skb, struct net_device *dev,
 	rcu_read_lock();
 	b = rcu_dereference(dev->tipc_ptr) ?:
 		rcu_dereference(orig_dev->tipc_ptr);
-	if (likely(b && test_bit(0, &b->up) &&
+	if (likely(b && test_bit_acquire(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
diff --git a/net/tipc/udp_media.c b/net/tipc/udp_media.c
index 8e1961f42c493..5b1f0d92a8e11 100644
--- a/net/tipc/udp_media.c
+++ b/net/tipc/udp_media.c
@@ -384,7 +384,7 @@ static int tipc_udp_recv(struct sock *sk, struct sk_buff *skb)
 	if (!b)
 		goto out;
 
-	if (b && test_bit(0, &b->up)) {
+	if (b && test_bit_acquire(0, &b->up)) {
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(sock_net(sk), skb, b);
 		return 0;
-- 
2.43.0

