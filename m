Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181429;
	b=gEg1uAXG1Om3gAhsTVO0tohFPJ+NLfcBc3X/dRp2t83ioR8wZ9c1dyywDVgrU2027KtK
	 yklPm+NGB308zT+qLQ9VfZOsqNJcOaZsf/2Cz63krtYvEnPzM+VPfyhmzzjfghtI8s/zJ
	 1axsRlO/zIaEukj1X8Ex49H/u0IRM5HlWOZk8Ps+/hPeKb8nXhP/2xfeOTET5mDtrlWvy
	 hBC08kIHtM/28uTA4lnRdYkPB4xEIAn/4OnUyUyy+nGxem5lOiFTdhU8FO6xM4LsgVp6t
	 TUe4Lh/54qv+zAvKPraugJR9VMi+IKo5M/x4AUvoqYtvp8r+HcYcSzgyU4johuLcJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
	b=W1GnJR7p4yIpbjPGnYk5Bx6v6S2KRPcodl+iNcXv5WrQDxlpFzaGZf/6Fzi7ZGsiYGWa
	 Z1jchIGIbmu0pumANX1wnHvB5XTyOF4uzTv9/tRsU04BG5N/NY/9hAU+XWGABwJwUNodU
	 O9Z9CMpVXtmQwJnqYQyc8dbzxWvNmyBv4XWnZ+87IbuCWHM7wigekZXRd7nn7N7gS6wsR
	 psKstMT9zsn13pmE8iYqsu6Ww4/1YpFAAG1rB4BEdct47Kg79NB8RLyzjUCP1/mY7lQIp
	 4ixzaGqmsdbOe7IqjUmfPzUZ2/7tCcmf/U22rVXl1Arv4oE3QU0bROgtO4OOxShXD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuK5nlne;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DA1606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DA1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuK5nlne
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7413192f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181428; x=1796786228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
        b=HuK5nlneByxB2l9f5xzhgqVzv0cEBPqNLzfqWzZYiGXxcm9uoLIZG3oreUeaTd+rcF
         fFp5zr00EpMgNlEYzfaIYxjRuXw64vqDdBhP60mX8bZAJcOeNMfLfsEq5QDrbEeLLkFD
         FYUOu2kZnBj+HS6/hKcIuU7uCKlQiSYTtkTx3cNyrh9Z5m8UD4+zd8P/rw23h4KWQH8t
         7ZPPvaalyEV7ninsRye6YQd9D56Q5bF951Tviq/jzSzqLRj/qdEiTsdM74PsqkOS2H67
         ABQ3lN750YSWpgiRS4M7KPXtK3YzHZBrp6Va5UA7lVUJj06VnBddpCsJRAD51l3vf21n
         I3vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181428; x=1796786228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
        b=e49RgScUZWdbqeEyyRoHFgWDFR4JcM5reybRgC68OK9BX/2WuXd5OStg5GbFqZw56H
         cfQp5oSsr/lAIBWqQ+U9fthgJSEQFW8nSQ3MNp2v6MQ46MTm/HleolN0PKFwhIz1bVn2
         NA/aX3KQozatpiP/sDuuOgbd/yWgrRkLh9wJYtMXuekGjVIwzAsbOOiau2TihASDp7N4
         3rShsMSuFxx53XJAg7LA1Lb8G+GoYlcGAJho9TR60YMtviHYU1eHLhxhbZtUKzKe5SIw
         lBEpXgQIG27q5BJ32x1DBM612FRDQdbUiDv8AvqioKvPHRuwJdLFdFMNSpbdzqYSrGxU
         mUaA==
X-Gm-Message-State: APuU4Z8pg2j+MQwMUieftbMf3d2zzryEThlXCMxcidNyhZpRAWasDDpu
	TAgW9G6cwlSBizG9oq6DY/3SfytwiDLbWDrHFBxt0t+PeAUhDrdN3OErxxoxFyllGlSo+JOK
X-Gm-Gg: AZFdTZcqiKoJGkz+psdvtRS+fv5MMkAnBFUHqgTMhK+ZWoLONM5dyM6a/NA3Gi0uyJO
	x5ILsUnhOdIh+SwCIc0xZ4GocZuYWWGBg+DIN7Lh1io+bt3FFLmrT51Kr/DPtNeXZ7SnlIh8cwx
	s4NrxXamBBiG9+jJ/KlsALzfWqiok0R11B7JHo2tEPXKdSaVEMgQQJzNfZi2P31DkWMi5Fr+CZv
	5rQhYPTsrKKIsZIU5nDSSQfelEIbjSZ+0DHXHx0TyaNhZJp9ZPfD54UONyRYKvd9Lt/yQaDuLOV
	+vEcMLrm6XUU1Rm4hafPxezK6cCoUTp7yYc4SVR93esZu7SQ8eEtdYpx3foiP9YcXU7JZYZgzVF
	wrm4fOdir2LwKlQB5S6smhoM7BoZQ4Ml5C4aZrpg5mifOJEfaBEk8tYlAoBq6G/TdQk7EnmI8PY
	1z7SFU1tIQnTY5fZRZiWcLEpbojtdb4C5ySY4k5PUcK1upwkMIUQsOafe4/xZ7qYyUM8gdyvBeC
	OTeCz0yHsW9l1UY1+kKauPmJhWQNS/kSrfZDt96CWhNRj1MFZCdq9lAseJdX8vnoY0aLV+BNItL
	uSB/Wh7h751Q5ZocW6qNe8RzVaChpD+9WYhdzYXyotLBtogN6BIHdYQu1iI=
X-Received: by 2002:a05:6000:298e:20b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4abb4c7ab74mr54036957f8f.47.1796181427624;
        Tue, 01 Dec 2026 19:17:07 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:06 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 05/13] zram: Remove PAGE_SIZE use in preprocessor conditionals
Date: Wed,  2 Dec 2026 03:16:26 +0000
Message-ID: <20261202031647.1690622-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE and PAGE_SHIFT are
not compile-time constants, so they cannot be used in #if or to size
arrays.

Turn the "#if PAGE_SIZE != 4096" is_partial_io() and the
ZRAM_PARTIAL_IO define into ordinary C conditions on PAGE_SIZE, and set
max_write_zeroes_sectors with a conditional expression instead of
#if. Size the pp_buckets array with a new NUM_PP_BUCKETS_MAX based on
PAGE_SIZE_MAX, and base ZRAM_FLAG_SHIFT on PAGE_SHIFT_MAX so that the
flag bits do not overlap the size bits for any page size.

The compiler still folds the conditions when the page size is fixed, so
there is no functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/zram/zram_drv.c | 20 ++++++--------------
 drivers/block/zram/zram_drv.h |  2 +-
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..11a2341a0764 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -209,18 +209,10 @@ static bool zram_can_store_page(struct zram *zram)
 	return !zram->limit_pages || alloced_pages <= zram->limit_pages;
 }
 
-#if PAGE_SIZE != 4096
 static inline bool is_partial_io(struct bio_vec *bvec)
 {
-	return bvec->bv_len != PAGE_SIZE;
+	return PAGE_SIZE != 4096 && bvec->bv_len != PAGE_SIZE;
 }
-#define ZRAM_PARTIAL_IO		1
-#else
-static inline bool is_partial_io(struct bio_vec *bvec)
-{
-	return false;
-}
-#endif
 
 #if defined CONFIG_ZRAM_WRITEBACK || defined CONFIG_ZRAM_MULTI_COMP
 struct zram_pp_slot {
@@ -234,9 +226,10 @@ struct zram_pp_slot {
  */
 #define PP_BUCKET_SIZE_RANGE	64
 #define NUM_PP_BUCKETS		((PAGE_SIZE / PP_BUCKET_SIZE_RANGE) + 1)
+#define NUM_PP_BUCKETS_MAX	((PAGE_SIZE_MAX / PP_BUCKET_SIZE_RANGE) + 1)
 
 struct zram_pp_ctl {
-	struct list_head	pp_buckets[NUM_PP_BUCKETS];
+	struct list_head	pp_buckets[NUM_PP_BUCKETS_MAX];
 };
 
 static struct zram_pp_ctl *init_pp_ctl(void)
@@ -1519,7 +1512,7 @@ static int read_from_bdev(struct zram *zram, struct page *page,
 {
 	atomic64_inc(&zram->stats.bd_reads);
 	if (!parent) {
-		if (WARN_ON_ONCE(!IS_ENABLED(ZRAM_PARTIAL_IO)))
+		if (WARN_ON_ONCE(PAGE_SIZE == 4096))
 			return -EIO;
 		return read_from_bdev_sync(zram, page, index, blk_idx);
 	}
@@ -3078,9 +3071,8 @@ static int zram_add(void)
 		 * aligned to physical block size.  So we can't ensure that all
 		 * discarded logical blocks are zeroed.
 		 */
-#if ZRAM_LOGICAL_BLOCK_SIZE == PAGE_SIZE
-		.max_write_zeroes_sectors	= UINT_MAX,
-#endif
+		.max_write_zeroes_sectors	=
+			ZRAM_LOGICAL_BLOCK_SIZE == PAGE_SIZE ? UINT_MAX : 0,
 		.features			= BLK_FEAT_STABLE_WRITES |
 						  BLK_FEAT_SYNCHRONOUS,
 	};
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 7a55d751417e..b92d81fafd3f 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -37,7 +37,7 @@
  *
  * We use BUILD_BUG_ON() to make sure that zram pageflags don't overflow.
  */
-#define ZRAM_FLAG_SHIFT (PAGE_SHIFT + 1)
+#define ZRAM_FLAG_SHIFT (PAGE_SHIFT_MAX + 1)
 
 /* Only 2 bits are allowed for comp priority index */
 #define ZRAM_COMP_PRIORITY_MASK	0x3
