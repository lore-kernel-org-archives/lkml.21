Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941520;
	b=SFmB55qzBaExa1NJfWw48OJa8J9EnFYo45jKUAojYBlsjsQZOnRf1vp51IaXmFcOme43
	 BMSFvBmkP0OHVvYk5JRI6Lj2mf4v0ttJGrMGCxhPQVFv7shxdj0Syk4yObOf9WtHYhQTs
	 cWIjniPfhFW1yubXoAwO1JUL/SU3Imw3dctjdps74wlszFkIs9ibQavgKR6R4EK51fiRJ
	 3s37DgfSZ25SSW7rNfvnHSURxKIAFo4XgJmKFedOLngmSXNU/tmG8WjAhNBqA6q34gXdL
	 OJveRrHNKjkul7SRRcMf1zD0I48oZfGbsDTCaUbl8RnRlfhd/H6JIi/6u65XqmmDW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
	b=FAbj5hQprKMd0adOzdE9ojKwnTZ3U4NOM1/jPtB8/Rg+pOvaWfg7COrPmEjiYo78MJuv
	 XYoyEz4ODsRx/3ge4PBmjV+SnX3mtqq51WEbI1kaVCNGgxUl0RuQRP4eecrmMGAe8mpW2
	 byiGWRWoribtpQO64KyAXR5qLs4pwWX8KO2shK9qwElwYTE8F8pBg6heBGyCQ9gf6MxGi
	 VzPuFSNnRTC8quBMyMs1DoHDHHR0pjbFrAAvazUvTyJpk0/JSvPkr4Z2MK0pcu/ClZ5Zk
	 eSVxyjxAz3Rhxv1+KyfzYSYlFbMCeQmYwC0xYzuEfr+4CfTXkK6uYyBZJXMJ9lGdMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834CC606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834CC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so676572b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941520; x=1798546320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=NP6qtj6md1f5aOoSfr8NLRT1QKKPwlK8LFaGLU7l8+jA7McTuo4SM/C4FtKyUetMiF
         MOY0LdvnJlw1zawCa97/PS5GJGUkplTwKMX0/XVYqvmLPNbNw+ThkCVqepdACu4axrG7
         IIM4ZUBPgqVe7dZpz9wKtPmW1dyECjG7h+Z5RZD8CPqkdui2fbQrh0B7p/T0tCPilCG9
         wOuEaXOPUAeRuenRucLYauBG28lLTe1g19N8NGsdbxjZ9Cxswb4eLc9TBeYk9LsLSZ5X
         QurMyHvuh3bNusjuD1EpjRlsAbc0DCSMd6BqBpgsT7pf9GEXX8rPNwpcy2hLjr24slR0
         Gf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941520; x=1798546320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=DMWS4miM52btl9S/SYJC0hgE+AHyn1ZSxfSKQc2wxTYidNIvTqy/SDSGICotPrEX9x
         v5MVm4ud3IEsyRvDTg3/CUiJVADgVd5xYodf3zinuVwmAAhL3R/8n3Nq4mhjYfYi9Vs+
         GUN38WT5sSY8DYENL71A/TMZC/Srf2KJkiMixPZIdp7+G0Uo633TSp+KG+JXvxtfjBmb
         1qpprBRLyiHtxwJrpXmv6HpXsEtiQ1h/BVVe8HytJR5BFv0B0xAQGe8sgb/frvyFSWO8
         RMxtHlC/3jrdLyIf+9pzOkjdN05KMTkjV/RaAdXfNr9wRDuRSVs+dwOLVCE1sef4bohv
         nLyQ==
X-Forwarded-Encrypted: i=1; AL+hErGzv0NKHa7cJd2rR1umxGlSgvUm593OccPKPo22dLKLjLR+qmPHbF76VI8PdvcCMcZHglkhnjiyUIaTR34=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS0UNB3/HFwE5nBWYtn3BJwgVlmm9fGAKd5HC3YsnsOwD6tFRQ
	7YB+doQdJgyqZg5mcmdkGXEHQ3r0Aia5M8BS72BWhfZMoyNRdKWuj9cK
X-Gm-Gg: AZFdTZddrqYgWHXnuXdZE99GlxoPCtpkwihhPxYuyc/HEWiwmoM9xTnZI1MRFQepeiX
	sRXvslHd5QBzhEDD3SN0ToiMppn7nRFjGkLk5qLmSFWKw5uzA49b1XY50oS4y0+a9qz6dclQGBW
	2O8yIP4pTpZMK/1X7eMuTMVwpO0a+L8q0r1lD8stg+vLivskPc6Puxzdj+A/GJ0Gznr2oR+knaf
	cI8gPa3dhyjP718EJosVOjFxRt86aeXcRI9v64JLFivH5zSF2aFQvPtFnEiN08qGqn7qtuT9X1u
	QIxlvvCufs/+bXFLRAq3+sfEolfEO61JakANvloZfja6GCazXhwtBK6uHE7gVMKRthvoTO3jRJ8
	tCyjunXY12PqamwB8z5ni/VhZUT7zw/TJ1UDkbGOq1Vxql22NHXj+z6uvan7dpiqCfUTLW67cCJ
	c35VeWDn2WefGr1nxvRXnVk8S7ninr7PsOHXzjbIqspFYv7cA3bRDaFf+o4Ld4UxfWBHuUginZX
	iiubkJD7glnv8cd+6sLoTjRYlZ3+Ih1HY1NVAXRXdHW5XwcR1GnDA+jiT3j94S+g5gwjDePAszw
	ORX17hwyOWDwEDqZbGkwAqDVN4SFTN7iP1utShXVfaw+ODA9YXaymMEVG2FFOu3ADfHbppY5UFW
	K6xjghxEWMjS7VL0I4ReU
X-Received: by 2002:a05:6a00:408e:b0:8ef:5962:8c4e with SMTP id d2e1a72fcca58-8f2749f6572mr1474913b3a.0.1797941519828;
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] block: add BLK_FEAT_NON_PERSISTENT feature flag
Date: Tue, 22 Dec 2026 20:11:45 +0800
Message-ID: <20261222121146.209419-2-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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

Block subsystems such as hibernation need to distinguish block devices
whose backing storage does not survive power loss from persistent
devices. BLK_FEAT_SYNCHRONOUS cannot be reused for this purpose because
persistent NVDIMM devices such as pmem and btt also set it.

Add BLK_FEAT_NON_PERSISTENT to queue_limits.features and a
bdev_non_persistent() helper to identify block devices whose data is
lost across power loss. Include it in BLK_FEAT_INHERIT_MASK so stacked
devices such as dm-crypt on top of a non-persistent device inherit the
property.

Set BLK_FEAT_NON_PERSISTENT on the RAM-backed and virtual drivers zram,
brd, and null_blk.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 4 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/block/brd.c b/drivers/block/brd.c
index 00cc8122068f..92b6b14f3486 100644
--- a/drivers/block/brd.c
+++ b/drivers/block/brd.c
@@ -310,7 +310,8 @@ static int brd_alloc(int i)
 		.max_discard_segments	= 1,
 		.discard_granularity	= PAGE_SIZE,
 		.features		= BLK_FEAT_SYNCHRONOUS |
-					  BLK_FEAT_NOWAIT,
+					  BLK_FEAT_NOWAIT |
+					  BLK_FEAT_NON_PERSISTENT,
 	};
 
 	brd = brd_find_or_alloc_device(i);
diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..725303c84abd 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1968,6 +1968,7 @@ static int null_add_dev(struct nullb_device *dev)
 		.physical_block_size	= dev->blocksize,
 		.max_hw_sectors		= dev->max_sectors,
 		.dma_alignment		= 1,
+		.features		= BLK_FEAT_NON_PERSISTENT,
 	};
 
 	struct nullb *nullb;
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..b2c8bf80e445 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3137,7 +3137,8 @@ static int zram_add(void)
 		.max_write_zeroes_sectors	= UINT_MAX,
 #endif
 		.features			= BLK_FEAT_STABLE_WRITES |
-						  BLK_FEAT_SYNCHRONOUS,
+						  BLK_FEAT_SYNCHRONOUS |
+						  BLK_FEAT_NON_PERSISTENT,
 	};
 	struct zram *zram;
 	int ret, device_id, cpu;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..2d9388679e1d 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -360,13 +360,16 @@ typedef unsigned int __bitwise blk_features_t;
 #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
 	((__force blk_features_t)(1u << 15))
 
+/* device does not retain data across power loss */
+#define BLK_FEAT_NON_PERSISTENT		((__force blk_features_t)(1u << 16))
+
 /*
  * Flags automatically inherited when stacking limits.
  */
 #define BLK_FEAT_INHERIT_MASK \
 	(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA | BLK_FEAT_ROTATIONAL | \
 	 BLK_FEAT_STABLE_WRITES | BLK_FEAT_ZONED | \
-	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE)
+	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE | BLK_FEAT_NON_PERSISTENT)
 
 /* internal flags in queue_limits.flags */
 typedef unsigned int __bitwise blk_flags_t;
@@ -1400,6 +1403,11 @@ static inline bool bdev_synchronous(struct block_device *bdev)
 	return bdev->bd_disk->queue->limits.features & BLK_FEAT_SYNCHRONOUS;
 }
 
+static inline bool bdev_non_persistent(struct block_device *bdev)
+{
+	return bdev->bd_disk->queue->limits.features & BLK_FEAT_NON_PERSISTENT;
+}
+
 static inline bool bdev_has_integrity_csum(struct block_device *bdev)
 {
 	struct queue_limits *lim = bdev_limits(bdev);
-- 
2.43.0

