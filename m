Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994389;
	b=GUkdWKVMZVPYWBp7RqURsN/kMc92vmglzwajzD5v6x3EJZpPDu7PfJ4WHd42hppTtt9C
	 GXzVHk9xVBVy2oExjlJzfbzJaXv2Ok6fhanfKVnm2SgbsH2NJBzyttrdEaFHTY0/vEBZI
	 FlmQ/RpIm65WsZX5PuM2OmOTw+jn4MHj+hLIa/863WrCPpbH5Kok89H7r91GAqDsqViUL
	 VjHdC5D1vnFX8FKDa6vFdXUxmYw75xKe6M+hyKe+AJuQdLBorM5xeHOBJmzNfnjQAjjQ3
	 H7dg2QO7xFR8TrghmKxd9QandhEbMdQqGwpaFJEqiXx/H1BFZBW+lKmLjJBVcNNKrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
	b=gvwtyTWhoV1XnYTS9PgN878PW0ZAQsXjL6BdJl/gP9GE+UXiJATg66Tv5nLaBS+fVJGw
	 tckc1X6pP1WwvQKSnLMjPy5EicPpQNcojSBBBQhLnrW2C+etMzBmU4ZuUKYSp7DyuE7a3
	 MI9sf++7g6ldQ19eaEcthWUA1u4PrrVJUuSBQSmmssAajOvivqTtdcSLXJgMPpOWuQSFI
	 ZpJGpiAlUxva1DB7sEriua4prxX87J2dnYIP1PKXQXEjr6bGJCbnQ4x7L/OhZjn/eMgEF
	 JiMWd7puaOsc8PgiJ3hA0PQ620hnLtpRNbqnPyzie99nIzfeEfYvW/7fn0hmpQ/UPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLn8SEb/";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F97606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F97606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLn8SEb/
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso479797a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994388; x=1797599188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=iLn8SEb/M5C9mA2rAzXZK8IU7CI/80v8cWY8GDTK3+x5rhtlPsCz0meTPZiMQJ/D5c
         nAYU4OA0zcdX4sz3HY8+e4q3NK49Q2ORnBfKbhQ+yfhEZEM7b7jre+mGputVByl02kJ3
         4QIBX8l7f9aFgBGysslQBcjXD5tVm3nDY1CDeEJWiEa6jN4m4snbGgQ0jmxwHP9kGxYX
         WXwT9dv38yw41ln2eOwfwysoyjqFPDlPEfnswuR10Y0Si2o2CUpiP9mgIUrN1FGIqDfL
         nOTmfizCUv3blk84L1EyvTGLXVqmOd71HJ3VjlsEN+qcxH0il73a0vaI1kWSaCv4w2Ft
         fCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994388; x=1797599188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=1Lot0zxfP4n3MDaHMbXA9+3RnMKJ04J6IdjhEiGwxVrcpz8rITwGZAVX+N3QOFuukK
         tTCAeQg+Okwc0vqGfOMUj/4BeLtoFBfSH8gYstecnfoRNQxAKBpAedZasjod5xONhGHT
         P+gpW8l8k7eusWxQA4Bly0dEtzsaikGHoLkJrWXNaXaQbJLucQ58aKRSOrq17hPva2/E
         NGUjsX+IHuiZTMvGk0YA70ZCH2hPkYCLi2Jm//tNQ0iMEbXTsHLgojvI6GUs97jor83U
         /QVd4AUydGQElsAaeT64AGKSbTDm4lfqkpAnpa4jLw961RLWRBuugyrEwoFMxSCpaYG8
         D8VQ==
X-Forwarded-Encrypted: i=1; AL+hErHxdzBDH9t5g+uc8s7J07icWWf0L8wLE/hKOBmb/j8PUYXXDXEEDlF19TywK34XKumzsDWIG8esJSeSzW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsU1LYf9rIYrpv6yf2e90rMzpHczJ5lZgpzTSmJOQMFkBkTMj0
	bKuwITf7wh8yD+s1gr0mIMPZh7bEiSGyd/9mRDsVhI0IGBcLn2KidCZ2
X-Gm-Gg: AZFdTZfa4T+GczlOk3ll4CjqH4tI7g+TkYrEZ0iwWJngr1uxL9R3Ms3UbhrFJqVYlQY
	IOHs4mmOLNFPjuTlw158+Gak+g3Wh8qA5SZdvYwaISIi8L864XBmbfNMnMkS1R728e9RUT+YQ7j
	77iULjUS+NLQLCW69DupBgXPZNOSrs6kskvzJKgCfb2CqEmpE3p2qaZ7LRkSP1+g4lBTRle9x09
	pn3oFTGzuFq5qSlbCPdaAvltzKo92JIpEnx8jVKeGCTGxzyDlfmR+9RUPUZNwMHjWUD2GvcR1ex
	Li1Oc6dY3VXs29QSllF5G+32W5BkFmEBFAC6+iBxWZEtgI3L2RtZK6WcehFs2VIDN0d5HsHVuSy
	WwwD36HI+u8mSI89bjbEWWmMrNsmRfUV3QaRHMVv1SRqmvLm+BQgrMkbdrrtZt2Lxl4FnnhHyGS
	DR7GKVHhofI2BXeIgSrxP8E64AdK1/96Rz0QnD6cjwCuyLivX8jNGTaHZpuRhOeuwQjXw8f5pAT
	ulqgaUZkB+sOliBeU4r0OsjKz3HMquFl99oK2ZpyA76zSS7F5U4lLoe15o7N3j5XZF8JjNOGNSm
	EcnvOqB1R3eTOkGooWeYnm8V6G8OJvypCWG4aB/xdbb8W+gnHbfm1VWHCGk1iPfvDy5LfTYr6Ri
	jO2ZyNIHjJ0958h9QNF7rhMWDKg==
X-Received: by 2002:a17:90b:3c0d:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b8ba7fcdf3mr2175098a91.32.1796994387649;
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm3815610a91.6.2026.12.11.05.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report death notification allocation failure via BR_ERROR
Date: Fri, 11 Dec 2026 21:06:15 +0800
Message-ID: <20261211-binder-review-17-v1-1-37f9d1db3ae7@gmail.com>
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
X-Change-ID: 20261211-binder-review-17-c30d8ca0ced4
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the
ioctl return value, and prevents the read phase from delivering the
queued error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0017
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-17-c30d8ca0ced4

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

