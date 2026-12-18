Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617431;
	b=2jAFMqzOSG5k8brBhRFT5Td2hDXnfZ++HlQ14hEln9wKbn84QlNDxl82c7PtU/cguQI1
	 3eqBti7j6VL1KroG/nYWCg3DoFp1qovYw2W5GgQIL/bwH3I0FW0OLpT9yHE3dG6t6ph3p
	 2sbqvXbwOObzBLLzN5jbejedaXd66SXUfkhaFj3Yg5aMtvwVLss8I52hzdJr2gL38XABE
	 AfqDxTusWyN/H1jTl3mXz8qPRTQUPYhgNSErQwnLeC99+XHutKFCdw/VPmG03iGuwpDUP
	 Wg9oHvilNZUQw2Y+1SKVEEACnnRrhl2rluqUDGhAGCe8701o8mbWmMpH9PfMmRYLuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t27uy1kslgp4g39Frb8LBKkliLrUZiCaTIryXxy5dCA=;
	b=ObB2yInNmrHl4zmF6S08YUnGsHDty7B5/N09I/V5xeK+Fq0sMPLvYIqArHeVsu3pc5/I
	 SGaEi0pRlv9MNCPjPaECSk2pH2bQ9ZqH+gesDvIC1oFUT31tFOlku2AO61SEZN4Szcg7d
	 QIRH5hei3cWv31VLQOPW6lx4WgLson0v/qwI+JHYl9njRpavDYp0vBc6yqH+hrFG+1VMf
	 mYXHsWu7eYr6sK4U9iwoFJUn4n0sOrjlikcROhsrXyoJ3auR4Gy9sY+QroR1ESclGA9VU
	 jze6jIGVDLzhM2Ct0eIRATuY78G8OAII/gu0ir1uh3anf+lYMxKZe99U48ZoIKKOxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dtk5Le/+";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDEB606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDEB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtk5Le/+
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c649bfeb0so209293285a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617429; x=1798222229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t27uy1kslgp4g39Frb8LBKkliLrUZiCaTIryXxy5dCA=;
        b=dtk5Le/+Z5/sE6DdLO3whUCANOryqsvno9DeDXWoL9gCdBtyvW98iUetTkXT1BZVJx
         Bt/KzqsxrLeFPdJ4Kqxxk3/xh40Wgwwx4G1BEMY549Kc4jflHW9KiT284bs1f7cbiUV4
         /RVEa4sSuzKmBXOFv0KD93Nd8VnFg+8lxjVqoyGPg8vOj21LZTE3yaslO4PVwFi443/P
         tnMCIOYd2m1tuyKslFTDsVEBkyOpJvBPxfeczPtszm6cXDPP5qtIbxu3MMSvKu07FTi0
         /9bvUc6I5iDPG2SpxfsB2ccchcejwbDXov0wNP7bHJ3egi/HieGiRjMW8SsUqKASl0wh
         apuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617429; x=1798222229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t27uy1kslgp4g39Frb8LBKkliLrUZiCaTIryXxy5dCA=;
        b=TGSLzYuJlLmtmIigpMhls59w7na2iAE5Go0Nt4+SpFJV12m9mVzLxW2FEo85Bac1Is
         AZEyU9geCs31q2VMj41Bo0iv1xr5y+nZFt09kYKGRAcNZDUMy8SSYTYZIefAB2Dd/K1x
         hSqSDEBJ7QrBY23RrtagwdzftMV0VyKsKUvCmirVP2jg1KXryZIvoXP13S47UXW3giRn
         jPhoB6YV8X0joPkMIYCDzVU8R3mgKcVYoEkUSsVHtE7F+ZQoYl7XyjT/ZpplCjMZOlJP
         diM5wRVRCLPiw5449MBjRfTwsSEs/BZgXuNTzc4ctnk+zXCqb5SpaZCxkiv/oykww2hj
         yriA==
X-Forwarded-Encrypted: i=1; AL+hErHdYaEbro4GSPGMxbj66PPV2a5HXWVd/wgq34bB7DPF1Q2TUK5v0wEYX81M/F1v7aMIM8Uvx5tFJAU1A8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjnl3FxWRdJN2NysfsSmbOmZm1Z+aqjqMVgKods1Z8elbx2bd3
	BQqHSizO8qHwizNCd7IEmabmqPIMSaGfUcg6P1Zpmjl4dkbBiSvXbkvH
X-Gm-Gg: AZFdTZcupSiPJLRiiY7KfN57gUDqHeaEwzfT7fX0zrtKC4Pw0HqKeNsRCXHdcrnQZ0I
	B/KSh3CK69ycb1ONPugeBtGQ0S8bQmOYorxDFLo6BYEZjHVypfx1ZlYKmL8G7qzUz3P/gf7Cea5
	oq/T+NFRh7AiX35T1XjI5qGIbbQdS6bCJHq76NIlVmuoJJjfpbvzK+7+QlRkJxbpm2nxjjDFeBR
	DI7sNhRZvIlTRHRbtm99kP29ydvcb3qkjMKWLjuqrOLUWtNnjJnV/gG96OwWjfKCyylhEiT4OPO
	0M8vsL0lTdxccW+Xq7YR3EBs7ftLZXmbhFC37vBcSIvs4i+jyTBoXyrleF6t96EQyP1EcWOZLS3
	4PdpC+rZFbRbLX10G8Bm4bp9E8rGjQ22ZlTmHW7fTzxBHbVZYl6rS0H1KMLF8VZDGRsTalJNLf9
	9Fdg0s46O0gBONkcxk+jgm3bsld/VCZ1zbctGAooFAtsyCevoyh5eJocJL/RBIe53U3G2X/SEOy
	F1x/m4ANtn7+sG7NWE/2YegFWvVp313PJentJh6gOF4SG9hcuHSfendA8/B9nkEsNiYQ0/CjmPB
	AOAuP49Cgi2DrZBO5ss0yTWTv8NaGP02JLl66InoLs4ExMh7ssBn8UDeRJuI3Hw8wO0ZIR00Ugf
	cL/80QcPpMcYCs5JM3V3oJweJJw==
X-Received: by 2002:a05:620a:a885:10b0:949:ba11:9612 with SMTP id af79cd13be357-94f12f85a8emr868083285a.69.1797617429386;
        Fri, 18 Dec 2026 10:10:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f269cf9sm704612985a.37.2026.12.18.10.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:28 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] io_uring/zcrx: fix mmap offset collision for large ifq ids
Date: Fri, 18 Dec 2026 21:10:22 +0300
Message-ID: <20261218181023.118-2-ndokutovich@gmail.com>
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
IORING_OFF_MMAP_MASK (0xf8000000).  zcrx ifq ids are encoded from bit 16,
and ids whose bits 11..15 are non-zero ((id & 0xf800) != 0) overlap that
type mask, so mmap() of the just returned rd.mmap_offset fails with
-EINVAL or decodes as another region type (for example id 0x5000 yields
offset 0x80000000, classified as IORING_OFF_PBUF_RING).  Ids with those
bits clear, such as 0..2047 and 0x10000, already decode correctly.

Keep the existing offset layout for ids 0..2047 and encode the remaining
id bits above bit 31.  For kernel-allocated refill regions on native
32-bit kernels, cap ids at the 11-bit legacy range because the
mmap_offset handoff is unsigned long on 32-bit; compat rings on 64-bit
kernels cap ids at 0x7fffff, the largest id whose encoded byte offset
fits a 32-bit page offset in mmap2(); user-provided regions and imports
keep the full id range (they do not return a refill-region mmap offset).

Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
0x38000000 and id 2049 returns 0x38010000, both failing mmap with
-EINVAL.  With the fix id 2048 returns 0x130000000 and id 2049 returns
0x130010000, and both mmap successfully.

Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 io_uring/memmap.c | 17 ++++++++++++++---
 io_uring/memmap.h |  6 ++++++
 io_uring/zcrx.c   | 22 ++++++++++++++++++++--
 3 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 8d88fc7221af..99f9b065dbd1 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -279,9 +279,20 @@ static struct io_mapped_region *io_mmap_get_region(struct io_ring_ctx *ctx,
 		return io_pbuf_get_region(ctx, id);
 	case IORING_MAP_OFF_PARAM_REGION:
 		return &ctx->param_region;
-	case IORING_MAP_OFF_ZCRX_REGION:
-		id = (offset & ~IORING_OFF_MMAP_MASK) >> IORING_OFF_ZCRX_SHIFT;
-		return io_zcrx_get_region(ctx, id);
+	case IORING_MAP_OFF_ZCRX_REGION: {
+		u64 off = offset;
+		u64 zcrx_id;
+
+		if (off & ((1ULL << IORING_OFF_ZCRX_SHIFT) - 1))
+			return NULL;
+		zcrx_id = (off >> IORING_OFF_ZCRX_SHIFT) &
+			  IORING_OFF_ZCRX_LOW_MASK;
+		zcrx_id |= (off >> IORING_OFF_ZCRX_HIGH_SHIFT) <<
+			   IORING_OFF_ZCRX_LOW_BITS;
+		if (zcrx_id > UINT_MAX)
+			return NULL;
+		return io_zcrx_get_region(ctx, (unsigned int)zcrx_id);
+	}
 	}
 	return NULL;
 }
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..e688720b9e3b 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,12 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+#define IORING_OFF_ZCRX_HIGH_SHIFT	32
+#define IORING_OFF_ZCRX_LOW_BITS	11
+#define IORING_OFF_ZCRX_LOW_MASK	((1U << IORING_OFF_ZCRX_LOW_BITS) - 1)
+
+/* Largest zcrx ID whose encoded offset fits a 32-bit page offset (mmap2). */
+#define IORING_OFF_ZCRX_COMPAT_MAX_ID	0x7fffffU
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..a7fc7bd70b9c 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -430,7 +430,10 @@ static int io_allocate_rbuf_ring(struct io_ring_ctx *ctx,
 		return -EINVAL;
 
 	mmap_offset = IORING_MAP_OFF_ZCRX_REGION;
-	mmap_offset += (u64)id << IORING_OFF_ZCRX_SHIFT;
+	mmap_offset += (u64)(id & IORING_OFF_ZCRX_LOW_MASK) <<
+			IORING_OFF_ZCRX_SHIFT;
+	mmap_offset += (u64)(id >> IORING_OFF_ZCRX_LOW_BITS) <<
+			IORING_OFF_ZCRX_HIGH_SHIFT;
 
 	ret = io_create_region(ctx->user, &ifq->rq_region, rd, mmap_offset);
 	if (ret < 0)
@@ -829,6 +832,17 @@ static int zcrx_export(struct io_ring_ctx *ctx, struct io_zcrx_ifq *ifq,
 	return 0;
 }
 
+static u32 zcrx_id_max(struct io_ring_ctx *ctx, bool user_region)
+{
+	if (user_region)
+		return INT_MAX;
+	if (!IS_ENABLED(CONFIG_64BIT))
+		return IORING_OFF_ZCRX_LOW_MASK;
+	if (io_is_compat(ctx))
+		return IORING_OFF_ZCRX_COMPAT_MAX_ID;
+	return INT_MAX;
+}
+
 static int import_zcrx(struct io_ring_ctx *ctx,
 		       struct io_uring_zcrx_ifq_reg __user *arg,
 		       struct io_uring_zcrx_ifq_reg *reg)
@@ -1041,8 +1055,12 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 	ifq->rq.nr_entries = reg.rq_entries;
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
+		bool user_region = rd.flags & IORING_MEM_REGION_TYPE_USER;
+
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, zcrx_id_max(ctx, user_region)),
+			       GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}
-- 
2.43.0

