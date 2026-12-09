Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781205;
	b=Ct5qo6BNF4ZaJHr5PWFUH1j0Jlb7MjUCBhfvtao53Xh/aet+1/kGt2unrXOWf6gkLF0P
	 JW82SQZFKuV2u8mIjhIwmpHtqwInqciQ/kaYL2Bqa4K96f+WmAfAfajdfqPPUMbb+0PVF
	 4WIRKwxFs13SRLRfUiyt1aeUHrwTqXpqYn9+E+aTpt7/KIhcfXz8YtyftXM6GR/COiaIC
	 1v7X5FQVWf82ZE/g59hv/jwWH4PNUJSpqii8gaSeKG+mLhoVFIMRq1qPEG+DL1Dp7e5OT
	 dKtgD6BKS5s/Ij0bKLrENia4uZ6BkpEX+c1nqkiEntL2+QusFGIrXjIAhbkDjyb/Rtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
	b=CI50hE/kZzXu4uzdy6JXGUZt2Sk6IXG1OrnrYdfleFvZsmv1fiMcBsjP77b+Ae0Sj+gP
	 Ai2uGU1eBmGuHsPPCji6cVEpzeR4EIZS87ztDAW+qh+2nxD0wqh0o9BUgUVXXJGCbHWDV
	 PPqdR41cacF5SEuhxkobmwW5XMXBSvmY/oXal3UXrWQjC613Zqc6f/KqIPkY5/hNRxp3E
	 2O65wGdDPMrjwN+C9T1nRHPCzhioBqUTezQQlEk6Gh7v8/WY8G5K5stOvpUk7KQqN1cvD
	 4UhWiYqwfS7AIjr58+0aIX3VlonCKO+fgR3WbEkdR8KojfB20IYGGjNzLIEa+lQErJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmTjTG+L;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1582B606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1582B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmTjTG+L
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so577601eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781204; x=1797386004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
        b=NmTjTG+LWzFv+eGnmWn+Lo7m+W38W97+Nb6CT8VnYsRcBGMXUiLFkcPN+AXYiODTb9
         5oAPlbQAl4zUvZeab/RR5wwY5nQS8+QfN+OZvk8oNieMLdX4F5XV+WgtN6m8gvf0m2ay
         R20sU9mH6M4hI3KbeabCbhjjqNZ5FtABL+sXHJheTPqFMZ1df8cQbTGvNXcm+SZ6P13n
         rD6e3DgkwJPH1FpM2uIJQN/2kj7QtYfDPkH+pvtHrViM7F0wuEHas4g5/Dlf9jGS8KjD
         DygbJf7ngPamge6LkrYf9oYdGTJI54+eKUf1bRuPuZ83a1DSECO1ju82LUAyE+cTdB9f
         7iwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781204; x=1797386004;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
        b=s64FV69lFvGjDSa8NSoNNMEmuEANssLdkroukHxcFE0ktS+69/wY8vePsxkPwWDieR
         lHz+nMRqJ3VubZCEcQDLN0Pu5hqj7f/bHOoaODUyNDPnIQvQ5xL/yogeOb0JaFNjh0Rg
         xQXKMPhJ7vWxKpcDp2JnzyqmlPuBbYo8z/I5k7gBMvmVPbk1hAMjOjBhW47ve3UxEeoI
         8Zs4I4L8kCzWzVtk+2iDAx/UpAUsckNxTsMMAVNg5+QmP53eqCaHmcG01NPXsq0KGvOk
         HLOfyuMP4yrXAn+zuRek26XvMS3WywJZLEJvBKQqFV7RDfMknnRH5EMvpxq6NpMa2KJK
         Fwiw==
X-Gm-Message-State: AB4q+uHiMTZn5nAMcIIxPBhAvs3MWkUN5btB5vQwYOHYgRTI1ehvvhF8
	G98vVmCYqYwmhiD7CX1vTErPy1hCg1cegeMfrmaLBkRqzRYudcoR39OD9oSWtoDH
X-Gm-Gg: AZFdTZcm2xDadJCUPEU7tZO/Vh+o10qEtR9sQ0X5RiMlCJjAAn52rAeKn0kPoQRZIj7
	+QO+N74pATnO8IjAaXl5ZykU8PVlZpMOEV/rnAeFe59onsxeSUJo3GwUM5ZGyDSIJJucTL3tgoq
	Rr1z6fn/CwI2Fuj+vqfRzWx3Xph62WrOSTcMJCV8fXYrxBigJiLKD5GkXWAo0Qx4E6h5bpOTe6q
	Hu6cZ3B4vjr2Q9bGYbV4Z64VgXy8SbjkrP3lU17b00TNZX5E32l59JfLTFAbzA/ZnFM1AUu0sBf
	nEy5yKmBi5dIl3pTnbLaJDmPyvuC7gbCvOqd9YTjlMWCIaln8xTiQWGCe98csfn58B3EvtI5yyM
	04oZ4yGP47D7nwb69GeC6pU5HZwzmq+8yPgh/2riP2M/7OY5K4w9SLZexxGeiZLc7cjw3mIh1JF
	RJUoTf8wipRYDLhXJ2AXfuaGujmPacZy21A0a08ZTWYto0NNRUcFG6P0XaoAknRpmQR8qa6MVvp
	vhzEcsK1/TXh8z47MVkksWOIGxeJu2J7ACi8n8Dn/dGdFgxFEOMXrxLqAN045TFt2dSzj/SwZcB
	9rRKUfPhIO/wapIPEelaVEo=
X-Received: by 2002:a05:7301:1890:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389bc5d318amr1169144eec.17.1796781203921;
        Tue, 08 Dec 2026 17:53:23 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm2329329eec.1.2026.12.08.17.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:53:23 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>
Subject: [PATCH] rust_binder: return ENOMEM if shrinker allocation fails
Date: Tue,  8 Dec 2026 22:53:19 -0300
Message-ID: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shrinker::register() turns a NULL shrinker_alloc() into
Error::from_errno(ret). ret is still zero: __list_lru_init() already
succeeded, and shrinker_alloc() does not write it. from_errno(0) is
EINVAL.

With flags 0, shrinker_alloc() fails only when the shrinker, its
debugfs name, or nr_deferred cannot be allocated. Those are ENOMEM.
Destroy the list_lru and return that.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
 drivers/android/binder/page_range.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
index b0c797523bc2..d5f25d97630e 100644
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -84,7 +84,9 @@ pub(crate) fn register(&'static self, name: &CStr) -> Result {
         if shrinker.is_null() {
             // SAFETY: We initialized it, so its okay to destroy it.
             unsafe { bindings::list_lru_destroy(self.list_lru.get()) };
-            return Err(Error::from_errno(ret));
+            // `ret` is zero here: `__list_lru_init()` succeeded. `shrinker_alloc()`
+            // failing is an allocation error and does not set `ret`.
+            return Err(ENOMEM);
         }
 
         // SAFETY: We're about to register the shrinker, and these are the fields we need to
-- 
2.43.0

