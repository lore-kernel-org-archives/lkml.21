Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028404;
	b=YJPq2ES1sfl3owxJHckPCpButqlNAR9qxQspb2Dixf/3/BQxu9fYUQRvHDPOH1+St396
	 f02A/QlhXWGYMd3DgmfohSG1i6vR2H7YskIWGpP9U2LRCksxmvw8imW7WN5+7lkNJD2wE
	 Bc1njtChvhDPqLNeo233JCqY7MMRhR9CCMXCOeXw4OAwULjyqFHdCI5vuFSMgz3XZAjy5
	 m0BLbOZg1D0i3u7koliau8t5MTRnz8xuoiQReey80r6VNNV0pCDb0aAG4PwQ82wbEGZBL
	 pD1oltK5znQlUxn01B3xTS9S5FiLy2WZePJ8O+t6MISrPog0iKsv/ka+AuFY7Kgz0lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
	b=CJHyka9budgjM2FqUPAurgJaOsHo8Ddczeap93Cpoci/g+Kyd/xQ2tlI69qD+tBIZzth
	 f4l7iJ76jT5Z3lbig8PC/6YzJNwGe0UVG7mKGP1RgK72j7KjACo1tcQcoRE4FqND1Ad+z
	 Af6vMZ7/WGvuaON8BgNtefO0TuZVcKlhxS3upnw4QFHFyB7t3FgzsWZ+3Z1CKcL+Es7ZO
	 lpwBa2KnSYuZCN0kGz2jDRLZ0XdWrunRcSYfVlIEr0z1A5jNbfslNfOFFTExeMkwGvDdL
	 FRMHtEWJ/f9nSpLQjwNm/5yZbkGbiWpBcRKqQnjiMruxYKETkc7RyoDaeVf+XNel2fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpsQP14G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589F1606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589F1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpsQP14G
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso9048618f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:46:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796028400; cv=none;
        d=google.com; s=arc-20260327;
        b=KtlHsIZjDYMsOjbitv8azF1gpfIdGZ9jxuOBP5IgiLsrpPYn7qmd03lMJybswNsXx+
         YenQRQITSRaReM19IjhaICCf1WdwMAshIxCMBKDV6+BDxwFs5IDW10vQg3g66Lh3Wu26
         627kLFXCBBzwcLFtB2cXeHR0ztgN5jFYXDSpx7kL++PRd/d71oP86iEQcwxaxBUjfnNK
         WaKpZUxmwRtCnlHyFXgqhqTbwWhJjSclE0vzWnlNt6hvLazKk5M1vJZPAp7KlervaVFn
         p0j6d/MXNeRP6DL3fe90U2TMRtXOtmRSkzUmKwXMr64xDAaVbOkfuktNoz9OyjGAFeGR
         NAsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        fh=3WDwIoCsH/EScbvCysN3MtEBXU0zJeEVh5gRC2qGF1U=;
        b=aXOVkd28UYYp/HNNbscWiQbzdU1poKQKXKBiL2A2iAUsZp3O2+VZpXDwfSLLd2nBVR
         xXXRoc3RNeBv/gbiBOJ8+2JsyqutSDIqxFqaVHRD9URQ58WyGbA3k5jYgNsLB1yAbjVu
         +QojjRHuB0uxRwb6bT0xPdy3bRo1BMhGuxoGqpij/m+at5nnSLRQRPwsvorHIwAbPfvW
         E8W1k8lMyTPndf8WCdR7o17vKDYoWP84v0lTsvZYv3bd7zfUrVWmkETSOHwwYNE9Yvjt
         1MlbOQacswBZRHT7kaklXY+7u6m3L2VN+wG23OUkluJuzk0NRH+taYbMXU14iB2RBLL3
         6lvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028400; x=1796633200; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        b=MpsQP14GQVjYTfmIye5Zx/EN0d+E/WvcaOEKv8EJyQq32WuODgqn/IMFq6i+vDXbxA
         tMQesyjbtURff1nJOyEWfUq9oaC+BEvy2QXHwoAD8CjtSC21KvNSkW4TANE3p/pndwoe
         SCvzYbTCKFiyhjM3+Xudr5sO3xYSn7fkxn7vft3DP+O+7Bj4sif/bgFo+rB3IllgTZJw
         IgOdAWOUwXKBpbF25/pgdYvw8e79BEJCQn19MRSki+DAQjlNxtojNZmVzstrm0vkCtrx
         PPfqXVoxPvIaQTa5Vb1sVXw7UopLVabVUsVX1TEgPzvvSad5YPrt7f2J+o/PnQkBgjVP
         zUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028400; x=1796633200;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        b=25iPIXOLRy6bnSlXzUb+yp9G4rmBcDlvXPbdAkVfpHA6gKzbOR5+dTnFdd5YbTZjOi
         bYXI4hQsrG4xieLqwUqRR+tGQXd0Gv9LK12hTPrD3ZuzuaCGumLIoh+T4k2jPuzrSE0o
         3XHzvH7RScw/Mxq4ihDUQGqxh1NEEXJe/QhtMNEg5Lkw7BdfA3FZctVfWOC6z6vcLHuP
         eEQoR4dbGZwPkyTypkZWW3BMgCauzj62uTOZUwrPBLiYwZXCGQUEH6KWyqXxmeKneL6J
         IM0zP4cUy9zB/7ncKeNmmWugdorVd4pOOu3pJbSwCc5I1ZlFO78FNN43n0eceV4SXUmf
         p23Q==
X-Forwarded-Encrypted: i=1; AL+hErGNs3K2PH201hcZg1Eg6sAgF70cr3ZKxFLIXt5n2q75V88TWUq2mvMgSz8ZvdEWYi/C7r5ZX53scVNK/Fc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ofaVh1ca2+BJ64zSIQRTLKYy8vbPAv6VSN/lZdCFHJdP4qtA6
	pmkLr/L8xC42O9N4q8sJW+rMf5t00QELml5IOQXe8YpClkuYN8pyfql83Q1kIvQCUzhoURx9ype
	i2RcWpy3/J70jk7XAOAJs+p2w09j5U0w=
X-Gm-Gg: AZFdTZfgAIO58wrMJgMxxqPVQ4x1fBgYm1Ku/39iz7UMHVpoOWmmTxH4k3i41Gqpqhz
	8puwdD/ljPfMGR+He91aDrS3UG2PCDZXnu0W7vPkppOhgTKsKq0eGbg8Og68k8oCSLixmgeAzWZ
	ppx9AHLnhRlxh5rIPEr2wzBIrRBxGdTA76pwNb7wYI806cSmvUWBqu+p8/Jkc4QJctjIMY1qD7i
	H+CVaR4PqK+VcC6dJGXBASEgnH80l8D6MY1Jw9zY2z5LpPvTCCQvnvObk1nW+FWGdyK7RRS3vHJ
	WTJbiRGdhTVvL8bM4dedjKuP8bPESCsXEcNywBTMwt2ssJ0WTfJo+UpSr/juG0VkcWBg+gUc+db
	rnoXxyEsZW43JjzeGsKv60L+L/OcGVLwZuq3VAC9NMLlZNbwHtJ/KN1GBzQ==
X-Received: by 2002:a05:6000:2f84:b0:4a6:4f35:31fa with SMTP id
 ffacd0b85a97d-4abad5ac888mr67305953f8f.3.1796028399554; Mon, 30 Nov 2026
 00:46:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:46:38 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:46:23 +0000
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
 Mon, 30 Nov 2026 00:32:56 -0800
From: "Poil Zero(Shengqiang Zeng)" <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 08:46:38 +0000
X-Gm-Features: Aa3M54oyDiKX6CHza1hVU_gn02u_zXnr9bCsctfqPe4Pzpob7cOp2rwpKy4Y0e0
Message-ID: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
Subject: [PATCH v2] rust_binder: unregister shrinker if binderfs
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
Signed-off-by: Poil Zero(Shengqiang Zeng) <poilandgginchi@gmail.com>
---
v2 fixes the line wrapping that prevented git am from applying v1.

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
