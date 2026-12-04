Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395937;
	b=2kjFoO7F2NyKVVSPM8PzP1TjJiZ4YKUYIifnpwD0NrcaTYomSv3luaai4fTMQZsNPQLf
	 jax6AzwZafssgrGP91ArS9JHalRJBqU4Vom6nIHqHyASxZ4TfNSyzUTvXiTCNUI5+f5FK
	 s63RsLP0oC7zfuat9tkuq5QCYH9j4CfZu1ioLDrxyS2UNVCqY/CtiZbgif+IWA7kHZpYz
	 gvPWiRW9uRyNBNkCvEq/Gdf03D/3LJmoAuruiBkpal7Twf35VFG6xrFsdp11byp1gT7ps
	 9za8SI0eCyiyINdpgT92feNFI+5yoTCWKziYi6UGxD/JLKcC6drXxuw9mKG3V5gsXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
	b=TGttHtlJiqvfj9Ufzd+tGNLfD8GvO2JzkC8yIL5BwQYfjBsy4PhY47n+DsiG7hkUE8xR
	 LPW38mKovHCW3JBZwXEZ3Vea2xh3nk3ijXXMhssixzETcAekmssMnw1dFN6CoDL8HG8ug
	 WT5ZCzE18nycqlFJPz87tLMR4C8BcuVeHH9dK891q0dMHuhSu6nX69Uz+0kIaSiQNHLGi
	 Wmatz54a90U9YKoAXkWZ3yKKHnL+g+tSHGFKRMCL1ia47U5OODdoDBVbayiXoESpNMm/v
	 THeP5n6VaFpYdntmfTh3uszIjcpeA3JhUGWjMbBLY2uyqUIcRiM/EJeBLT7dMjSlS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejHgzwfu;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DA3606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DA3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejHgzwfu
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f037bc348dso6855745ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395936; x=1797000736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
        b=ejHgzwfuqXsjoGcG5yEFJyUrG2nCGWF7YzAdlETtpgQIqhpSSmodhiPkqN7fDF28r9
         80xLWGRCNytkeY7Ugd2oa+DNzvS1M7fj8tEaqPFZBWHXfHx+wDZO3A0diYAMM/B2tqG2
         sqe37pHOT6dInzHAlcY8vwi8eTqvpiU0AwVimEeIHQwzB+faVVeyIvPymV5mS96nW6lx
         4krJuAS7OqEv6NVXzg5IbbvZcrARXiEhphjiGUMqIZqBPScCEFb5XuhNHCrXxJ6awTVA
         q7PmJaAOGe9p8Alf2VZjx0726UcCo+tcOCDpGOTXMdYwFV0gj9NOvT0nKOkpFLY/cBKs
         230A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395936; x=1797000736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
        b=U5JSu29GRHijNykOU0WlM/TBAg/XGXssIzqcDT/2t3iEKEbJVFr1WArYhpvwLI7zgv
         KTRbRXYsfKkTIBOjPorW7AHnMGf2wPgzNtqglILSaOfUywrsYPf3h+psTRpQuCfRss5k
         BxlwZRkhh2JEu9oxBwQ/1Azt3nk5nuf1sx9Wws5o5drkhSIkCHr4LpSQE9QQSn+CGe9O
         EWqIOBNP+DfOPtVi8fqEHUDPFUuXU1J04McWK7JgR4zYwGAluWsU8KRMzF6DCoNi8bst
         JXLpb4jzwJg+SUDhEOPyTvPW73t1b8hpccOuneFykHSgNAPAMzI4jxZD3N3/WYEHW5M+
         NEgA==
X-Forwarded-Encrypted: i=1; AL+hErEi7iaXnkKzF+G7y9aMpnGd9Eo90l+xTJbuyntNi4qb2gQgBeRTsdWt6TeEgLJDmdAROYYKRQ1EoNXVmQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9kIZSsnlPmuG5OdotwlCrzLUYGPRJodqa78lqlXyznL6sZ6NT
	nQOfeKCiI2aVZktbXiCKND+kRShnqtmuYfKPAnnFRUvmyuhMpIPu6TT2
X-Gm-Gg: AZFdTZdr9ZRIXdwlSB/xuYpPdunJsrv2Wgico/kZQRA3FmBEep5nMrNJmdDCLYHZ0jZ
	f3wImnV1VbsYo4imKWon/fSAYgZ1hKGdBTsxclhlM7LJMoG7hi6eYLb2PhmtcCyPzjWC7xe1x66
	gFBhjtORbXOZC4yWfRLMebPLybQEW3AoSmUsGHa/ELr8czQjML25zeBrhBzyCn3Fyb3sIqUAi4d
	vi4dt4Jrgu/ZhyaVCPYAZm5KIcq+56zvoWXp8M6DsTzdOjoBOeYQ5t2v73xY/98zxjRrmI7vwmJ
	+33ZsRC20uyhEB3mS1X4/7VNvCcpAnVy/59ds1flqjFB/ZYERr3fdAdgJfnHBrC3eDKl2FmTtiY
	417VttT0jqAA4ne/PeBzj9A6Z9Zx6Ug4F6XooDOuDq2TkeCuyCJXzVlTHzaOLu+ogcKB6kxMYxN
	2nvzaYndod96bNoj4+vWACfnC9HAvcgYISOHMdSaXv5djM/iT09rt1izCa7O8P1uSmxpNa/aXku
	5b73CQtqwkhOrHXTsRE1AnxSYPgUCjUobRE/uLjHDHlZI0dsLbkBrmhmqmQRpOSKuOVW3HyJgh7
	AEo5ZkZrtzK+EpO6EHTcPw8M3Yk1iRXfTgqF3Doywdw0qwci82k8AjXP5tMKRjJfDdIyFdJRukD
	C5nw3yOMg6lECSImD83VK3vYpr7AQ4O7TKKgMktcdWomS0w==
X-Received: by 2002:a17:902:dac1:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f1ba135632mr20972725ad.18.1796395935521;
        Fri, 04 Dec 2026 06:52:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm13828885ad.14.2026.12.04.06.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:52:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v3] rnull: reject device size overflow
Date: Fri,  4 Dec 2026 22:51:56 +0800
Message-ID: <20261204145156.2564382-1-poilandgginchi@gmail.com>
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
Changes in v3:
- Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
- Include the maintainers listed in the v2 review in the recipients.

v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/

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
 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 11 ++++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  6 ++++++
 6 files changed, 37 insertions(+), 5 deletions(-)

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
index 34ef96fa125f..a6f5268314c0 100644
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -2,9 +2,12 @@
 
 use super::NullBlkDevice;
 use kernel::{
-    block::mq::gen_disk::{
-        GenDisk,
-        GenDiskBuilder, //
+    block::{
+        self,
+        mq::gen_disk::{
+            GenDisk,
+            GenDiskBuilder, //
+        }, //
     },
     configfs::{
         self,
@@ -25,6 +28,9 @@ use kernel::{
     sync::Mutex, //
 };
 
+/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
+const MAX_CAPACITY_MIB: u64 = block::MAX_SECTORS / block::SECTORS_PER_MIB;
+
 pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
     let item_type = configfs_attrs! {
         container: configfs::Subsystem<Config>,
@@ -247,6 +253,15 @@ impl configfs::AttributeOperations<3> for DeviceConfig {
         let text = core::str::from_utf8(page)?.trim();
         let value = text.parse::<u64>().map_err(|_| EINVAL)?;
 
+        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
+        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
+        // that conversion, or that exceed the maximum block device capacity,
+        // instead of letting the device be created with a silently truncated
+        // or clamped capacity.
+        if value > MAX_CAPACITY_MIB {
+            return Err(EINVAL);
+        }
+
         guard.capacity_mib = value;
         Ok(())
     }
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..269f55d65168 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -59,12 +59,21 @@ impl NullBlkDevice {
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

