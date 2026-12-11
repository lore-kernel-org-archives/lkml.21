Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994451;
	b=n7nJLT8qg8rOGtsnptjCSUrMPgtm+2IIAzwISGaH1Zk0W1UvIOceqBMTaODT0hB1nL4O
	 p86Bs3YYaCsTvfQ4AuaKYX15M8cTZh/RexqYzaYJzWTZxpyy6jwNTggCv+HynnaihArCC
	 1I1JUAYYrucj28RUm09/oyP3ncRxadfwTzV1Nd2dlcNsByyj3hgWe1uEqBTZfcloHbqpP
	 0ekGLafxg/vDEmPZzvvpHK6KulCcklAR3GbgTdHuwric+6+xgpUUE2fbjenyVb3vLay8i
	 TA1Qiuj5PaEkvJTDC2uTvPZbfH8851kVbGcEITQIwAnrh8Qkpil2zjDLbNGILwITR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
	b=WQXkjARh5Eh9m7D9VdN0JFBTI4W9BlSskWr+iXww0x7Lmp8kI2R0zXz2VhvbqpawFVq+
	 AM1P0mBJ1p8uTkjaiT8vUdBG+/XnFnQ+rGEWJOWE7KX3YdyCGYhHQtIUbRyvW3Gjb5SBI
	 5xszOFeixQqZKx7/EW49WtDW8K/ER11T0eIuU1ynsTaUj1wHWAu/TUq65hSQ4GYK+QKze
	 GaXJS9IWPRs8bkOSkS8wW4z9lHMpVZnq3UDqLQmvW1AetgdYTAXTbsa3E9bmX5iFfv9Ui
	 KVcW9a7hguGV4zms7R405YnPObI/Bj4d7Zcu50ZtzwGK6TKUl6KHjGh3rbUEZgZYmGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvVNiu0K;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3826D606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3826D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvVNiu0K
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b402824d07so588706a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994451; x=1797599251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=fvVNiu0K3J1WD+tWXl/A4rjFIAlzSBwRmTR+rLb1P46kemVic+xaJ4IW/EUgDMKUMj
         tI/2zCNSZ2B2J7/P5UYxXwcaJUxXog+aKgPIRDKb8S45MNvPpiFB6OfY6Cn91Sr0ugxJ
         1VuF+GsPZC03oAMpsTq7pbKt+Dx+h9OYFIfPWhhSkJJkHjBYHZEFrpGNFBuU2U6cgL5w
         iV5LtYnGE8+VUqLoQ3NlrhUd1B98c0pwwZ4ugdrD+FpfhW7CEAJQ4HS2eT9sJLA/rvOq
         R8AroF5rggMasYsCSNhChrxevVG5j+yfxP6rMGfZWXuWyBd/pczoWtWEu4fEd8dwMXHu
         vw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994451; x=1797599251;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=Xkv2hxTY2ZlzfaZayr7P1b5GHF4qB6vJmgCq+tnR2CMC92DAEPsBlUW+z4YbuWkIyH
         Ft1vVj+v8ScvACN2xOUcybvvDBrhm2ycCQm/9CyG/oSvMm/a09ooP5PqIwJ6PpmQUXT3
         KXBAQY3sNLY49P4DMTapcjISaWs3YLUbyy7u0O9ciIV/T+kBVp5URPfvq89BS58D8wu1
         aHWZXZlPR0vIvtRr9OGp91moDkK9/ISMc4H4CzpsRyXwLHbOPPDd5S+DVCnLOSnSemky
         ioQR2nNNeR9G1YdlJ7BFeC5qJbVLppmBnSdkMptD/+QmwVXE3IcRYi1k5LTi0lpk0YyJ
         mMGQ==
X-Forwarded-Encrypted: i=1; AL+hErER0d1pxuzQ9MoDAUNjUfMNqtR2G9jDEESum3WwAVC3kVqSpzgAg+bLwYr0mFXERT8rnMOGcIP+BKadxKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnSonlPoVTaQ2sp21amAzb4uPF3sNWbNeZ2Uq1FY9XlEoyaxLj
	f220kdPC3Z4rtDn+EA/tTZvyIcJlQkrrtCOntWLq25/ZoVrZUctq+ymD
X-Gm-Gg: AZFdTZczglYpCdUhPTMZHd3QNoWRfwHV8rBTxzRkKUvorBATnhB+yf0AjFfZJ94qnhY
	FXT/YlrLjsE2ysqSc72QxXz9kq7vL9PN3KOJCoXS3w6oBu1vF8Wbs2qRWhexpEkqncHPw23Z9JY
	Xk3jnPP7OAgtzzKNt0jQFjRbs5JhuNpmyXoOEC4B2YsHbx0Mdng/ed9nOqXeV/59Kb0izoW+mdp
	dqg4eri0QxsFmVc144VnmPrWfe3ca9j0lEmqUm/KbUbreqCj6YLo+55aKztIkX1LcLAsIxKROXF
	+1ybXRNqwnwGUxPTYUU0Y3Be5DuLKJOLsbVvtX8t6YGfY6eBuYw4+dlUO1WB+Gr9AAZ5rnP8++v
	hHU93JyMqrhHQBuFjQ4CabSt5PytXt57KYTTRKHugXMSDzY3trpExJPns/1zSb0SvB6Fzelm22n
	gs0tfi2GyBlQGkfXXmE2dakgllKb38gckvZuuWJNY88IBwpsgdoHDafDSrqqp5oDzLY3+HxT/a0
	DMoKHB/tnMyzgIowybEtct4qNtLvmrze2ViQG3ffYFIFKRTMMYjxq7OTAMjwsBJNLcKFfesAsFE
	jwCKQZzSSTp2qS4RY8eCZcvyIWd3WQ/evYgvliQVveY8P79izUQPI8jgBVb5nFLbtvWzFuwM/KI
	1TcOX7r5SWE9QPdAT98PagRuZiWZNjLVTeLONh3LL+YzOWvw=
X-Received: by 2002:a17:90a:fc4d:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8ba1c72femr2402277a91.4.1796994450600;
        Fri, 11 Dec 2026 05:07:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3729877a91.5.2026.12.11.05.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:28 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: report oneway spam once per low-space episode
Date: Fri, 11 Dec 2026 21:07:17 +0800
Message-ID: <20261211-binder-review-22-v1-1-aa188146e6d3@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-22-a0ccfbbdee15
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The array and tree allocators flag every qualifying oneway allocation
while async space is low. C Binder keeps a per-buffer-pool flag and
reports only the first detection until a later async allocation
observes at least ten percent of the total buffer size free.

Keep that flag in RangeAllocator and filter successful allocation
results there. This preserves the flag when the allocator changes
between empty, array and tree representations. Apply the filter once
after representation retries, and leave the flag unchanged for failed
reservations, allocation retries and synchronous transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0022
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Five source-derived host checks cover repeated detection, rearming,
synchronous allocations, allocation retries and representation changes.
---
 drivers/android/binder/range_alloc/mod.rs | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/range_alloc/mod.rs b/drivers/android/binder/range_alloc/mod.rs
index bb6e0ec9650e..d660945521fc 100644
--- a/drivers/android/binder/range_alloc/mod.rs
+++ b/drivers/android/binder/range_alloc/mod.rs
@@ -110,6 +110,8 @@ fn endpoint(&self) -> usize {
 
 pub(crate) struct RangeAllocator<T> {
     inner: Impl<T>,
+    /// Whether a sender has already been reported while async space remains low.
+    oneway_spam_detected: bool,
 }
 
 enum Impl<T> {
@@ -122,6 +124,7 @@ impl<T> RangeAllocator<T> {
     pub(crate) fn new(size: usize) -> Self {
         Self {
             inner: Impl::Empty(size),
+            oneway_spam_detected: false,
         }
     }
 
@@ -150,7 +153,29 @@ pub(crate) fn debug_print(&self, m: &SeqFile) -> Result {
     }
 
     /// Try to reserve a new buffer, using the provided allocation if necessary.
-    pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+    pub(crate) fn reserve_new(&mut self, args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+        let is_oneway = args.is_oneway;
+        let total_size = match &self.inner {
+            Impl::Empty(size) => *size,
+            Impl::Array(array) => array.total_size(),
+            Impl::Tree(tree) => tree.total_size(),
+        };
+        let mut result = self.reserve_new_inner(args)?;
+        if let ReserveNew::Success(success) = &mut result {
+            if is_oneway {
+                if self.free_oneway_space() >= total_size / 10 {
+                    self.oneway_spam_detected = false;
+                } else if success.oneway_spam_detected {
+                    success.oneway_spam_detected = !self.oneway_spam_detected;
+                    self.oneway_spam_detected = true;
+                }
+            }
+        }
+        Ok(result)
+    }
+
+    /// Reserves a buffer, retrying after changes to the allocator representation.
+    fn reserve_new_inner(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
         match &mut self.inner {
             Impl::Empty(size) => {
                 let empty_array = match args.empty_array_alloc.take() {
@@ -166,7 +191,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                 };
 
                 self.inner = Impl::Array(empty_array);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) if array.is_full() => {
                 let allocs = match args.new_tree_alloc {
@@ -185,7 +210,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                     TreeRangeAllocator::from_array(array.total_size(), &mut array.ranges, allocs);
 
                 self.inner = Impl::Tree(new_tree);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) => {
                 let (offset, oneway_spam_detected) =

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-22-a0ccfbbdee15

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

