Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963421;
	b=G9hcSQdfzVVzeEnI+3M9UVApaQV9k7NHBtA8zMQI1PM/EWNWwfJ0vEYXXP/5v1qAQN1z
	 4UqHRTX9p/LB8eMsVMKWcphq6tAmhUztC3kmduMOblSxVedIXdQiW1nxOzTLpz4IlrJ4G
	 1mgX2JXdsPFZttHLEJ1uFkcLTVsqUSL94oEdkASBM2PVQ+goE9gdPVxSV710+lRPkx6gM
	 rdyrpi/tBgP0ib7tyLLPlULrSGG8VR88k3sT9grYu0t3FlmcLQkrso5/4Fg2VRKTCbQ3y
	 SYEoPNuGRADmCyEYCdcOS+4LDKLXmhv5HfXKbzMszudEh4DXZd5CVI7kEgepIb9l/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
	b=B53TMrKTRPm6Y2zWPTyU2sMmTd83QHOxDEMMydPe5E8albTXjSeO9kYq7hXRE5kYacUl
	 4h8MI6Puu/OeQakSkkPMtThG+9BG29cgnByt9xTn8l7NlcQ4VZ2PPtAIkaxjV5Nt2KPjv
	 99qVchNZ8guYVearf45o3raS1CFP+598jcDYZqTvICrdkaI2KTLqlLkR8qu+wCe6M41Nx
	 Y+Qc79g7KsXNOcYnigEK7EPvKiV/tT54sPhNJVCefs17vJ+8YHqItVGpMK75jLrzvCqJh
	 3+pKmsrmBiDDar4Rod6AKQHasZMQhR/yCjv0QpJJ7pznYjjSgjG6rT3xY54MwqngmCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B707606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B707606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56036ab118dso12400461cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963420; x=1798568220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=sOLHVBezy+uJbm1Xo0bM+e3qwKsoeCSVDCtRI3OEgIiCFmcE/IDArjp//Lh2DkydmD
         vk5TkPkUDLCHzlH1jiDzEeced6My4R+FlgAlj2Wdt2VzFkvLF8eBE1Ipxryxz+u/bdyr
         I7nobRlcefJf2b3vQAD1MnwWcaX6GUGp+zeCota5uB+PDmtN0NNDEByNPtJDkcWlIGjQ
         gzu/cEAt8cbZDNvgNQoiMg365ESXdJIC56ZJ5AepbdljGQttMK882411XDF0cOaoTJ8B
         tka8PAX4iZnXBwB+1FhRZqgrC89Ob7I57ajAalEIccyIWTinvsf2tyn6J9LUcAPFIppu
         PN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963420; x=1798568220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=ZXwENFSneBpGvX4cn2am8xHQnNP7FeUmv03na3Q27viZ1KCoF2HL11yZRxVdts/FOY
         QuisdBVzQOFuSMe75LyuGM2ng5tvsTz+025K71JbbBVCXhbu31+fpremncpZ0bPbeMOt
         J9N1NHmVowuOy+0ZcduBevoB5B2Bg1ZoI9XPnJd242/oHi69z2MA99/+xNA/Hz4kDi6J
         NMsU6Cedhx0Igpo1HPAVpsibXi6YCV488HubrOy0WCV+1wFnMerSWjiPVM/191ZkW+nm
         6hhVkNgHC7ze4a9HniMJf80Qk6aaJiMzggCCmhD8gJAEi28gWBvq0txgc5u0Fi1d5Dwp
         L1Iw==
X-Forwarded-Encrypted: i=1; AL+hErGUGD/rphX0EHP2g3n6BHXPWNyiJ0kp/mcWMiaeMLWAlwPFEOvmIO8lvp36tDBx3hEjuqVl2lZ8DkXKlUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+oRFl5M61pYBH7cSjBVDYO4uaC45a/NhJzc64ykPEeqTAWmA+
	pf1xH/rlVLKkicf5T94OuqYN4dpVkelGZcSbGbUIfjpjeeE9cHPv63bh
X-Gm-Gg: AZFdTZd3FXYV6h7JqLG9R2XhvrawyJPbk9t0SgLw4nN3hMm//nENukDWqOTa2NgzEoM
	tLQLxeVIbFJNyWB3bmxd+FgoylAAV7U6KIJJFn4YN1FLVuQNxtqMZZ31LULzQSaRQpaEKvbvsbg
	32yC0M0pHhsXAdFr4AZzUdd0C7lqZR4GJJuikog7xJnU6U9MAfodV8nXaNE+co5blnCKnWJbvIC
	flBMEzy/e/JZ4blxN7c0f0QNeZkIT10KOpQOGWeG36ImgxoFYpu5CS8VXdSS/cHjVJbUACkkfZv
	PuNuQ3e9XOqaLQGE/yo0KGGBKjaZHGZRbqRRkbd5sY1dG+h0wM0RtrMZfW9c/NdVMXtn6Gy1gmg
	zWPaxkwc5WfQ1wIaiq/5ocRl1R4PJAClfN92uvis0C6rlI5wGC+hUH2rR8eY/fFv5BAdVCXHjI3
	auAoiaqDw+LJKXNxIRioUXBg9j0gtONECTvGcIqiTzQTXj2WiR79xPj8l7qr5O7/gRscPxQrWmF
	Y8JnnIJqIDtbmmsoN0oukRHCn3kp1e6re+LL1SJr84OG1vA3HuNfLgfqd/vDVXyrDXSdt+SXFeo
	vl1t4bGTLGyqNqFd9lJ7z4H1BHKhr6QGUrKa9KLhH6+2d8dpoVZ2qq57p/ZSlL3LlEwmenmn9Cg
	Ur8O1cCcAwqNb+pqHWV782cZ8FQ==
X-Received: by 2002:a05:622a:552:b0:55c:6ef2:7103 with SMTP id d75a77b69052e-5608f49e0b8mr45209101cf.39.1797963420380;
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm62796751cf.17.2026.12.22.10.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] io_uring/zcrx: fix mmap offset collision for large ifq ids
Date: Tue, 22 Dec 2026 21:16:54 +0300
Message-ID: <20261222181655.5280-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
References: <20261222181655.5280-1-ndokutovich@gmail.com>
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
rejected by io_region_validate_mmap() anyway.  Still, limit xa_alloc()
unconditionally to IORING_ZCRX_MMAP_MAX_ID (2047), the largest id in the
contiguous range whose encoded offset fits below IORING_OFF_MMAP_MASK,
instead of special-casing user-backed regions.

Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
0x38000000 and id 2049 returns 0x38010000, both failing mmap with
-EINVAL.  With this fix zcrx ids stop at 2047, so the allocator fails
cleanly instead of handing out an unmappable id.

Suggested-by: Pavel Begunkov <asml.silence@gmail.com>
Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 io_uring/memmap.h | 3 +++
 io_uring/zcrx.c   | 6 ++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..e90cbc04ef96 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..da841b7e56eb 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -863,7 +863,8 @@ static int import_zcrx(struct io_ring_ctx *ctx,
 	refcount_inc(&ifq->user_refs);
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto err;
 	}
@@ -1042,7 +1043,8 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}
-- 
2.43.0

