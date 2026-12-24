Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100962;
	b=zoCRgZLARTnustFHNKD2ao4N9IktI5f2x9xU90/WfV27MP2NAih2jdjkRUoUDXr9Jg2p
	 MhpgtqkuNzdh29wyMwcMuowxFy77K8KWjZ+RSDb7kFoL9Y8NCUH+Y0pCuM0dtOIryev9s
	 MRQyGSr8SJJPNSQ4g2qnTZG1/NLcIANUc5MWafOPyg1hxlFNo2zKFYQRc0nvVJl/kpDV0
	 EZkJWRC3LDABpoy7KPBJBGz0/v+W2JSeXmEP5BtEDWcHmtFXp32LF45nIxAwAqgo8sa5D
	 Lb/TEtUV8F5rypz2o1TxoV1BcGQw0bSsDWyBPTLze5pnvfAATl68J22bQA6ZRmr/jXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100962;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=KyNmDC9P8J64LjMSlgNL35rNa++UoOURfOtYDdJo+DE=;
	b=J5MNX9WNZ9nIOlfoQRl566tzJhLm4xVVNZMx9ZMu+eOTUqeBfZsMplISQcyl+UnhQYMx
	 HGCKh68vuSSFmz6peZ380/RL0/K8iBLQYbLjyVaBLhIhM16ttLQxt7ibZzO0s+Tz1rXmm
	 0XQrRwG51lSdBMSOjDeGACDi9IAKm6o+pAhaq4JFpz9Uy/jZZygLJG3MleAt79xQMbYm5
	 JY1x338f0z70eYTr+n/c/8XcZh9Ol86rgVDeFfZ83q3CDjNUXDRTB+knH6Hm7WwxmkVh6
	 GCT0vqrzqlbHGoct9O6miIQ5GJJ09x9xrq0L1Bf+fk0eNuPvc5J6HiWDjHULKBVDHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAAE606A324;
	Thu, 24 Dec 2026 08:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAAE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn817Q1yxrzS_HAA--.7075S6;
	Thu, 24 Dec 2026 16:29:13 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net/tls: use test_bit_acquire() in
 tls_offload_tx_resync_pending()
Date: Thu, 24 Dec 2026 08:29:04 -0000
Message-ID: <179810094456.2581819.3222112025408634918@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABn817Q1yxrzS_HAA--.7075S6
X-Coremail-Antispam: 1UD129KBjvJXoWxAw47Aw43CFyruFyDXFWrKrg_yoW5tF1rpF
	WUuFWjyw4kWF4a9ay8JFy8uryfuan2y34YgF4kuwn8urWFkFWUXFy5GrW7Aw1Du3ykJa4Y
	vrWUCa1rAFnrAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI
	8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8ZwCF04k2
	0xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUyWSrDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In tls_device_resync_tx(), after updating driver TX resync state
(such as next_seq via ->tls_dev_resync()), the core clears
TLS_TX_SYNC_SCHED with clear_bit_unlock(). On the transmit path,
drivers (nfp_net_tls_tx() and fun_tls_tx()) call
tls_offload_tx_resync_pending() before reading and updating next_seq.

tls_offload_tx_resync_pending() currently does:

  ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
  smp_mb__after_atomic();

However, smp_mb__after_atomic() is only defined after a
non-value-returning atomic RMW operation, whereas test_bit() is a
plain load. On MIPS configurations with CONFIG_WEAK_ORDERING and
without CONFIG_WEAK_REORDERING_BEYOND_LLSC (such as Octeon, SB1, and
BMIPS), __smp_mb__after_atomic() expands to smp_llsc_mb(), which is
empty because LL/SC instructions already imply a barrier there. Since
test_bit() does not execute LL/SC, no hardware barrier is emitted
between observing TLS_TX_SYNC_SCHED cleared and loading next_seq,
allowing a driver to observe a stale next_seq and trigger spurious
software fallback or duplicate resync requests.

Replace test_bit() + smp_mb__after_atomic() with test_bit_acquire(),
which directly pairs with clear_bit_unlock() in
tls_device_resync_tx(), enforces acquire ordering against both later
loads and stores across all architectures (emitting a full barrier on
affected MIPS configs, ldar on arm64, and fence r,rw on riscv64),
and avoids weakening the barrier to load-load only.

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 and by cross-compiling both callers
(drivers/net/ethernet/netronome/nfp/nfp_net_common.o and
drivers/net/ethernet/fungible/funeth/funeth_tx.o) for arm64 and
riscv64 SMP (arm64 replaces ldr + dmb ish with ldar; riscv64 emits
fence r,rw). Not tested on MIPS or NIC hardware. AI assistance was
used for review triage and drafting.

Fixes: 50180074099f ("net/tls: add kernel-driven resync mechanism for TX")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Use test_bit_acquire() instead of smp_rmb() (as suggested in review)
  so the reader properly pairs with clear_bit_unlock() without
  weakening load->store ordering on arm64/powerpc/riscv.
- Fix the function name in the subject (tls_offload_tx_resync_pending)
  and add Fixes tag, MIPS impact analysis, and pairing comment.
- Cross-compiled both in-tree callers (nfp and funeth) on arm64 and
  riscv64.

Link: https://lore.kernel.org/netdev/179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn/

 include/net/tls.h | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/include/net/tls.h b/include/net/tls.h
index 660d86c9a..1df534117 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -493,11 +493,9 @@ tls_offload_rx_resync_set_type(struct sock *sk, enum tls_offload_sync_type type)
 static inline bool tls_offload_tx_resync_pending(struct sock *sk)
 {
 	struct tls_context *tls_ctx = tls_get_ctx(sk);
-	bool ret;
 
-	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
-	smp_mb__after_atomic();
-	return ret;
+	/* Pairs with clear_bit_unlock() in tls_device_resync_tx(). */
+	return test_bit_acquire(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
 }
 
 struct sk_buff *tls_encrypt_skb(struct sk_buff *skb);

