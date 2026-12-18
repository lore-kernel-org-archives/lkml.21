Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617433;
	b=bGuOd4xvcA+X/ZM3lMjXiehEmPXlq/88J1Zyz+VMMnICWLxnxGmuk6Xs9VFbQb8JUqbg
	 HoQBrr/ze+mpuPUts5Yr1n8VwkFbcir9uhLmlVzSr77/tCG/wI/MgFf626VUDS+FuOoCq
	 22K4RTcpkUkwZw3DGXXtFF6xo+w9QH8/e5+C9z5TPWf6yRGXBFxbYCFCyKNk4THfDQLAo
	 D9lL8I01e14lgLx57CE7QeIX6epMlUN3kaVF/+Ce1dofO/L54y1Mvp2ekJZOzTle8Kq5m
	 sxtHyn0wlmk7zA2jzYNmo0rCphE1IVQkLQuzo/JwIge4PrcfNpc/Tw8EERa7ELExigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
	b=kPLeHxWpgWPAqTPTucI97spdADuVTmjPZXJAjsTKizaFyeLHbb5XamNzvICrw0PSsFFh
	 iJxkW0SG/LmOdEsYEoc49l7FISq4AfEzzj2yCULKu0H52vKtErz1muQ3pzLGkX7gBI1eG
	 5MsjRgfSLDRyGII0p6CdvUzwlUontW+Ap71+qJb2KmCZN17c5n16zl+ZivmI+3cA8Y9B3
	 M3XqMI5vY+c0KmuD+8rVWNvTviUr9mswz+zoiDPHqvFDoxv8BWLrFy0yzIFrfKqB8Y1KB
	 G/Wt9uF/nFVvfRi6NV3x3w3WXt9j3WUsx2jDtKO3BF9OxBj4yP3oYszXxmGyRCbsqgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xo9WL4oO;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A76E606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A76E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xo9WL4oO
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5602618c178so23175221cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617432; x=1798222232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
        b=xo9WL4oOghc/cJ2YwC8yBoq4Kw7hSruqplbp3qsnT+mVAgRsuVJ/pGIKwx52Y0DvFG
         DHlSQDJYxV0nC5MtX/R81i++qTfQOMLPapZpqhL0Na3OuJH2FbWdLt9c3y49uE8OKYQU
         TKDEwfo/VZrTqZpj3ejnCginGTMqwRwIZLwPxMWE+FwlKoRicjNiz2BLWD4FfFmnpGbm
         WLD8WtksMbrWnErUDV1mqF3R0vR/VSS9WzdDFU9QlzZMoiy1ij+htGdCneUpHEHgHZQ9
         zAbv02N33M+1aUJemQDemQ5Z0NGOmjceq4C5Cr5HGBqDJjKNP2AtkFuzIH1ENx3AwtJO
         FWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617432; x=1798222232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
        b=fv/wsT7+Jp6iWyXjzegIvx10LPtHnLSmmr8kcKzC7wcFBLPsHQSQUQq2eZ2S0Tv4CI
         QjKRwAEZ/t0+WEYcJ9qJr8pFK0CXUnO2DIqrk+HUMK21d7yJSWp/QteSabwlgpMFnQ7t
         UZ1wx0mkT33uYDcpyt5rQMXOiN/zbm/FTotLFBiXOaAeMNxbfZNMOUISxuKm7C9djqI6
         2m3tg1TSAmkDF/YhVj+5pJ6DIRZhZcld1A4YyPvaL29GV06u6qIllXc2JA70Okanj/kl
         EMraC3QlvQ3cJyjqc5L9xC6pun9ZT4EKK0r6AG5OA5WcgMBPmM5N6kRVAgrb2VDPPwlI
         jorg==
X-Forwarded-Encrypted: i=1; AL+hErHxSYGroyZKEaap+L+c3981wXqFyl6d8VCO0mc1v2HeshHD+OXL9njSJm4aO1I7qGe6YMUSOGtUp9Kw6rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/kC2PzFywnslAARBybL38GVS/sqiPCGi1KYMiQr1dJ/XfnjhJ
	bwrmGfymhiiZE4uQ3D6vmI31CN08fzu3CSvlcwlU6jWG4/y/2JaPcoT8
X-Gm-Gg: AZFdTZcqjMDa5YYB0ueny1gctFfuTgIgOAlvxYdLIwZqdtfqdZpOZdNA5zN51+q+4dA
	rBn/UNYv/U6MTidipCpj3h7X7HTXcN86gtOqhgiNi55K93aqUW2okojZQRXdIFQMPbsmBEBKhqJ
	Tk1GLiJfwbukii50aYwNPB1XYvzwImGIeRl4ExsaKB/IVjm/GxpPyKxaeSnbp4htmlkOnmjAmyG
	mSL9fKpLAWnvNqx00U4ro0ZvrrVjT96T82u4X7l9HTdT5wJ4rF+VBvuaDDj2JTWVn1sEvy16jvT
	mXbjA7flCu2krTYZu4X38yKPr5Xbiry8cN5XppB6h1Ys/kXBaCTgZaHj6AdzTPF0zOlCyLtLpog
	6zD4+o1sPLa21aMSDJxeatum+M4g4zQwFHziXY5dYQImi7G+givcv580QFq9GsNvpI1Ziq4lvQT
	f+vo8Fl7+mHYzWUNd3QBaELRrxdwU2a+AWECXHVEUsx/LOfQtjnaiAYYsa+BZQClBykqkcT4dBC
	uGM/+JtDT9NFD5MYjm9wcV/40Ltj62V7321gRN1YgHSpMohUOf79t4NHwHYEBfrxG3wVewWYegF
	wea0+TyqpGkf+PZtrKPI7D5NyZZE+mL60bjoB87w28fywDAgl6rcRyXx2G53xd95ARkfIWLTPs/
	KGvekbvOuNQ1x8lTt8I6POKJ3Dw==
X-Received: by 2002:ac8:5f92:0:b0:560:35c5:8e1f with SMTP id d75a77b69052e-56050afc7dcmr114725721cf.75.1797617432354;
        Fri, 18 Dec 2026 10:10:32 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bdb88sm74387736d6.6.2026.12.18.10.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:32 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] io_uring/kbuf: fix mmap offset decoding for large pbuf bgids
Date: Fri, 18 Dec 2026 21:10:23 +0300
Message-ID: <20261218181023.118-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with
IORING_OFF_MMAP_MASK (0xf8000000).  PBUF_RING offsets are encoded as
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT), where the base
uses bit 31 and bgid bits 11..14 overlap the type mask.  For bgid
2048..32767 (and 34816..65535), the mask no longer matches
IORING_OFF_PBUF_RING, so mmap() of the just registered buffer ring fails
with -EINVAL; for bgid 32768..34815 the bits wrap and mmap aliases a
lower bgid.

With the preceding zcrx offset encoding fix, bit 31 is not used by any
other region type.  Detect PBUF_RING directly, validate the low zero bits
and reject high bits, and decode the 15 bgid bits stored in bits 16..30.
Reject IOU_PBUF_RING_MMAP registrations whose bgid cannot be represented
because bit 15 overlaps the base, and document the limit.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With the fix bgid 2048 and 32767 mmap successfully and
bgid 32768 registration with IOU_PBUF_RING_MMAP is rejected.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             | 14 +++++++++++---
 io_uring/memmap.h             |  4 ++++
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..520e4a4cc0d7 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be less
+ *			than 32768 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..55fe57b1eb4f 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_BGID_MASK)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 99f9b065dbd1..37efb17d2ce6 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -267,6 +267,17 @@ static struct io_mapped_region *io_mmap_get_region(struct io_ring_ctx *ctx,
 	loff_t offset = pgoff << PAGE_SHIFT;
 	unsigned int id;
 
+	if (offset & IORING_OFF_PBUF_RING) {
+		u64 off = offset;
+
+		if (off & ((1ULL << IORING_OFF_PBUF_SHIFT) - 1))
+			return NULL;
+		if (off >> 32)
+			return NULL;
+		id = (off >> IORING_OFF_PBUF_SHIFT) &
+		     IORING_OFF_PBUF_BGID_MASK;
+		return io_pbuf_get_region(ctx, id);
+	}
 
 	switch (offset & IORING_OFF_MMAP_MASK) {
 	case IORING_OFF_SQ_RING:
@@ -274,9 +285,6 @@ static struct io_mapped_region *io_mmap_get_region(struct io_ring_ctx *ctx,
 		return &ctx->ring_region;
 	case IORING_OFF_SQES:
 		return &ctx->sq_region;
-	case IORING_OFF_PBUF_RING:
-		id = (offset & ~IORING_OFF_MMAP_MASK) >> IORING_OFF_PBUF_SHIFT;
-		return io_pbuf_get_region(ctx, id);
 	case IORING_MAP_OFF_PARAM_REGION:
 		return &ctx->param_region;
 	case IORING_MAP_OFF_ZCRX_REGION: {
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index e688720b9e3b..fb7b49d227bc 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -13,6 +13,10 @@
 /* Largest zcrx ID whose encoded offset fits a 32-bit page offset (mmap2). */
 #define IORING_OFF_ZCRX_COMPAT_MAX_ID	0x7fffffU
 
+/* PBUF_RING base occupies bit 31; only 15 bgid bits can be encoded. */
+#define IORING_OFF_PBUF_BGID_BITS	15
+#define IORING_OFF_PBUF_BGID_MASK	((1U << IORING_OFF_PBUF_BGID_BITS) - 1)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

