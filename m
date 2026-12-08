Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746269;
	b=ddq3xvgr+YeW9Kr9ZWC6hgUWhj/nTQwwr4c+Y9xp9RG6SqLpNZoDib+dsJwqV9XWHXLZ
	 wZHHPSVgU0F+nKnMTQuwNP5IhXx/qCnNYhqxH4fsLElLoa5A6M1iJaX/0H9rxU54/19at
	 WZxOObrz0D+4KxpKGLkIWH9pkSXPliHZzN/A9R0oLJBbsq+MvtQaaXJNLFebl0NZAWRhX
	 YMN9xG9RwWV8yDefBVsIxKmNyAsSLgshM23/PTqR4KpUfxOaOwu1yzNQdQolDZtFX2Mbv
	 iKmz8FowSZXrB2SSi28IBbpvN3BrreYE47nZ9gNoqWxI6FWp1ml+1um/+LQVj1LDVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
	b=tFycMKJcDkGryNgoJXLkjOLECKVIg4QnQAwlJZIluF+96TyXG8ULeHz8SmBWKM9RyVxX
	 9h/N1OPYURZif1gQGNzyXedthQMai3LlRzBN9JiSHkansj3V2WmkAhg/7Sqlhzi/aB2J0
	 ZyaghfbhKKQguCFsfInWJgH66ZYLeaCqZzTP/3fOESRFEL0S902quQ2ATF9kfom77TiEO
	 nqDaj9N2V5vMbIW1JvgiIreXi9Z9Kyz6xBZyTJQzZ/MJhPMuUQ66Uq2cuaU8vVdgnzh6X
	 2Bm1SEJbG4/ewFGyrrVKPu/UwOcmubmiy53hj1SWBFjE/nZp2KzjBQVyumtP1BZFBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nDFw4O;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD40606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nDFw4O
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so6669572eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746268; x=1797351068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=f0nDFw4O5KMycOCqj5SXKVmdN2dgqoaRuFosbKc648dn0toSWPfkJhJHBV4U7VK1co
         uNW3Pwb1mPOuDK5ExMGXnts8YQFngP78GfICMqdRfvwNL6VOdVj52Xq+U5BBpk80wrPH
         kKFrmY9ekLyeuS0uOUyc/WFKmH8n4GVS41qNKzfhHkompObmfqu/GSwUS76aTRmhP56S
         kDtZ2qh2NOOsyCGmdUHoadb8dNIVv65nMLY0j+PY7S4VpjHsuQOXD0epiZbyGV0onuSu
         mdGTtCfwpIAwmXYehX8L54CxQfM0uzHvLQAzGuffj+RQPZbt6RbsBf+vuMqIvxK0VXca
         n3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746268; x=1797351068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=0OzhwmrFr0QdJ5f9qZT7MNQ7dUriHJ1ap1rZEicvJV3nnkLfUeSXsMBszweka6bKkg
         EijrqxuTRmolpDnzoeoY4+Pga7myUQLxIyP8mPIE3pWabDoYeT3W8kdM628mPwxcBDou
         aMjOaSfuBDRhUBUZL6InbnkkVOzAk7v1zQPQy4kLElZCAeknS0lOgO9NMXQy4L01bOxc
         FXwPUZJjiJDGAI9fcmyp3W8o8GVNxfb3j0Zx1pYec6Yftl1X5gWA1p3pLOzOvYS1WHM+
         bSibvRrMSwTQQHtSLIa429elnozaz7c/K/BQCP9cNYWSUqJOBiU0k/iagp4ASyzecU0e
         A5/Q==
X-Forwarded-Encrypted: i=1; AL+hErHqjtzQ66pqC4bAzTUZ0etuCgBUdHzKAYHrMwzFmhBx0pIR6nihE+QAwHvApF2dIxYLGjE+Q0HqimNNuVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPgSGGVjky5NTNDUvKr4zylgsiO/sT1bYEPXI1irDjH6wmgZci
	42avKSOjqQGZidTgCexLTI1yxpP0XBg/l4P7HxAqcbH48gyU2nirikY=
X-Gm-Gg: AZFdTZf8vPzXAWFuECD8bC+YMHy/zsDqf44q2TuVL5HvCGhQBXJAV6Nzf1ONdvRlAtW
	80TzhNK7EDrKqubkkkZlr542huZZ5ZdMgBAlRG9q63Xm8B16k2hWyFFbZ18CVGw/sf83FihNoRl
	SUb5rmrEeGrEUTp3lARCUy1uW2MChP1Auz4navozfX5at0Gm3RMiZ6JVIKU1Ln7BM30RDI2S36P
	4ItdQ3UzUZw4FIv/y4ESnI0lyQPW6PcTyLxfkGoMI/Cr8yaiDZyl9olAz0Slr5D6XLF6ZEEU11L
	i81yV34QHra4BYmXWQrClpuBCcKtYdsCJoOjVNsnPxGvwitmP/Eh6L5f6CZWVXWWLejP22kXpIR
	NaVSyoM9Ax6GecneDGSH/E+W28ctCTQWhVj7aPOxB0TfW1FgxKgpg/yNaQLzuVUecw3Jhrlux7E
	MHDrxYGXShFuJN6RrpMDIKkk2idQMLTLZWO0EXzeRrEiOyLH5WnkBdF2210gUs8SGpRUnHHfd/v
	y5Wyyc5WTuOlJWJdca+LV885JkNie+p++GahDBNcnVq2T0JAGIRjyNU7Z4Y/Hl+mN/4cOABKa0L
	yspbFT+ib6SSgHqp9/jPCEEmaaVhXJcOW2NiDjtzJeAQZNPHMKKfsw8V+bWWKGfNxj0mV9+AWBs
	cZQyUW+j0ilhLxZmKwwTs2cMSJfbFQy5yh9CVjUfq
X-Received: by 2002:a05:7300:c397:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38752155d89mr13816740eec.13.1796746267615;
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
From: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	k@chaosmail.tech,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [RFC PATCH 2/2] rust: platform: add platform_data method to `Device`
Date: Tue,  8 Dec 2026 13:09:24 -0300
Message-ID: <40600681dfa2504a74a364b75b52b5bb873e8830.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new `platform_data::<T>` method to `Device` struct to access the
device-specific data.

With this method users would avoid using raw bindings directly making
the access more idiomatic.

Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
---
 rust/kernel/platform.rs | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ffda0a207f50..d0be9bed7cc0 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -310,6 +310,23 @@ pub fn resource_by_name(&self, name: &CStr) -> Option<&Resource> {
         // returned by `platform_get_resource`.
         Some(unsafe { Resource::from_raw(resource) })
     }
+
+    /// Returns data associated with this platform device.
+    ///
+    /// # Safety
+    ///
+    /// - Callers must ensure that the underlying device data is either null or points to a
+    ///   properly initialized `T`.
+    /// - `T` must correspond to the data the device was created with
+    ///   (for the Rust path, the `D` passed to [`PlatformDeviceInfo::set_data`]).
+    pub unsafe fn platform_data<T>(&self) -> Option<&T> {
+        // SAFETY: `self.as_raw()` returns a valid pointer to a `struct platform_device`.
+        let platform_data = unsafe { (*self.as_raw()).dev.platform_data };
+
+        // SAFETY: Caller ensures that the underlying device data is either null or points to a
+        // properly initialized `T`.
+        unsafe { platform_data.cast::<T>().as_ref() }
+    }
 }

 #[cfg(CONFIG_HAS_IOMEM)]
--
2.47.3

