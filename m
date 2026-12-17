Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474115;
	b=NvMdSm/uh2V8hO8FcOSh3/iYKFF/k2w6HL9TnWI9EcOxstIUt7ufTYWXyPeUN6zZ20Je
	 JYQbUjEa1jMn/VXJFDYbpn+OXXYpEA7huRMoCKfvJervDx8VwBxgDBkDi9Tsx9c0SDpvV
	 IJ89GyQYJBh5NbAneV92qnlxJQOpDXNSQq4Hk+erIDuLaBukgG5L6woY9udNeIOIij6DN
	 /DAEL0i28KpAFGdBaTE9xHLnhyfKCscVycsDsmxF2fJVf72zp5auC39dYQIkwJNhX7Ayd
	 hjEgM8ZQ/ITO6J1MreiM1ynWmdrAgGukJYt3TwVsDmQ6xB3/F2kbuctl1BeFwEhex6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
	b=zb2+pQF+OpX6zF6RdzlXAPmaax2YlEu0NnhQQx+A0X6Kq1+j3njpvXot6GyIQrB1nlW+
	 uDkD6Jp1dJ645JsG/+QU4nOPH/0F2pEEPKFRe/HzrmihDj3ktiTcJVmek9RiRp5zq5vO/
	 7kKWn9D1CleqFgzldrYTRZ5mGgTmjEBLaMSb2TsQAVjJoUSvzvn42bnxrkcMgRdrOpEi1
	 n5ZYwbeuSxZa4PJSviEMBT08E6HrrQSbsFaF1uL4qXNEBtBEDcAnAa2bOeGdhCOFb85+/
	 E+KSfTxcwlHdLhdHGHcjBEG+tfwcW5PeDpn9T6LCkyHh8x2gAmPkSKeYW479CmGzCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CF0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so192604a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474114; x=1798078914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=Z8JOcaofegvdTUK6QnG/Tn87HT+vYuqq0xIiEzruNDEeBjtk8e38pPFLuyB1hPHilu
         sCFrKyhI8bRmkfWRxmq0utiav+fiy5B2b0I4+9LJbdwhUG382QaAgIUSYS7155/96A9g
         hdfb8a/bS8EUGj10nDfBoHFy3FFpDH/1d12CNETE/P7quHPD32kDVnWtZyYBeYF4Wytu
         SAH6IQpROhF4oSLayrWSu7XqmeNTp+9onMo4LcP8365/HTuSrGfq96ANjH7QvhmXg929
         F8SeNoMNbqRII22ZJgXgqrUQ/ilXJUa9tNUYbk4TOb0Frs/BBdqEXAHoHfsSdUTe0fx5
         balg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474114; x=1798078914;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=OoJLItGZE5Z2SEpzvvgDH/IeMEiq2q5l0lSsSXcJQfIWr8ZmRlU84Yt2JOtsk8rviI
         4BxR079KpNVZGDwBkhriVuyptvQYkWI5j3A53biKyoIKtlACM7eYNPVLW3c2pFl4TQzi
         a4oUJr2ptxsQgxUTpdoC23he4MSuRS7rdIGzEWzBOdIjmOldWlu2IgVmO2JXVv59No4X
         S8fNcIsdTVjQXQ5fIhy6gG8478ccBGLqL5AbOOQAk5ST4HSQcXofbUag18ZfOObKYBc0
         MbbN3matc2+Ct74EeSfpMA7gX6R16gOTwIcu8Xlop/S/MTwZVn6KYKtR9CDXcsrLjr76
         XzbQ==
X-Forwarded-Encrypted: i=1; AL+hErG6TQZzrd7VIUV/4IjpwDePCSsocI5+CcrXV/esYKb8IIh5uqyvjrjsjgrf0ayN7a91goYAXAScmpueJM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF77/h3szr77MWhRL3gGGy1Qgauksa5DD8s/NghJLtGYp4BcIZN
	Tn41dUog76wdXAXgLJ4c8rdyoHLjBRcO/uuMgtQuxuQrwb1zcuXLSBXD
X-Gm-Gg: AZFdTZdXRv87Ox+JXVTutTBUBrxI0DwZ1SIoWZeGYNLe7tBtKrN4xy0fX0JxamaliBi
	fZ+Z9+HM/fe/i8QKcg0t1NBmHpTlH45prSla5wAVHFT4V/K7EKyBfbKKeEbJQs64nYO9ZeBzbIs
	Aw2ScvAZeacEYa/79bbg+EkBNT5BzurfIvbQc/Lkr+MnnyjsevZr6ita40B/LNtUjFIjzRJuR/1
	iqoybyH1iZ89jwBR9nr0PvXJZdZpNke5J1V695vtW8zwvEuYnhpkstIaKOsJel1yx557ys6LsVU
	M8KIy+UFO5SUO2gjKj0OiH+VCsf6Ypnkj2/wtdtrYl6sFQP9QBWwY0YD09LCPDb4MhL1YxG0aPd
	5MB8GULnwCP5psjFuWHKLSgx6b0ce3BnbSwuzdKzy1zH7gUrqOozqxxHCo724rTnipnWsLDSr0V
	bTo4C2Lf3cIAJyKKcUZk+uCc/jlWr9C+GeFxjUtdw1Fk1Fh+hq1K8MD9W5V1sTGINeFNZo9+d4H
	jJu2z79MFEMe0U1a9fY9MhIaaSD/Gm/niHvPFA9X22w40Nbs8vXrP+epW2EMhRyiFyhVspYYPcU
	hkSPEqz8r2do/7dJHZmc54DLI7JpormqvEGMHchABSt+K+vOtf8m0c02IqhhcV5rZWoUvTY1Ckv
	/teLo91VvJl3m5gj8WUiv1QXgxPqmuBsmzOZcksI+60USeN1BxPtTXOryzrevlYAUHTZJ
X-Received: by 2002:a05:6a20:e212:b0:424:8077:22a0 with SMTP id adf61e73a8af0-429e88a2bd5mr473629637.16.1797474114319;
        Wed, 16 Dec 2026 18:21:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:53 -0800 (PST)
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
Subject: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Thu, 17 Dec 2026 10:20:15 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

