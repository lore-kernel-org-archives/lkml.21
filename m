Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494473;
	b=lCkkiraRml/mgQxEgACCeLGOIkhpm/J6c+HjnIxB+JMEQ8eB8z2YL5lqiL1j9uT3rcX0
	 YiZxo61l7gm/4WXmWk2MW7h6KOFjhRurp0w3CMEHvDUCrAWUGZrW1lOBZ4sWEPd4lpxeP
	 dUy2x1Su3Hb//mzbNzAlkWPfYMv1r2avC0MExMBcAvjfuX4dDrr2s9qJwIE93BACmgRga
	 W2+ppJjdJXsdifzRojgyVf06rCyZgw8fJYmcgxoDIhsTikDuwUMcZtaV5qv/Gpad7FkTq
	 Iid4ebT2Uewx+aC0d+QH6gwow7o6c0yqAhG9RZmlgFxXzUkOYeP6UT1AokTV2iZdlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
	b=eeaCl9vXwcOqymgXHaNfcNKLSOSfnFPqmW/jg/pWcU+esp2Nd+2ixlyowN7BBJknoutT
	 0wcfhOtmtHmJzDpl2ZwqYqzLQvrOv6MqbJcmpJj4K4+SRdRCkfWOXtLsIuuexYlxxhP8i
	 +Yq/7HPvBnoi4iONSdlV+nGBO+m8CdBS8kTjLK6O7B+dSpR/j6VgOHuUNCVYcomopnBsu
	 HrUw8UqE9q5hHevxxwC1pXSPd2p1k8gJAs1RKj3Bl5kqxtPhB50n0v48RwbU1qiRmqqL5
	 T0SxFtlZbtvTahoewMNZQRlur9aH8SwTxt3LKZHtPuWpBp1DvK1CBcixUyIpMzL+k3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRs5VR1+;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE40606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRs5VR1+
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso206274a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494472; x=1798099272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
        b=zRs5VR1+9GYlCYfzJAsb9zfY9efZKnqhB+hoUpX4GXh+4bPeTijlW7bYQB3r/3gwpB
         Ex76enbUidOlilWQNTUtBKRE4Tek5WQKdcKLtpLPsqc7jTaDLPllPhNC1gvyhx+QNJE+
         OsCpKa3l9STgr8zU9Hv8ynRgX7fofwEVa1Avgh33PUiyBQJNn0qurDE5idmuojWI1Bp3
         yw1GUPjkapVm7w9SnIJlYb2hMByRvlor4ogTl1zE/8DFpTJCuEPxDj1zjXLZMWDHc0Qj
         dReYt1zPciRzB2hYhh9UuMZ4f7GgVoGKHACEoFtpWzZr6oFbq5SZ1gv1oydX8p5Yz2d7
         xIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494472; x=1798099272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
        b=oM/tzh1g34jNBq6wcZJVycnkQ92/GuAaJK4cE//5AkJyVB0c4bLQJu8q7sNi5bkDIB
         DAyBWWnqNzqMy5giIEEahiqJrFOIMaXla5PRF/NkNEEAjd08z8RxcWhuUBf5ZDQzy7dM
         837SBYQbEkQHS8gPAQGRJ4Q2f3gMroEtdYRNq6FJoh5B0mJxVMXxU2a40hgsFItuSbBr
         4TwNtbc0HIFOlTrWxg/NkSq7ZyWlWA04MXnpvpBERHOYBcCa4s2rSD0I8+jtZD7m59+6
         cXUay+VpnLaJcm+E9zwV9M0YDk9u5GLpZeF9jM/2VeTG3qc8HaDXNDW4O9fbMbqdUgM0
         E7/w==
X-Forwarded-Encrypted: i=1; AL+hErFB+QrwoV9nr/YRP3vejYSmT/ZjaUU4a+HEu92NtKIQ9JWyBW/J70Ac1BydMZ4Z9wnqjQbaB94xHq0RWzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+3nOEjNKuA4nl83ZR/JQ5kQohNvNmZ1imzI5r54oUixYjuDFT
	bdBG3gCozLEfieHIFDImQQQphf20BvfNGipwBiQ2SJ7r5kocJHdUoGlS
X-Gm-Gg: AZFdTZc6UEkySWNa5uRiPMEtMkMoOTw9Chg9Yo/FlijPAPI9z/z1m48BzgpDA/fQdpx
	XFZFAZ2h1fzCxjNAusk3AGXxPXswHb/IJOI/9tlxRqpG8UBh8tbqNCSJBe/U6nu+onsPngz+SNC
	BybR04N8ICySPmaqlTewuFpjBUIM4wa+30YP6P/MzLzOp2CYF7myAZFZ3IIrbjt+WyhNi90xySj
	1a4XK5KaqmOfDgxd2XVIUWd5WO5jWHaebJ3u4UHVuZBy8Fz2nt0hjWvLy1JiG36wSDkiwBSKUHV
	x0gQyLyg2Eou+69MDlOlS89Y8RMULB6Ex2DickpgP+01YG6oI17yFSpxkOO22sjKoaXmhk3LwpK
	X6oYuMnfBM/XMhDuVVVe+hMgJHGQk1oivOMbkvqo6pApwIP7MejzUMKrvUlYiprFYGu7S8poowG
	Wdr495gs0tG567smijac21VVvg1tuh2n68TP59FDTq4x8DVVh5Q7MJpRJWs2h31Aclvs/8upu1p
	SJyP6qPN56fByleMIrlfTlA0x/4QMDzHAML3TzLmqaQFgNwAtAzvAutW/igQUwr6ZmY8um9vyNW
	msgxeR+o5+umsbuu3W8cWHe3viXsyWyRU08ZrixwtuoCNfax49eCEsnFXrl+Bs1g0OQqGnQsDuj
	X3i0=
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3b97019ede9mr760597a91.37.1797494471858;
        Thu, 17 Dec 2026 00:01:11 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm17678457a91.9.2026.12.17.00.01.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:01:11 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH v2] tracing/filter: Avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 16:00:54 +0800
Message-ID: <20261217080054.7239-1-dragonliu2018@gmail.com>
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

Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
Compile-tested with gcc 14.2.0 (x86_64 defconfig, W=1). Not runtime-tested,
as my build environment cannot boot the kernel.

Changes in v2:
- Capitalize the summary phrase, as tracing subjects start with a capital
- Move the testing note below the "---"
- Drop the "copied" variable and assign the copy length directly to *len,
  which is now long

v1: https://lore.kernel.org/all/20261216073122.72937-1-dragonliu2018@gmail.com/

 kernel/trace/trace_events_filter.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 2b040131fd90..19758946c0a0 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -803,7 +803,7 @@ struct ustring_buffer {
 
 static __percpu struct ustring_buffer *ustring_per_cpu;
 
-static __always_inline char *test_string(char *str)
+static __always_inline char *test_string(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char *kstr;
@@ -815,12 +815,13 @@ static __always_inline char *test_string(char *str)
 	kstr = ubuf->buffer;
 
 	/* For safety, do not trust the string pointer */
-	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 	return kstr;
 }
 
-static __always_inline char *test_ustring(char *str)
+static __always_inline char *test_ustring(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char __user *ustr;
@@ -834,7 +835,8 @@ static __always_inline char *test_ustring(char *str)
 
 	/* user space address? */
 	ustr = (char __user *)str;
-	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 
 	return kstr;
@@ -853,12 +855,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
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
@@ -870,12 +871,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
-	str = test_string(*addr);
+	str = test_string(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 /* Filter predicate for char * pointers in user space*/
@@ -883,12 +885,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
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

