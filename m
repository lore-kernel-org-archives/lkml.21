Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628483;
	b=r4CXpk9nSzXJUH2+J624muzJZfMuEf4VzNEvT+ihP+I2dhGgYlC3TV+A5nsfjU1H+zVQ
	 xbxkF3m7xhKoHPqgL9WfPMq9TbSsMTJ20bT6MI9GDBVd9SesgRiepgUW8LGXj59bbOceY
	 AYm6yIYVBfwOPBXyO7ixGR6luL8D6U0TF5UYW5iWPA0PuoXe0SNKkkt4Yhc/riEhmTDow
	 YlQyGmneI+kxN58MPdd8yDX6lumi5naaI1/vz9875CeIKgBJbkGAXITLgu5pAr1vXuow6
	 JlvtT79BUFIkpwMea0wgOCqxWF0DHNAsTl4hQx6O0p3DKvvJfzpFzXraPKVcl0oykaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=;
	b=ojB9g0SJ2sGr1YgXhfDmqOnOIbghYQ13lkO9xfNFdsTcK+DBr38WGaYbwJApVo/RHMRL
	 95NYfPvucC0CH6RgSibAynUoLsxdKUYCVFkMr/uesaHrrWgqLVtfM/7A1gMz6+0ihgD7A
	 YKlweiekbNTIz2Pu4WMcKhuAOWObRZ+9Pbt3t8Y/U8J56UdSRqXVw/X4uWTOlKYu46gfI
	 JGrV+IhqEKmE9+JQ26mPNy1IqocLUtQ+JoletIYSoy1eu7K0qJSaaHreJzz65K+gFQ/Dm
	 QzQB09DF77Lf9HrheB15a1YFuMmwN9Zo3K6MhHlxCDFF2oaeRckjhKShwktP5NJ8u4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PV4xB8+k;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEA6606A690
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEA6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PV4xB8+k
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55435ba668so181021566b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628482; x=1797233282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=;
        b=PV4xB8+kf8mbyZpSPhc6tCPqs44O8q1jU7PkwS74wn9KFXyb8WiCS5IqK7ONGXUYZS
         UMilOqoozsgzOukvOpnCpWEW/DaKx+OmQFcxLxZ/zSoZ01+zdJ2O2bKeWvwgWuLulW4J
         W9UQFKX8LbV3pB2n8U7eIgs0JF4aNx16xMiihRfBr0RttpQyt+jiINRkN0UmkQfEKaFU
         GibpsVRAyRGTPTiwIxzbgW633xKu0QfIr/FxJFytYOuocxy9jjTJiGzIKKh+San4/Xos
         VduLkCbvyax7FMQDuFhurbf8LO5CO88Cwdqsbvj8Kek6GNDyq0ZwQnumYYDYf3xaQVQj
         PHSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628482; x=1797233282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=;
        b=wMwtytXb3nqqR7WbJvmiFXfeMgY59DH2Y3pQOGs7KwrDYd3m3gdHmqUSh6U3UYYAZS
         A/BQLgu3GLFQBI6ZZDsbGhefQzwyPnmt12k9EV8Vrk+YlBSgZ/k2CATKR4jgj54Usdu+
         +y3AoUaXEPKDKoOYBKVp+K0RxO81CPwl22rBC0X7ko0wRRVSDLEJ4GBmqeXWjUNXdLAQ
         ghRdkH1O1jF01ZGz8hT1GmWDH04LGYHeXnZPPgA3VS82lEsx9XQ77XRsOj7trIrT7j15
         mG8qq73OAP2p6+QtO+9ff2BDfmfkzftVFRIp59vCtdTRTMUFfuBjBXyKYlszRem0ecis
         /+kw==
X-Forwarded-Encrypted: i=1; AL+hErHqa3FTQ9TmXywtxw7bQLMQGLoDGRSE4ke9HmDCQagVbJ6NgqlVdOzdDfAOOkRkz7tJSCrJanYL9d3Zfec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8E3U6bkiYkZ8lBKlZzyzhJ/wVXbudUyZQ3lHdDDsNJlEb9RI+
	fmrPJe03AA5X0CxVg9cVf8hHZ2ZChI7R3KJC1CrPTMke04219kda/7946E50/J5yGg==
X-Gm-Gg: AZFdTZd67Gl3rKHf1dR4wriGLgKzE7pvdMH2SIKAoLUOFXNkof+TqRCdg0uqsCSWgHd
	T0Q36+m4uyO7xL4cvpKOyGtJ/2LgrKr1LMgZ9sfmrn7dcT84FlljF/rbbgp9EwgJduE8TEY0y9e
	TjZaYkKAf/g0g01Li4eENG2pfS9th8STJioIvm8zwkaaYserbwUK9g2w1Cax0YC2IMKajd6Qs1y
	C6NHOu3UnpssFuTqRbDfsxDtApTTasgfpvJoL96bFMq/pOQseNxgBOLr1ZbskU4sq9Fs93D5rGA
	EjXfy+bS58DFUVqrO1abdBq2p486fJasv+LTQS1BYiYNGLLkhN5k4Y1lz00Kkr8fkel7cVCiwJS
	UZIVrKd9y5vzRcK0phay+NQV8u1z90Ze4o0CErYCeDavmg+G++TU5mxdbqlY0AJ7mTmJx/kjmDx
	FBcghOBvh0BepWfJrtl55sc/y3ELl63tWS74KH6a3JOInwejPHWdiWkPvP3+S9KU+Kiv8MhfELK
	yt8yiPB7glv0p+jHFUBcrOkg+QBdWsHVkzYnoDWl7EKC/EMjVsqnIYP/YybVlyHkT1lJnX0oKWz
	SJZsw/HR2eL/FQym0u2Q+dY6DDl987kXHIagSG7WNAwAO7A6xLsBUSEa1CUKz3/kKEugIi3tNpw
	VbBcDD2RaoRypR0jjE5/gcalEMCEelJkihFgHih0wcxTv2mSfNhuS4s0ZnRNf3spXP83QOZB5F+
	wccSZPDpsSO10bCzYCwesMqq143uNwJNpOgS0T4RqDSloe1mMClfNQb/k/vBUDN1jPxMpFV25gf
	K4pEMAmt6UzdWIuh2zdpMP5QQC0W6+W1+ntorgC/if4aE7GcR0h/npCU3c5nHuyQnupC1Ljbroz
	U5gbJKI3I3I9ClZPGDExIGZ1n5bDQjqBGriZ8GukoDs=
X-Received: by 2002:a17:907:73c2:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c5261ecb316mr549913866b.5.1796628481948;
        Sun, 06 Dec 2026 23:28:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:01 -0800 (PST)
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
Subject: [PATCH ath-next v2 05/10] wifi: ath11k: sync a cached ring's new entries once per head read
Date: Mon,  7 Dec 2026 08:27:46 +0100
Message-ID: <20261207072751.1536114-6-julius@bairaktaris.de>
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

The REO destination and TX completion rings are cacheable on the chips
with alloc_cacheable_memory (IPQ8074, IPQ6018, QCN9074, IPQ5018). The CPU
takes each entry from the device with a dma_sync_single_for_cpu() of its
32 bytes when the entry before it is handed out, and prefetches it then.
That is a call into the DMA layer and a cache invalidation with its
barrier for every frame received and every frame completed, and a
prefetch issued a few dozen instructions before the load: in a profile
of bridged downlink at 900 Mbit/s (IPQ8074, one run) the instruction
after the first load of a completion entry in
ath11k_dp_tx_completion_handler() takes 0.70 % of all samples.

Invalidate the entries where they become the CPU's, when a read of the
head pointer moves cached_hp: the whole range from the old head to the
new one, in one call or two where it wraps, in access_begin and in
ath11k_hal_srng_dst_num_free(), the two places that move it. An entry is
read only below cached_hp, so each is invalidated once after the device
wrote it, and a line the CPU loaded earlier, by a prefetch or
speculatively, is discarded before its entries are read: the guarantee
the per-entry sync gave. The range is clamped to the ring. Prefetch the
entries two cache lines ahead, which may run past the head: such a line
is discarded again when the head exposes it.

ath11k_hal_srng_dst_num_free() now reads the head with READ_ONCE() and
orders the entry reads after it with dma_rmb(), as access_begin does.
Rings in coherent memory are not touched.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/hal.c | 86 ++++++++++++++++++---------
 1 file changed, 57 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/hal.c b/drivers/net/wireless/ath/ath11k/hal.c
index 98bd9e3f0aae9..e5c35647a1367 100644
--- a/drivers/net/wireless/ath/ath11k/hal.c
+++ b/drivers/net/wireless/ath/ath11k/hal.c
@@ -627,34 +627,54 @@ u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng)
 	return NULL;
 }
 
-static u32 *ath11k_hal_srng_dst_peek_with_dma(struct ath11k_base *ab,
-					      struct hal_srng *srng, dma_addr_t *paddr)
+/*
+ * Hands the CPU the entries of a cached destination ring from word @from up
+ * to word @to, which the head pointer the caller just read shows the device
+ * has written. Every entry the ring hands out passes through here once, after
+ * the head pointer that exposed it was read, so a line of the ring that the
+ * CPU loaded before, by a prefetch or speculatively, is discarded before it is
+ * read. The range is clamped to the ring, whatever the head pointer holds.
+ */
+static void ath11k_hal_srng_dst_sync(struct ath11k_base *ab,
+				     struct hal_srng *srng, u32 from, u32 to)
 {
-	lockdep_assert_held(&srng->lock);
+	u32 size = srng->ring_size;
 
-	if (srng->u.dst_ring.tp != srng->u.dst_ring.cached_hp) {
-		*paddr = srng->ring_base_paddr +
-			  sizeof(*srng->ring_base_vaddr) * srng->u.dst_ring.tp;
-		return srng->ring_base_vaddr + srng->u.dst_ring.tp;
-	}
+	if (!(srng->flags & HAL_SRNG_FLAGS_CACHED) || from >= size)
+		return;
 
-	return NULL;
+	to = min(to, size);
+	if (to < from) {
+		dma_sync_single_for_cpu(ab->dev, srng->ring_base_paddr +
+					from * sizeof(u32),
+					(size - from) * sizeof(u32),
+					DMA_FROM_DEVICE);
+		from = 0;
+	}
+	if (to > from)
+		dma_sync_single_for_cpu(ab->dev, srng->ring_base_paddr +
+					from * sizeof(u32),
+					(to - from) * sizeof(u32),
+					DMA_FROM_DEVICE);
 }
 
-static void ath11k_hal_srng_prefetch_desc(struct ath11k_base *ab,
-					  struct hal_srng *srng)
+/*
+ * Starts the load of the entries @lines cache lines past word @tp of a cached
+ * ring. A line past the head pointer is discarded again by
+ * ath11k_hal_srng_dst_sync() before its entries are read.
+ */
+static void ath11k_hal_srng_dst_prefetch(struct hal_srng *srng, u32 tp,
+					 u32 lines)
 {
-	dma_addr_t desc_paddr;
-	u32 *desc;
+	u32 ahead = tp + lines * L1_CACHE_BYTES / sizeof(u32);
 
-	/* prefetch only if desc is available */
-	desc = ath11k_hal_srng_dst_peek_with_dma(ab, srng, &desc_paddr);
-	if (likely(desc)) {
-		dma_sync_single_for_cpu(ab->dev, desc_paddr,
-					(srng->entry_size * sizeof(u32)),
-					DMA_FROM_DEVICE);
-		prefetch(desc);
-	}
+	if (!(srng->flags & HAL_SRNG_FLAGS_CACHED))
+		return;
+
+	if (ahead >= srng->ring_size)
+		ahead -= srng->ring_size;
+	if (ahead < srng->ring_size)
+		prefetch(srng->ring_base_vaddr + ahead);
 }
 
 u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
@@ -675,9 +695,7 @@ u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
 	if (srng->u.dst_ring.tp == srng->ring_size)
 		srng->u.dst_ring.tp = 0;
 
-	/* Try to prefetch the next descriptor in the ring */
-	if (srng->flags & HAL_SRNG_FLAGS_CACHED)
-		ath11k_hal_srng_prefetch_desc(ab, srng);
+	ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 2);
 
 	return desc;
 }
@@ -692,8 +710,15 @@ int ath11k_hal_srng_dst_num_free(struct ath11k_base *ab, struct hal_srng *srng,
 	tp = srng->u.dst_ring.tp;
 
 	if (sync_hw_ptr) {
-		hp = *srng->u.dst_ring.hp_addr;
-		srng->u.dst_ring.cached_hp = hp;
+		hp = READ_ONCE(*srng->u.dst_ring.hp_addr);
+		if (hp != srng->u.dst_ring.cached_hp) {
+			u32 old = srng->u.dst_ring.cached_hp;
+
+			srng->u.dst_ring.cached_hp = hp;
+			/* the entries are read after the head pointer */
+			dma_rmb();
+			ath11k_hal_srng_dst_sync(ab, srng, old, hp);
+		}
 	} else {
 		hp = srng->u.dst_ring.cached_hp;
 	}
@@ -835,16 +860,19 @@ void ath11k_hal_srng_access_begin(struct ath11k_base *ab, struct hal_srng *srng)
 		hp = READ_ONCE(*srng->u.dst_ring.hp_addr);
 
 		if (hp != srng->u.dst_ring.cached_hp) {
+			u32 old = srng->u.dst_ring.cached_hp;
+
 			srng->u.dst_ring.cached_hp = hp;
 			/* Make sure descriptor is read after the head
 			 * pointer.
 			 */
 			dma_rmb();
+			ath11k_hal_srng_dst_sync(ab, srng, old, hp);
 		}
 
-		/* Try to prefetch the next descriptor in the ring */
-		if (srng->flags & HAL_SRNG_FLAGS_CACHED)
-			ath11k_hal_srng_prefetch_desc(ab, srng);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 0);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 1);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 2);
 	}
 }
 
-- 
2.53.0

