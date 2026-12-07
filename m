Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628489;
	b=Cs5v35SV+FCTTHSJdY2YwQY8+oQ5Z1AVgnm8Kqmru/8lIgiXF+doto26VukMJCrHt5jR
	 8+U4+PATybVJ+j5Q/+gpXjESLD0oacUXRsDdO9kYmsv9SHEOpf3eZza4WQhwYvCcO6qel
	 czWo1naIayxTLX1vo+dN3hNsIStyV4d13p2IKXkdmz+c5CqwLSRXC7/2pyEVO25xPcAyY
	 Xz4dWcWqi5sdy+hz+hMF6BwaPNC9a23u4jvmbTvac8egC1YuWE+WQRvMc80O55r5YYEPq
	 QVyG5KN3OvlTxwaYEAPjz4NXsuSMlfOd2u2g3ZSUl/yRWJx+/8/6Mykefg6u3LfWmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
	b=xtyIdg050O1lfyTc3W4JAWfDLSaKFlbTdchko23/iVKzmQ9Pk4xWQrP045eA1brAwqWD
	 G8ChG0Koa0meX8/l0mz3LcuzJL5XcXOI8SFR5J5gHNEEWbh6pqXi+58maE820rcbTt3QI
	 Slj09lkPELV2HNpMuRJOZLDwOYKv0ygkBd6i4XGiy6dCg77jCVxuBclqF/c8yRwQjXssp
	 xkF4y2PTR4QQX20jt/u9X9e8YBRtIgSWQQdobD+KQVEo4kLKDkfquzF1ILEoxqnghdX3F
	 VH3hjV1o1K5MbcwwFkZGPGYTG/s9+bVyjKf/R2zE6jWCn7SY9zU8EVxcXz5f85pft7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gYDq9nwT;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851A0606A69F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851A0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gYDq9nwT
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so452580566b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628488; x=1797233288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=gYDq9nwTCzd+diX06V0/7Tpa9pUJztBUhjrDBMz4Tj+XCWRgI0lWKp7ukcD2KlyMM5
         zwFAyHlIuRYeGq65cOrjB6x2xLhS18F/Sq/AcvrlC5xocllPWA5qpyQS6KJRwjQ4aGUN
         G+dlz/r0F2ZbG/8yjat22uiEnROlWgFYgtF7dInlhqGOQW1DJsMC/B3us6A4N7+CUnnJ
         bNh2FvwLDzzUfLoo8nky17udU8gPc8MgPIt4RKKjwmFLUmHr1xk4341uu/94HaqG3e7z
         U6j7peuFwzmkYxZp+PtEO0zemZaIImErsA24TBTlj1xcIUskICbln5CqTjhy1i88TkQJ
         LBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628488; x=1797233288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=xzVFYwnM0SCT/1KCWMQfd3BMaSGT7Z5Rn5luEUnCmieoHLlZkpBxkWGoKTfqHxV8IT
         yB3fWH++H0ATAqQetMhRpH/QDSiisNrByrC0GKNsfOFvhlVfZEkK9bzVwyoHqImdpKBM
         dBhb9mFK0wclnssZTHTp6O6l6zWHWy1uUM6AjPwDLx3qhjeDSt1IzpfWnJwTOHWdGQZT
         tThJZp6l2AIAhA2q0KJ7pshCT6o4z1b1oTj+cuk/ULfBf+9rzo0JtjYayhUPNAPRQo1s
         rpZ2n7E8nkIDcV8n+/vxFBZiIgTPhst+Olh8NQJmv0QJqcjhm7KJ4LS4NFoHIDEfFiXQ
         rRgg==
X-Forwarded-Encrypted: i=1; AL+hErEffCa822pdYuKeIxj94uxQ3vgR6wIWOQZ9HjNuO6oPVdYdU94HpPZQ7lGv63yc9Vz/2c6WObySP7Shs70=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/Hxz8wu7H59ugwoLIPuoaaKVLg3t86wJhC1UJ9ArzPe/WrEx/
	lP8PA/taTrixVBFAYCS2eXY+jmJXWk/DhsWBG0k78T9xklQm+ma7eJ22KoW9jZqukw==
X-Gm-Gg: AZFdTZfnEF8wlv4BH+IvxKz99ANMItJN7wzj4jpEjXGehGM4y+Vd7NgEyB9YwJNWM40
	pVEaCeEw0sioz7TwhFw6x7zrq6omzXnPN3t2UhhtbWQ74DpIBoWMsq2eWsto2wPUdeFV2IJXQ3c
	3jIqEgvhYa1mWlvJ9mVEVtGllrlTHIUDLQICA1KZFeDe8nB8sNvhcQMyYKe6MAnkiFLvHAwXTSf
	vt9PREckRRESyvMM76dEO1EjlYzdY0ztTD/VGL1C4EH4R9Mli/a3dsk5oxj4r88N7SBlDcU7hc8
	FQxQsa2CDKMyxe8wdtpEYcNeiEAyG4h6zYpzdao0uGlhF1MNX/0qZalIPTV6ZIBWPaisiGRlsCp
	ZiUgCHkGxEBfcOBxf+PtIltr2Q8m1D5xKW5+Ro1I6ionf4QQSJvNOJhK+ZdVbc+HEcnY+7NNem1
	pGR/Ewdgpg8TIwrE/tWtnZAgIayytarJbtImjc0/skpvP/imBfrAD2odunelYuob3CWZSeFKl6z
	cEC+GbN2sGekgMKI36Qh3XoP9Ycl0NDylwgTLNhdiHSHPNuATBWKk9DOuQPv99aG76l+paEavkh
	cVeADesHf2h2yVQd7RnSZqzB9qPuR2fPXmTr52xrqqelGtW1QuY6uASwVDUOx/D4ijE61P8r9I3
	vvUm1ONueCaIs0xg2tEVynG0038Q3lEHeinroA0t2VSGZcJcX23dhnMBapXu+Qa7kYyLUh8e4mI
	7k6i5Y4pnMT/Nb89hhZLV+2ww42wAyTo8YpwLWvbH1kgpYxXRvLMHOETDziuUeGWeImB+O0GO+o
	TL+FONOfFxDxOyXUSeg0N5ab/5gI80KZKCzyruhEdTJkfKZs/0l/yWi1TpxQ1zcV7E0yc631s+m
	kuL71PmtP03CcztkTPy1EyuNF3xTFWwJDA5dzwwnx0o=
X-Received: by 2002:a17:907:d649:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c5561d30517mr90602566b.30.1796628487876;
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 08/10] wifi: ath11k: take the refill buffer lock without a second BH disable
Date: Mon,  7 Dec 2026 08:27:49 +0100
Message-ID: <20261207072751.1536114-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

The REO reap and the refill take the buffer table lock of the refill
ring once per frame with spin_lock_bh(), inside their hold of the ring
lock, which they take with spin_lock_bh() and which keeps bottom halves
off for the whole loop. Each unlock then goes through
__local_bh_enable_ip() for nothing: in a profile of bridged uplink at
900 Mbit/s (IPQ8074, one run) the instruction after that call in
ath11k_dp_rxbufs_replenish() takes 0.43 % of all samples and the one in
ath11k_dp_process_rx() 0.13 %, and __local_bh_enable_ip() itself 1.23 %
from all its callers.

Take the table lock with spin_lock() in these two loops and in the
refill's error path, which all run under the ring lock. The other holders
of the table lock still disable bottom halves themselves, and none takes
it from hard interrupt context.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index f112a6613081c..cc34161007e46 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -500,9 +500,10 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 				goto fail_free_skb;
 		}
 
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 		if (buf_id <= 0)
 			goto fail_dma_unmap;
 
@@ -527,9 +528,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_idr_remove:
-	spin_lock_bh(&rx_ring->bufs_lock);
+	spin_lock(&rx_ring->bufs_lock);
 	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock_bh(&rx_ring->bufs_lock);
+	spin_unlock(&rx_ring->bufs_lock);
 fail_dma_unmap:
 	if (!rx_ring->page_pool)
 		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
@@ -3160,17 +3161,18 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d\n",
 				    buf_id);
-			spin_unlock_bh(&rx_ring->bufs_lock);
+			spin_unlock(&rx_ring->bufs_lock);
 			continue;
 		}
 
 		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
-- 
2.53.0

