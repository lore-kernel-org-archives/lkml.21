Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177308;
	b=r+SNzl2mdlKN2p10ZXAQjVrOrIod4a0ep/jMi9Yq+a8oE+Ft68OW9+J0tgK6YEaU2fUp
	 +64xhh+LJaDIWHKn69RGpKrCrCwzyDhjvYA5grmOzI/+W1Anrdj49bkdpgp2qUeALTw7O
	 4wUXZfsX16vxcNpYQST2squemY57lB/dgXyQt2IlCeo9bGjS3iGB9iFhIP15dlHsPYktP
	 6E5sjIlTjn5FCl/UXRbiaW2Hm7sP1AjhjqXTr9yGFlnkTGWhquIpLIyhp3Yt503O3pGHT
	 kMNjA5aiGUlQP+PMCU0Rv+qthS0hMlKjYOfTSohvBK8oU9j8KrF/AxWbG4+JtJe9yRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
	b=JdmKQ7fjKD12HdUrjLyk1ikQ9ZIGnToeTSDs72iV3rdqSF2M0GSKjegLrE1y0YCxa/An
	 nhZ9yUiWMQsv2gKTPB7NNo+XcblyvrVQ3kD1VE1M/GhZSpKkR0djmxTNVHoYGPi6c4If+
	 JrI4AyBaPGeOfj4GZAnZnkLvEShPYfpjHGd+WF/IR6QecK1id/j1wKC9CjAlUU8XHy7eb
	 svujV17L9KJv1AULmGW5jJqGWbt8i+5198YZe/epO2UTk/ruwp4ddLhDFwjjY/fLK7aDr
	 UVvI0E35/8YCww8eUGVK0CxBQSK5CezdG7S/z8tFua67RBVqQLUrMK/vvO/NDNd0mMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJUhA97I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9D5606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJUhA97I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so10046925e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177306; x=1797782106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
        b=rJUhA97I573XGZxXIrhmzt6dk4mar5gbfr8jWopMCQ6Q/Kemjk3o42eKhHJAHNeWtc
         US8SOscpw1NinKxmPYJ26zxu4iX9D7kpK3Q9TjEm+rnNbYrbFJB/AYjUeW+BnytCQd49
         coYRX8fL8J9pUT8QDHj2ICYkBWS6QEytdkpe2y5tCxvWvc0sVTq5Fh593kLAbtoNUyir
         UsR3bEqIRAANPr6h/2vvRC8E/gpBzOcil5vdAQazCMphv3a4zGfg8/lMtUmw6rVTSq9P
         +rbmTXHILuCX6XvVVj6XFoRIkN3TliFvM9mWxbf1Lk1+7ixnUDH1Hx4tPuarKA+e+pDj
         7q8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177306; x=1797782106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
        b=I7DR9MuZPLODV/itOVs+/B+M1NMcjt2szoLFZsQh/vug9yfUwf3Kpek8K62to6mkcs
         9OG2YAP+uOAAP6CZJKW9lzi7PccDDKH6VExY/TAks5Ylw1PWXZsoDClaKO5XQSec/AEq
         DStu4RZj8o8MX59cdsV0lK+8IsoKTtvjyFBIugHBarwGgQpkSEuloSiY8bu8ze97Nu1y
         EbN/jtNDv1Ely6Wo/o8QHW17/RryilOqUgmLYzs5LeqvV4i8HIxzAF4ki76aCCh/oKlu
         Z2BIbCAlq6jsZulY+oDFflkzy9yrsWCxn32DBrQ9keR2YJJGncpW2iNdCDYlNm1q2kUz
         +7gg==
X-Forwarded-Encrypted: i=1; AL+hErG1pqM7CpGMcP3nXWhJhbeYtCbO/MDDJjJq+NABr0SmEzT4jMiOUVxgro3sbWq9pklhUhCU2lYpQPy1HOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s1HtuiBz26CyK5YZTX1DkYOlP8yteZPwCdUw+i3fsrlqvu81E
	fmdQWAx1jXGYMT89RAHAnDXiVGr2DQI5fgGLhKqrys7+DkH1U2e3rDKs
X-Gm-Gg: AZFdTZe75rwO03fIZQYFYzdENGEsIY36o98BiyzuBpy/rtOCollpselMx6zx1iMfS8X
	2oLMC+XOvqfLX2Q1n6Z/l2yVxEMbYQxstcf/lgWTvNzSgRxQ3+bdQk1QSB75OnlPEUdAKEQlyFW
	YkL37c84xCHOzQ1UPbFJeyiVi+JtAJp3GJVS8AaQi9nS+MT4awpNkuo5arq3bkOBdoT1W5YqYao
	NgiOhdJzDPPkaVXu5tdJ5LTFCTUyCIXDlS8fWtWrB00dpE7VkanzU5W0k53ebPAfhyAHFA2RwAR
	0GpbiKfUEtRT4lHwAueOH/k1CFz5lCS8ZLk1q/MuWxyiZc/LpvwaU5h8fs2WYD5tkXuvdMWe8x5
	HkZP6ogA6pswqfjhswJw7BWlFGJrgZD869IRThz66bm6w/+rv4CqfLHxwaJ7wyiNxlEicLq9Pq0
	8LNvLySbdYYE6FgH/6RiskangtOQfTCK3IEINQ+4Q32NMj3dJs9tN1qIUGQ/6T6YU9osZ93kHlB
	udrzoDds9L4V4XVLmJDxMRFTrhV5SpOa56FePHXnS6qISsIiOXR4sJ/6Ye26m1ErNBjCWiduK6H
	PNqG05cRkply5DIDnRj42h9Pmc8hiqR7aaiwl0ntfoWS8KP3XA7xYi/L79MxyycVjKI=
X-Received: by 2002:a05:600d:4121:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bc34d4c0f0mr76219685e9.18.1797177305633;
        Sun, 13 Dec 2026 07:55:05 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm190374245e9.0.2026.12.13.07.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:55:05 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
Date: Sun, 13 Dec 2026 18:55:01 +0300
Message-ID: <20261213155501.1014-1-kerem300yt@gmail.com>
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

CpuId::from_i32_unchecked() and CpuId::from_u32_unchecked() currently use
plain debug_assert!() calls to validate their caller safety preconditions.

Switch these checks to unsafe_precondition_assert!() so debug builds
(`CONFIG_RUST_DEBUG_ASSERTIONS`) report precondition violations
consistently across the kernel crate.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1232
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (21227ca9c49b) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
CLIPPY=1 build of rust/kernel.o, and rust/doctests_kernel_generated.o
all pass with zero warnings.

 rust/kernel/cpu.rs | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/cpu.rs b/rust/kernel/cpu.rs
index cb6c0338e..83f2ed445 100644
--- a/rust/kernel/cpu.rs
+++ b/rust/kernel/cpu.rs
@@ -4,7 +4,13 @@
 //!
 //! C header: [`include/linux/cpu.h`](srctree/include/linux/cpu.h)
 
-use crate::{bindings, device::Device, error::Result, prelude::ENODEV};
+use crate::{
+    bindings,
+    device::Device,
+    error::Result,
+    prelude::ENODEV,
+    unsafe_precondition_assert, //
+};
 
 /// Returns the maximum number of possible CPUs in the current system configuration.
 #[inline]
@@ -54,8 +60,8 @@ impl CpuId {
     /// The caller must ensure that `id` is a valid CPU ID (i.e., `0 <= id < nr_cpu_ids()`).
     #[inline]
     pub unsafe fn from_i32_unchecked(id: i32) -> Self {
-        debug_assert!(id >= 0);
-        debug_assert!((id as u32) < nr_cpu_ids());
+        unsafe_precondition_assert!(id >= 0);
+        unsafe_precondition_assert!((id as u32) < nr_cpu_ids());
 
         // INVARIANT: The function safety guarantees `id` is a valid CPU id.
         Self(id as u32)
@@ -78,10 +84,10 @@ pub fn from_i32(id: i32) -> Option<Self> {
     /// The caller must ensure that `id` is a valid CPU ID (i.e., `0 <= id < nr_cpu_ids()`).
     #[inline]
     pub unsafe fn from_u32_unchecked(id: u32) -> Self {
-        debug_assert!(id < nr_cpu_ids());
+        unsafe_precondition_assert!(id < nr_cpu_ids());
 
         // Ensure the `id` fits in an [`i32`] as it's also representable that way.
-        debug_assert!(id <= i32::MAX as u32);
+        unsafe_precondition_assert!(id <= i32::MAX as u32);
 
         // INVARIANT: The function safety guarantees `id` is a valid CPU id.
         Self(id)
-- 
2.53.0.windows.1

