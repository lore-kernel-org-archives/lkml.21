Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593190;
	b=ys64i1A5ZsBLFuM3X/eFAz957U/KOMVGiO2M0jrMzWGL4zAP8+P1o/hGTSOXRw3OxiKT
	 AI9/5creDhMF8S5Ni1XS+7FyJaOHFEtIywaKI5uvRQgC1WmHrHC334rcCKOFjjArdH4jn
	 FabjBxSu8HryeNZ1uW/W1l3y1WCZMal4mOkMTZDL/zD0VeoygrYBySP1trssDpeh1NJ6B
	 weONO47lvqpbC/S91LBNPlbRlTaKRVMB/if9Uv/1SMOXblPbSmGfwRJAeoDVKegBZV7Lg
	 eAJFTuVCkkiA7sZWYfpbyov/wrszaPH39xBlu/KZ/Lvl5X3ixIr2pmRZ261KF3VJPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
	b=k5kN+vgDLHumyJWrD6iCgnZM4MY53hmQlCiYOvNyV3VyHszUYrsVnhQt2cXNm89dh1w0
	 r7OxcZxnrBYL3hoZp7k7iHPpnefrM335M32DZK16Q4YlgxB9WtuQRndYSzubUlMwcKzUq
	 9wLXk9ZOmjxY7kiMsTQZcIeDgn6WX10ipGmovI77wQWCvQEadmn3fUhnc4DfPtSKyvLqa
	 NrF4BWpRt2rpYurg8wl1i9mJDxhWVKKN5oYhDkYe+ALYphZm3EytGVyTr3u5pZAMVNQ9y
	 nG6Taten96JFKaYLauaWWD0FC2RL/b/5aVjRon+eiFSbbbqCOFW/QqZBB5AkeQIhSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQTChI7B;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A837606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A837606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQTChI7B
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so2327781eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593189; x=1798197989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
        b=KQTChI7BqqYdvZXEBTrhSO4g38GSVEM0yJNJDQLIKX3ozFFN4YOb3cjQAMDZTbjzOR
         tDZFcaUkKEAHT8NrN2xp1SBNCDZ5BSvvCPD4o1XlRQI3dkwsRe1IRPnLzSRcLB4RmJfY
         tIwN5TFzuFVtY/S8vTN8Czci37xdnCWLMktoM35O4JsIWngRCjPG9ZBO4Bxl5icY/l0q
         mPH2QBPkEYo2E1aIDD1eFE7d4zUP/RBAI6ZHxdYD6M/lS74WhL68pcoInJ3jGFfrBfxx
         2fScxXtrlgejDXtS2AGee2ikjAWmSdeAnONePxMp8HemReZbaxQOLIlOeLaTrk+On0Re
         lKKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593189; x=1798197989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijRDiaFLtPJBccNVv0mb0GoC648RN2d006RP5CZnzPA=;
        b=eVCrEYfZArJyrw50hVcRxMxbt8HHIWW5qPKcvIW2n0noaqnax5wDl8IJnLxVjesLDs
         ajDHIBP8AiGpAXXY1ymZBBrgiXoHMr5DJRCugDkCT5G5KJRK0/Z0szCfGHAveQkl3nPY
         c6gxvEao76iE58TkeQrjW6FvAkHaAG8ctyjbzY1m2mhbKiT1TZBJgR03OlZhewAAop8q
         Q8BA/pgThoKaLpz6jD6Ghde97S5k/HwG0ejwBfJfaw8dJ7tPfJR1tuNnhDFedI4tCKcQ
         CzBygqydEETsEX3UU2EPQL0BWkwkRJXRestHDMhtBqMvZEn0rxE4OiwQgKdE8FiL6PaF
         Tm4Q==
X-Forwarded-Encrypted: i=1; AL+hErHvSuuiVMgTrJwJNjnXXyQhJl89gO/gS8uWXvVaB6orsQynls0E/aJsrH20jY6e6B6c10hP269Ku0oVQDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdw1mYLDhFtypSNBaQJEiq2Bi/Dsl35QlErDlumc1z0d716CYi
	RIE9Wljaz0oCrmtHnahIMCe/h5veB3j8IFo8C42kFvTFdJ+6psILBHZ7
X-Gm-Gg: AZFdTZfHkaf9WfV/hELvbOnv/OYEhzaMwIWIGVX/xgEb1Y7dy0+0ritBiPPUwCrjbVc
	kbksh+UZIdQ4g/x7y7AucOY4Lodid+f/xXOGq7JbyD5+FT/945CHqt9r9sU9zjTCOxm1MXXAJpJ
	hTQ5xA49UuwEc3WorzORVANTxqYNtq50Ekd+iATdbUHVWda2BKeROzNSmucgGyjopwKsjPJEMy4
	3lrk/GdUrzkRYLd3BxrJpzyNFCXzNx6m+eW2flHSVyvCc6Z06Cwd/Kl8/kdaam6N3EBnUrcjd4k
	c/KqIQPvd1MTOAJ4t/ZOcuYKVeb/Yu2HYo0Vm4dm7pacCTq8nsxgj8xQxbWMFT4IgWxwT1ZQ+20
	weEg/1etUyb5J6San2FQSoVY/3vDbIoIfJ6aNGEet9ea/vpA50nUDRWtCoGSRfcPRe2VsYIXUJQ
	GGndjpcXDob9VtV28R36hbTDY3TRSKoqnJx7+fn4uSSZoPQo3M6tA3GP1GizvR8S3iqv8qAmIA9
	oGy3Z4uZXs2rQ9FBTQo12u4BX8OV3axQAJfChn/mbfVDiIc1f9KfOQOdZ7RxMXfgH8twBEUcNnW
	thC6niPCJp4WOX4t0e4scgzDKBwbYY4/ByZTCOsoOltQga5H2FEwiBnB4sEAhJ5xUbCxnL8fOd4
	g6uZOL0+UJLg=
X-Received: by 2002:a05:7300:6d15:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a726168f2mr6433130eec.22.1797593188453;
        Fri, 18 Dec 2026 03:26:28 -0800 (PST)
Received: from localhost.localdomain ([2001:5a8:68e:7200:f589:bf99:10c:9259])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm19326499eec.3.2026.12.18.03.26.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 03:26:27 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org
Cc: Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH] rust: sync: refcount: add documentation examples
Date: Fri, 18 Dec 2026 03:26:04 -0800
Message-ID: <20261218112604.73974-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Refcount had no examples; add doctests covering all 6 public
methods: new, inc, dec, dec_and_test, as_atomic, and set.

Verified all 3 doctests pass with CONFIG_RUST_KERNEL_DOCTESTS=y,
CLIPPY=1, and rustdoc.

Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
 rust/kernel/sync/refcount.rs | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/rust/kernel/sync/refcount.rs b/rust/kernel/sync/refcount.rs
index 23a5d201f..f059b07e0 100644
--- a/rust/kernel/sync/refcount.rs
+++ b/rust/kernel/sync/refcount.rs
@@ -18,6 +18,20 @@
 /// [`include/linux/refcount.h`](srctree/include/linux/refcount.h).
 ///
 /// Wraps the kernel's C `refcount_t`.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::sync::Refcount;
+///
+/// let value = Refcount::new(1);
+/// value.inc();
+/// value.inc();
+///
+/// value.dec();
+/// assert!(!value.dec_and_test());
+/// assert!(value.dec_and_test());
+/// ```
 #[repr(transparent)]
 pub struct Refcount(Opaque<bindings::refcount_t>);
 
@@ -43,6 +57,16 @@ fn as_ptr(&self) -> *mut bindings::refcount_t {
     /// NOTE: Usage of this function is discouraged as it can circumvent the protections offered by
     /// `refcount.h`. If there is no way to achieve the result using APIs in `refcount.h`, then
     /// this function can be used. Otherwise consider adding a binding for the required API.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::sync::{atomic::Relaxed, Refcount};
+    ///
+    /// let value = Refcount::new(1);
+    /// value.inc();
+    /// assert_eq!(value.as_atomic().load(Relaxed), 2);
+    /// ```
     #[inline]
     pub fn as_atomic(&self) -> &Atomic<i32> {
         let ptr = self.0.get().cast();
@@ -53,6 +77,16 @@ pub fn as_atomic(&self) -> &Atomic<i32> {
     }
 
     /// Set a refcount's value.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::sync::Refcount;
+    ///
+    /// let value = Refcount::new(0);
+    /// value.set(1);
+    /// assert!(value.dec_and_test());
+    /// ```
     #[inline]
     pub fn set(&self, value: i32) {
         // SAFETY: `self.as_ptr()` is valid.
-- 
2.54.0 (Apple Git-157)

