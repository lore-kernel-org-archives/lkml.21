Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873852;
	b=ivZ+gAq4/rHnXIDZsIC2e0VzVQp95P9o9OysQZdUq32O0XJV78tareEbizJQ6FhaYxN6
	 jFF72oIsNxV81PPWX5O4/PL8Tf8BgS2vvYvnUwjxChJf9NeOtk7v8CMENttKQeiM/FuMq
	 FuZmHmn9jYzyDRB4DBjK1/UyR2C6jygJknaT4x1xpUDXmmKSDnyNtGokHqmmC0XJDm5JE
	 SLib9BZ4pI17AeIT3ZLHkdbMEK22SMA1ieXyEk5FjY9+L20I6L51TLPMn7LF71kHpsHm7
	 gk/nvZQz7nrqh9YedVbTZThpNAcF52SORe4ICu6qrQyHDfZl4D0GJoRzRASEwb6x7lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
	b=Le9xBxZlP4ehCCv5IFU5XyiXd0BQkqgRhl9eunkKgbZbzhVa7hrcUtQErRrC99/lTVet
	 DUoxyu4UE5bocX0Myub5lb/Cm2nQONf/1q4dYUXGy0wPb5KsPvx8VJestdgEQXV+lLrmS
	 Ac7HWvzCBF8QIA6K4wZbhzI28Tc4k4WVFkD2LgjwDYpcSaP6/Wt6ex5IrQ2iNr3an6Ts1
	 xoIW7RixoEsEQ4p7GXsFacKkyC3B0JtUle1Z4nxuHhMehE+uSJhqENe12SXrZ2Rc5eHke
	 WXdcrCMeY1P2IJMAQOCytJYwEMJY/NcmirydYT19Itqesz9izEW4jIN/MptRbVzCtFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzODA0Sq;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7EF60C0476
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7EF60C0476
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzODA0Sq
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1876731a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873851; x=1798478651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=DzODA0SqY3hS1nqFdRI3/JgGyQad8Wz0Taz9Xf5Px5jzEcVF1AcyOHYnYZ4/KGYhNR
         RgoY0bheJ6Sbk7cMq4kWljWd07WfvjRJ3doA+vGclPoFQgGIOCdky9Ydz2F+QlNHnFTn
         0ZVNf83a1fHRxOLJsSndE8/bnABFiCtzJMbRRk+eIj8su9hHzClQTrZDgJlDJ09sJkGG
         e+0Anm4qD9pqihq/AmBXUdn605P0psQtHv47Gl6mKxv0wZFUJ6ct53kNCi07mk5qEcS8
         oN+V4c3PM9iuuFKz2sGiq9cYff7s5VRiHbWHKa0W2C0nt54pSKipjcYSxnrBtWKWvyQ1
         PSEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873851; x=1798478651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=2bafbPQyGGAgXjqir8SoGNGNsnCcoiz9UAx1azQZTs/5M+qLCtfh3b9RlwIrDPAl5h
         d8A/B8MBUle+evCK0KPohk8WjmFO2/YvRL8FwVT0jTsM+yao3JnhTfMaiicCZ2an75HJ
         EpOQXa7psuEtntv856lQ+P/Y1kqqBal1ZMQZ2yQvL9Ld1enhIGJHcccWsSBrnqEt2uok
         BWsbVJCMlIFKyGhragym9VcSLvcZmKJcJHPjtWBRk5JqnVn+9h9ep2biF3QLDiCXVsS/
         qWE0i88caZvu421xSTy0GGcYTJhj4kYlKijjF70ypv/yD3aSpgsSIyV4zgfwoGu7+n+r
         ZxWA==
X-Forwarded-Encrypted: i=1; AL+hErHur1kH+ztqzbOY+tysc32Z4eyZ7nQ5H92eMPmaq4xK6aM0sVAcz0htRV/bKy91id/z3AFKIPzbHfSotZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOBO282k/ut0pDTX+AhYdujo0uRjLAgavGu1HIPTGjhSjXdHcw
	9k2hIIu9MYZjZ+9TG8pclSW61av3NwMMQEhm7KbyzKW0v5JHwpAUGlaB
X-Gm-Gg: AZFdTZcVdiSy/Z2/cxAM2VUfw2Jsmrh2Yixma3BM/Mjq+WON9KYtr2M6J4KyXJuWt/v
	asgV6zWIcu7ExG9G2e99d0Z+r6Re6byx2Q6ekhy91hhjeazdr2LLsRPBo1JROoRMYk2mdFfJxUc
	8bHvmwm7F+7Mu1v8XDnEE3B3VOUz9rmwgaFYYLC5hjce7sElgVAtRTU0FyOjwRfCqcdSE1xkkIR
	bsH2Nu+GSK+PD9U2mwK5yt/TxSzVROHc7GLVHkDp3tpqTOZRerNv6zhptR7AO/K0/wmpykkrtf1
	CjDmvvOapduwdys2bnw1bHJWNdUHuceIC/EyX/+K7h5oUn3Bcz1ShvVM0dAm8i0eLqLqQ/M/AwT
	Zte2PFnTK3V2xpkoF9A2PcuZJjccd7j2I6jVyvLh+ej5Aq2/ARxtCpXFPbl2BhUsndpNRrRuytW
	sGLzLJfE0TInyLM29myNydeTBRouA7rjBhDxc7hPH59gbaUPZAPZuYJhfgw1RLhB2l9vke22Q4/
	2KN8gEzKDCwToYgstyMRRfTl6oOfGW5PGhp/6CIVPFP4MwEwNHdL+zZhpTqRm4mwiXI73JX5tl1
	xLFm9hLBH0G8M7LfAVUoLLP+STqbnRTFl1wwPbg5Q5jNK4BgudIUy7aqblORnY9s0QiB9MrN2/u
	1NJecx2CmnHTZZCk=
X-Received: by 2002:a05:6a20:e212:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42cb7c79ddfmr6673028637.60.1797873850847;
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 1/4] rust: io: add FallibleIoCapable
Date: Tue, 22 Dec 2026 00:23:54 +0700
Message-ID: <20261221172358.4635-2-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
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

Add a fallible I/O capability for backends whose accesses may fail
independently of address validation.

Route try_read, try_write, try_write_reg, and try_update through the
fallible capability. Provide a blanket implementation for infallible
IoCapable backends so existing users retain their current behavior.

This allows transport-backed implementations such as I2C to expose only
fallible access while keeping infallible operations unavailable.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Tested-by: Markus Probst <markus.probst@posteo.de>
Tested-by: Bruce Robertson <brucer42@gmail.com>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 rust/kernel/io.rs | 62 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index a877df11a03e..b93a540c28da 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -356,6 +356,31 @@ pub trait IoCapable<T>: IoBackend {
     fn io_write<'a>(view: Self::View<'a, T>, value: T);
 }
 
+/// I/O backend capability for operations that may fail independently of address validation.
+///
+/// Infallible backends implementing [`IoCapable`] also support fallible operations. Backends
+/// implementing only this trait cannot use the infallible [`Io`] accessors.
+pub trait FallibleIoCapable<T>: IoBackend {
+    /// Read from `view`, returning a transport error if the operation fails.
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T>;
+
+    /// Write `value` to `view`, returning a transport error if the operation fails.
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result;
+}
+
+impl<B: IoCapable<T>, T> FallibleIoCapable<T> for B {
+    #[inline(always)]
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T> {
+        Ok(Self::io_read(view))
+    }
+
+    #[inline(always)]
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result {
+        Self::io_write(view, value);
+        Ok(())
+    }
+}
+
 /// Trait indicating that an I/O backend supports memory copy operations.
 pub trait IoCopyable: IoBackend {
     /// Copy contents of `view` to `buffer`.
@@ -759,7 +784,7 @@ fn copy_to_slice(self, data: &mut [u8])
     fn try_read8(self, offset: usize) -> Result<u8>
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_read(offset)
     }
@@ -769,7 +794,7 @@ fn try_read8(self, offset: usize) -> Result<u8>
     fn try_read16(self, offset: usize) -> Result<u16>
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_read(offset)
     }
@@ -779,7 +804,7 @@ fn try_read16(self, offset: usize) -> Result<u16>
     fn try_read32(self, offset: usize) -> Result<u32>
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_read(offset)
     }
@@ -789,7 +814,7 @@ fn try_read32(self, offset: usize) -> Result<u32>
     fn try_read64(self, offset: usize) -> Result<u64>
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_read(offset)
     }
@@ -799,7 +824,7 @@ fn try_read64(self, offset: usize) -> Result<u64>
     fn try_write8(self, value: u8, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_write(offset, value)
     }
@@ -809,7 +834,7 @@ fn try_write8(self, value: u8, offset: usize) -> Result
     fn try_write16(self, value: u16, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_write(offset, value)
     }
@@ -819,7 +844,7 @@ fn try_write16(self, value: u16, offset: usize) -> Result
     fn try_write32(self, value: u32, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_write(offset, value)
     }
@@ -829,7 +854,7 @@ fn try_write32(self, value: u32, offset: usize) -> Result
     fn try_write64(self, value: u64, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_write(offset, value)
     }
@@ -958,9 +983,12 @@ fn try_read<T, L>(self, location: L) -> Result<T>
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        Ok(io_read!(self, try: location))
+        let view = io_project!(self, try: location);
+        Ok(T::from_repr(Self::Backend::io_try_read(io_view_as_repr(
+            view,
+        ))?))
     }
 
     /// Generic fallible write with runtime bounds check.
@@ -991,10 +1019,10 @@ fn try_write<T, L>(self, location: L, value: T) -> Result
     where
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        io_write!(self, try: location, value);
-        Ok(())
+        let view = io_project!(self, try: location);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(value))
     }
 
     /// Generic fallible write of a fully-located register value.
@@ -1037,7 +1065,7 @@ fn try_write_reg<T, L, V>(self, value: V) -> Result
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
         V: LocatedRegister<Self::Target, Location = L, Value = T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
         let (location, value) = value.into_io_op();
 
@@ -1071,12 +1099,12 @@ fn try_update<T, L, F>(self, location: L, f: F) -> Result
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
         F: FnOnce(T) -> T,
     {
         let view = io_project!(self, try: location);
-        view.write_val(f(view.read_val()));
-        Ok(())
+        let value = T::from_repr(Self::Backend::io_try_read(io_view_as_repr(view))?);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(f(value)))
     }
 
     /// Generic infallible read with compile-time bounds check.

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

