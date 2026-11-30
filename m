Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025726;
	b=oKhIhAkqJMpe4RHnrDWtHQW3PfLggdssl0TAi3KtwZ3qSFH2pYzPTXvxlG9DOIDmDRCg
	 cfzJ/uS3FjzV82g//aBCebFgOHThU9A4VeVPlJcvafRsQIRIkQ/w9apmKxrSF9AzLQr+y
	 CYSuADMgyrWBrVNdMekiijGEo0HZXUSSkEwQf/MqqxuKTZSNzXWMTmgg7ehdGkMh5B54K
	 MY52iVisDc4rf+ykXYKx6Av322Gje0qOl6YbBlYx3hyuS+saYd6yV2+8bmqZHsvzNDAtV
	 M2HzUFc+mTD2QxVUeYIRJyZ/rPW9MmOH4ZouO/IhqmYuCYSAYcLyaFAk8LbJKS6CJ+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
	b=o012iwoOgfEbeZnnx6STEw5bY6T0FfQRiRpDQle1FCPq+47xq75cdaGU6Dr23PJstQJ/
	 hPVGRNH/lJTjPCpVJF7ItME5GA+6hIqJu+hfmNe9gVzARlfOOi2tEV+iK2nGI6aiPuElo
	 TRvN8OKupTsXWsiYk1SpCuNVb+LzPbuh1BCwXzFf3dm2erfk63SLfjcJGhSD1C63hUo9I
	 Tw/xB9CYQZRrM0pxohXiOo4/xtA8fogjeD7ba1ZwRjxawHHw4symfrcpAoCNPkQ7rwX0Z
	 vYU6ekbJigFFIzRsq16eY45MaFlai4t1AexZr5XrBz1q1b1ympvKFAusGjgU3ahWaEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2gbPGCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A8E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2gbPGCC
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d21051042so665949866b.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:02:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025724; cv=none;
        d=google.com; s=arc-20260327;
        b=mMYYFDUdxSbHa9AMHh6yRparS6VA3KDGXP/3DfRjJSGxuOCGFsoXM4Rq7VzLNA21LL
         /aMNDYhPfu+3iMZOm9qi6Vqv99oX97TRfpKh7fiFwNQNVF4pgzmLmohlLE9rDiSsZBmT
         3NFejgSihRj35CqnttH+8KF5S+QYiOO2f2/1eC7abP+cWxcGdCA0EoD8TGzI4ri7ptwy
         +BNE8nhyAkuUnYg4vl3NkYT9N5Sw0tUBq8YWBlMI6Qst4PRaQNcoE8D7DdBIxnzqiQRl
         znAFCOOjMJ6E9anVln6A6hubj98BHgqxEQj6h8clWkEKRyxVz1M/N6vsAeSIc6CngIwf
         HYXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        fh=9y+FMUshE77ALimv1tuzOUbeRlfRsYuH0p+aetr4El0=;
        b=ZFU+tsiOPQy0ME+qfULfl716qX1FHU5NyBXYm8luna0u999iFzly9RMPcA1BDS5P2W
         SzdFJQGcvpPG4lcMIN1elxFUDUNP67JS1JSBtPGW8saO+sprE3coq1PnDAU2JzYlDwoa
         wRkYQKLGjDQlzcMbafHTj86cLgJckGKtz8bE687LCjgVHToKyIzmnhup/xz2JQppQQKX
         6QntYqDWKlbCmDIl785+ZpFBMMyTiAxoCR/rsQpMIqVP0PV6R0c8ufi7ATV12ijv3raN
         BHT7J7O6EpJVrnDysMob1T671zEpd+Mpq1MKTtQUxcAI/CA5vDny1kGiyFnZ8RceyTtv
         fJcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025724; x=1796630524; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        b=Q2gbPGCCzSQyUOkfbffTI2/pt77JkX1Zuvg/fw/rOIyO1LOhI4VSoCAlsKTnYeKkEE
         iCyG1Im3shEWCZwqfzny2JGYRTcnOGaThNuTBtpDHwrbrLZb9/XrEixTJRDmdcQBjNPB
         g5IVpLGyxvW5R5Tq1XArk8ybWKJD1DH7Dx3etRpnGURTzSOa0PMzxS3WjOQEqFTCVBgM
         LC61bBoHzwez6P/dWdHnjK7E0dBneYZsI71tMpKVPA89IAZyUKMrOCWarEb52fB+jD37
         pRSs5JWg/FSiCiWfaVYMdjXjV7BGKqtc4+pI7GuZBLxkwdAGnWUIbEz85IbmUEIRXbvk
         AhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025724; x=1796630524;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        b=XpJw2/Kpf2Hb0x3UlmyftAoVFWGnz8jK+kHM5uU3RB2dkSnKw/cWu/JfZd88AvVLhU
         fN5AbY74euIyDpY2o3W/gdRgi2IJBUNxDsjz3/vno5RapKe+m/3azd/U8i2MX+v12i4c
         miLZE7CbLyl56twNSp/pn2Qb0JHpQg68RHAdHWL7Ch/BuCQbhJSvqNwlicGC2sRlEABR
         42NXfRiFCcX5thNwZsAv35iuEenB1oMaOCphdHb3xr+aCEZz1UrCDm6rtjLBrNq7c7Ux
         MW7Z7jUzq419cnrFvlykS6feay6mQxjadq/hXr6NlANsjFkIeFvlL2cy+7YGqt2NHTm5
         Nu4g==
X-Forwarded-Encrypted: i=1; AL+hErF1p3CggDl11AjQugJxWnDrjukBV778vffzwOT32j8tCCpsJvm+MxTi5C+lTCN7GONrP698p4lHsLwdFhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gn7FtRlVwnnQMccl0yp+5trlIFzx+mnIpSP6ramhh77Z/ReP7
	DhF9CVQ8lzJlkcXdVpXfg3qCL4pEs9Voh9nenerVWS5pj8LEUuNj9uek/I6nwNBnUqfFni2vByS
	16uYTTI9qHvA0nWO6eKVHBzq3shd1dio=
X-Gm-Gg: AZFdTZc3/WiA4I7fSosXwPcbs+BcN4QJ8ZDrn4d2vLGtinUa3+yu5WgeXwAl5eNbDCr
	5aLCESA8OuoZvbdIMEQicL9ZKCdcRoyS2+42e9wYOIgSu13Z2Ku55WfRdwOhLaZfEJxuLPWuMFC
	IBvTjsuCMZtnZ9m3DdI7R3/EosPgSgvuHdAmRlXunCWW6/aNLavid71wfy/0wJx1uybpyLnEW8a
	mMwqe0B8AUxN+ImpYtnC0UTX5YfqTy1PWFHUsCEf/JpEQusoneRpLUmBJsoJD0cxxV2UfNlyLEC
	bWw4apG+Z611duuN7NTM5HJGICK5KNgsjWQoi1Tzbxs5G4Ge60JkZYY2qz93xa33NlrtAPGBYc5
	OGcFuXcozJAdxiActTaZ52wLW9TBoE/p7M+E=
X-Received: by 2002:a17:906:c104:b0:c35:3880:773b with SMTP id
 a640c23a62f3a-c513aadb667mr2509512766b.45.1796025723824; Mon, 30 Nov 2026
 00:02:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Poil Zero <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 16:01:35 +0800
X-Gm-Features: Aa3M54om7yb3HFfevhlSpAunP-lGL2rOtSRzAbD6ZROjoVFhltWmqGQXn_Q4aSM
Message-ID: <CAGdLfDca_phe0YMpHqHMVJHkt2WUvYf8CMcvCVg0b3fq53QMig@mail.gmail.com>
Subject: [PATCH] rust_binder: unregister shrinker if binderfs initialization fails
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
---
I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs
b/drivers/android/binder/page_range.rs
index 52ffbf3..70bb3c7 100644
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
+        // SAFETY: `register` succeeded, so `inner` points at a
registered shrinker and
+        // `list_lru` is initialized.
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
index 955c4c3..1a4b86e 100644
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -309,7 +309,11 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;

         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            BINDER_SHRINKER.unregister();
+            return Err(kernel::error::Error::from_errno(ret));
+        }

         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
--
Poil Zero(Shengqiang Zeng)
