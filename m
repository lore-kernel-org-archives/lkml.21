Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797656775;
	b=0LC6hB2qz/uvdsR4u13vj6L6/ywcK7/8SQf9/DUGun441CiwX0KiyI4cjiNCK0qWSnST
	 Ja6VbeOuvNbaSWgiKMUFtRemokzy+Wk+AbZ4IBHCxw84yRV84Y6IFEQHGAKHjGsatGDZn
	 6m5i6AhPBMoDPYL/MjM5WPOiaEwdkVmULNeCHrn03PS2FBcXG8S1nIqyC5J0zjqTkTMv0
	 BcrJRqf0URTdqyJE7oUIJ7gyFEmcf+FzUIY1+1VXzx3XwUC4a/7dgighoehDje6YxtAv4
	 rbGhQiUswMkhnwhLpoBsxA5Ol2ScAOsyj/chfJNQ5R85EfSvRxJsX1GwaeUBUgToMhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Xh7wtnoePAH32Vxk4h6IBWqe+MATfDPEnqqxxhXkr8M=;
	b=rZbLWzyQd8MSBgj8svBsJsnUrayofTNbup/7ZxePjvTElJ0bVIfkAisE1v/4SHADj4Pl
	 pnkkvAwu8x/JzKZK911hjqo+03OKANKaKZH07lo6rPnS1PLcG/9ypyi1gJ90JbaCWoZnY
	 6pSyuyQRrC6zae6piovgu7WRRVt7L/S0wrI4w5NjVkjT7mePsOqUv+AWrcl00+Y1GdF+v
	 5zb4wtRDDqGhNATZa2mcGE6UnZ1LcHNT0DaJhk1lgLet725nWB6KPrBOvIKQdmG/vTsE+
	 I3uuizDWKSDavsPwqnYOnrQyFU+sLAQ8q07ufL8F905jVRDZyuRJvKTShxI72neKvfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnZB1d2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5F7606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnZB1d2m
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e04eda5aso20200197b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797656774; cv=none;
        d=google.com; s=arc-20260327;
        b=TVccGaPsc1rH90T+aahvhUK9kEdga+VQJFu/BkGa4Y9jzjak0P+dKSpnDk1xMwrvuZ
         N0exi3TsnTwsuQtc4T8yFZKgauMu4oZ/I9gJCNLSxKvJPpTCivvOcnzxlA3O2k/uUt89
         7ChopDjDlF5wGWucdvj3wDOkg2k8r9O1yNCFXbd3EqA5dq9n0xlOspszkhyZhWKTd4eU
         phOga+211VNNsFgI+C3D/33j8a8lgHafQHeEXqsq1WPr2Rp+bRvfgWSg+51N+UJ59+04
         LLXNbpBJf0j45uR/8LVykColQNVvtZsgkCp2qJsz723NJOeH6h/sLuoWvDGUeJGrLdJU
         YoSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Xh7wtnoePAH32Vxk4h6IBWqe+MATfDPEnqqxxhXkr8M=;
        fh=1atnMSOwowfAOcFhB5UWdKYNDOOmYDccAZzwltfugH4=;
        b=FcAGPwTOtwOGWY2P+dJSjH9jpaXcEItovx/f+3N9RSnoymboqjgEjpgGQKHIm1qZYz
         T7bvcfh/ibFx78H0jw2kZ3i/ITii2NyYI42hRRWklK2H0ZvhxMFZmDyQBpDR9+f+JU9u
         9oVq7p40siAL72vzduwqZLhlVwuZ9KrFaPRGS4X4LTNvuTZ1vPkqd+za+XD9QhK3Bjy+
         LT1HB0qtK5tOV2g6gw+czAC9BLY0nPl32Cetfj704tpMCVeC6aXVpkf3P2Xr0iyXS4or
         jae0pBLMJ5Y1U8r9q0YHE0CHhO2Re125HTgSR0HOmBEnXHal/EperrD6X2AvPUseWoc4
         tpZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656774; x=1798261574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xh7wtnoePAH32Vxk4h6IBWqe+MATfDPEnqqxxhXkr8M=;
        b=JnZB1d2mwPKgyQW4GkZgiolmtNxouyQASxDtidAfg0MYM2y51tjtc0ZwA76wi+3ap+
         64dybOeCIezA8UgIXIj8AePvNRf3HouJB7oKTrkkkvlBDgNLeBHIKbBOv+pv9bwxnI+4
         obLkjt5EK3FntWA+FH7zA1Smz77n6cvJCa7aqYG+oXcPKj13UYJPnsqqho9D22mqDCuV
         8tWnD6Yfa/tbpqtw3Q8Mszwmw+ql6gN37ltX9BVlPYOvKwrGizisGZM67RzmSWP8MwO0
         Hb4gPkWNmJ1EsUf1sGB1BaA//b/AtmaI/5RdV1nc9ZWe9ML2Z0y75EgqHlfGdFHsLKxi
         CztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656774; x=1798261574;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xh7wtnoePAH32Vxk4h6IBWqe+MATfDPEnqqxxhXkr8M=;
        b=x76WiMKsvaiD7G7IWegcY5OkFFSfEwDj6Urmr9ef767U9RpVNS8DWH4lqOCCN0bVla
         uPxUqSv9NvB8ctqQH2hNIavd2tNy6AOElnASPW49UhE4HnE+VLQQyLgM3gbHBZjBFWkR
         MaTRjp8nKqKcuAaVlb9Wy2vvn/Gg+d6mQkG8wibxhmPomGsvxHVq9zNmMuKqDwslQUVh
         zg3VSjgwZNydonCSlvV4nnWt0u77/hi4xLB73d0vKEBeKK5cIYUDxBScdYBEK/0PCyum
         YLepgUSbkL/oMbUaH9CZkfqAcDNgHwVZ5Ppf368/cRESLQnxFAoF+pJEPnHlA4U6TbMw
         zmNQ==
X-Forwarded-Encrypted: i=1; AL+hErE6pfKysMKjZNV1txALMoRIWSRFYjElJfAO3YH7IQdBg/us+8km1p75BdXulPKb7Kku1rfmX1cqhMqebXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRCB+rER+OPsVkPP8ZiJMsEOjMcIUR3ml59IxJOwHy9xKZprjT
	gBXZ7WYjDBTUVvsyZBksl/ZClZkunijbEP38SAiJ7isrB6uZWiTa7gugeOQxt+UomC057fzDfKs
	n/1cN7pG0ptiBCFra22+HezpoUHzW7QY=
X-Gm-Gg: AZFdTZebT0+XV4iwMMe3Wg+xfarjQ79JLiHh1LTSTGjH8/a/TkWbEaZbomYeFkFfJVB
	Km7OldxIoIfvjJ4j3I2QQQhPZFPTje12kX4qoHsvklE//LmqjlNuy3dNJImAQzFpndA9vqvJhX2
	04gZ2NrSaJpKvkHQsKqEVt1+L6Cgxiy7nK/RiOkfECzJe+0jU+xPaoqdbkSWakX7QwLxHnVdKNv
	qvRiF0bGve5R069ss+AafnzEpudVBNgyxYVyBYwlXc/rntvc1MTWmr2q4ThNYEzi8nmQni2rhn6
	x4wgbketM0ZCaUvQP35w5yh8Jj4QuEJkxLR7Ap4R2PoYzIqHCQJrgr9atchuk+fe6IPjmFMZOmV
	DZN8VdjEYp4qIv7Ve91NWAOpSVg6TuB+5AcsagPx+5F2uWIGmsvLBfpe8qBJhrk7uYXdQEAZIwp
	c4ORR8NdJM/KDYWBvrft3SVhdMUV7ePN0gPenjphsk0ESVeMAysK+aGtgo8Ruq0ud8flEWbzTKj
	wEzmgNQ6wys7TC9UvGbAK9Dt/999GYaKVArcRAF0QfB+IsKueUBj7+YPAE=
X-Received: by 2002:a05:690e:4848:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-681d9fa3795mr121271d50.105.1797656774125; Fri, 18 Dec 2026
 21:06:14 -0800 (PST)
Received: from 228094395460 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 06:06:13 +0100
Received: from 228094395460 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 06:06:12 +0100
From: Nicolas Ceron <nicocerond@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:06:13 +0100
X-Gm-Features: Aa3M54rvYpObfQZOgikC2sBCgXq_8y1sHnNj_7xj2ijO0GoHOY_DIGE-R1sf1uA
Message-ID: <CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com>
Subject: [PATCH] rust: alloc: align zero-sized allocations to Allocator::MIN_ALIGN
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Nicolas Ceron <nicocerond@gmail.com>

Currently, `ReallocFunc::call()` handles zero-sized allocations by
returning `dangling_from_layout(layout)`, which constructs a dangling
pointer using only `layout.align()`. For a boxed zero-sized type such
as `KBox<()>` (or `VBox<()>`, `KVBox<()>`), this yields pointer `0x1`,
violating both `Allocator::MIN_ALIGN` and `ForeignOwnable::FOREIGN_ALIGN`
(which is `max(align_of::<T>(), A::MIN_ALIGN)`).

In particular, storing a `KBox<()>` in an `XArray` triggers a debug
assertion or corrupts the entry because `XArray` relies on the low
alignment bits promised by `FOREIGN_ALIGN`.

Fix this by making `dangling_from_layout<A: Allocator>()` align dangling
pointers to `max(layout.align(), A::MIN_ALIGN)` using
`core::ptr::without_provenance_mut()`, and passing the allocator type
from `ReallocFunc::call<A: Allocator>()`.

Also update `Box::pin_slice()` to initialize its backing `Vec` with a
dangling pointer aligned to `max(align_of::<T>(), A::MIN_ALIGN)` when
`len == 0 || size_of::<T>() == 0`, preserving both the `Box` alignment
invariant and address stability for pinned ZSTs. Update the safety and
guarantee documentation on `Allocator` and `Box`, and add a KUnit test
covering ZST alignment across `KBox`, `VBox`, `KVBox`, `Pin<KBox<()>>`,
over-aligned ZSTs, `KBox::pin_slice()`, and `XArray<KBox<()>>`.

Fixes: 1b1a946dc2b5 ("rust: alloc: specify the minimum alignment of
each allocator")
Closes: https://github.com/Rust-for-Linux/linux/issues/1277
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Nicolas Ceron <nicocerond@gmail.com>
---
Based on Rust-for-Linux/linux alloc-next (0af3f653e155).
Tested with arm64 KUnit (rust_allocator, rust_kvec,
rust_doctests_kernel: 386/386 passed), rustdoc, rustfmt, and
checkpatch.pl --strict.

 rust/kernel/alloc.rs           | 16 ++++----
 rust/kernel/alloc/allocator.rs | 69 ++++++++++++++++++++++++++++++----
 rust/kernel/alloc/kbox.rs      | 39 ++++++++++++-------
 3 files changed, 96 insertions(+), 28 deletions(-)

diff --git a/rust/kernel/alloc.rs b/rust/kernel/alloc.rs
index 3e149165d..4fbc1bda8 100644
--- a/rust/kernel/alloc.rs
+++ b/rust/kernel/alloc.rs
@@ -181,8 +181,9 @@ pub unsafe trait Allocator {
     ///
     /// # Guarantees
     ///
-    /// Any pointer allocated by this allocator is guaranteed to be
aligned to `MIN_ALIGN` even if
-    /// the requested layout has a smaller alignment.
+    /// - `MIN_ALIGN` is a power of two.
+    /// - Any pointer allocated by this allocator, including for
zero-sized layouts, is guaranteed
+    ///   to be aligned to `MIN_ALIGN` even if the requested layout
has a smaller alignment.
     const MIN_ALIGN: usize;

     /// Allocate memory based on `layout`, `flags` and `nid`.
@@ -197,7 +198,7 @@ pub unsafe trait Allocator {
     /// When the return value is `Ok(ptr)`, then `ptr` is
     /// - valid for reads and writes for `layout.size()` bytes, until
it is passed to
     ///   [`Allocator::free`] or [`Allocator::realloc`],
-    /// - aligned to `layout.align()`,
+    /// - aligned to `max(layout.align(), Self::MIN_ALIGN)`,
     ///
     /// Additionally, `Flags` are honored as documented in
     /// <https://docs.kernel.org/core-api/mm-api.html#mm-api-gfp-flags>.
@@ -280,10 +281,11 @@ unsafe fn free(ptr: NonNull<u8>, layout: Layout) {
     }
 }

-/// Returns a properly aligned dangling pointer from the given `layout`.
-pub(crate) fn dangling_from_layout(layout: Layout) -> NonNull<u8> {
-    let ptr = layout.align() as *mut u8;
+/// Returns a properly aligned dangling pointer from the given
`layout` for allocator `A`.
+pub(crate) fn dangling_from_layout<A: Allocator>(layout: Layout) ->
NonNull<u8> {
+    let align = core::cmp::max(layout.align(), A::MIN_ALIGN);
+    let ptr = core::ptr::without_provenance_mut(align);

-    // SAFETY: `layout.align()` (and hence `ptr`) is guaranteed to be non-zero.
+    // SAFETY: `layout.align()` (and hence `align` and `ptr`) is
guaranteed to be non-zero.
     unsafe { NonNull::new_unchecked(ptr) }
 }
diff --git a/rust/kernel/alloc/allocator.rs b/rust/kernel/alloc/allocator.rs
index cd4203f27..eaa4f01d1 100644
--- a/rust/kernel/alloc/allocator.rs
+++ b/rust/kernel/alloc/allocator.rs
@@ -88,11 +88,12 @@ impl ReallocFunc {
     ///
     /// # Guarantees
     ///
-    /// This method has the same guarantees as `Allocator::realloc`.
Additionally
+    /// This method has the same guarantees as [`Allocator::realloc`]
for allocator `A`.
+    /// Additionally:
     /// - it accepts any pointer to a valid memory allocation
allocated by this function.
     /// - memory allocated by this function remains valid until it is
passed to this function.
     #[inline]
-    unsafe fn call(
+    unsafe fn call<A: Allocator>(
         &self,
         ptr: Option<NonNull<u8>>,
         layout: Layout,
@@ -126,7 +127,7 @@ unsafe fn call(
         };

         let ptr = if size == 0 {
-            crate::alloc::dangling_from_layout(layout)
+            crate::alloc::dangling_from_layout::<A>(layout)
         } else {
             NonNull::new(raw_ptr).ok_or(AllocError)?
         };
@@ -164,7 +165,7 @@ unsafe fn realloc(
         let layout = Kmalloc::aligned_layout(layout);

         // SAFETY: `ReallocFunc::call` has the same safety
requirements as `Allocator::realloc`.
-        unsafe { ReallocFunc::KREALLOC.call(ptr, layout, old_layout,
flags, nid) }
+        unsafe { ReallocFunc::KREALLOC.call::<Self>(ptr, layout,
old_layout, flags, nid) }
     }
 }

@@ -236,7 +237,7 @@ unsafe fn realloc(
     ) -> Result<NonNull<[u8]>, AllocError> {
         // SAFETY: If not `None`, `ptr` is guaranteed to point to
valid memory, which was previously
         // allocated with this `Allocator`.
-        unsafe { ReallocFunc::VREALLOC.call(ptr, layout, old_layout,
flags, nid) }
+        unsafe { ReallocFunc::VREALLOC.call::<Self>(ptr, layout,
old_layout, flags, nid) }
     }
 }

@@ -261,7 +262,7 @@ unsafe fn realloc(

         // SAFETY: If not `None`, `ptr` is guaranteed to point to
valid memory, which was previously
         // allocated with this `Allocator`.
-        unsafe { ReallocFunc::KVREALLOC.call(ptr, layout, old_layout,
flags, nid) }
+        unsafe { ReallocFunc::KVREALLOC.call::<Self>(ptr, layout,
old_layout, flags, nid) }
     }
 }

@@ -269,8 +270,18 @@ unsafe fn realloc(
 #[macros::kunit_tests(rust_allocator)]
 mod tests {
     use super::*;
-    use core::mem::MaybeUninit;
-    use kernel::prelude::*;
+    use core::{
+        mem::MaybeUninit,
+        pin::Pin, //
+    };
+    use kernel::{
+        prelude::*,
+        types::ForeignOwnable,
+        xarray::{
+            AllocKind,
+            XArray, //
+        }, //
+    };

     #[test]
     fn test_alignment() -> Result {
@@ -320,4 +331,46 @@ fn is_aligned_to(&self, align: usize) -> bool {

         Ok(())
     }
+
+    #[test]
+    fn test_zst_alignment() -> Result {
+        #[repr(align(8192))]
+        struct LargeAlignZst;
+
+        fn check_foreign_align<T: ForeignOwnable>(value: T) {
+            let ptr = value.into_foreign();
+            assert_eq!(ptr as usize % T::FOREIGN_ALIGN, 0);
+
+            // SAFETY: `ptr` was returned by `into_foreign` above and
has not been reclaimed.
+            unsafe { drop(T::from_foreign(ptr)) };
+        }
+
+        check_foreign_align(KBox::new((), GFP_KERNEL)?);
+        check_foreign_align(VBox::new((), GFP_KERNEL)?);
+        check_foreign_align(KVBox::new((), GFP_KERNEL)?);
+
+        let pinned: Pin<KBox<()>> = KBox::new((), GFP_KERNEL)?.into();
+        check_foreign_align(pinned);
+
+        check_foreign_align(KBox::new(LargeAlignZst, GFP_KERNEL)?);
+        check_foreign_align(VBox::new(LargeAlignZst, GFP_KERNEL)?);
+        check_foreign_align(KVBox::new(LargeAlignZst, GFP_KERNEL)?);
+
+        let empty_slice: Pin<KBox<[u8]>> =
+            KBox::pin_slice::<_, _, Error, _>(|_i| Ok::<u8,
Error>(0), 0, GFP_KERNEL)?;
+        assert_eq!(empty_slice.as_ptr() as usize % Kmalloc::MIN_ALIGN, 0);
+
+        let zst_slice: Pin<KBox<[()]>> =
+            KBox::pin_slice::<_, _, Error, _>(|_i| Ok::<(),
Error>(()), 4, GFP_KERNEL)?;
+        assert_eq!(zst_slice.as_ptr() as usize % Kmalloc::MIN_ALIGN, 0);
+
+        let xa =
KBox::pin_init(XArray::<KBox<()>>::new(AllocKind::Alloc1),
GFP_KERNEL)?;
+        let mut guard = xa.lock();
+        assert!(guard
+            .store(0, KBox::new((), GFP_KERNEL)?, GFP_KERNEL)
+            .is_ok());
+        assert!(guard.get(0).is_some());
+
+        Ok(())
+    }
 }
diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
index 2c929eb1c..389125590 100644
--- a/rust/kernel/alloc/kbox.rs
+++ b/rust/kernel/alloc/kbox.rs
@@ -97,8 +97,8 @@
 ///
 /// # Invariants
 ///
-/// `self.0` is always properly aligned and either points to memory
allocated with `A` or, for
-/// zero-sized types, is a dangling, well aligned pointer.
+/// `self.0` is always aligned to `A::MIN_ALIGN` as well as `T`, and
either points to memory
+/// allocated with `A` or, for zero-sized values, is a dangling pointer.
 #[repr(transparent)]
 #[derive(core::marker::CoercePointee)]
 pub struct Box<#[pointee] T: ?Sized, A: Allocator>(NonNull<T>, PhantomData<A>);
@@ -172,7 +172,8 @@ impl<T, A> Box<T, A>
     /// aligned for and holds a valid `T`. The caller passes
ownership of the allocation to the
     /// `Box`.
     ///
-    /// For ZSTs, `raw` must be a dangling, well aligned pointer.
+    /// For ZSTs and empty slices, `raw` must be a dangling pointer
aligned to both `T` and
+    /// `A::MIN_ALIGN`.
     #[inline]
     pub const unsafe fn from_raw(raw: *mut T) -> Self {
         // INVARIANT: Validity of `raw` is guaranteed by the safety
preconditions of this function.
@@ -274,8 +275,9 @@ pub fn new_uninit(flags: Flags) ->
Result<Box<MaybeUninit<T>, A>, AllocError> {
         let layout = Layout::new::<MaybeUninit<T>>();
         let ptr = A::alloc(layout, flags, NumaNode::NO_NODE)?;

-        // INVARIANT: `ptr` is either a dangling pointer or points to
memory allocated with `A`,
-        // which is sufficient in size and alignment for storing a `T`.
+        // INVARIANT: By the guarantees of `A::alloc`, `ptr` is
aligned to `A::MIN_ALIGN` as well
+        // as `T`, and is either a dangling pointer or points to
memory allocated with `A` of
+        // sufficient size.
         Ok(Box(ptr.cast(), PhantomData))
     }

@@ -366,7 +368,16 @@ pub fn pin_slice<Func, Item, E, E2>(
         E: From<AllocError>,
         E: From<E2>,
     {
-        let mut buffer = super::Vec::<T, A>::with_capacity(len, flags)?;
+        let mut buffer = if len == 0 || core::mem::size_of::<T>() == 0 {
+            let ptr = super::dangling_from_layout::<A>(Layout::new::<T>())
+                .cast()
+                .as_ptr();
+            // SAFETY: For `len == 0` or zero-sized types, `ptr` is a
dangling, well-aligned
+            // pointer and `length` and `capacity` are zero.
+            unsafe { super::Vec::<T, A>::from_raw_parts(ptr, 0, 0) }
+        } else {
+            super::Vec::<T, A>::with_capacity(len, flags)?
+        };
         for i in 0..len {
             let ptr = buffer.spare_capacity_mut().as_mut_ptr().cast();
             // SAFETY:
@@ -377,7 +388,7 @@ pub fn pin_slice<Func, Item, E, E2>(

             // SAFETY:
             // - `i + 1 <= len`, hence we don't exceed the capacity,
due to the call to
-            //   `with_capacity()` above.
+            //   `with_capacity()` above (or `usize::MAX` capacity
for zero-sized types).
             // - The new value at index buffer.len() + 1 is the only
element being added here, and
             //   it has been initialized above by `raw_try_init(ptr, i)`.
             unsafe { buffer.inc_len(1) };
@@ -386,8 +397,10 @@ pub fn pin_slice<Func, Item, E, E2>(
         let (ptr, _, _) = buffer.into_raw_parts();
         let slice = core::ptr::slice_from_raw_parts_mut(ptr, len);

-        // SAFETY: `slice` points to an allocation allocated with `A`
(`buffer`) and holds a valid
-        // `[T]`.
+        // SAFETY:
+        // - For non-empty slices of non-ZSTs, `slice` points to an
allocation allocated with `A`
+        //   (`buffer`) and holds a valid `[T]`.
+        // - Otherwise, `slice` is a dangling pointer aligned to both
`T` and `A::MIN_ALIGN`.
         Ok(Pin::from(unsafe { Box::from_raw(slice) }))
     }

@@ -503,8 +516,8 @@ fn try_init<E>(init: impl Init<T, E>, flags:
Flags) -> Result<Self, E>
     }
 }

-// SAFETY: The pointer returned by `into_foreign` comes from a well aligned
-// pointer to `T` allocated by `A`.
+// SAFETY: By the type invariant of `Box`, the pointer returned by
`into_foreign` is always
+// aligned to `max(align_of::<T>(), A::MIN_ALIGN) == Self::FOREIGN_ALIGN`.
 unsafe impl<T, A> ForeignOwnable for Box<T, A>
 where
     A: Allocator,
@@ -548,8 +561,8 @@ unsafe fn borrow_mut<'a>(ptr: *mut c_void) -> &'a mut T {
     }
 }

-// SAFETY: The pointer returned by `into_foreign` comes from a well aligned
-// pointer to `T` allocated by `A`.
+// SAFETY: By the type invariant of `Box`, the pointer returned by
`into_foreign` is always
+// aligned to `max(align_of::<T>(), A::MIN_ALIGN) == Self::FOREIGN_ALIGN`.
 unsafe impl<T, A> ForeignOwnable for Pin<Box<T, A>>
 where
     A: Allocator,
-- 
2.47.3
