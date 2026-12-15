Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345162;
	b=u9X/AWSnAmq3SmKAr9nmUII3L7XsLSBXIBgOBO/hAu3wAtHd22NIMWTCksaiy1NQABgl
	 6Chhnbar18WBwPBo35gMFvDaCFzD8wpkXpxUtu6J2gTIrBlONA772cwymKlkBOkRRb9B4
	 3cXVhS+2uu1EvvXyO2BJl9YL8ZLkOR70xwjW7VbLPv3eFbZlZVNXztm3Qchbh/iE8EoCT
	 +3ICmf8pRf+sasiNevD4LXetajs11Ao4E1Fhjo2/G1krMm/PZFPANh7RDRRGzE+3MPM7i
	 FauTT55gOQAf273698KC+gF+yZvJZc1s7+2z4UpNYG8Z+pTDR2keoAcTw6tqdJaXtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
	b=JBO9uPtaIZN7RU+jmHGUghj3LCBalI8RN7u2nSKeCwW7chgggeIjItSEgSYQtyxt9du9
	 IwlkpNkdCSy30ZebanFhemK4XA0NQlQFDxJb9qZGZxrqXxeYeXEMOLRAoxxXBpx0xxfMh
	 nR7cBzMN1lc1+QDY//5PtrBHJXPaHmK1qE7808erJdouiO0jFKp1x6yjTHpgp3kr5Vz/S
	 5ZbUeG4e428nEsVAkMY2iwlS/JGLMNtzulhwaPFrxuemg/uiDaoR+SBYIRGFN64tkSKaw
	 f32xlUlgxrLsNQiXNoep+iFtDAYvoqSyJQe85Z2j6qnESkPwjpzN8+ug3E5AQxiYEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH5wxsM9;
	arc=none smtp.remote-ip=209.85.167.71
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com [209.85.167.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F07606A6A4
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F07606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH5wxsM9
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c3912fbdedso452604e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345160; x=1797949960; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
        b=qH5wxsM9NLZqX24nls1eNRDRcp7k1za50hZLPOsocuy22z5Dabx7yMSkYsAkSQqdTQ
         fGGZ1hm9Z8wps7aTS8mI1vjcE06AEP2ybsI3x27fa4hxmrogx44hRpMIBniu17zVXuuH
         5/yabB7J8tsBg0C3ogDYs3rPhx3Z0VgpkL2LwaufMZ52SI3osyjEQR/yrgMNvH3cmfok
         bopNxXgneJLlVTZ7QBFwn6loHHAQ03T6GuQ1jzmGiMAuOTe7ZoXExr2sXFpJfZFYV4Mz
         gS7VTb7uPXkgRG9dkx6WALEsIGqnniHlEbmQ9CqF8tGeHFWINESXfTFmacv6H79ErY2S
         tu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345160; x=1797949960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJwbUX3cx9yjQnC2PFRchnwznbXLMehVkX4Rwpn0KyY=;
        b=pwGX/LyKvXw+FQP8/pGXDQGxcoUeg605sMqwpEVY6QpVktuqr6cckaiGRjcvOt3Uy7
         RWRgs5IDNDjXq35EOIZRB6ycrtpG9DQO44nEGwAaQsnAbmW/fdMXVU8h41ZEDQpmahpl
         LqY2bhMOGCY03R/LP5O8HitTDO1JdEOk4dQpgcXhGsbNlsjEjyopn0Xh5tpG8zao9BUb
         Maz7jPmif9puQv1w0BvufK+VfgKb4aTz3ruVM+Xy2obdxS3vLhK1GyVbng8ywLZD7G2+
         4BeCj2oNG8F4yXtTsgiKZwXTNhzgczXML4iLU8d/qGGhJwzMHD8cx5LxQszBwFoor5mP
         JEKQ==
X-Forwarded-Encrypted: i=1; AL+hErF77e8BgoPH0zPJCTALzfExJxxNWBpQtdvGAInbjbEa27UP6PqpKlPV0tjBlEjvHV0togJM6msCrgSB+SE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvZ60NU5jt7sy+gMdpbYOL9lgZwbSbQaRBr16Lkx6c42pt2NS/
	hB1XS3nWiiFy8w3++c6z3WuPsFMCGNzErl0IqH7aduFGPMJqjxOFnYN9dSXZpnsLuS2rRBdxm5G
	Tcyi4JEE0pl2sblNOgA==
X-Received: from wrwt12.prod.google.com ([2002:a5d:6a4c:0:b0:4c4:b8e5:88fa])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6512:3f10:b0:5c3:35f6:bc44 with SMTP id 2adb3069b0e04-5c53f1f4d96mr921568e87.42.1797345159720;
 Tue, 15 Dec 2026 06:32:39 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:26 +0000
In-Reply-To: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=S7i68V2splzsIL+vqiO8nXq7Zs68LLybax6vO1SQD+g=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9/IH7afVE8IQ1RsnVlhc6hFCiD8dYpu4geS
 IMWGhSxMMqJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfwAKCRAEWL7uWMY5
 RluOD/9Oc+YHPwRhmgp8afiEGngjsB8VDjDqMCRLpX/jpcskKVK2W3bFmthbp7e0OWSZsPVSLZI
 +jzz/C+GXLSxAYSCJG6eRwCEdGm5x0+c5R+3R2MUPsAX8AjosvqA82Wsd8iIfo2JhCvoKryO1Io
 QR6mxmxclc2Ld8IVCSlLCisQmaCgtlJlm7tSRp9n1QVB/omZeqV8lG07daJEdR6Mq1KbqmduBf2
 nefiE21mzboArhg6jZfaYWxPOak2Oy7dGLrx9t6rKkO7BbMiwHVf+EvueJxmJj+KvLFBM5lVWbJ
 Fvk5S0GhjPcCFvgor2kI5UMpq5d6ZSvdNH2thDGj9Q7DDvQ31xgzMxsh6FwR1wPfJurhJn9P+Lc
 3hKzQP8MzvlTTufnhgQQRqYcFY7pMrpqRqTwkCsBlM2HxDh9aQ7OMHqoTHADKLs/lkLPCXZtnLD
 JuM2wswePPsH4AgOdZsyF2yidz39grJPa8tgkWDPTS3O9rtE9h7g10GzPC6wyj9YCsE6ZSg4hfQ
 xMso0NC4iFCfjLXP/oqxmcABtl5bFqY1X7GBx7cVjo1qTv9yp54M5Vzs6j3HQBlMBF+3jXQYeHM
 iIiRoVw5foGk874t4cNsPrmFSIKwFbhtLm353z6dASfHCpTeugj4SteuGX+cCBQd/HSAZQHoXRX 0R/PUfML/uZEHPQ==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>
Subject: [PATCH 3/3] rust_binder: use KVVec for procs in ioctl_freeze()
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

`ioctl_freeze()` currently collects all matching `Process` objects for
the target PID into a `KVec`, but a process can open binder arbitrarily
many times (up to `RLIMIT_NOFILE` / `fs.file-max`), allowing `procs` to
exceed `KMALLOC_MAX_SIZE` (4 MiB) and trigger `WARN_ON_ONCE` in
`___kmalloc_large_node()`. Thus, switch to kvmalloc().

Even with `KVVec`, a machine with sufficient RAM and fd limits could
technically allow a process to hold over 268M open binder fds and grow
`procs` past `kvmalloc()`'s `INT_MAX` (2 GiB) limit. Thus, switch
`procs` to `KVVec` with `__GFP_NOWARN` so both warnings are avoided and
the allocation fails cleanly with `ENOMEM`.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/process.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1089d71478ac..6a4acc9f4aa7 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1663,12 +1663,12 @@ fn ioctl_freeze(reader: &mut UserSliceReader) -> Result {
 
     // Very unlikely for there to be more than 3, since a process normally uses at most binder and
     // hwbinder.
-    let mut procs = KVec::with_capacity(3, GFP_KERNEL)?;
+    let mut procs = KVVec::with_capacity(3, GFP_KERNEL)?;
 
     let ctxs = crate::context::get_all_contexts()?;
     for ctx in ctxs {
         for proc in ctx.get_procs_with_pid(info.pid as i32)? {
-            procs.push(proc, GFP_KERNEL)?;
+            procs.push(proc, GFP_KERNEL | __GFP_NOWARN)?;
         }
     }
 

-- 
2.56.1.987.g2ec0ab4260-goog

