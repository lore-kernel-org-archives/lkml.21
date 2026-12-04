Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377345;
	b=mSMIUrwgz+TB5scfPMnHHHBDQbHaWlSxzkMk+Me8ROo/CbWg3QG6bA/DEEK6LZpDhbiv
	 5jxY/WbkAmcFkk+/RiCPzZumpbLuVCK0ZU6An/cFAUTREzHT/cONMy2Tn6yevoiI33Gfj
	 AZsqU9e4jULzSOrV0SWxO1G4Ppl/RVEumCkPAF2BXhnZqrJCadi/nQiUJPanWo5habPaU
	 GqhbhBypLGCXB3B+m3Gy/cJL7c7qzDVxLfT237WSEgATmDAkShxDnTEs2c3gEaBfDlWuE
	 gQiXL8PA7EAQI+JjdygWvxAo1lmRxGIfYJMJccl5mZJiHgwZFdnwDAc4DE10blmy56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b4Q7P9nSWtSpVdE8YFASLIAPrH4PII6ofmlsx0l85Yc=;
	b=fKUvfrdCqcEnWMyxdW5WsjNeX+EWb4zmIgtj1hpcoc1CoOqGStlKbV8FCCqRfA6m9A7L
	 xEhawn4+FuwuIC8eV3fDcw8DqMC18xBILJQ+5J1ZKJ3vWc4xNB/0Ryoyzl2UYBEMMKYYS
	 X9xvGfKk7SJnSEtDJPQpGC9e+TuGg7pKV6eIrW4NEt9c1Eyuqi7KBvfZUYWeRLtqsG/bc
	 i5jGMNnjUyiRX1jTjK9cqRPg0WSJm7/NEbQV1xgaX6mkj8YaoyfyUIdPvT9+nUhuJiq7q
	 p/FK4h3fLuOJI9B4rr4IEJxl+7OHYIw4ZalBDeFxZI01km7h2b7pdZtPKtgShUtRxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIR4pBsB;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B354C606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B354C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIR4pBsB
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso412493a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377344; x=1796982144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4Q7P9nSWtSpVdE8YFASLIAPrH4PII6ofmlsx0l85Yc=;
        b=FIR4pBsB0sgWi3F2jImuyqDuLANHVV/h+nUror6v3E5QJIYif+wSxZ/PF0/hnWrEk2
         6rMdw2iwCOhJ8Hmk35duxehTrzhGXRRxMl5rM9R1iqhXjH0Yg9NfETj02Xsqp5uir9L0
         ZdZllbpt5ntNrlHBz4KjLgGKoWG6LDmAoULOXE+rZtmLWgfW0XTUxjSQl5Sl2B0H2+w6
         e3dm9x5iMfjosrGqWPWlctFyv+Xv7WXheNAsbYFBbvjn0gMVZb1ItYc6zez4P/+I3hDS
         PIU/Y1JuKVEBEv5i6fCY63V14s27WyJElES1qHmSv4J7K4u8dJ99/nyew2cy0jWurvOO
         WFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377344; x=1796982144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4Q7P9nSWtSpVdE8YFASLIAPrH4PII6ofmlsx0l85Yc=;
        b=J8fGe2ETl1aPp/WOHylI7RU7xvLDo6GxGW98k7qeh6/6UaAxnrX4iTT7BR8ICc5/vL
         QYGrPNES1uStAaiFRDcRDXQC1Hq8hoVxDAZYQo8Wlqk+HwOYQNXqiRJhQlBW+1HTzlAa
         6KIZSvkEOHsZv6AzWLO7GOKV8ziizNf4Bnf9Ma8Ky3l3tTBrmXrPWA0M7/jPLD0BUyZd
         7NTfqVA8DpVhjFLYSRChHZSokWMp5u8K0Y939y11jpKT0fqR21LJqhsSFuwAZKcM0UvQ
         J6yVXCEcLL6a1aGWJXpzQp0y/DZrKu7ZOGkEishDZu8VR4iQNmkG0tMZO38tIT8DtfZ4
         0o4w==
X-Forwarded-Encrypted: i=1; AL+hErHPqmzvvqSZ5RAX2auH0aFVUNGgrPU07M3lMev4r0+0Iy4H8T/AGCbQJ8ZUme38pOltsM7DRj38EycVPk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HB6Kn3BP81r/2K98bxeytGTzk6g4zaK3JjUd9LG/sWRX9EN2V
	eIAllfN+YtYqTFCoijDiMh0sx5wB2Fj46Ay4GXF5PCZ3bQ6A96AgCg1L
X-Gm-Gg: AZFdTZc63mwYPI914a901+vc1tOI/tGfeRC9SNvbMqdHWMZJ03klNfeLbGlTpYr8WXJ
	pxReSYK3j/6AiKrna57Jf5eTeisAWPNlmEkxf4ZJlLfszZVZ4fyvK42hKEtpLQS6tMtK+CUgyad
	wcV3CCVZBET4mKj0DMfzX6qiPbuvzamzU+nMiaMG8iGIkU1ztSCPhQqM4yutRGC4CHsGxIUs/Fs
	afqk+z//Akb1FAbNjMFL0GBK9QUJk6uRS1e67OMbOBtNJNtrFPZOl8oQsndy6pqxRqw73SmF1Bn
	SL5EkVtNkXjScimWpC1Zksxzf1Yn4Ti9D+ulFu37X1iwu/TocyT7jdKNZzLRUl2T3ylZsz002EQ
	UJCpCFr3DYZbKB7TD7UW4bjxfRINJ+p/ptD2tcNzZ1VidtF8MT/Aug3HqkxD4SKLf0umMbj3FzI
	NU1wlNeFODGeELiPPuQQtZT2ZUg6Y3ZFKhWehYq7/AGVkrCcdQpCqvMEmgCJMsxV2jpKtcIVOqS
	l4f6xjShVb58PTTrztqxBRjkFLuVDbwPrKF1UMUwHjm1rRwWf4ZRFdVlgNR8sXzkzZ80rQF6PbY
	vXwKJI1//pLbnYwhXoSe9ATv3NYjzsQ/cKMfjHwLIuxOw52e5LPqFN39vRT3iojF3VhCQVX2rWB
	fvHntJYYheiQbRwIJ9ICWqDPHFg==
X-Received: by 2002:a17:90b:554e:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3b5e0697a1bmr1144429a91.39.1796377343513;
        Fri, 04 Dec 2026 01:42:23 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm3085900a91.10.2026.12.04.01.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:42:22 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rnull: reject device size overflow
Date: Fri,  4 Dec 2026 17:42:13 +0800
Message-ID: <20261204094213.2149164-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The configfs size attribute accepts any u64 value in MiB.
NullBlkDevice::new() converts it to a count of 512-byte sectors with
capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
becomes 2048 sectors. Smaller values can also exceed
BLK_DEV_MAX_SECTORS and are clamped by set_capacity().

Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
configfs store before updating the saved size. Also use checked_mul()
and check the resulting sector count in NullBlkDevice::new(),
returning -EINVAL if either limit is exceeded. Validate capacity before
allocating the tag set or queue data. This prevents a device from being
created with a wrapped or clamped capacity.

Apply the same overflow and capacity bounds proposed for C null_blk
in the linked patch by Yingjie Wang.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Changes in v2:
- Move MAX_SECTORS and SECTORS_PER_MIB to rust/kernel/block.rs (Andreas).
- Define MAX_SECTORS from the C BLK_DEV_MAX_SECTORS macro. Move the
  macro to include/linux/blkdev.h and add a bindgen constant helper.
- Use the shared block-layer constants in rnull.

v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/

Applied with git am --whitespace=error on v7.4-rc5 (fe6ff8d5d675).
Build-tested rust/kernel.o, drivers/block/rnull/rnull.o and block/genhd.o
on x86_64 with LLVM=1, CONFIG_RUST=y and CONFIG_BLK_DEV_RUST_NULL=y.
The standalone capacity conversion model passes all nine tests.

 block/blk.h                     |  1 -
 drivers/block/rnull/configfs.rs |  9 +++++++++
 drivers/block/rnull/rnull.rs    | 14 +++++++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  6 ++++++
 6 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13fa24aa05ea 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -23,7 +23,6 @@ struct elv_change_ctx;
  */
 #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
 
-#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
 #define	BLK_MIN_SEGMENT_SIZE	4096
 
 /* Max future timer expiry for timeouts */
diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
index 34ef96fa125f..65bf87f96b1a 100644
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -247,6 +247,15 @@ impl configfs::AttributeOperations<3> for DeviceConfig {
         let text = core::str::from_utf8(page)?.trim();
         let value = text.parse::<u64>().map_err(|_| EINVAL)?;
 
+        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
+        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
+        // that conversion, or that exceed the maximum block device capacity,
+        // instead of letting the device be created with a silently truncated
+        // or clamped capacity.
+        if value > super::MAX_CAPACITY_MIB {
+            return Err(EINVAL);
+        }
+
         guard.capacity_mib = value;
         Ok(())
     }
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..6d28192ddd3c 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -51,6 +51,9 @@ impl kernel::InPlaceModule for NullBlkModule {
 
 struct NullBlkDevice;
 
+/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
+pub(crate) const MAX_CAPACITY_MIB: u64 = block::MAX_SECTORS / block::SECTORS_PER_MIB;
+
 impl NullBlkDevice {
     fn new(
         name: &CStr,
@@ -59,12 +62,21 @@ impl NullBlkDevice {
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        // Reject capacities that cannot be represented as a 512-byte sector
+        // count instead of silently truncating the shifted-out bits, and
+        // reject capacities that the block layer would have to clamp to
+        // `BLK_DEV_MAX_SECTORS`.
+        let capacity_sectors = capacity_mib
+            .checked_mul(block::SECTORS_PER_MIB)
+            .filter(|sectors| *sectors <= block::MAX_SECTORS)
+            .ok_or(EINVAL)?;
+
         let tagset = Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
 
         let queue_data = Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
 
         gen_disk::GenDiskBuilder::new()
-            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
+            .capacity_sectors(capacity_sectors)
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..3acdcb895394 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -58,6 +58,8 @@ extern const struct class block_class;
 #define DISK_MAX_PARTS			256
 #define DISK_NAME_LEN			32
 
+#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
+
 #define PARTITION_META_INFO_VOLNAMELTH	64
 /*
  * Enough for the string representation of any kind of UUID plus NULL.
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..d9ff2be53e17 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -123,6 +123,7 @@ const gfp_t RUST_CONST_HELPER_GFP_NOWAIT = GFP_NOWAIT;
 const gfp_t RUST_CONST_HELPER___GFP_ZERO = __GFP_ZERO;
 const gfp_t RUST_CONST_HELPER___GFP_HIGHMEM = ___GFP_HIGHMEM;
 const gfp_t RUST_CONST_HELPER___GFP_NOWARN = ___GFP_NOWARN;
+const u64 RUST_CONST_HELPER_BLK_DEV_MAX_SECTORS = BLK_DEV_MAX_SECTORS;
 const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL = BLK_FEAT_ROTATIONAL;
 const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET = FOP_UNSIGNED_OFFSET;
 
diff --git a/rust/kernel/block.rs b/rust/kernel/block.rs
index 32c8d865afb6..99548379c73d 100644
--- a/rust/kernel/block.rs
+++ b/rust/kernel/block.rs
@@ -4,6 +4,9 @@
 
 pub mod mq;
 
+/// Maximum sector count accepted by the block layer.
+pub const MAX_SECTORS: u64 = bindings::BLK_DEV_MAX_SECTORS;
+
 /// Bit mask for masking out [`SECTOR_SIZE`].
 pub const SECTOR_MASK: u32 = bindings::SECTOR_MASK;
 
@@ -13,6 +16,9 @@ pub const SECTOR_SHIFT: u32 = bindings::SECTOR_SHIFT;
 /// Size of a sector.
 pub const SECTOR_SIZE: u32 = bindings::SECTOR_SIZE;
 
+/// Number of 512-byte sectors in one MiB.
+pub const SECTORS_PER_MIB: u64 = 1 << (20 - SECTOR_SHIFT);
+
 /// The difference between the size of a page and the size of a sector,
 /// expressed as a power of two.
 pub const PAGE_SECTORS_SHIFT: u32 = bindings::PAGE_SECTORS_SHIFT;
-- 
2.43.0
