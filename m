Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787686;
	b=tDkT4BOhCxKCZ/PictnRsdHxZmxZdLT7DKxaT8Nwy3CfLQBkn1TQM2t5VeZEIn6R8WWs
	 Q+EjexOahvekes1nAGoKLKbNrZY2Lxe6BFgdZfBMD+2C0Ka8guyiIldEjqSV+ta6qVb7K
	 tEM+Hw6uPRoSDnXKY9CGblODjReYTCJJNvh7U0IcCYQpYyuai80IuleobCjs7lxG/Mcj3
	 nTsFUw2RhFOIA4DvyVKHpQiwTjgWIdnQB+GbCG9qkn7AlMqQNXPjtx+DrK1pPO4kdeADK
	 wFk36R6A6zM31uhCBG7PDr8Bh1rFtUbc8oejJWN65TKzzTYGqhnPgwCtc7ikwfuRq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rptzhJWaGnx7J6xpWAsVdXwDT5NTfbVysFIgaWvTKM8=;
	b=nzytepPuNEe2dyR+IDYWWOeIuBzIXFjsLYFajXp7jMrq0BsTZamk9JgaaPAu4u+u4t3w
	 JaTOHLbRG/3p5hfaevQ3x4uRj6Ih2nXVOq4VSQ1JM5TdBgl22RAPUXaOIjljr8TfZXOFY
	 7iZ0mdtEhHrxkQzeNonao/9PMLKIT7LT8NJ5v//THEJhC4iZLYNfg0Dy3SVx8Tf17vwen
	 Ycjleo88tt8XNYLdYmghbIdNfZ3IF7JQ3wr+mkWL1OLKpnyUT0RJ2gsifOpjxjvQJMxp4
	 IQ2mE0JP7rd7v1Dcqz7m/JlJlHnjnMCZLWdfv3GEm49ennNkH/Ly0lxzPaR5m4fvN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oug7/2TQ";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD32606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD32606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oug7/2TQ
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55fd7f75ff2so42009221cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787685; x=1798392485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rptzhJWaGnx7J6xpWAsVdXwDT5NTfbVysFIgaWvTKM8=;
        b=oug7/2TQWPBs5LM2SX5AUSYtQAGlPhQwO2EJ4EDeHwKjibkeujCulA62m7PswIe/hh
         Rn8ojv6Fk4bA5GyiwYs2AlZ32yE1rwez6pT3YtGyaSbeBoUwLwy+3w5tZ2HNVN8e4hin
         EtOxvv8NMnU/iYSHAWGpkJTz21Sj66jm+IohU7TuKtq8Oiw7MRUJsw1niBNg/MyZDESF
         AqM1BH5V7WIbbp7vwUtGg0K86wxb7/QllQj+uyhbZUL4odfHK8ziriNrS2RaS50RBcZT
         2uzg08ufpVaTe8ajFcf44QuY+ONiob2LCuW0KXIMpgTAFbhpHXO1qIfv6yQcatee2PMs
         q+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787685; x=1798392485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rptzhJWaGnx7J6xpWAsVdXwDT5NTfbVysFIgaWvTKM8=;
        b=dN9I6p04udWrLBxR0vdSVpeIKpLTIJcEWMLapPD6wvGgANRjxgvmVqb12U5w3dlT2E
         2Ircj1YYKLIS7eF2F2Ei5YijxniZ7/bNc8h5AvBkoZUnX85byOkiPYHB5DEWQEAE64t3
         SJNWb3GWezdK9wqoym3eBCaTBD3eIV3ecCoQHIUF3bpg8W3/E5tEEd/40lLkSb9J/Xjx
         38eUpHWUx8TmWILv3CSq03TeQT4tklqpK+DVQgiJmb90sATyANTKqr4hDyqfV3dBASYD
         U2D04M5+2jGQStgfLhmkoLaATf2QsprnaojFdu5BEXkNk+sUUH8R6eq3FF1DC81iwprR
         ogew==
X-Forwarded-Encrypted: i=1; AL+hErGxVM00cBsMWjmCpezPUhQuoBof7msh/mtf1rwEdZ8t6j03TN6E0tYDER6ExfwPtqd5WFIWD9izJeAbs9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0suR+YbtypgriPY7yDexsdNri+WJCPG03a6PtsM3MT0XhQg3n
	R42LU8E0NH41vQLhZ2WsgMO9aX9Z+RsD1JZ4sc2anBZ1o7MEr4rmwVgR
X-Gm-Gg: AZFdTZeGjGk4di6neF81JG8lZ6G6WD9diGmH2JIJfvYyvZiGVV1M1bDHnBX1ipbkop6
	O52zxsPYxVVdxTLpd5mTwZv9PF2bPJLYQmVAHNsHnQLWzQGLzwxmh5sPwepYtQw2OOkkc5YwRzD
	vhTByVX4Kr1eOW8ocFfCLT22vm814QFUM4nkXUxuDqNvwxGfo4rSqLnrC9GLt0532m8IuwPlL+W
	GyLQ8tiqIokfxw6UkZlsGJcEmAKf1qXmVZOzqkIZplLC2G4HocrBgYmuekcl9HdMFLvI5PeMEwD
	Zi2UB0dey7K/7jZrDPf4CD0sqjOBTQwGAacE7fFp4fizQiRTDJZUxL5JjgDJ2oGGBtgoOz9m93w
	KT5ASJ5nzS59oYP8CLDcefOkv+tazJ5lxFg9oGGSiU4Vk585AESTetEmaTXVY+TomTA87/c/SsX
	/sTQ4n/nPOp2sqwbtREqL31d3uqvDaa/wYNAWcXkE2v9xxjpmXzZajhnQEhO36HUYAmxf2muJ5U
	62OMAsqLnRxE20015Tih6aeOrZOfBS/T4KtOd7f5CW3nBWl32Y2azlhSJER9C7T3D/sgJSTREtQ
	trhgapuHpT7EmN6irbmK2vYO6UiPk0BVekfIdFlfnjynLRv40Ua7RnJh8JHfaShPVTB+4i5+hxG
	iJp9ezrvJkuDh+pckBGwzEYa4u3A=
X-Received: by 2002:ac8:44c4:0:b0:560:7cc9:9ea6 with SMTP id d75a77b69052e-5607cc9a11amr15813991cf.18.1797787684750;
        Sun, 20 Dec 2026 09:28:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606ff24b2esm34322371cf.1.2026.12.20.09.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:28:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] io_uring/zcrx: fix mmap offset collision for large ifq ids
Date: Sun, 20 Dec 2026 20:27:58 +0300
Message-ID: <20261220172759.35316-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220172759.35316-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
 <20261220172759.35316-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
(0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
another region type (for example id 0x5000 yields offset 0x80000000,
classified as IORING_OFF_PBUF_RING).

Only kernel-allocated refill regions need a usable mmap offset;
IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
rejected by io_region_validate_mmap() anyway.  Limit the xa_alloc() range
to IORING_ZCRX_MMAP_MAX_ID, the largest id whose encoded offset fits
below IORING_OFF_MMAP_MASK, for kernel-allocated regions and for imported
kernel-backed regions (io_region_is_user_provided()), and keep the full
31-bit range for user-backed regions.

Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
0x38000000 and id 2049 returns 0x38010000, both failing mmap with
-EINVAL.  With this fix kernel-allocated ids stop at 2047, so the
allocator fails cleanly instead of handing out an unmappable id.

Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 io_uring/memmap.c |  5 +++++
 io_uring/memmap.h |  4 ++++
 io_uring/zcrx.c   | 15 +++++++++++++--
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 8d88fc7221af..bee95ae8d401 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -299,6 +299,11 @@ static void *io_region_validate_mmap(struct io_ring_ctx *ctx,
 	return io_region_get_ptr(mr);
 }
 
+bool io_region_is_user_provided(const struct io_mapped_region *mr)
+{
+	return mr->flags & IO_REGION_F_USER_PROVIDED;
+}
+
 static void *io_uring_validate_mmap_request(struct file *file, loff_t pgoff)
 {
 	struct io_ring_ctx *ctx = file->private_data;
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..6c90cabb1a3a 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
@@ -18,6 +21,7 @@ unsigned long io_uring_get_unmapped_area(struct file *file, unsigned long addr,
 int io_uring_mmap(struct file *file, struct vm_area_struct *vma);
 
 void io_free_region(struct user_struct *user, struct io_mapped_region *mr);
+bool io_region_is_user_provided(const struct io_mapped_region *mr);
 int io_create_region(struct user_struct *user, struct io_mapped_region *mr,
 		     struct io_uring_region_desc *reg,
 		     unsigned long mmap_offset);
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..218814bc4c6f 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -863,7 +863,12 @@ static int import_zcrx(struct io_ring_ctx *ctx,
 	refcount_inc(&ifq->user_refs);
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		struct xa_limit limit = xa_limit_31b;
+
+		if (!io_region_is_user_provided(&ifq->rq_region))
+			limit.max = IORING_ZCRX_MMAP_MAX_ID;
+
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, limit, GFP_KERNEL);
 		if (ret)
 			goto err;
 	}
@@ -1041,8 +1046,14 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 	ifq->rq.nr_entries = reg.rq_entries;
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
+		struct xa_limit limit = xa_limit_31b;
+
+		/* the id of a kernel allocated region must fit the mmap offset */
+		if (!(rd.flags & IORING_MEM_REGION_TYPE_USER))
+			limit.max = IORING_ZCRX_MMAP_MAX_ID;
+
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, limit, GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}
-- 
2.43.0

