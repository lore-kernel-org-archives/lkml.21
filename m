Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237724;
	b=R/0rop+5Ox9soO5pDJ8CeRNVjqtA3scFVsqM+m8i+2oipatnGmkcCrbK62o4bp9jieR0
	 zIIKo89Rj59UsG/prK2ACPc1yFWLwwBHc6YVJaEwq0SLXqypSO1fuqwACa5M9Zpl7MBRp
	 Htuxg35ZMZ0EKtsy6hb8ZZ/nS3rRU859dLm9IlnjFwCjH+6dBR3+j7wJhgay03Db9h7LC
	 rsC7YnynEuViDCz7CUVAWR5Ub0jo6E0rvvH3MKAdEAqFi3HcE7Wqp398TtupJtIMBL9qR
	 s0uIyn9JaQzb2bTIKudBINnozNmz181Cvse+YlyYYg5cJ+iP4f5lwYOWd6RIVMspjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237724;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W/rl/PoNeDk+p0dN7jVjV8ngK4D6qQ2DRr5Ic2tayzs=;
	b=hZFKz2lGapcIhmEeQU+s9HvpDi6vsI+Lu0guK4AxtP2nKCwUXljY7FPFLSV2ywHOcH3p
	 3G0yO4WKrblIvH6vhlUvatgEUsurw+cRYo4LuE7k+rOucAzL2Gauh4g9rRsFVCAZ0IlN8
	 iEe0rk4TcrTxax55Q67Y9daj850/fYkLiW9iGYTMaRai6RJTbKGIJTCAwId/AVrIE5fTJ
	 ZWGVazvosaUAXvDMDupVtisCnioXxG1DFZAEwAk8e5dcxq42gwPbyTr+cO89IDVkGLnAV
	 dRJnPMrFAdJStfUnwK+rAhtxi1nnGMWftnpFeVcreUQe2wqBCHfKYJrjmEo1UjBpGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=GvgkoEjR;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=HX2R+dEf;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD53606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=GvgkoEjR;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=HX2R+dEf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796237720; x=1796842520;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=W/rl/PoNeDk+p0dN7jVjV8ngK4D6qQ2DRr5Ic2tayzs=;
	b=GvgkoEjR+sT7pGEjrVn3XXZj/SFEBalD+k+TzB97wC182xyCr4K04HxFqBkpL/vFhvJFC7H7rQug7
	 e97v6GmtsmQFGdCBmcZRkVa2pDcXsx+WUMJL4lHVT97hwc5OqHFn2LFlSpMC65/xOSDeA30kQhlfhT
	 R5SA+NeXPakgbv41LlxYJJ1A+EGZrJHrsf56bjVuHLk2PADQahfYxymVX5WnLPE08nwBuIvlR28T8y
	 8+8WZjK+ubJXScKIoX/+ge8lgbo2S3yhHOv85PsNzeNocDFr6jeGMQOK6YiYTD+u5zP3mRlLpEsDdH
	 V2YfjooN06iM2LW7hFG0VsGWRLsiIDg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796237720; x=1796842520;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=W/rl/PoNeDk+p0dN7jVjV8ngK4D6qQ2DRr5Ic2tayzs=;
	b=HX2R+dEf2iGBbrtLG5q29ou/ElPwJZIPHXhHE64gaVU4WJ5nVvwJ7o+WtdJSF3LNXZYTrrDWkO5Nq
	 V/W7YvRCA==
X-HalOne-ID: e759ee1d-ee81-11f1-89ad-fd361d09a561
Received: from vitaly-vul-HP-EliteBook.. (c-5eea5fec-74736162.cust.telenor.se [94.234.95.236])
	by mailrelay1.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id e759ee1d-ee81-11f1-89ad-fd361d09a561;
	Wed, 02 Dec 2026 18:55:19 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>
Cc: Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH 2/2] rnull: size the sector status bitmap for any page size
Date: Wed,  2 Dec 2026 19:55:06 +0100
Message-ID: <20261202185506.168119-1-vitaly.wool@konsulko.se>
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

`NullBlockPage` tracks the sectors of a page in a single `u64`, and a
static assertion limits pages to 64 sectors. With 64K pages, a page has
128 sectors, so rnull does not build on arm64 with
CONFIG_ARM64_64K_PAGES, or on other architectures with pages larger
than 32K.

Store the status in a `BitmapArray` sized for the sectors of a page,
which resolves the TODO to use the Rust bitmap. Its storage is inline
in the page, so this adds no allocation, where a `BitmapVec` would need
one for every backing page once a page has more than `usize::BITS`
sectors.

Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 drivers/block/rnull/disk_storage/page.rs | 44 +++++++++++++-----------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/block/rnull/disk_storage/page.rs b/drivers/block/rnull/disk_storage/page.rs
index 1b21b44dd2a3..3a62cec7d72f 100644
--- a/drivers/block/rnull/disk_storage/page.rs
+++ b/drivers/block/rnull/disk_storage/page.rs
@@ -5,6 +5,7 @@
         NoIo,
         ScopeKind, //
     },
+    bitmap::BitmapArray,
     block::{
         PAGE_SECTOR_MASK,
         SECTOR_SHIFT, //
@@ -15,16 +16,19 @@
         PAGE_SIZE, //
     },
     prelude::*,
-    types::Owned,
-    uapi::PAGE_SECTORS, //
+    types::Owned, //
 };
 
-// TODO: Use rust bitmap
-static_assert!((PAGE_SIZE >> SECTOR_SHIFT) <= 64);
+/// The number of sectors in a page.
+const SECTORS: usize = PAGE_SIZE >> SECTOR_SHIFT;
+
+/// The number of words in the sector status bitmap of a page.
+const STATUS_WORDS: usize = SECTORS.div_ceil(usize::BITS as usize);
 
 pub(crate) struct NullBlockPage {
     page: Owned<Page<Exclusive>>,
-    status: u64,
+    /// Bitmap of `SECTORS` bits, set for the first sector of every block that holds data.
+    status: BitmapArray<STATUS_WORDS>,
     block_size: u32,
 }
 
@@ -34,7 +38,7 @@ pub(crate) fn new(block_size: u32) -> Result<KBox<Self>> {
             Ok(KBox::new(
                 Self {
                     page: Page::alloc_exclusive(GFP_KERNEL)?,
-                    status: 0,
+                    status: BitmapArray::new(SECTORS)?,
                     block_size,
                 },
                 GFP_KERNEL,
@@ -42,35 +46,35 @@ pub(crate) fn new(block_size: u32) -> Result<KBox<Self>> {
         })
     }
 
+    /// Returns the index of `sector` within its page.
+    fn index(sector: u64) -> usize {
+        // CAST: The index is less than `SECTORS`, which fits in `usize`.
+        (sector & u64::from(PAGE_SECTOR_MASK)) as usize
+    }
+
     pub(crate) fn set_occupied(&mut self, sector: u64) {
-        let idx = sector & u64::from(PAGE_SECTOR_MASK);
-        self.status |= 1 << idx;
+        self.status.set_bit(Self::index(sector));
     }
 
     pub(crate) fn set_free(&mut self, sector: u64) {
-        let idx = sector & u64::from(PAGE_SECTOR_MASK);
-        self.status &= !(1 << idx);
+        self.status.clear_bit(Self::index(sector));
     }
 
     pub(crate) fn is_empty(&self) -> bool {
-        self.status == 0
+        self.status.next_bit(0).is_none()
     }
 
     pub(crate) fn reset(&mut self) {
-        self.status = 0;
+        self.status.clear_all();
     }
 
     pub(crate) fn is_full(&self) -> bool {
         let blocks_per_page = PAGE_SIZE >> self.block_size.trailing_zeros();
-        let shift = PAGE_SECTORS as usize / blocks_per_page;
-
-        for i in 0..blocks_per_page {
-            if self.status & (1 << (i * shift)) == 0 {
-                return false;
-            }
-        }
+        let shift = SECTORS / blocks_per_page;
 
-        true
+        (0..SECTORS)
+            .step_by(shift)
+            .all(|idx| self.status.next_bit(idx) == Some(idx))
     }
 
     pub(crate) fn page_mut(&mut self) -> &mut Owned<Page<Exclusive>> {
-- 
2.39.5

