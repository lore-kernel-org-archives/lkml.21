Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474071;
	b=36SzpQxwZi27IB4fJIQL88SpPWyFMf+OW5i9QLrxDbZktKSkuuG+rPnK3OKIdezCx39u
	 jUpjMB2JpivG1wrJZQuQcXwUio8Rfsul4+x6Q416+Ki/yYhS2BlQgp6ZmQxW/xC1iPiwW
	 JDQOx+1mTpKdaWMCI6UAVGSu9Ki+MC/ufZ6CJhrV609/iItthvSvWIG4/CWrRDzCl73s0
	 doCIi2x3BA13JFn3lWFvjFCGpthYboeKcYYycvnt3+Ld90vrohXkVcxGK7JwjMFdgCObh
	 F65A4VVGJIU4GlaOb18nUGwp48vS2wEtN/QTfKUNqvHI9M+MK5GVCzjj4y3EUG73kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
	b=RfySkjX1irOQgW66l3YfZo7QtjNVof8KKCNH70DGbDSJXcxnHCj+V8zHBLbG657T+v4K
	 KVtJbX/TmLnie7uUUZsvCG26Q8A+cMPi5FQLF2vK3MZpM4I/yZ8VWs7elcK46fafxg/r5
	 AZ4NmW/bK28XtxasC4yBHmx5Kq9zzTxz4HE1b9UXztbfE0KMTugwrv8stgUyu+O6+7/ml
	 1zIjGICWsJkZBrNrWMFRi4c7QaVS/zYxPTTvHkqpgb3eea/CTlrFjzq8zkMh11iobxe2x
	 Om+u6G4VBA8gosrrDTD88vZ/vQwmLIkuBQQZKYYPCtrkVte5PFuTEvyiPWsqVTep77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170F4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so150244a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474070; x=1798078870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=HTL7Ki3DAjnr3L67aMqBJq+7By1YeD9NR/g4xIM3Oogw0z9CXK8OkFBq0btiS79MsJ
         gEnhAfCUeiMcrp4AgXWF44UUxynx2vDYw9PBpelP4xJyQ8BSQ9zpHjX1ZIzUCb1hpmO4
         UfTjcfwj/oMxoGmBdYUTZrIgjtbFsE3z92fWFdZ+Qlrt9gjCdPnyHrMxbCuShAeg9Ue6
         dOXHx3yCEVdMZoBMSmBlRewgmE1miPiotG/SfUJ1pIpqwRVDXhHrsYoUzSRuXRVpdaF/
         nWHjuvT2UXZvHWbWZQhduLSP5jJApUiVz/N7f1y5zem9ED4qVaUPeOe1eRlEdE3EFzqk
         gLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474070; x=1798078870;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=TrGXepSMmbWvRjeqFxlO3jTIRnIYEPKYZ9Xe2ZiLd29uslLEhvMb8BTHpbwkyxV9Iq
         lfk3xEdZQ5A3Pm8LqbaYAVrhlKLtpbA3bDSoMHiJ8fHIrlHs2k2QFWI3PgsUJa/SeMUt
         hRkxY7TidndTrTXkwpKUH24JMGs+KANrf+2xhu212FAVuF67ji96qMvGFaeL+ZIVABSv
         Ghrq3OrqlkKWBaJT9sfWslPtiljEMA2bz9DCYX8FlVUtdFpFIOm/UNEe9dD1yZ7qYHXV
         jxOaDQgFYC4aisSBvTMqN8zWqnUeaykg4yDomF5fZZu5PKt8630wEtS1eyrCETwlmCwA
         VXGQ==
X-Forwarded-Encrypted: i=1; AL+hErFbkYVqVc1JjOhb20y3sxx3sYDaPHiowFTBncNAI0xZXos44eA4Ngc7BhdqAylG7q9OZfla+taml2NiIp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT+N75iv8ets6vgJuMxwdaHXpW8+ggcXwe5DCB5NHK2xGz0umh
	Z/a0rhOebp3bcsrx9zqafh7yoGE/57VN4HVz+OLuPyk9NWvDDQnldgZx
X-Gm-Gg: AZFdTZfeQgleD9q5ALm7Y7TWWgmoNDKXYTpKK+Z3o/Ud07MYjmI4B6In6edWU43lwYR
	uS6eXbI+AuuKt1tEhEbcthOSArMcdF/qh26HIPBNjVAvgn1EIskFlQy5nyoUnr8TNGs2MGO4arg
	XdtgaF3RyaHe/261Gthc4zBy26nTtmMt96CIYPE+CJ7uD5yx0/OYZdaOhkX9dFS6nZMG/h01WaP
	tsSIW/FGy5OEEkxLslMq8wK8Ol0dggE5VFc+XFB8VVd3cphNIZ2D7e9vW0NglAWKcFdLqfYILGD
	I/6B4QCYeNiAI+QkYOxsAh6rMgq4r66qKk5LtbOu4FEWg2liuKaHeDIE6jVtmO64OojvE43erp4
	viWhNLe5pWot0vaCxSgiyvVvN/uaDlhPZHcVN+R29thNnbXrVYG5/FX0jE7eyK2fLaDqHdUnBno
	dA5eEZxU3muMn1TvOKU2pFNSBcJLeGah+d0/3JzkZI9md2auCarSSA1URF6473ACaIDn5/FgQPG
	o5xdswjyrnjQ5fCNw+zFnzR3ziiqz7n+V6w9SFY5snVTgHqDMU2BDjfR64+8hpjTaKl0mcNoYJN
	Gfk39j8ZKux/diW1EJZEIF9uyQlWkqnlgtuZLip0Px1NHxRxQr4sm0GIlMciNdHqmLL9q98LEaF
	4L1XhuNPUZ+N+cnlKfR8xG3TOg7xOXPokFJQj3mWS7OgMUCBjhNMCaEHUI/gJM37JbX8n
X-Received: by 2002:a05:6a20:7fa1:b0:424:8d3c:a246 with SMTP id adf61e73a8af0-429e9a9e104mr529877637.62.1797474070388;
        Wed, 16 Dec 2026 18:21:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:09 -0800 (PST)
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
Subject: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Thu, 17 Dec 2026 10:20:13 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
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

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

-- 
2.43.0

