Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791030;
	b=i4QElLXQCj5Tnpa0QIav2GCFrwYzg8OC4tECzqI8jUgBdx0LULXYnD3hEEQMGOHUhGIK
	 e4C7veUFaeMIIFCkmvXdnP/dirc8lRGcx7MurlKEmBGFwAhmyz+ww03UN/gbRb1eOmyue
	 SRZ0mrXwHZci/pBxqbtBV+S9RO9vFgNqZh01Uoa1gIQl0LcTAz1kazZQK1v2fYwY9M7NI
	 ENP33Nibmka/cwdozQpTssRoQZXZJtKAItzg6SypIqidwuC+z1CZPAaw50o6JOPYYOgsA
	 QsbyyjgjM9EiRloZwVkmvmpB5kmnbHHZF/a5qKdRMQKMwmLJBtiNAdTiyzlDudGPLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0waGsnSrP0IDJNmEz53YRY5NcuY6Nlq9p2ikDlfUTIs=;
	b=PMdd7IZgM9RVydiAgnc6rGB104CItUsIg3gpoOYwAgu0xO3oDmKpYLxD7dhmyacJJ5N0
	 gu8FHukv0ETEo9RcY9zoBiyh3wB3JUf2GAdGmuZIb2cNbZevlenS7HNtJTZ3bW0uwbgWq
	 9jT7b+bXAV8fcQSl67x2Ufb5cx7e0t4wlXhamB7VDk21ttPWFtBS+fwYifJlaGfxwc+k9
	 7ZCu9IG2kVHYjh7bsLXcVW2HiISEAuC/qAYKHTV62QWVxfjfn/jouO3n46MxJk0MNuMhH
	 negcP+xhiAaC1XXsvOPCvcJETye9cFc9AQnGj2C4uRHlgZw2FTBFCQNtxyO2G+1Jhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqRZK3Cv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3923606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3923606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqRZK3Cv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1052605f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791028; x=1798395828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0waGsnSrP0IDJNmEz53YRY5NcuY6Nlq9p2ikDlfUTIs=;
        b=GqRZK3CvMCgv7EhtAEF4yYhrkMLJ0o1/WNPk4vXgCgx7j1Cjt+zt7zXaOzfx0rXdYq
         +RwfNNMSKv2liY+WesHKOMbpSh+3FaaruKS0eGHYj/1M+ifM27+BLbUcpdFr0v23pXlm
         EyMOIB8Wq8CFfvTNdgGOcdoXH08gwV3/MAVO3XWRUxOtuEPLzzTy9LY3nC5KJFGypB08
         IHTWBfLf+q9CXJU217laY39OqHYmGrrxcUb13ApiB6bABs3CnYivQSTlo6rGyPQs3zv4
         ZKekc3V1v/P46/wZbHemZAFA2f75DUASTR9KT2AOGb+dAK9TmmMR3APtOmv5bq5zTxPo
         pQtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791028; x=1798395828;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0waGsnSrP0IDJNmEz53YRY5NcuY6Nlq9p2ikDlfUTIs=;
        b=BJjr8jHEEd+q9jgSRz/O+XdsohNGtL+B0ShiCZnwcXK1x1Uu3HzYOASjUy2Ly0GWO7
         NOA1RLHFqY4eXGpv/a4C/zAeJLohwk9c2A+ldENNKF93E3DX4Bnsh1n/ZVxXM1bkCUOh
         2AP6XrE705dF3kWnUNgIaELte/tTQvg9MUyHOh4DaF2frk4PSd9hYRpGGyamf6qxDIpJ
         QUepVHHqGjg12QIKg5E90zeM8m5VQuquxgTha+dQ/hlVajv+13VQzYq+iW77Ke/vPnRV
         aGkWrkYyOZBoYQFhVdRCf81eqpaXe5njig++rqZwbNGZFHmZzLeUmo8IDTFsAuZbR7LX
         Umjw==
X-Forwarded-Encrypted: i=1; AL+hErFK2J6GnAqMZLplnpslvKopB8/bBUO3eS7yZJvi+9Oh879YEacXnvRrBT9ISsxg2iR+hGWlETVkLOfCs0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU+CYEDjosSJxkaDNyMUJKUBGF8mO6BlHlZUujpEi2oZXlGS0P
	y1PMivoXBgehSm4yl0zaz9839Ve6deBwHpW78LqD4wD6OTuUtaVKhSwk
X-Gm-Gg: AZFdTZdF4Wv8o2lNQFVJFwTeg1jONceZi01rnovcizP4VRYlLSOclEM4zmRgahPSFCV
	qqqTiI8xL3zSbb+puKLE9UKqycTa6KBqSwwpLPdsR4cG3dTYLyYO9cRriUDjTeqEGs9crHWo8/n
	oLbswbrHU5Vs5BYCQwagwibCynx1EBjedcLM4VjqCyoaTJ+5kmz9t/j1Icd6WGN/2WlLsv1MaCf
	d9QWseIqk/mCS01lcpNq4s5xDni5Yj1Tlepwxw68d4D0+/eMPz2gZRGfin0+ch2Ntdzl0Zo+qJF
	Q/0VotnQM9kaPXAMkMWMTouXaTTyHKbW6B++kmmeqWXb0lBX0kDVB1/U7QNPwiTOCx384wp2FAa
	Os3TMZhDHrN21ORsnJuUy6MsgKLRhqijm/1lvQ82v0y9s7sPVq5AY9TGbVSoflxTEmi7mVcZ0Xc
	H/ehN9IxllLOs1gFmiYrAHJjEeNOeq4xFd7l3Syf3l3jgwLYjXQ/w1k9fK7+07Jg2+7LHWVmwZy
	wKnvG3QW0Qv5uZ3s4BMS+javWkMXVB1FitEYhJJxHb20PJ1GN7QA2ONyBNRZwhpKhgDehuhr3qI
	sFC+Qxb5lZimpae9xDVRytaH04gm0vC98SRKePTb7nUET5BeO+pLmu8n2tfzNM+Drw==
X-Received: by 2002:a05:6000:2307:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4eee41593aemr7789683f8f.36.1797791027847;
        Sun, 20 Dec 2026 10:23:47 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm11398835f8f.39.2026.12.20.10.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:23:46 -0800 (PST)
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
	Shuai Liu <847807867@qq.com>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rust: i2c: mark trivial I2cClient and Registration wrappers as inline
Date: Sun, 20 Dec 2026 21:23:43 +0300
Message-ID: <20261220182343.1932-1-kerem300yt@gmail.com>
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

Mark them as `#[inline]` so callers invoke the underlying C functions
directly without going through Rust wrapper trampolines.

After applying this patch, none of the three wrapper symbols above are
emitted in rust/kernel.o.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Reviewed-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Changes in v2:
- Drop #[inline] on <I2cClient as AsRef<device::Device>>::as_ref since
  it is generic over Ctx and already available via rmeta without
  emitting a standalone symbol, as pointed out by Shuai Liu.
- Add Reviewed-by from Shuai Liu.
v1: https://lore.kernel.org/all/20261217081954.312274-1-kerem300yt@gmail.com/

Tested on rust-next (2938a4ce7) with llvm-23.1.7-rust-1.100.1-x86_64:
- rustfmt --check rust/kernel/i2c.rs: clean
- make LLVM=1 CLIPPY=1 rust/kernel.o rust/doctests_kernel_generated.o: clean
- nm --defined-only --demangle=rust rust/kernel.o: all 3 wrapper symbols removed

 rust/kernel/i2c.rs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c83..8889812bd 100644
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
@@ -560,6 +562,7 @@ fn try_new(i2c_adapter: &I2cAdapter, i2c_board_info: &I2cBoardInfo) -> Result<Se
 }
 
 impl Drop for Registration {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `Drop` is only called for a valid `Registration`, which by invariant
         // always contains a non-null pointer to an `i2c_client`.
-- 
2.53.0.windows.1

