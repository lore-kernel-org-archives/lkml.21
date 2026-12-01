Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090922;
	b=5rFdNAq909/fvusSHykoQfp7UfLhcLSj5X4f+8lwB55YYWFw7qTWnEf+WPhFekEoeQwr
	 JCjEoZIPQRc/j4P/tgaz+NDjBzCLNz5tbDpylSNoLt0t0Du2kcczv9Zk2x/ovmUO6Bv6s
	 geVkClz46/5lxLKoP+FI/GerR1p3xMmtivCIgflnqKLyp9R4rzvD0gT2ywvD503CzhY70
	 F1Ii0vaCuwNfBn0U1/qjuVNfkhJg9BUMAKVwGm2mmcMIbvSh/4GDqVfB314pqH/TECx3O
	 t4GHrLgAbAU8mko4fpobTDslPYjfx2vSQiKevXa+GRHo+VLDrKKf+7+VRwonZ4DLEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
	b=tW0JEp9s+5UurCiRSoA4pPgY5a3UWVe3fyQwWzOtKKe9X6P0IxG9RKCjSf6KfXfRciBJ
	 8tU8mFBuXVYBPJ9+xb4JBfn/l+uVTWHs8mqAMyw3kM2O0b1Or6nvtiV5Bp2qPBpaCpgoj
	 u9iqYCHRE8orqWkkSheJIwrdSrqcor2sZmftYI4NwW7H0sYoI6cDZIjdIWuAfglmpUbJA
	 voGSYOFv0EpXZGS3kQhZFdZkTgnyGzIbwxVKJhy0yrfrPxa6yBMWoJOFUoCOrKXIb0TS/
	 APsljngGvqODoiGSIFjjmVQHhnizwiV+zJBjyKzUAku4KXUGV+DYTNxQHVfR9GTiQNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE1U+hND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC92606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE1U+hND
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so91422845e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090920; cv=none;
        d=google.com; s=arc-20260327;
        b=F9Stw4yAajI3zd7nn6OJQbTkoYvCMmSCIYZeuCjS/oInK7oOZCsV1L7cZOX230h1HO
         jeB82X7l6M+EOW4qdGT3LVQPcqDmT3nZAgnZscY4AOzMnnkevmBUu8VPtyPGilSQ9Z8Y
         hb39SRQRb2V4t5turTMAORLaOF7hMYsSgdDmZIgObvf2a/7CoAkVw4xU32OlWdLPANxd
         GIxFQttrSVnfp9LbHzpeiwUAO21sv7LpbuhIXmJLxlldtO+Fhc/7t3Jl6RB+47bbbrMX
         szr1rj6ywZ6dyYmIrowsCSfND0wocHyEocnIA2g+MLJLFlkL8cz/NQPR9U2i2WNOvIUZ
         duPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        fh=PC2wfpKqOB3k8vwDVGvnhhXLw3j+3Tts0LmAAHMGUaw=;
        b=lbIbLCTJYhjk8xEXaxR36CJw/Bnw+amBWbiRnwgdHDNzxJMXSiD6Lg53v1E62mTM3r
         uCvWMv0v64S8cXXPRqZbqF+UOV14tVvVRvKJwGBjoRzDYKd7Bsxv2s39BdC0vqeTggHI
         imxH3GXbsprHgzDxa12xKpsf6W00EIWdJU7/F2tHksfAttFlIrvxh/Uey/TqM2UAzjzK
         NpDnk8sIdcngfNpxmqDpfqWnrmtsFaRre7uqT8uT9oLI8wfKk0mjokYyckox9p3KzUBP
         fkRSp5HkcHRdu6yTQ4K2osY2EON8BsfuDSFb2uuQE0TrnAghyKdeJCu2cww1xcd3qtl0
         mP2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090920; x=1796695720; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        b=CE1U+hNDOWYv1aEYwCQbgMUZAh+FZc3PE6cZhPixZJTMATqLS8cSZ5hTXXJGHgNTb2
         CdAmkc/cWI0tRH5KU/PzF6E1Hrp/hUjPbmwWiFABcIOGEbdnQqPmg+cThGFJVsW3eQJv
         wmGrZZZpM177dh2QUIox6RTRQsux+ky0Q2Y1ysN34AYj8oVn+4ngIBwcgvRltTvQs/dO
         McmJRZRTNVpAZ0D65jIDR+S+SRgjbUGzF6HUHHA++m/LtrUEM129fBvOhaJOKa002jVK
         dhPu5dHKYTxp6lRF8ycqVtv3fx76hH4l6i9qGGeNHXVuvBx/i5t/enH0FzOTub2R+VAe
         qf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090920; x=1796695720;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        b=1Ty6255S5jkvIVTMowjbX2oDAKe5qtxWYp5OnvGryz8D7sQBO1fHiRjdS9H5vUnYth
         VCnKNpXy/X7+O4K7iwWQB+LU0Eh1KmO+dz6TO9MH1aDkYtemphBFSqJ5xaiEejqFeKpS
         QsFrjkyf091/lqAk4djDGlXGkOwXn/yPYApgEeuSlJ3WRBa+EXhdeJYiMZ6BdttFT4j5
         axRcmbbCQ5jDpgbzxf9ORg4KnhPjaEo2Don+20VLdmeMwwTrPAV8dxOpSBtPdYQIZHpI
         DEQ6NwUA6r91D9x1qcXPmEKBNFrhbyGhadjfV0kMCPwB4MKp8lf0fg9URm1H/864Sxag
         JZag==
X-Forwarded-Encrypted: i=1; AL+hErGLKy76J9VddRtrm9KCjtEUwgS0GOpUs3ziGUiGYwgrRi0qvRNAIA7b/ZIatMU02NCBXtr0wtWUNG/EceY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R5EKb+g6sOLFpNIIoDvl7ZuwbcnqhnYIwJlGIQoSkScNtv73T
	/5MnRLqTwvnN3hTUAxyN3UhyC6S2PtxqjQvERfDf0xWxU0Id7FKmZljqx+edwA0acG5oLrvKWJC
	uco6HYtEtevceR+Vh1R/HyelwzbbJE7M=
X-Gm-Gg: AZFdTZcy01R4cBAgsNNnevLwSOjvF6oHg82+MJdtHflSJg2eh8R/quLjGIqFmUPHBAv
	ZkvzH9kltCu2iKbBg/rAGkBLZ4lS+kqpauuBdqcKemL9eYLvOtstlLtqTLaXIJ7HKk/RiX5AZl4
	ZQxbwPaFZwkOY/RGe147jipzlSrUysYowZa71MiPtfz9ThnG38Mde2/aZiw1j332YshXov9OcHR
	u/behYMGhXozQVvzlKU39yXkRO1ksDmhLXFw+QowbZ5X7fw4ltLgSHStgZ7DsNvnfQah4fFPXlq
	hdnmp9V61PBlerOFQWoTxXIHCUIHx8ePaMk1IeQh/3ajX39zBsUurgsUhb1ivSfRdBsvYA8I0xL
	HS9X1dDliNaGt6t1fEY/zfbsVG6yFiyCwMkNFl2kDKn8tC92zasHyHNSb1EoX6Uctu9lIqRof
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id
 5b1f17b1804b1-4bb88813b35mr719286945e9.17.1796090920245; Mon, 30 Nov 2026
 18:08:40 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 21:08:39 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 21:04:28 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 30 Nov 2026 10:13:55 -0500
From: Poil Zero <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 21:08:39 -0500
X-Gm-Features: Aa3M54ppAuuc62kU2iFJchUGQGnAb7-n74r01fZwmuQ2suyy-7dpQmVyoWwfrvA
Message-ID: <CAGdLfDcTi2u_VWjmM+onmrK8OUJq4-Z3r_hcdtD92TsKHwzLzw@mail.gmail.com>
Subject: [PATCH v3] rust_binder: unregister shrinker if binderfs
 initialization fails
To: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

BinderModule::init() registers the Binder shrinker before initializing
binderfs. If init_rust_binderfs() fails, the driver returns an error
but leaves the shrinker registered and its list_lru allocated.

Unregister the shrinker on this error path before destroying its
list_lru so that active reclaim callbacks finish before teardown.
Return the original binderfs error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).
- Reflow the safety comment and resend without Gmail web wrapping.

I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs
b/drivers/android/binder/page_range.rs
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -103,6 +103,22 @@ impl Shrinker {

         Ok(())
     }
+
+    /// Unregister this shrinker and destroy its LRU.
+    ///
+    /// Must only be called after a successful `register`.
+    pub(crate) fn unregister(&'static self) {
+        // SAFETY: A successful register initialized list_lru and
+        // stored the registered shrinker in inner.
+        unsafe {
+            let shrinker = *self.inner.get();
+            if !shrinker.is_null() {
+                bindings::shrinker_free(shrinker);
+                self.inner.get().write(ptr::null_mut());
+            }
+            bindings::list_lru_destroy(self.list_lru.get());
+        }
+    }
 }

 /// A container that manages a page range in a vma.
diff --git a/drivers/android/binder/rust_binder_main.rs
b/drivers/android/binder/rust_binder_main.rs
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -309,7 +309,11 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;

         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            BINDER_SHRINKER.unregister();
+            return Err(Error::from_errno(ret));
+        }

         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
-- 
Poil Zero
