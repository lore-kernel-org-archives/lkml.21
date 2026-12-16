Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406303;
	b=FM677X+9akHxjKK29mnhzBe6dAP9NY6rwWcKVzzQ9mA9FB71kYhdv8V9qcykoxMSH+37
	 wTIYZVGdrTQWyrV4dBX2uPYhRXu7ksCoXkHqjhPurZEdP52haMqE8A8qlJCT0UeYf6Q/5
	 DXrger3HpwS9gIXOpqRxY7HjF/G9va0MxO5SB2lyviOR43rxZIVpRvYG146WrMivJmIv3
	 H7jXCpGSHC5DR3BdtMlHpZF5k4/XpY5GZEsoHlN1ffOSCUceIkK27AQ9A0DoyTMTh909X
	 lPF1phg08zF857imfYCuh3boU6S98Di7zp+BYD1trXGRTrxsq8f4AaAfrP9dnCYDmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
	b=hqdDBdd7eo2Z2237e3mzc8YhuTs076AaJEFDKt0/xO78Vm3ouzwpJV4I/39zxwf5zmIL
	 6Z0F9uprILdc2Sk8LKGXNxtcul3WUwh1ENINSGQ7XGt3+A6ZvDoufWTDWrGH+6AhZ5jy3
	 vLgyqZI8Ks2C3pfDjwYbJctVXcRoTXc5HfGtxQx8Zy4VCB0YOznpgcMkCpKjH2oW2VLWW
	 SDDsbz3rRRdzu3zBFLLmaER4rKDWbIw+u5RDRCXZqukIezC10V3vulkvtIPyIFfymQzj6
	 w7zmo6re9bFH7lSCUeapL5+mRjq0gpGKYEMK2YSPV0PiTfFtLhK+x1FXe1hT2x6UVLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPQyuyLh;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE75606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE75606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPQyuyLh
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso10043595ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406301; x=1798011101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
        b=YPQyuyLh7Uz+xLUwtqZa3F/hNrBB5WB3mUDdUJ+z1skqcrz/RHgN718Fe8j0WrTb37
         jK3VzuRPHqYSl9JSHJeGp9+EYaCZVps4KiITPGHfycZmxiGg6Z/nRguroufS9OG8T9pZ
         t02aDPBv8D4jMu3uOa/ZI3lle5D83a549thwKx+Au7GSqfS4EnHULyikqhNhF7MLc8Qk
         X3k8DueSuiqtE3e4hSQFrdZ3YaksqB/HuI1VpoUEAYh3cfMjStfukTDFTZXNTFbnDCec
         mc+PcRQX/K2yNVF1YFXSS0SKCR6Oo+Jom0GhDNjml/AgOHiab546MdjgoMcOSHPR2RLO
         Bvxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406301; x=1798011101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
        b=nAKCSvhFYkG5Y2wDVF3xpLRdvfKzCh0vYtpYvOCHdMtFRLkQuSXincO/CyprlWJx4F
         pmFKGbsQPaF2FaezCRMzqIU2jl0BvIQJ9isHfOkxSJ1R34MHjroh6fku0hqemHYlF2eP
         4D2FNOsT6NE4HuG0r9ikcZ4Qgar435JEtHRwHsVT9wSDeTBwM/1TtaV4+1PiXpletcqQ
         E3iP33vW8GqwndtarD2weCEzqKBWoj/nyep45TRsV3TS4QcnQoVXvbYg5YBRJSXV1v5s
         xx3pPiHVkLLGZGMnZrh0Mq/fEvJiO3VHGyq7kLmTXHH2zaE921hXLsDRkzIJ+ZWehFCd
         LYRQ==
X-Forwarded-Encrypted: i=1; AL+hErGtRSS/cwlBCiecEnobEGgWL1qCaL4KguOvAxDmWeMrbUsYC1Eg55as6ZNGwRMjY24Hi39pzYCcTuYOoQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBRTTEFOZV3MMvYCUmkrWY9pPstbKDvsov9XnzZIZRKMpzSbIX
	etkMqFthY12sb6VdNtMaQU+fb3RmX3yUtNbTpedGyyIxMqx1e5/LywxI
X-Gm-Gg: AZFdTZcZ54/NI4uX0ZfmIGdz6GDOmBjyFqCOeGK8Z/3ZA28uc+NG732abks+UrUsneM
	MjatTf+M47+3r2xQ9sCSIJWA7GEszPN95MhABgm8psxC7m0iHIdmkpqNcebaurrcPW8/hIA0l0M
	RRdP3blYeIAmzgV+CFcjqV3zy94Yenx8vtu+mPGcLgSyDYfR9V1b+X1p5KWMPFYiCoZW72xm7Cx
	I5GiHgzU6CDLTRLOsJIob0tK0luvwXrH/o24QeEaxNgfV8FS1vEj0HE0x92SX5eO1k/sSFZUF5R
	DtDmEFLzyvEX+j2uPIEBFQzsuzMBuS9isRH0XJdbCTiVKPsb6QMC6DgyazMpjz0v1+nwck/Sczg
	RMln4Jwp2m821rgZ8+jQEhJlkCAlSTavtoojXepZ8+xmy27GCBe04h/oYDIqWO8fd5Tw2dEP+rI
	X09z7SMDEeRtUJEXW0/78xEG/G/lPEQSZj300Cx+m8Tl6h9+gFxY4uxj8FSI/xi3Toy8bdSlJ8S
	UhHbQ3DHQONX/V8nOSSalW8gMGUa7xgDWVHL7jqMiZxNbQdpJ15Ls3zlvvbIBx2X9945wsciY6G
	9Kfy2yPe6010KXlrX556ylh6JTTje0xap/flFW6VTxaoc6BBbADzpmv8y+QvYZP5nu0Z2wmh5GL
	N880=
X-Received: by 2002:a17:903:1107:b0:2f5:319:a2f6 with SMTP id d9443c01a7336-2f51feeda5emr17146035ad.46.1797406300891;
        Tue, 15 Dec 2026 23:31:40 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5319ac029sm4344425ad.56.2026.12.15.23.31.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 23:31:40 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Wed, 16 Dec 2026 15:31:22 +0800
Message-ID: <20261216073122.72937-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Pointer string filters (char * fields and .ustring) copy the string into
a per-CPU buffer with strncpy_from_kernel_nofault() or
strncpy_from_user_nofault(), and then call strlen() on the copy to get
the length for the regex matcher.

Both helpers already return the number of bytes copied, including the
trailing NUL, so it is exactly the length filter_pchar() needs.
Propagate that value to the matcher and drop the strlen(). This saves one
linear scan of up to USTRING_BUF_SIZE bytes per predicate evaluation.

Compile-tested with gcc 14.2.0 (x86_64 defconfig, W=1). Not runtime-tested,
as my build environment cannot boot the kernel.

Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 kernel/trace/trace_events_filter.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 2b040131fd90..096b50056be0 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -803,10 +803,11 @@ struct ustring_buffer {
 
 static __percpu struct ustring_buffer *ustring_per_cpu;
 
-static __always_inline char *test_string(char *str)
+static __always_inline char *test_string(char *str, int *len)
 {
 	struct ustring_buffer *ubuf;
 	char *kstr;
+	long copied;
 
 	if (!ustring_per_cpu)
 		return NULL;
@@ -815,16 +816,19 @@ static __always_inline char *test_string(char *str)
 	kstr = ubuf->buffer;
 
 	/* For safety, do not trust the string pointer */
-	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
+	copied = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
+	if (copied < 0)
 		return NULL;
+	*len = copied;
 	return kstr;
 }
 
-static __always_inline char *test_ustring(char *str)
+static __always_inline char *test_ustring(char *str, int *len)
 {
 	struct ustring_buffer *ubuf;
 	char __user *ustr;
 	char *kstr;
+	long copied;
 
 	if (!ustring_per_cpu)
 		return NULL;
@@ -834,8 +838,10 @@ static __always_inline char *test_ustring(char *str)
 
 	/* user space address? */
 	ustr = (char __user *)str;
-	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
+	copied = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
+	if (copied < 0)
 		return NULL;
+	*len = copied;
 
 	return kstr;
 }
@@ -853,12 +859,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
 	return match;
 }
 
-static __always_inline int filter_pchar(struct filter_pred *pred, char *str)
+static __always_inline int filter_pchar(struct filter_pred *pred, char *str,
+					int len)
 {
 	int cmp, match;
-	int len;
 
-	len = strlen(str) + 1;	/* including tailing '\0' */
 	cmp = pred->regex->match(str, pred->regex, len);
 
 	match = cmp ^ pred->not;
@@ -870,12 +875,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	int len;
 
-	str = test_string(*addr);
+	str = test_string(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 /* Filter predicate for char * pointers in user space*/
@@ -883,12 +889,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	int len;
 
-	str = test_ustring(*addr);
+	str = test_ustring(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 static __always_inline int filter_dyn_string(struct filter_pred *pred,

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.55.0

