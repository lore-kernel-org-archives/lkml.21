Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268203;
	b=M4AgnpfJcAOkNsltS2Cc86AWIMqTX/nywlLH30tGIUIX1y1jvokkZwdJcP8bZq+jqEow
	 qwNWm1fUUUnIEEXRj9URFB+0zF0goCzBxvpRTdcKY9Pl+OZnQbbCHOkrZBtv9zWjJpZfr
	 MHlfHxVOpdiI508xwkR+WnfMYUDFKQcwMIBwedVfXXb+zsuwS6kPs2PlZqcX3YBrdEobM
	 5LTkMrntRfHtrRqY00M2WxZsTG2PegVMlEB064HZFXqTyJhRWyAfATFHKV05jLNU1tPtC
	 H/uA+HYQ8vGQNH13rfdgglhmoqCSEpFL/sIb2gzpDKCnBwvRZmyZkOYbS5oaEEBii6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
	b=J7PRoDPUEX+0ONdrKEX8iqGCmBttaBwuLegJJEwrGXvgveQXhiu3ahQ01t367v2K85CI
	 bbHb05Unv7xu6IUvqNKodhr6idUdcmW06KGeANOylvE6jGQWkPAVjUEsWp5As/FeTAPLA
	 mTO6BSy2DiM6uALfmcHT4syow4bowk8vjk3vb6pf3pH4veI8Mfhpx7pTil3gOBRgCg0FR
	 UTjEHj5VTqgfryRfZHVxeLcKehp2cN2lOfQyILWcdnCBVe7VlAjfevoHTaJWGuZ2r8kKa
	 ceNWzkY9SxGstpmh4On2amC877TJxGuNmlkF5DO5nF8nQE74sfafMvicxPIOurCp+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="onyoZ/xD";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9682606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9682606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onyoZ/xD
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso7478095a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796268202; x=1796873002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
        b=onyoZ/xDV5GwxJQeNnqUMtiTUNaxIR6CNH29BYhATbojCLepIylEJ8QTZAv2yrXcAS
         vV2qEzo4VOcWmbeYiUk71r6NGQiAAhd3OThEVUxYpyiq98w7UlhN/StCG/WmA2Xi5+3N
         DU/hMfFsFt2EFSLH9ZZrDnLIevWSnaWDZFg0JhTpCFYVGVI7gH4FGU0S9YZl8cdi8ymT
         e4iGyblbR34NniMAr2mLds7CurFWy/uLyODxIYlh7/1cvWUC5x6GNX9MXCcjfy2HCmwR
         A3Cw5uYoJUUywVznJde5crzwya5u7Bmh4p+22oPnLDzDly1Dqku3KDofkLtTbScaQjea
         ma8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268202; x=1796873002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
        b=TBihMlMCKrFBB92dhqkyJECjNMQCpjMhvB2uaLKOenfWD6VHwJq5JxSq00ru7Mms2M
         7diMtVAcW+wZv2Zy2EGRCJK3HIhrN1nfgoSDU/IRGn1tS18d9WXujdBLUn/5iGC1Z/v/
         fsiTxtrX4LI8urFyMGF9rv+C+LK/5Uk4n+lD+NyVSeEEA8DGc474xNooM8bYSCvNmfZa
         b2RXLMpusGnQdXlBdeTnx8FcSniPiFAv7v+UDmnD0g2d+wLzKq0AiMikpo1P6D5641yd
         Oqn1ARrqArejz+2RqvP9stDnL+PUqqFGnbUb6Io/W4cLppZQPClWYI5fkvx68pxZzomy
         pxog==
X-Forwarded-Encrypted: i=1; AL+hErECPQmEJZ7iM0j5OLIFxtca74nEGxh9flBIZDfYhyIsZkb4zmGw6wuXcSCatw8Cdy+HCxebGo8NaDPWe+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o+ejTUrTe0UIxvZlSi6r9GDxz+1RC/bMEl6EwQX/mgW2NZvSz
	O+E1q5XnBiUWooUAjm1JYcZOTXFKOhKnRGmIjuQdeY0zyIx1yIaaJ/MY51BsNMfCRrbZkA==
X-Gm-Gg: AZFdTZev56KViUvKWKO1ZxxQ7EHiVfbnHsTxEsdYkaxLNeTRjINyLpSfvGsdE7swB0p
	NYRkq04yQixK3EOv0YdTGelxQ3irdgHyUNjGc99hM0USyYx5S7GbhuVm+rz7u4+b4jNZ3Ch2jIN
	looUCW0xFFjMeClzZbYXQCVQ9L2/X1LP1r/kDL4dM9jAAizdqpVHaYz5bv/bki3QHw+S5fqP00z
	njjQK+RnNnpMpPxsQKoszty01VS8Mj9WMuKMc+Y5g78snJoU/fJgIgZ2q0mXXfZzEZJ/VJJharE
	yNWT3spY1v221HHBhtJLPM4/3aBOtf4+vORtmJeWrkWmjz1ga4v7FRgEuMrnqSGNpasQWXnfgQR
	kYTAtB8pt2+3b4bdMFZnaB1gHdS451w1xg4ZbqNCawxdAtpz8t9lT3cDqlfpBmnu8QJUECyWBfq
	9F1mMhcva75LSssYFdiy5AdjhjpQzAYZZ+L3i661reHpa9SJJ8Ajz6iyK8Q0Cr+iEbJDX8i+dSM
	y5XzK59C4cEEVFcmDIaf4Kn7RJy/W8NKzuel8C1SZOjQesNbxviRs2479KeSPDpU73pm/YTaqNr
	MTQpeZjQD3oDGERA0zWjO1YIxuirvWMzbaio1eiBoznUJuvD7/3sXjUgAJ1dtM06UVRmAYFE/Ij
	i8hBlqwJ7tEeen9b234USD4bM
X-Received: by 2002:a17:90b:4b0e:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b41c95c18dmr45017250a91.46.1796268202032;
        Wed, 02 Dec 2026 19:23:22 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm2017806a91.8.2026.12.02.19.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:23:21 -0800 (PST)
From: Poil Zero <poilandgginchi@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Arve =?utf-8?q?Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4] rust_binder: unregister shrinker if binderfs initialization fails
Date: Thu,  3 Dec 2026 11:22:06 +0800
Message-ID: <20261203032206.1039135-1-poilandgginchi@gmail.com>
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
Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v4:
- Resend with git send-email to preserve the diff headers.

Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).

I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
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
diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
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
