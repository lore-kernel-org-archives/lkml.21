Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064785;
	b=Uc0aK5sjYsBjqNYZMVqwBao1yLKN2yUrKSt0caScSCJPTkmP9h7XRIgynDs8VnMI4eHy
	 1k6Hh41zf4wZNQnFJYXj+C54K+IC0zGP87lEuMhe2996U9cwKvFsMC6bG9QLeNU881oAW
	 tnXkN0rZfY/jPbPWxhYp6OshdY21vWFI2Xkm3bUPMvA7aa9kolXG4e5s/BqlvCTBOfAEC
	 ElJsbjc7047FsVzzQ0QRXT10A6ofH6+c/qk3P/2j55MqCpPTY78Z0MlrCyCSDeWQKjiSG
	 /gV3uDzHjMyocfTc0pMp3G0G/8B5p1SqfHoQf1ZF7AyHGKdO8H25StQcydB2WSW27oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nLFagR75qNoKwGlm1yFR/SBYsbTzzcCz+b6BpaUOgkU=;
	b=i+7pOfE08u+tFdpEeYUJiXf/HQdSiZD0lEFnt5/hlsNOJndiWSrCAnEelZbsH0RWgPfL
	 alcFIWP5RHmTyh7bgTAO5banrQxq5A+EQrug1heQpUI4w8+8EWgJOXiyH8fjyXtgpPP8T
	 l0iDWKpjIF7FQCw9u9Ft94kbTImIjl3O/xVM3mbt4YjoGaO/E5hAr2IppWEIP44bHb2tj
	 jU8eXEmxWMQ/9w2tx0Zo/Gkz3xlQdzoij8Ap7eEYvQ/HXU2aEbdVxXCaXX1tkjlnlRqK8
	 WnqKfQT5pvMkKFN8uOHCC+vEX9VQbSArPmbh4kJibdKHPDZQ38WpESOfw7zMAw2/uMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkFMwcSW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C440606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkFMwcSW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064785;
	b=AKbaN7EfRH+M275PsWXXSDhrky88saph6ROC/Wp/mq5hsnruiLiYzYBDuBF0deXYBVTD
	 9c35j1fWUw5m4gXHdPE7iSqyCrTm0pHBjB5v1SkSybbU/yRVUbPbky29Xeo3QfVi3MQZq
	 bObrF7Y7R6NZI8NgaC9U7M3uURlE8GrvKLoank6ye2c/ZFMa/C1nSBqsPUbGGPWG5loWH
	 4FhW8UQlMFwhdOi8WFLUJ2m5ZjboBP1zy0RB/+NC5ytYVAfLSPk0xrM35ZTosqOA76z93
	 or1xzjP1YkpEpIXyXIKbAV3LfVCG3sPVZHNmyoWl5KTm3+2tXckp1wSBTnm2yCfU9xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nLFagR75qNoKwGlm1yFR/SBYsbTzzcCz+b6BpaUOgkU=;
	b=eiTK/djeaQrD3EWVnf+u0kGvIryhdLnhYmXTLQtlhAO67LSdv8UH+ghGvW5G+h77QLPk
	 fmI2GMxBSWWKXnBsOdF60Z+h1kHPsf+mvO3ItEWnYBLC9XDbrieRiWvkItd1KZuZIyZcN
	 yZwwJXMFGFxhC/7TUZsTS5xlcK6gtV7pFglGUF0wofKy9WFlOHEoIFhu5ekuL0ivBWmwY
	 gafnX5RMSKn19JKYLdvAdiAAkx07v7mLpUwX742BB0Q1YKHLeocJHjX7zm0CbeTmlHUoE
	 7oHWCZ03emIYX/zYcc0oeN2PQCd7o2LdXdfh6Q8neH/2k7ogwH7Rg31IBgd3nLjKIfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50D7D1F000DD;
	Wed, 23 Dec 2026 22:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064785;
	bh=nLFagR75qNoKwGlm1yFR/SBYsbTzzcCz+b6BpaUOgkU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HkFMwcSWeTrAN80GfU1cXxY1qK/vgW83VvcgBNzsaRshB+dAaZfX5t4Wtb9P7WwdK
	 Q4e8sym/5RDW3xuIkiJ2PXowqW9+5YLrgKVhZNr7+UxorMzHrkoFp866uTwZ4g3YNX
	 hCTOSsRDa0kJWMwJnVfl44aaKVQExJBJwdWxVsOlBuliwPvHhm3nRBQGpVse28M80d
	 m/z//3A1ePPrkxCT5q3RAUcSdXAjHm2IZTyzSb1+oXadnoQmLwBpUqeJkLMNUPvbqz
	 z4E8zKlmAkNg+wEMIrQSzgRzEm4yo1B8mlI489EIYtjE13a6gW2Ro4hjhbKqc0hAZ5
	 Q2M0hbrKZzPzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C924E571C8;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:26:14 -0700
Subject: [PATCH 3/3] dyndbg: bypass %pV and prefix buffer in
 __dynamic_pr_debug() fast path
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
Message-Id: <20261223-dd-rc0-v1-3-0d4179c6a38b@gmail.com>
References: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
In-Reply-To: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798064782; l=1709;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=gQLwlyJbd8X2Gb9PVipJZhdDVyzPPnY46uVM96GuB4c=;
 b=n3m4keNg+a4THwUw8q2cITNprezh8svEF0wRLvdBVJ2o4Xe11rteY7/1p+VAyWbx5c4nnxV/f
 lvQvwiD9+7kCbb/wbZMJvHE2A8orDUgmH5ZVR1QrtwtfKGOJQttMTAy
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Skip the 128-byte stack prefix buffer and nested %pV vsnprintf() when
no prefix flags are enabled on a pr_debug() callsite.

When _DPRINTK_FLAGS_INCL_ANY is clear, call vprintk_emit(0,
LOGLEVEL_DEBUG, NULL, fmt, args) directly, and move the prefix-buffer
and %pV printk() path into a static noinline __dynamic_pr_debug_prefix()
helper so the 128-byte buffer stays off the fast-path stack frame.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 194ba61af252..64b28bcbd3ef 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -864,21 +864,32 @@ static inline const char *dynamic_emit_prefix(struct _ddebug *desc, char *buf)
 	return "";
 }
 
+static noinline void __dynamic_pr_debug_prefix(struct _ddebug *descriptor,
+					       const char *fmt, va_list *args)
+{
+	struct va_format vaf = {
+		.fmt = fmt,
+		.va = args,
+	};
+	char buf[PREFIX_SIZE];
+
+	printk(KERN_DEBUG "%s%pV",
+	       __dynamic_emit_prefix(descriptor, buf), &vaf);
+}
+
 void __dynamic_pr_debug(struct _ddebug *descriptor, const char *fmt, ...)
 {
 	va_list args;
-	struct va_format vaf;
-	char buf[PREFIX_SIZE];
 
 	BUG_ON(!descriptor);
 	BUG_ON(!fmt);
 
 	va_start(args, fmt);
 
-	vaf.fmt = fmt;
-	vaf.va = &args;
-
-	printk(KERN_DEBUG "%s%pV", dynamic_emit_prefix(descriptor, buf), &vaf);
+	if (likely(!(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY)))
+		vprintk_emit(0, LOGLEVEL_DEBUG, NULL, fmt, args);
+	else
+		__dynamic_pr_debug_prefix(descriptor, fmt, &args);
 
 	va_end(args);
 }

-- 
2.56.1


