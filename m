Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582714;
	b=o1OgL8t7z8Xp21v5+mhlvlcyb90Ij+hFzs6oqwGstg3/jZc9MLoZA0RfHLMP9UsAUDvq
	 MwZk2DR4kF+nSH4mhZmtV60zDiATvxtX04TfcMSdVylb3pjx5iAqUrvbGQDa9JATqzYBs
	 X2XWB1FIrvxeacStzeVmRM2XmQcJMk5c+GLdBZIoenWnPWtPi5um2IMVdKGNvRDJbO0Nb
	 JD/idGjqA8bsLRcgNtilxg33m1gomLmqrmmF2buxFDpmQrm0508BsxhYAlBR8XzqwNd3H
	 Cp3eZlwBeR+8X6LCnDVwIGGfl8XHXjb1DFScscQEPsd7BCMm5TzaUPQFgtZhDhqAuBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
	b=Tdy++3Q3d7QR70saZTqL+QWeJutDZXOv8MCKLqgnHGA+JOsPvRGvZlD962gMaraE5lam
	 VkLx91v7jPaf8UzV4osRvN+rHdAaFSvQ9uLRjPbY0sO72+bfY6pX4W39HINAamIRaUg13
	 TWipQbSMXf9JOJTQQL4aXQoTIveL0Cvsr+4TPSov5mlVEuF4WbvLMbimsz+yHihJ4SdSw
	 FFlFAEUOuCd5uHjAzG9EytDpZ81CU5Uyc1bpfHCm1pXgZlu4s4CKYIwn/Wq8io9vTAeNB
	 zao5ikXPu5+kz6V99GlNfP9g9EpszaJ43WicL9W9a2Vd7lzslfzDCUB1hKHzBzy+cNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLR8hfYm;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11D6606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLR8hfYm
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso857921a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582713; x=1798187513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
        b=ZLR8hfYmF4hy8F1WE7yWHfU5yI4Lvz+4pMTe57F0eeiwo+P245v9GoDS4YY727EKqT
         P9v4Tk3+tIhyRfEshuZJMXyKbIoUTpf/ZpmpvcDG3tXZIejsg2Ajgmlm2VUmwWNm0KBi
         ++cunX95mxHE5pm1KG15+R6WrMrjQaoh5kN4fpJ87j9699O8MmYtYZwrePSo9NVWscwb
         8o0cy5bQ8m5DufR1J/Dd28I8F1YeN8y2vVSaDPubSeASTOZc+v4nUMVUTmVweESy/PvW
         5xKX8jdDWA82elUsNqLhq6pxpweb59xw9M4yayl4h9xMsfbEFUxlPWl0VW8VcjQDPBJP
         g8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582713; x=1798187513;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
        b=uq/0rqKxLVu3pc7s2/7x2VYjIK30EbmWobW8Damq8V8tpIJG61YHf4/QFTKakLmyiZ
         HFzRdcZCF4C7JMAtAS+gria4kE0/oEPrhZscnwRXJ9HzbFeDAjseGXWwGd3DBhVO8YaW
         yMK8bpIaT4grs8WF07ZoRjWeQ2LNgLkZMkb8g0o6MNF/Z2wBa0epx0fJk20aHynmmYg9
         c1GHtVC7BKfo5LTYJLaHlHrDLj5k+a5MGS46aB9Ck1UQdRqpl3pCozLKoHXw/1WCzrAY
         TpLdVqtgnufiaYhhX0zKdM1Zbk8XrYYDdX9pjHdhwuc6tMlkZ2HK2zkp8k9Rnb+DJV9O
         FxlQ==
X-Forwarded-Encrypted: i=1; AL+hErF2aakMxMkwA7Z2XQDI61aNkmlism4EwiNBAqIOjkvOE30gvmHoY/csD84V2OFjPwcq0ooamfszJm0lSk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhWB1R1k67fYTxXp7ymiJHMZCX317p6U/b38aDaJ13ndntmjAU
	UfGQ77vqCGInvEYTbsJsAxyoCPVds2XnRm6We+1Eis6RXGhXdqZVEGLD
X-Gm-Gg: AZFdTZf94cS3eIp1oimoQ+QIbQLz9cOylEQwdsMUUVHPhsX3FRdp6Ci/PayT/ollMGM
	paLnsgL2I8Mh/ubInvkoSGURVDjqRLR28QIe8oIEtlAA2XgRSfS9qyJqTHGnPZOJ9A7+Sucx4nW
	lbM75r71PcCydSRae/RdAfC52zom1pZPkiQ4eDGTNLlIg85d5XD6XhB6JlBazSKtrIp4okdbcjm
	60ZeWfZr8a5fNFNNiLrWVFypH9yx2TN2WFjva4m5BgbM/A6VmbZggzexENa71PhlRhrffp4xgRi
	uVKJ7gstAYgFiqwVo+HNnpugu95tMG8AKMRQa00PVAFcOK/b4Avtl+XPlZw0Ez7l0kYFJMR3Wes
	wHA8TRk7Vi7zIWxRXcWxHrwR5iVydKN+GrRcEqi2xIt2uoy0ToQnMosmdja4ie4AVohSSfOxmJy
	FbpoaYBWumYVKhn7KJlFpvz8045DwkP8DXZ9Ss3zxaKMCUk4xt5kLfGddJKwD8w8sezklFSfvU2
	snXJYYZ1ZHFoLCaUxZzEBC4wYrteXAFywjMlu72tr5EZeer4PSr5jJFkvSI24hX7W2GEnzVF8Xj
	dTW32+urfUcp8pCtYd0jYaQDjv2ED8BlQli3zmadaBRs3K6mvhWjMT+T4MSWz36JbEqTX61rgW5
	79dAcVJDQ/WuQxzhFNFKSiPJBtdUsoF0y/TNOZ3RMpEoIWa4=
X-Received: by 2002:a17:90a:c10e:b0:3b9:4aef:68c2 with SMTP id 98e67ed59e1d1-3b96ffd7085mr3725304a91.47.1797582712494;
        Fri, 18 Dec 2026 00:31:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:31:52 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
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
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 18 Dec 2026 16:29:35 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-2-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no allocation
was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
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

-- 
2.43.0

