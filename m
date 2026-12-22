Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958294;
	b=FsxP68PM5nYQpqyIOwpsRvGP3yVlVZRAnF4tGAFSzEM3McgOxBuzHu78Iq4LRPWNJZS8
	 jc/TUsT8wTvbk64YsCQKHOqXeeQGJi1jx5ejJCOXhlUo8sb4RWRcHeLzHYiD+/4n+8Y8O
	 WfYzr/a/yiWBocYHnmmyZrOiKSOAHqNH0s4KN4igtGLBM3rQ15wnQUXVLBtTXmll3xv1J
	 neNAZ5/HozFItG0aEPVTZ0o6UgzYTEjLUIz70ee66/D2FVdYUBSQwe2Xj7C/R/liKksGo
	 xR2d00rx08pWwtewoMCfNJ5qmlDFdCZS9CDtQj8igzg4e/ty6w6nPBPIr9yns+fR5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xAGs2FacBpzAhkHyiYgfkOpL9cHa3qMXkwEtuBwwZLg=;
	b=Ey/vjUZbvp2OU/ZEGUE7Ix28nqoVCEmWh3sz2VUm/KbS6llZ9SXI5jtzATHLPM77OYey
	 3Df5dMKSOBJM5OGZ1tZz/IL6CzkYGP70ORD2oEQFFYJLFrivxI0+rjbEEG8RSRP3TAIH+
	 MyfRx70EjRkkc8FgpvUvx/WR46+UzA7MHQZ6qfx4RXl8IDRSdjzgWsrwDHvPTqJmp8VTI
	 ax5R6cPGJoYLgn2zdb9pozGyWtLVC7reaUOdDAbL2EkTe5khavVK+2UBE/FW0aI8xbp52
	 6nr79aSY2+JiESCQB6gIcwVyzfkYYgh6Wd2wwfhMSpDwj1vUJIgtBOtUYLTCu30kfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRCqGL1a;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F49606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRCqGL1a
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso7803645e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958292; x=1798563092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xAGs2FacBpzAhkHyiYgfkOpL9cHa3qMXkwEtuBwwZLg=;
        b=ZRCqGL1aOg5g2XU64A6hqEmfqV+Ze0O2mfTw5HKn1MejbemP9zDuWGjYKrQQSyXtsT
         RW5H0+s2sie3rFWmmG1zPZ3+7zqHWNr9WQ7/6mr7Dxu9Y7UnJvkAscXMblHvr9E3muIc
         lXOxk3pzSI+VLSKlZOKSIwkLVEjGyCSXzEce/h0iMuyk+ET7QL/Rtn6uMVRWEv7vjy8w
         9jLIzyzjJHY6SoW5Gcnc1FpS/0PHaPwOtlU5LvhatTVCLOKcNy9exuSiSykUMmf4Mut8
         dEWDwk7prAdZR6PPb6CtbTE8pxjqdLRTPWDhRNEuBE1aLkELK4HWx4pqW/7djZuR+cXe
         dr2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958292; x=1798563092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xAGs2FacBpzAhkHyiYgfkOpL9cHa3qMXkwEtuBwwZLg=;
        b=pFplLcPFQf7S5fml3YY9AmaohlwrOuoQzO6qPQ2gQD8jy97+re1DcWZlHtG2pyxUfV
         1yeoajHkhglHM4+auq33iSylbAbLV3rVN9KZACCXmKFHg/AKlb3HLtJUIAWn6+c3C8W3
         UljEV606PwqjkzMqus4AKUqZbFhFV/JYChnrViGhduunQH3v0gn25fO0FMnfLlOKWXix
         WlbNdmNNPBJaPCTnEIZAK7aQjKmcrjhqBI/N5RRoQaCFXxCDlWAPvZe4Mg6mpGhikKnQ
         iYr9OOCSDYUSA9OrCpr0lD++ZWeXJBD8yuKNYUz/BMEdFaGWyzxcqB0SifCCfEc+tvzm
         RHKw==
X-Forwarded-Encrypted: i=1; AL+hErGcBuaAXnH12L0nVmxuxAmN4LMV8PrYBYHEfW+gsKeDGAllEOu+Hq8Q7HVIfkI02dSYkgPW7Ul1vdjXR70=@vger.kernel.org
X-Gm-Message-State: AB4q+uESUxQXJT9qU0rw3WQ2t+Nzjmva07uHL08XtQkFq6L6+8rfZF2J
	Gbgqq8b51Q+31iN+WFZ63fHAhk3sLg52ctOlaV4Z/yzi3/Dn360nlRMW
X-Gm-Gg: AZFdTZcXTJIm5/zLIBqHYusjyhDmNThh+IjSPaU5vXVGCv78K7a8BwRosxVbu4trZ5x
	F7iF3NVvWRsx9WNEOWHir5MWePvaCqYffNd8C/wdmlMfZ5oJMz4OIB9lHdxxZn6FzntarFBtWqQ
	tNYot0oI6mlLdsftSfmi7sQomLNgP/8qXiPjsk0vlfCYSEjWJ80tDyFBPJn57/8XkyQgjwNDALa
	OXBJ+95HM41YNPyaJ9/AGVo5VIZ/GMTEjmaw5kqnqh26XH9LnPV89R5tdz+ko1IMnbsYgxwPE+s
	ZZV8KB9s07jpciV5SE/XZpnq5wcppBNlOZmrUkts955eW4bhCSDq7EAFnIPmzcUPLajAoB0Sh8M
	IZSqqPZVvWUCwczBsW/HF9VxSl4tV331k5wk6fomYUTAFWK14mGax6bfQwDmN/bSvxWm3EkbWQY
	p3v+pTLq4ulA6l9Unz1cLI+V2Gt8VmAXAm9+LWccoJ9LMQAheurg4byIkzKXMUhQeZ/fea8h3w2
	m+s0R0+0vZ5kahjkwlQE4idFerUQesYOaiFKIxOug6vrFkM2gWCKIPD04aijJgjpmXzyK8v/FVT
	kCd704qxvyERZkJFHWxNEw0c0u5i8eby7coRyjeK6F35s4b5O29/Cg4Y8q4/zXlGzsO96a9F7T+
	KUGof9eBRL3cO8GJPLuLXxyiaGVhO/EfV
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr52093505e9.20.1797958292312;
        Tue, 22 Dec 2026 08:51:32 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm26016190f8f.9.2026.12.22.08.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:51:31 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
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
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] rust: fix spelling mistakes in comments
Date: Tue, 22 Dec 2026 17:51:26 +0100
Message-ID: <20261222165126.68030-1-lorenz.b.barta@gmail.com>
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

Fix several spelling typos ('guarentees', 'architecure', 'accesed', and

'provding') in comments under rust/.

Found by codespell.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 rust/helpers/atomic_ext.c           | 4 ++--
 rust/kernel/drm/gem/shmem.rs        | 2 +-
 rust/kernel/pwm.rs                  | 2 +-
 rust/kernel/sync/atomic/internal.rs | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/rust/helpers/atomic_ext.c b/rust/helpers/atomic_ext.c
index c267d51905..4d7c944b95 100644
--- a/rust/helpers/atomic_ext.c
+++ b/rust/helpers/atomic_ext.c
@@ -40,7 +40,7 @@ GEN_READ_SET_HELPERS(ptr, const void *)
 
 /*
  * xchg helpers depend on ARCH_SUPPORTS_ATOMIC_RMW and on the
- * architecture provding xchg() support for i8 and i16.
+ * architecture providing xchg() support for i8 and i16.
  *
  * The architectures that currently support Rust (x86_64, armv7,
  * arm64, riscv, and loongarch) satisfy these requirements.
@@ -64,7 +64,7 @@ GEN_XCHG_HELPERS(ptr, const void *)
 
 /*
  * try_cmpxchg helpers depend on ARCH_SUPPORTS_ATOMIC_RMW and on the
- * architecture provding try_cmpxchg() support for i8 and i16.
+ * architecture providing try_cmpxchg() support for i8 and i16.
  *
  * The architectures that currently support Rust (x86_64, armv7,
  * arm64, riscv, and loongarch) satisfy these requirements.
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0..c868de264c 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -235,7 +235,7 @@ fn make_vmap<'a, R, const SIZE: usize>(&'a self) -> Result<VMap<T, R, SIZE>>
     /// # Safety
     ///
     /// - The caller promises that `map` is a valid vmap on this gem object.
-    /// - The caller promises that the memory pointed to by map will no longer be accesed through
+    /// - The caller promises that the memory pointed to by map will no longer be accessed through
     ///   this instance.
     unsafe fn raw_vunmap(&self, mut map: bindings::iosys_map) {
         let _guard = DmaResvGuard::new(self);
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304be..6faebdd23f 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -318,7 +318,7 @@ unsafe fn deserialize_wfhw(wfhw_ptr: *const c_void) -> Result<T::WfHw> {
         chip_ptr: *mut bindings::pwm_chip,
         pwm_ptr: *mut bindings::pwm_device,
     ) -> c_int {
-        // SAFETY: PWM core guarentees `chip_ptr` and `pwm_ptr` are valid pointers.
+        // SAFETY: PWM core guarantees `chip_ptr` and `pwm_ptr` are valid pointers.
         let (chip, pwm) = unsafe { (Chip::<T>::from_raw(chip_ptr), Device::from_raw(pwm_ptr)) };
 
         // SAFETY: The PWM core guarantees the parent device exists and is bound during callbacks.
diff --git a/rust/kernel/sync/atomic/internal.rs b/rust/kernel/sync/atomic/internal.rs
index 9c8a7a203a..8442a41764 100644
--- a/rust/kernel/sync/atomic/internal.rs
+++ b/rust/kernel/sync/atomic/internal.rs
@@ -51,7 +51,7 @@ pub trait AtomicImpl: Sized + Copy + private::Sealed {
 // be added.
 static_assert!(
     cfg!(CONFIG_ARCH_SUPPORTS_ATOMIC_RMW),
-    "The current implementation of atomic i8/i16/ptr relies on the architecure being \
+    "The current implementation of atomic i8/i16/ptr relies on the architecture being \
     ARCH_SUPPORTS_ATOMIC_RMW"
 );
 
-- 
2.53.0

