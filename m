Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477528;
	b=KfO5SqRTOR/JyT16dSZnDP0E2w4GlrOB1DbGTcNW+mhjs7NC7tiOg/XinXZES0MNLLWQ
	 tuKyocDPxdxFswtL0fXfkh4RSCAYneu1hDO6e+X9UOjRHfny4f/Projkkp1YIECjmk4re
	 v6CyXkNcXOcVYRTyaMvijuIhSrnfFx6XhD0yV18J0UDak5XIbgZRDb68iiGcdu14xFUwc
	 7dxs/1CdaMycWMaPD/jDnDZ/vmOE97JHGBW/gDqEQRRu5Sf7I/0aHWDdnfbhrCWyoInKf
	 OyA/BiamrOEmu5mdTry1onHGA8ng0yMqa8Zp3Of6MNHzxkN9fDyharYo8q4DiQvtpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
	b=niKeM6fgDGSDWGRNRZGaxiKFIbZxy2sUnsJkWJzx7Het9blmUp2mVwPudZDehBTQsPRz
	 pZuLgP9b5SdEdvDBtNg9uq/59mKuU/4bOeA4ykGOJEfnS0LO0IEzGO49kIz44KR3Dhchk
	 JOSWlYYZ+H9RKxcYH2rPx11uK/vXR8XTf+Ioi1IYSOPdBDe2FDKA7kHlvVvyh/Ev6FGuu
	 WUs1EOl8Pd35UM9ORymFbL/aTTCLBd9Y67hqp3KIwnaJG2EUyA3Vgi0Tj/M7oS6QG7Xk3
	 CW3W+CTHPOYLYfZujHwCTM9UnmM6AAw/4RKwUrCxI8XeGfzDSz5AWqtAv9eTOURB1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnirNwCg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFBC606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFBC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnirNwCg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so125551a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477527; x=1798082327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
        b=BnirNwCgVezs28w70wI90zxT9ABGzU8uVgRsMztBypiFc5NeXmXxpUFrj8OhWz33qO
         +ff/jlR695+/0QjPryrDsn9SyC3l/cBHjWyqoR4IckbUh77UdIrWG2DqRQzLashVyG+R
         sr+26iUHTaxO7jV9BnOtiAOA5qZkLSzD6lbAbTPJ01ZOpJWixxgd6iiH8hDzuy6x9TGL
         dVp93sTlX9VaoXKnQ0d5DvgwmQ93LOCSpk2csmhjxrcs0oNw4cR68qthQ1s3CUyE8Crh
         AkBpmEmpxquCwfsvBhR9IDM1KcAG3tyf8398suKTqdBT3K8tXKmW7WYC927iBwbmvmnl
         67dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477527; x=1798082327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdM6eprIPI3DyQFCM7TPh9p2NlIn1Gn3o514VmGva3U=;
        b=JpkbU9yyT1qXaiulr9Ibx6wHRIzQXWhA3xjMT7ftJ7hglQ6cqqEjUYlZU1uOvAtOIr
         Inywwqbh5Dz3HX3UIUUgcxt+Y3u7h1IsmKIU0m2Gt/gsoMkonZRP9h9q8DtOHDywLT/0
         xEoqK3dQrzK1+8EfrI4XacB7mlTxgjXtW3iQHaKAszxgRoq2t9jImm+2sXnEkA93MNdQ
         w/hxnms4eZ+MtooL/zrs7ly/RR1A8b2NbeU9dqkma1/vLhcBFhHSr6eRJiQ/hZ8SNnYB
         dIoULf1k1UwFoEcqKnHTv02FzTpBfmnW7mjNlC7sUr99HAgpSwz1nQu3w3D0ZPRnRdzx
         gmpQ==
X-Forwarded-Encrypted: i=1; AL+hErG5SXj9lEHN3P+9bxbQBEI2sDTdp8e+FyZy8yrMMj/B1eiduRv5/MpvN/TO+Q1LOA/HZElewEnix6T2ZJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4zMe9B3O3gStC0mtW5wZVhvLDwQqA4yCrbf0d5CusomQULBqM
	jMR1KNJG6vW1bPR/v2KiOOWIr83EQhx5bwjh1r2VfV4qPN3AhnP3S23p
X-Gm-Gg: AZFdTZd/W/xqDk1hsZ7/hl8euO65LxGyzZ7rzTTaBphSktRYjsOwUmIadAuo2pz5mc7
	lIaEvdpnqMld9lFRiAnNNxOLTlz3xZDsp8xJl7yEeY52MpgK3Ji1o8BJ3ZcAnhXBslxZW492CeG
	sc8T0LMZgzyCupP9bh94+hSyZPqU1fSm/3Z4vzYYUL4GTtiiM4e9/UwqXLaS4YhaHhIuQD4F/z6
	oEzDRt7SOcaFepT2Lvom9Cf6k0+Wyw51mZYXIXMtg6mRKJH00Te98nsk0qN8eoEHoAZEvpqwd6Y
	MEn6uYbwqyWeRDIhpWZWJyYG8A+heKGC1V11iNTgyVvqIkDlRIO9GQQNTSDK4TubUKhXfjyf+kv
	6AFPv4nF/O1xK8/IvwY4vKdY7pzySGLha/yQ0okDXFYQY5kzWtx2v29+Bwpy8z0tb4gp7izNLPL
	q6GIzogrRKI8Uguem5V15Kp2CgQmM8I0SqLEFpn05jj340GvL+jiovf80zvvmBj8b/HUjhY/p72
	+Q3qr2qIxcqpO0D9jvY6Wn53C1Gwa/pmqGQ/Q5wgU5Rmd9s5CGdqjvR+lp+461PbiaUVKNSOpWn
	Ftm9oAvpqsoq451Xx7jzTDnKEY2Q8jAX+3sdqOlghWCk5Jbn8C5Y3stALuq9wuLEZ/UKSjPy
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b9701ec308mr296014a91.61.1797477526994;
        Wed, 16 Dec 2026 19:18:46 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm13202077a91.4.2026.12.16.19.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:18:46 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Yury Norov <yury.norov@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: num: Enforce bit-width invariants in Bounded::default
Date: Thu, 17 Dec 2026 03:18:38 +0000
Message-ID: <20261217031838.48743-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Bounded<T, N> requires N > 0 and N <= T::BITS. __new() enforces both,
but the derived Default implementation sets the inner value directly
and skips them. Safe code can therefore build invalid values like
Bounded::<u8, 0>::default(), and dereferencing one can trigger an
arithmetic overflow panic or break the type invariants.

Implement Default by calling __new() instead. Invalid bit widths are
then rejected at build time. The default value of the backing integer
is zero, which fits in any nonzero number of bits.

Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1280
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Hi, this is my second kernel patch. I'm still learning kernel development, so any feedback is welcome.

Issue: https://github.com/Rust-for-Linux/linux/issues/1280

I ran checkpatch.pl --strict and rustfmt, and both passed. A full x86_64
kernel build passed with LLVM=1, CONFIG_RUST=y,
CONFIG_RUST_OVERFLOW_CHECKS=y, and CONFIG_RUST_DEBUG_ASSERTIONS=y. I
also checked that Bounded::<u8, 4>::default() compiles, while
Bounded::<u8, 0>::default() and Bounded::<u8, 9>::default() fail to
compile.

 rust/kernel/num/bounded.rs | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/num/bounded.rs b/rust/kernel/num/bounded.rs
index eed1544c6..119284f4e 100644
--- a/rust/kernel/num/bounded.rs
+++ b/rust/kernel/num/bounded.rs
@@ -239,9 +239,18 @@ fn fits_within<T: Integer>(value: T, num_bits: u32) -> bool {
 /// assert_eq!(v, None);
 /// ```
 #[repr(transparent)]
-#[derive(Clone, Copy, Debug, Default, Hash)]
+#[derive(Clone, Copy, Debug, Hash)]
 pub struct Bounded<T: Integer, const N: u32>(T);
 
+impl<T: Integer + Default, const N: u32> Default for Bounded<T, N> {
+    fn default() -> Self {
+        // SAFETY: `Integer` is sealed and only implemented for primitive integers,
+        // whose default value is zero, which fits in any nonzero number of bits.
+        // `__new` checks the bit width at build time.
+        unsafe { Self::__new(T::default()) }
+    }
+}
+
 /// Validating the value as a const expression cannot be done as a regular method, as the
 /// arithmetic operations we rely on to check the bounds are not const. Thus, implement
 /// [`Bounded::new`] using a macro.
-- 
2.53.0

