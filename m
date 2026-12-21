Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839414;
	b=u/nQx9nF+4IjA1VR9XxEoIyY1QovfCx7SE5JkNeMgHglh3S5jGqlH9Um9T+XBv/aBKsy
	 pVo94Q1FalJaxmv2IWACJPHAe0St5X2s9LZUe3tck1Z2wKUYueelV34XE4bV9hjKjLDfp
	 DR/YOOlKLVSHBj8h03/Xbo8KmPs6JAqenegNkZ6UTmYhtIzU0W1rBJc/jjqr9Ylb5l7lj
	 M2YiYF0ZLrrf07CJaZwNA1/yzL8UDIcONKQ8z4lnm9pQ/zxfF30V7v0iL0auHXPdBgzb7
	 4j8UlsNWBEwrKyB2a+/2Hfi5nKweYtVerKq912+vuPYX+VqaAJqVTr3dIU+jpt6Hr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
	b=D2ilPMDCgBD9qdU5OYcAJS2uVDVdb2v+WaCIwTejF7rEPk6MBGlMo7PM0ipl3YB0mfmB
	 su3XYsLFrBARHg2fe9WWGKFET8Sl9BkuRkhNIbqtJAYA7EWSEdEAcqLb5Qd9/sKrF7sLR
	 OhkjBMP/JjSr9ity1EOZV4UYJlkOxYcx3MjvXJ0lCEs74w5lRUusdEyJCmbOBoIQL2jj9
	 v+io9AKGhNy2JrCUFi2u534hjhF9sT9Lgrm5s3hpFuZtUvZDHJebjgD8wHJX56I7LkW2c
	 jSZuB2C8vGW3bGaAlj9hMPNnpa4CQJsUddeAMFdo3QsDacza7b+44woJB5ChAvgJh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaLTJ+3;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE334606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE334606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaLTJ+3
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f242854902so1471018b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839413; x=1798444213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
        b=UcaLTJ+3gUpdtpxiF7yy5XqHmlA4YBV0ZGN3oqx5WDHbxWYUC0jDcuRR9JBFy2fiW5
         rJgzlnz2F0XzVL5Rqq7Qs58sfDRoovu9keOA641sO3gsPjNTWR9C1gWfBAhbBaBElcCV
         PTikbm8MWdO/mG+zicdForcBE/DpeelYDT2BWen9CydQw4CNqDc6RxYFdxOSxMEp0+Hf
         JSiiRCZspn8Kmom/Z9Pnbzal9O7L6RWJU72T9hE+L7o9sLbwa0TZHuFpoPhRstTIende
         Ayi0r0ICzIrBn24O72mxWgMvpYTPUJBURdScu+EHDLOgSl4IdT0++vB2o2XGAAkbJKve
         pvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839413; x=1798444213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
        b=WqRevdufp1ClrGRUPm5PLRcf/dRAQqszHu+8ObFwpSA669NzBy0lNryzg/CJlt2WRS
         x8nV8bk84Wnk1wOXXgHDaIPS1kaA6vK2KGV2W+vcCfNzBLGsxtmT85sb0tcMbWqfTkQt
         c2wtyTTrdHKg/cEQIs3vQmyQyfkb5xGLwCfxNlGUwZkWBf3i18rMKjy/hvBz8dA4x9N9
         tDNoksA2B1D335zxiWmOER2QBA6kKMzmpP7URSqxl86WY1CwS9xcXj1De3UgLJOYvAE8
         1NXKlcRIQRVqP/8But59VfxEYTLnL8iruwE970T8xojqX5c2bsM/LfONqgNgzPdeB5kV
         LGaQ==
X-Forwarded-Encrypted: i=1; AL+hErEmaJdeqX+hJgcT1Xc33Bsnm+7rI58rto9YliheL+xAsUViIxy2cYOmYHIOEy52zYn9qIeoQpOVICuHLS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF97WT1Y5+dflPSqqWlCE0tgR/oMXgGOQkXZZ/HLsjXN0NZx4dQ
	/JtV0BcPkSrZLTZAxdBRp71rTjamdojpaVMXgh/kqBOBPW007dQWx2AN
X-Gm-Gg: AZFdTZdNKPYrvDXOpgTGau+pAl0n+AnFfY+C4M0vwczTCkIgLfLLslY/Z3B8ZMLf6M5
	6/HlnISpzIecNrqMvLuq46muRNycQRlnn+gsqT7QWFEgQjPVew8El3Se7hXXVgdBb9q2Kqt7gJB
	pXDepbgOsLIBiQvjOdaca3vgysGyU8/K9NnU08d+po8hJevZNsSUULP/NNh75zChEE43Zkwdt23
	joFlCdEizyN7h3AwFqvUEfagiTLkr1gySVnUjNGiuYGdFVrIsGLybcl9p0g49gnq/Z6k/iGIHvv
	w5QiG1oUke2ppGh/ZyaeNtHpr2OFQc+OVQFWJG/7shRQv9WKrfUdMaE7TgWgd5hVCwrPDDMpL3L
	6ZshJBtTaj5dxKiR2+w9NMMl4pW1O+dzpXXSwvGkP6+8ebbvdGIqwuaQ0/QNlfySUO39oaRrX5U
	CqI4exMIFxLQLwP2UZj8csJEM1qs3n3XVmJowoH9n2FrRGOhHvF7R/5m+6K1kPJ3+AQs1jpUQ8S
	A+fb4dIP7uw6xUZif4fnTGWZ6hM6jWxWLzTGNmsRZdHMgc8XXjWrACn9BGo0wOlTnVeLtdgO1/x
	welwXjHg/YvMLJutc/9hsRDiuehN/LYHn9rNjFCBscTHGWheAktvOwdEl9z6JjGXHzpRbC++tmd
	BMZ2jmryH5ceIZ8NLpBoWcTj0WlieCkcsMKS2ylFOW7Uc1ws=
X-Received: by 2002:a05:6a00:2e09:b0:8f2:448e:22d5 with SMTP id d2e1a72fcca58-8f2468b2e60mr4327209b3a.0.1797839413156;
        Sun, 20 Dec 2026 23:50:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:50:12 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] rnull: reject device size overflow
Date: Mon, 21 Dec 2026 15:47:57 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-2-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
References: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The configfs size attribute accepts any u64 value in MiB.
NullBlkDevice::new() converts it to a count of sectors with
capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
becomes 2048 sectors. Smaller values can also exceed
BLK_DEV_MAX_SECTORS and are clamped by set_capacity().

Expose BLK_DEV_MAX_SECTORS as block::DEV_MAX_SECTORS through the Rust
bindings. Name it after the device-capacity limit to distinguish it from
per-request queue limits. Also define the sectors-per-MiB conversion in
the block abstraction.

Reject sizes above DEV_MAX_SECTORS / SECTORS_PER_MIB in the configfs
store before updating the saved size. Keep a checked conversion and
capacity check in NullBlkDevice::new() as a defensive boundary for
future callers that may bypass configfs validation. Validate before
allocating the tag set or queue data.

Apply the same overflow and device-capacity bounds proposed for C
null_blk in the linked patch by Yingjie Wang.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires patch 1 to expose BLK_DEV_MAX_SECTORS to the Rust
bindings.

 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 10 +++++++++-
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  8 ++++++++
 4 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
index 34ef96fa125f..e8ae16085333 100644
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
@@ -25,6 +28,9 @@
     sync::Mutex, //
 };
 
+/// Maximum capacity in MiB that does not exceed [`block::DEV_MAX_SECTORS`].
+const MAX_CAPACITY_MIB: u64 = block::DEV_MAX_SECTORS / block::SECTORS_PER_MIB;
+
 pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
     let item_type = configfs_attrs! {
         container: configfs::Subsystem<Config>,
@@ -247,6 +253,15 @@ fn store(this: &DeviceConfig, page: &[u8]) -> Result {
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
index 13048cea8bb0..b4d2265402b3 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -59,12 +59,20 @@ fn new(
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        // The configfs store already enforces the device-capacity limit.
+        // Keep this checked conversion for future callers that bypass the store,
+        // before allocating resources for the device.
+        let capacity_sectors = capacity_mib
+            .checked_mul(block::SECTORS_PER_MIB)
+            .filter(|sectors| *sectors <= block::DEV_MAX_SECTORS)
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
index 32c8d865afb6..c7519b81efa9 100644
--- a/rust/kernel/block.rs
+++ b/rust/kernel/block.rs
@@ -4,6 +4,11 @@
 
 pub mod mq;
 
+/// Maximum capacity of a block device, in sectors.
+///
+/// `set_capacity()` clamps larger values to this limit.
+pub const DEV_MAX_SECTORS: u64 = bindings::BLK_DEV_MAX_SECTORS;
+
 /// Bit mask for masking out [`SECTOR_SIZE`].
 pub const SECTOR_MASK: u32 = bindings::SECTOR_MASK;
 
@@ -13,6 +18,9 @@
 /// Size of a sector.
 pub const SECTOR_SIZE: u32 = bindings::SECTOR_SIZE;
 
+/// Number of sectors of size [`SECTOR_SIZE`] in one MiB.
+pub const SECTORS_PER_MIB: u64 = 1 << (20 - SECTOR_SHIFT);
+
 /// The difference between the size of a page and the size of a sector,
 /// expressed as a power of two.
 pub const PAGE_SECTORS_SHIFT: u32 = bindings::PAGE_SECTORS_SHIFT;

-- 
2.43.0

