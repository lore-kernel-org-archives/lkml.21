Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994402;
	b=vvMdDdlYen+1TeHxa6m1gJiZ4DJjOUQUDgXYs7h3TUZQIlPpAbqXAhf67Z8KjuLsrOGk
	 EMzmJ15FMFkNq5Tw51kD95jgGoTtsQUzSPearoJnpaqTh9m6UeEIGg8OPkjgtgYMOgM6+
	 7nx+kiBUdXu4m2EsJcnLMkGhcWRhvAbldYKEUbboN/vLTKDhRsjk9gOcUvGdQoKbInyhX
	 ObZY7U8jWQcql3pzs+/QZTk0mDTVpWfY89Ae76hKkFIV3u1k/WjullE4TbwR9igbsIWb/
	 BErDb2l4hf3UaqVQcDdYF5FwoAk8dAv8/MFTcJ2Dvp6cnB70l9ACCaZuc01XYgb3a6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
	b=yHwk+jZRBCHYz1+tzXyu0YL7Bg89pl/N0o5/Vd2zdEl2Sp+fa0vyCChk3hDiygVzh3mk
	 kbvmSEpXMe5r4dHknjXgoA9x1fbIGQCxIEu3EZFs7s58wDP9n51YvDzMMFx2iobqzwhtH
	 YpHLYHKSmaWvwBfpzw9j1vpbHp7dzaX8hQReNvmuOg8CUI23/f14oNu9/JudbUzKPRJbK
	 yXFKEZPVumoW2SXsypcIxwEINGdaJswOnz3I5+kp9uk1kslCqsaIQEPwkOl1U58ct5C1J
	 Pf2lltlkLEo0tG1uGDcnO9UzUp/oQVt3KOYM9TisiLjh6rXGcRulGK7gh5He0objueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EEA606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EEA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so515049a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994401; x=1797599201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=RotQxGx0TC62T3XtcFhCJJR2dShp6KZpZkaZauWV3zgu0dXqXIM3SOrg4s/rQwUch0
         KQR1lxT9/p/XEyJSUlMa5spw3DHKafr4PB89nTbvbeJoFEbWshhxAu4LnKHreRCfsTnP
         nO76944VsZZCPVsPdmUj51n/kAB68tFrf2maQt+8d7TEIqrNdGf/VJ/ZGDOSvjI3d3z3
         hYQHVE498o20M2bmQ9nbpjpbMruC5TZ/cr0FAu64YTeMHmt+oHBjYieqTVqIzlLQ11mG
         0f+nTVwSEIEDv8FWA5WeK6D3pP5+uKXRhF98BNu6DEvjHTr34v/pon9eC+kjKFrx+lC0
         UhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=Wpe5Kcez5ik/7nw3VT2OcTW3yXmWuX5VALLRKnkxfr2AjXC1HruilsoyogPlKLMR/r
         zBXRNjqFuZwlCSk2npti8sxKEwcYRLrLkw0nTHp85ec6DeQfepEqO/SN0Zg9WkFrN9eL
         4s2lfe7PsGchcXag3nKPusnJ+o55mRqWmLQXbVWyS3sSkPPaCrSfptsb5FhKHTOg5fUd
         qMKGfS2tlHF/3nVaLBD6QzhPJFIwo5xr+67u7qM7DO1dxYdi6dopZcHbifnPV+3wfuo/
         0SiaBWlMMDsbfIRpT/h2IiVreUfBcVBu2sIkLKRo5s2GF39hBSzQW+2dkIZGWY/SyRNE
         3VgA==
X-Forwarded-Encrypted: i=1; AL+hErEXUwZJsZuery+7geHus1SdUnR2H25Sy2H5FJgEcdL54fv0nzgFSLDlhjAoaoT1dooHRuTXy6UDLKsOtZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ7J0TW7FquIDVjCESVWUv/gHkftz8XzlGNlN6Riuy05M8pkJ1
	z/ouCSdIAd/iCIFRBiyjdom0QqRUQ+C23RCYEH4Oz6zNHKNPuvRLTXH0
X-Gm-Gg: AZFdTZdU6O//6jj2uLcmskhCQVNC5zYxMUNLoJVZJgg/uyU7jGVFFwCI34NCnQ7F61z
	FoJIHwdqspi0bc104e30CCIhyMucl4VeOBVf6Bkt68rAM5krNNXwaWRttGHxXNyc5Bo2hLtFL16
	2VU3PjiSEF78Mf4RJNLLfdSSLKp4XCgyMupJzGoNaoKn9SBSgsN1e2DKbFPCgw9hOFpsfaunEYJ
	upAeCMPimebxsPKtHcqZIPT3ext6FnqMVW2eaf3dAEb66fwLkil09KhkG/o1y1L0b+SuLtHncC7
	3PAqTQ8oTO9hwbo0x9cPZY50rjlXcUVXFCofl4aBPORJofET+WYTvqfTUFhBR+om2BBxRn+YHcp
	Qnb00r7AnWEXkYU5Vfu9DrQx0q/HSUF3A3RljE7NrHhGz1zXdnGYhHXZ4CvV2MPS1LLA/v/AJTo
	oEA8HA750IOnar7Zy+5Hk3ldAIjkAGsHMnqK7HtP9jv4wB3fUtjAKrEpO6hC7jFM8MJOtZCyujJ
	EvSsjsiJEceg15IX9jRkteypZ7EY9VhPrLt2n3chVkmqY9WSvRCCNxChpeEHNeNxv8g1oI1z7X/
	Ts1izlqool152T+KBFgr3UdqUp/9Gpo7kr6QvNbLuAXqAw5X8NOIqnCHUYyb4CaEC4qTYSYJvIo
	ggbmBikoZ8vL3InYFOsal0BI8cg==
X-Received: by 2002:a17:902:e5c6:b0:2ef:d82e:87ba with SMTP id d9443c01a7336-2f47b58e69cmr26132775ad.3.1796994400761;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm17892535ad.4.2026.12.11.05.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 11 Dec 2026 21:06:28 +0800
Message-ID: <20261211-binder-review-18-v1-1-63377603b071@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-18-595a645ddfa3
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no
allocation was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0018
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-18-595a645ddfa3

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

