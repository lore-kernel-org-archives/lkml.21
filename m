Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305446;
	b=iu24VZieRnWooWDCN/VkD/sNjx0521huKNdVsetlW025L9QuRwyQWvynchswzQqtqZCA
	 Q8pya2RklQ5f84pgxD7xsgvXPGvWtuBjBnTh8Bj7xD38nA12vJ/kNjtOUjTLZat6gC1L7
	 tADngmxrRiVoBzmWIMX/dImBdWt+iuEwhn6h4pgX5oq464+i3axfE7L5DUjM33VdMdz0I
	 1CcklBXfxUaP/RgYNMPcWHisfNX+qCXZpAtmJJOUUrUZTg8U2h/Qn/ig1WXTb8HWUwNL4
	 zXSIbCuSkL+BeZqJN5Soer11W0SYVYA5VJNa/Fn+ig9FUtBsslmwA7Y3ftbjTHpczHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
	b=XBaGpj6mA4LogJ/Gy9fgnoMDzAnFiaXjpIBxwfe3aTFjVIYOnJZjSAb+ooo9OFcR8OI9
	 RGOVJi+nP0x+xPx/bFTSYFiH8cXDaHb2n+kTlY0ZcRdhE5gDcswZeZFuX7vxmA/BtULVt
	 nQKb/rSPMr6+6WFMUTnWcMrUebLCLr8XQFBpjEgfINVtdXONevZQEfVWG7f/5QOMmIowb
	 QyCbAtAV+3xFTH9DNV0eKyTsSLJVIoP58CXrQ/EvbsU1/0CXcOU80uFoMNsRk9HysNSkM
	 z3bHkLdTxQpRL+2mp4+Fs2fSUiyZvzgnfUl6PUahghYFMJQd4FcmnEjCs76mXpFgxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM0G79wC;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CFB606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55CFB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM0G79wC
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso7145585ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305446; x=1796910246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
        b=kM0G79wCTVECWCsLPI+Coefvyrfe0CendLfpU9WjymX/95RCURyeVDgAXNb+j2aQtI
         gswya6hNdWLJ/0UN1dipxYuG/mFOGn/Vpa3UjF1ieQ/nIk+gYOxrpDRXo85YGCPYiT/A
         LYICLqUqzre04penpubial2nz3L/f3epbYK5cxbdSmMgCCyhgklTudJX1PBDlPtZLmct
         s0myGPBC3f1rZOlUv/igSXZTjkn5DUjA5qlVxvm3lLHqisJ+a1K4goKolow8li4syR5y
         Y4WpnZ/icrtOD2Bp5Z5yuVY9viJbpb21nwzqmBitsFARIlfT4D/l2spFC1gG0QYd7lXB
         mQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305446; x=1796910246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
        b=Z1n547nuf/8y/z8CRIRqrhqEesU+Ri3oMVV43kuSBu46aU824Itd2CXl/gLB07pgej
         OSM5D1Uo81TkrJESKYGyXrEbedPgNkt6JdWWRPc+W7j1xeWQ4WAdy40HHvMV/guEJypC
         gjDIgr81WRka0zIAL0t4fdIBtllK/cGIp+FcabGeSDLsmpmUXD9f0+DsTeIgiljhL07f
         a+482ZHMYhA+ljvoKc54emtgruoDsRqgVylQ3xc6BSfQM6WQCVjoAF1ybMg6G+2yWxPn
         axs/5r6Qdotxy7z/7RU5FVTBkMuMhOeubYaHil43YDSePgysCEdsttzvOn9CkiDqmFaP
         uJ8w==
X-Forwarded-Encrypted: i=1; AL+hErGvC/hLuqi8dYAWbayzd8aiqgOB/ekpwcaSy8Pp7pPAPFJLKBnL5FsfYaBDhzp0aiWIiki4iuIFbGDf8Tg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TBVgtNtLmuSOXuZcp4NvORQZSB46/oUKJPTIdZFgwZFvJ2icE
	byBZjA/1K73hh5HS0sQeuViGbbMouuYDWxSL2kFOmB7snmSUJMSxV9+c
X-Gm-Gg: AZFdTZd9fb88/4t84eGHjAO9b7Ti58oUg5WKazRSuPaGmVnjT3vLb1G3/Q2z6GTe+LK
	rOkwRq67U1c3nR5j2nNrDfQlVmygFlvITckMIpDQin4wTqzBYiNw1nJmMSa3NEW5mmdrkInaO2x
	c6pLbkfY7jQ0/ByAXeXnIrUfdFWDu4Fi1qFq8BGYD6qEeKSkqqmu1kA06BYpCSYxfOnppVwbbcY
	iPSIzm89u4++qUmOJORygPTWDltiAf3vrfoOJWAWMc44wwaXPZ21yElC0z++muD/6wIHKbjt5Fe
	bp8aBsf2i78QuIBR45RNQcQ8/WrCu9Zz42n69jnPQ7vq5Yo205tFx5tMgcDVZLb71i95VoUVx9s
	3PeiXMeBi8oaDoF9/lPH3TSI1g8Kyu54PKvT6qjrSh/rgPBqxPLQuI5Wsveiyo+NSZ8/u51GeQy
	rT7+5YaYYjewtpX7MHnz6yAmgiUrldoYtH2+lIN+2uk7CHZ0KKSDeXZiNXUgyPEFjm8jprgH2yS
	r3GBSyiYuTM3vEA8fyX1QadicDxl4BuAKOGK8MLgRjUO4a0KAwykZkT8g1yvK2LHCYATYWVCbEa
	LQ4s9Dv7H/IVf//LtxN4sHQfXFDnSeVrw9AHyUf9DgpuVtYavhI/A2zDZAT6+9uJCJVawt3w7/+
	vjShwAccl1g5WHk0ntRVwJx8Jm+Rm8ik+sU7xsU+hQQ+stg==
X-Received: by 2002:a17:903:18e:b0:2e5:1069:fc11 with SMTP id d9443c01a7336-2f197074e47mr18542055ad.1.1796305445541;
        Thu, 03 Dec 2026 05:44:05 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm121107105ad.54.2026.12.03.05.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:44:05 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Shuai Liu <847807867@qq.com>,
	Arve =?utf-8?q?Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v5] rust_binder: unregister shrinker if binderfs initialization fails
Date: Thu,  3 Dec 2026 21:43:53 +0800
Message-ID: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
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

BinderModule::init() registers the Binder shrinker before initializing
binderfs. If init_rust_binderfs() fails, the driver returns an error
but leaves the shrinker registered and its list_lru allocated.

Unregister the shrinker on this error path before destroying its
list_lru so that active reclaim callbacks finish before teardown.
Return the original binderfs error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Reviewed-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Changes in v5:
- Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.
- Alice suggested extending the safety contract on Shrinker::new() or
  making unregister() unsafe. I chose the latter: only the caller knows
  whether a Binder page range can still use the LRU.
- Document the preconditions on unregister() and explain why the
  binderfs init failure path satisfies them. This follows
  ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range.rs,
  which also leaves a page-lifetime check to the caller.

Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com/
Rust safety documentation: https://docs.kernel.org/rust/coding-guidelines.html

Changes in v4:
- Resend with git send-email to preserve the diff headers.

Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).

Previous revision: build-tested the Rust Binder object on x86_64 at
89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=y and checked the
failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -103,6 +103,26 @@ impl Shrinker {
 
         Ok(())
     }
+
+    /// Unregister this shrinker and destroy its LRU.
+    ///
+    /// # Safety
+    ///
+    /// The shrinker must be registered. The caller must ensure it is
+    /// unregistered only once and that no `ShrinkablePageRange` can use it
+    /// during or after this call.
+    pub(crate) unsafe fn unregister(&'static self) {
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
diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;
 
         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            // SAFETY: We registered the shrinker above. Binderfs registration
+            // did not succeed, so no Binder device was exposed and no page range
+            // can use the shrinker.
+            unsafe { BINDER_SHRINKER.unregister() };
+            return Err(Error::from_errno(ret));
+        }
 
         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
-- 
Shengqiang Zeng
