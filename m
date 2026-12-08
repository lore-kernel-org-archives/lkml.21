Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741870;
	b=ywyszE0E1XZLtXwUax2fEs4gUsqB/jOFwsXUhiUViy2jrpTGP+ris1y6HGDYIWrIQVfB
	 /aq639IUMkL3bDoBDG5TfzPD24xZxZqqwyOsUpvqUE/BVNgGrGYz+JyOv3350rmNfpNp6
	 vXCXhJNAPS00vyq9eGlS0E3fYjXNpYhRcRR44eTBs/4pgAVE/HttqdUffB0GqAbLhTu28
	 pX3r0aLz+SXlkg1IH8MLY+YrVublvWdM9bbBVKVuncWUKHI0DU+HEhxDpAZKi9Fv0nOaI
	 vMAmHGTcqLg9BGZEcBG/jirACv2aj38RE0Pmi92XI1eikYMOQvr7g57pM2BhlrVNZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=;
	b=vGpklggP8QdRTLDUmfj+FSZJ4mBZ9fpK99XMi1Wj9v023hVFgcZn7vT0e4mpaZwtjTK1
	 ey5VsjRgaQKHmBMA3U89DhZNniFvkDVB77b6hs36udCa/NGXACwHRhyBPKJ2h5He9xMy4
	 tA1EHnpVzEftPX2vlmc6rh6Y7lpK35pIU9UUtZOkL6FhWCOrp6dDNT4FAPBAwY7+6z1nf
	 RIU8wmWgbg/iR21mPxhy+smfWOBOVTQDYLjzgE7nsWvkiDBS6tKGvG/5856rdq6aKXZqc
	 Lp1ppd4DuJsv0AIGwEllxYxPHddVH9o/49pO0R4tnNb5sGlqIICm9IUZZHwX+/T4Vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVUem63W;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666A4606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666A4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVUem63W
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bd7b85773fso716342a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741869; x=1797346669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=;
        b=YVUem63WG/VKPE4MjtmFdVrRYiDJIqFF8QtbAMgDHE62BY7ev8fNpJAmd4iHouTQct
         HS6UJS7PvBiRvWGT/T3v1VFBT/SEajtSSNy1Sq1lV3xjNV58dMChiwkys6TPJ98v11pU
         XgAA34degK+V8YtSKIGRw/TVay2stMmuDV/hg37yWcadESzZJnRCZpYzaV1XjQm41MYo
         mUEgNMgmq5OCoPGYQCe3Pc4zKcwKKNgV7Qp1bpKayxzQ08nP2vmxkgYXoe3V8HgjUky0
         qMHL80u0tNNFopHP2LXARcKp+SYZqWwuCaOqtbpLEFHY0QERaqMdAsx56Bjs9UHBA5el
         GOnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741869; x=1797346669;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=;
        b=wSgeInnMr7MCWz3ORnJphNEEJaDC1/fJuY9HQ1ZFeMqlnWYxIzAk2II5I6ah8WCpGx
         lzulo0kX+sS06R2ylDKVmDdZSUYY4mq9nW2twPwbGVynaB+DOPcuFpqNjKFOQ0SA3Ifv
         wcfx6xJMLsXMrppAKn65bslMnLSnA4PIoVAf7VFqb7AxkoVqFFpDl66CGrtV96ugxsi+
         gJNaTzTTIHtT88CR7jz5UOAncL++8npa2FiV5AWRLn1cPrKIAuOVkXd7pFbwo590lPR/
         9Vg9ymztmyhQwnspPhf4QxuqnCI4+WtUklDDXptylAP673gZVHNi2FZ4dFkNqBHZ2CHt
         Z7qw==
X-Forwarded-Encrypted: i=1; AL+hErHk2mxemHkJH/1BHSjbCvfK4ustZtx5/URhHWo1vpS7QqCKH6MFpdsczYKJTb1RTLPK1AyVzTnYMDNOVAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6pyEB1xTn1TdPL+XFhtJgeE8syjsv4Y7+PTnc0e3OcOKwCWWe
	uAI5gLKol39z2x+FNP1BO8R9IhEdpnpUTzrVzU8y3rLDZVRBEhNnJumZ64YYXyBKhDb2fuRNGFl
	Mww==
X-Received: from edcms28.prod.google.com ([2002:a05:6402:cc9c:b0:6bd:6fd0:8fbf])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:1941:b0:6bd:2fdd:4d0d
 with SMTP id 4fb4d7f45d1cf-6bd2fdd4e91mr3825385a12.45.1796741868729; Tue, 08
 Dec 2026 06:57:48 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:50 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-4-58c53f87610a@google.com>
Subject: [PATCH 4/8] arm64: Flatten __{get,put}_kernel_nofault()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Commit 94902d849e85 ("arm64: uaccess: avoid blocking within critical
sections") declared local variables in __{get,put}_kernel_nofault() then
commit 7fd298d4b39d ("arm64: start using 'asm goto' for put_user()") and
commit 86a6a68febfc ("arm64: start using 'asm goto' for get_user() when
available") needed local labels, which can only be declared at the top
of the macros (where the variables already were).

To remedy this, a nested do-while loop was added so that the newly
introduced labels would be declared first (within their block) while
leaving the variables declared first in their own. This is superfluous.

Instead, declare the local labels at the top of the outer blocks and
drop the nested do-whiles. Code gen is unaltered on Clang 21.1. This
prepares the macros for behavior changes in the next patches.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/uaccess.h | 40 +++++++++++++++++-------------------=
----
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index fbd848955fb3..63749429356a 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -293,20 +293,17 @@ do {									\
  */
 #define __get_kernel_nofault(dst, src, type, err_label)			\
 do {									\
+	__label__ __gkn_label;						\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
-	do { 								\
-		__label__ __gkn_label;					\
-									\
-		__mte_enable_tco_async();				\
-		__raw_get_mem("ldr", *((type *)(__gkn_dst)),		\
+	__mte_enable_tco_async();					\
+	__raw_get_mem("ldr", *((type *)(__gkn_dst)),			\
 		      (__force type *)(__gkn_src), __gkn_label, K);	\
-		__mte_disable_tco_async();				\
-		break;							\
-	__gkn_label:							\
-		__mte_disable_tco_async();				\
-		goto err_label;						\
-	} while (0);							\
+	__mte_disable_tco_async();					\
+	break;								\
+__gkn_label:								\
+	__mte_disable_tco_async();					\
+	goto err_label;							\
 } while (0)
=20
 #define __put_mem_asm(store, reg, x, addr, label, type)			\
@@ -390,20 +387,17 @@ do {									\
  */
 #define __put_kernel_nofault(dst, src, type, err_label)			\
 do {									\
+	__label__ __pkn_err;						\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
-									\
-	do {								\
-		__label__ __pkn_err;					\
-		__mte_enable_tco_async();				\
-		__raw_put_mem("str", *((type *)(__pkn_src)),		\
-			      (__force type *)(__pkn_dst), __pkn_err, K);	\
-		__mte_disable_tco_async();				\
-		break;							\
-	__pkn_err:							\
-		__mte_disable_tco_async();				\
-		goto err_label;						\
-	} while (0);							\
+	__mte_enable_tco_async();					\
+	__raw_put_mem("str", *((type *)(__pkn_src)),			\
+		      (__force type *)(__pkn_dst), __pkn_err, K);	\
+	__mte_disable_tco_async();					\
+	break;								\
+__pkn_err:								\
+	__mte_disable_tco_async();					\
+	goto err_label;							\
 } while(0)
=20
 extern unsigned long __must_check __arch_copy_from_user(void *to, const vo=
id __user *from, unsigned long n);

--=20
2.56.1.987.g2ec0ab4260-goog

