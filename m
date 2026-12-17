Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495603;
	b=XMwfKXJ5V/ANhjl0gEZ4CABKAAEwerfHrxd55O2AYDyWJOoxRYPXHJCs7DSeA0xjXGBl
	 nS0V0mIMqvMXBAfN2Iy+DZ2KSPLOgVjHkFt6wE7mZy+2+Yj3euB+IByBZOX4IZruaqX4r
	 5SSsDJvN8Q460i8m7ppRvtTzV20RdO+MOsbkK3XFpMCF+sTNhOcWn4x3GI8Ehxpu5975E
	 PAdqWOgjTMr23rsaGM9u81fqjvtqWfdu+o1R362jMpoMIvcD4TFry557OO4IaQn9t20E6
	 IzGZt1CKLi7JQg7dp1Vzez/SXy2sfd8bkeWw4QyAhOndmHJA9Sp+ZD8G3/C5qIspKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
	b=3O5u9mw9FGQWoP4wopZkmQlR70QF/0+qgRyBYDXqpZ6Lr6LoeQ1fuL/Qb0j8XmB0p1vP
	 EWlQXJQMGTekFB8fma2eqjeVlShkLRYe8PLmy1dkLPqOA3YPWulFuYdg0jAwOU4rlSOVV
	 AgPkXPvB6KL9mc4uJFvXuiF7M9D15LNCYiNyFN5oRuEpZ+y+UBpErVZUbV6HdhMfHKSdq
	 J49X9HS6zp8FLSpq3TUN3l7cwX5aFoVETLuMqMjRCkWNQQts707y7fZZXSz+1iRNbo8HC
	 aqOb5IpDUDgbt1uIymBixlOX/P86l15y2CeuTpSJGiLh7d3tqXCpRZ5qQL6eRg2/XFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFsztap7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E7D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFsztap7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2361c706so181155f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495600; x=1798100400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
        b=hFsztap7Mh7kTSghr2CYbzvXv+PVTrboTbiTx1M6TTRf36w6sQeGnrI6cYIOgNh/Jr
         a/tpze4ZUS6ptXZ5OPq4TGEJajU2JX0znt2oczR0QcTzauKc9BEG/FA1EN7kfOlXWf8s
         hikhOxLyUFT0vzaeUEXfg0tCKB67WfUo1nIU8wM3LQGorN87GovncMvqex2QpoKOpBY9
         fXsTI2BSDphj3kTWgNcnODVf/3oUYhPTiV6zsHGjt09AmKAqAS9CCf0Q7MK8l8wNiUx5
         A0xfcweQidDyqvv6VWE/6VfxHHTCrONbkXAV7QGvR0dyVxvvXO2iTYgEReCKC+whCoPP
         Pbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495600; x=1798100400;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OITs4VlcGzGjgyJ2s+CZiUNVRGMLsuZPh94VRQjAPm4=;
        b=1fTvQ0K1zuWZvix4oEBCNz6WwJ8M2nExhVskmqxg4LMUfJdPNGudp/ZIjCoqWsSqCC
         Mu8jy9opSpLNebFOS2/hNADerCNGilIdmgQFD1dPuUnXeb1U+SYQiN44PDxKOwuzknin
         VJliOdpJZhNUVOErBLgvCf09T8yyYcvcmeon3oUBtiuSh+H+Y+ClkAk0Du0YoUrEzb+L
         oelEbxrQ15X9+6Xk64GJEwTrC5yJEL420Hprw/0qxO2/516fhBg/KYPU+macpc5u+UZa
         uDM4m7VS0B9fc+/EUUwSDUO2+BJe/UPxUZVPwNwBJYMhz7ha2EJnjGESNiwX7W8AVbiW
         5/CQ==
X-Forwarded-Encrypted: i=1; AL+hErGrszaIqVlgt9EoPzRvA1xj1ZCyjZg/BbAU6PCceNtj1BXU3lAkTQhXTaSPKkFcMKLDKYYWI2VlpfSzM90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNFYUIe4YU67dv8iM4hFq446RxeJhSmg7WnVAgODgELMMIy5X7
	p74Bh5HXhRMEOA6po7ozNue3XAPhWoEyFanKLk4p1UeTxlVv/G+2Y1qA
X-Gm-Gg: AZFdTZeAAd5HsstCKem1lcDaMLAtkmtrxOj/1Qw5QfgLzZ6qmt2GZgI2FBgp0AdzG12
	9XqrUk0OHCuYJrnJ2ZsfOYhHzq67EwijGCxsjwPM7VXi3Ml5JUKNcTyRBwTHbIb3wtckH6h68e2
	kTf3DIHve05gr8hs/rMrLZVypAdAIyNGaiETU4mlqy81rsocRyRsTubkUzd8CpBBCZ4qF33llK1
	LB+X0IRJaJqcdZdFeMvtS+IKOgi4JoSmlHZZ1nDTPjF51Gapax2npWviYMjzlPMob13hcYjSDZ/
	nx0X7l203PGDgjzTKY8jfxoVXZACdwYCasKKTJkE8nhuLvLuvWwrrpVrH7guIdiScPlqK79NufY
	oQPPU3JZRG19lHEmg2mLdb6dlOuVPeGoODjfjmKgRzDpRMs0bg85r38884S7CoJbg2p/rtvuGrR
	htkQ2n1iykQImiZC0UXRvmxTAsK9q+66E7zXNKKrmw7kjRJLFZgmCIq4jczCTAx3l4JGkbQzWXT
	s4/1MRzmLo+YoNLG6qKz+Tpw4XVFlhlcVrjqTZVopxV9Zwd2cdIE/t7JZokQyDk2A4f/XnB2E0V
	2N3s015MS8nZqxavpi94Vy99qTRYOoMGEnIplLObvE95EGiBAdo1WxvG4YXWNjGaEAQ=
X-Received: by 2002:a05:600c:350e:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bd9e124c57mr17733075e9.26.1797495600286;
        Thu, 17 Dec 2026 00:20:00 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm215897f8f.57.2026.12.17.00.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:19:59 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Igor Korotin <igor.korotin@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: i2c: mark trivial I2cClient and Registration wrappers as inline
Date: Thu, 17 Dec 2026 11:19:54 +0300
Message-ID: <20261217081954.312274-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
trivial wrapper symbols in rust/kernel/i2c.rs are emitted in
rust/kernel.o:

  - <I2cClient as AlwaysRefCounted>::inc_ref
  - <I2cClient as AlwaysRefCounted>::dec_ref
  - <Registration as Drop>::drop

These methods are thin wrappers around C functions (get_device,
put_device, i2c_unregister_device), while the corresponding I2cAdapter
AlwaysRefCounted methods in the same file are already marked as
`#[inline]`.

Mark them and `<I2cClient as AsRef<device::Device>>::as_ref` as
`#[inline]` so callers invoke the underlying C functions directly
without going through Rust wrapper trampolines.

After applying this patch, none of the three wrapper symbols above are
emitted in rust/kernel.o.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (2938a4ce7) with llvm-23.1.7-rust-1.100.1-x86_64:
- rustfmt --check rust/kernel/i2c.rs: clean
- make LLVM=1 CLIPPY=1 rust/kernel.o rust/doctests_kernel_generated.o: clean
- nm --defined-only --demangle=rust rust/kernel.o: all 3 wrapper symbols removed

 rust/kernel/i2c.rs | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c83..a4684c8f9 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -493,11 +493,13 @@ unsafe impl<Ctx: device::DeviceContext> device::AsBusDevice<Ctx> for I2cClient<C
 
 // SAFETY: Instances of `I2cClient` are always reference-counted.
 unsafe impl AlwaysRefCounted for I2cClient {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: The existence of a shared reference guarantees that the refcount is non-zero.
         unsafe { bindings::get_device(self.as_ref().as_raw()) };
     }
 
+    #[inline]
     unsafe fn dec_ref(obj: NonNull<Self>) {
         // SAFETY: The safety requirements guarantee that the refcount is non-zero.
         unsafe { bindings::put_device(&raw mut (*obj.as_ref().as_raw()).dev) }
@@ -505,6 +507,7 @@ unsafe fn dec_ref(obj: NonNull<Self>) {
 }
 
 impl<Ctx: device::DeviceContext> AsRef<device::Device<Ctx>> for I2cClient<Ctx> {
+    #[inline]
     fn as_ref(&self) -> &device::Device<Ctx> {
         let raw = self.as_raw();
         // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a pointer to a valid
@@ -560,6 +563,7 @@ fn try_new(i2c_adapter: &I2cAdapter, i2c_board_info: &I2cBoardInfo) -> Result<Se
 }
 
 impl Drop for Registration {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `Drop` is only called for a valid `Registration`, which by invariant
         // always contains a non-null pointer to an `i2c_client`.
-- 
2.53.0.windows.1

