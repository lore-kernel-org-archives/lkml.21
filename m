Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686415;
	b=RO8cT4NuwHokjCRGdvKoHMkf51vnJARTmhZMnztg5mbkP4sLPr8Ecm4s93AspU32UqFw
	 titpkca/tmC+uZ6BbWy5z7UxFpzbY/6+rYqjxWciu9VxxDtTVd6FpHyMR3s66GkdxRFks
	 HnUkaEOarxlZrG/qFtcrRVxI2yQAEMfjqpdkZBJt/88Lv0+rrE1gjgmRIdCucAvNalAiV
	 iB7ZIg6/vP0BJJL0ATsh8aXPQg/TU3lcUtluS99t5jZFbBEdfDREg8pfOoAN5edo937VB
	 /jb17oad6z40m00qwZu18vGbTxmNFIq11JznqItV9nj/x6ERCvsLDt0P+aBkKpXVMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
	b=GDDL9rDKvBUES7W3sJVI9V8+2Zvt1MTF3TyOAMQOGak14AUlHC+RhkwbLBq/wESEz4ad
	 0q9cZ9A5D1SLmAXWxEq3pw8TBPOW0V3de4auGV3v6yUDMwZbxPNd5xDPCAgcDP3rO18uC
	 G4PUNlgPicER8SkRlszzTAb9+bDiDDdWUkbBj/qAQoD+Z8zse8Iho1yGmGLECriYnwp1U
	 /MPtMWMeAhDVtS6qCGgkPUrkmO0MLyctYnclmdkv+/Ux2zOvrEw9DfB0m8b9YO2NPPBil
	 esQqEl/u0MokzCILUTe3oI0P8UwrJKAZXQvztdqk36ZS1qiDDV5/VBF81AbOYjtS1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="spTt3/JR";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F24606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F24606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spTt3/JR
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso4124824a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686414; x=1799291214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
        b=spTt3/JRqdu1zaMumfL+N0o6HnVlawUyRWnCneIv/rTjCm8uAs0Sqehe04VXsVW/KC
         BMMvsE3M6ndrTBbcNRktqVdCYO7VJB+QiRBWoPShpzYCgLPhlXCNZ4/mDl7PB1byKR+F
         D7FeT79EuFy28Ogx0W/gEAB033+qCeFcG7TOQpK+KljFvlMcz1be75QBe1QwomKFuVTs
         RmL+w65rLfUh9skughr6IaBiC0a7HzTTeASJ6mEuqQve18fUZ8zKyH+LrEmcZx+L6tBP
         IyXk4orPP9ENsMWeEBHUQwN/RvMCdW/TNroCp6cjF2wRObhDrMGWIWvAeKnlX0E644R3
         pB9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686414; x=1799291214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
        b=q3KM0Oe218KuWgQdxMKWP2zKckUdW+hCE4MLlTaa9twX2JKdykPRZ8NY12W76dyZHa
         auNzxr9NjnNgjbyAvFbSY52mfWMhvBSRrFH87r6/tLNj1c2OGa6zBJ0N383+0a39vtNd
         n/yybSnaJp5+exRdsJ59v0cmzMpuj/FC+nYsQvUhmL6WdwVEqknuUYXjif9Xp23gKAnc
         xWC3+EH3E0GaWav3LySgF++DnzS+76uajAs7Eyjbtw4DM0+OVc5hkNqA5oQ8lsZwVYrx
         Hvc4F3lQNPrW90Q5P/CsT3zalDjr1oXMSBoPIWGEGlWihNjV2whtDY9floHAHI6cFIWx
         pMaQ==
X-Forwarded-Encrypted: i=1; AL+hErEPooYknUBWKg8SaILVS7xjDZIFXJIZ7qaVxZfjLGaghQwtXlGsYGLjEQI9lWwjJNVsFXugSpLxSwSt5lY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGANXtueBvI9RPHWzz8514J41RMSx72adhVUBih8ZLcjqnvVfXv
	654TTTeL4lc9+pzrfwHrlJr3BNhHtlmYPWml8yaVyGKqDl0bToIhfByf
X-Gm-Gg: AZFdTZedzGtZYS2xAInoYMEml6h8snBhzPSErtmso8QVNGCFLk5TgXFl9kWIci+N48U
	ykh5/asxb1RVs13epqEBAQ+KJtrfMBpUuAR9WdD/aVib0BEfYsmtUWWdQdzvUb5nwuQYeMh2Ggq
	Rh5e0cItmVEdNyBCK0rahCC48I2zCF2EzW5EeMm+ISupafNa24sXJ1wQqixfggp74sdH/WZK0Ha
	J/wCBUH19tnTOSEuC5g1rQLbesms7A8uZPEqPYLRaPWrDtI+HbLCUL/3EHL3AghCbgRnMuNHu2s
	AkElhN8ucoutlFZrw0mDkWYAiZnhHtr1b6OhckGJvcACNLzJ1OOGlX/zklELkhZc78RIfIFXUno
	c0juA6caNpOh7n1M8DSpiGpBqyDOPdWkqCkmjIeSrwHta7dudeH4CcpWmxmNfRJCHxD/2eArz2/
	iNtSoQ1dY/owkI45alUkz/QMQ125ZKJzS+xg3VuzE2YaY6buNlUTH5ZHPNxbwkK205y21uNcQmF
	dDhVHUFEAZpBX8zobNGnPK/f+cG90mzWXsUogEPM8Zube/D9FPYQJVE/Y15GbscSfGq0SU96gMB
	Zxa3jh1bI4Gq/rpZvXhtEhYYVBKxQYxixNv7m1iRmQUvAQvrO1bb4+mnuE5gCtFh
X-Received: by 2002:a05:6a20:a125:b0:424:f94b:5067 with SMTP id adf61e73a8af0-430dda1bd40mr16771736637.26.1798686414321;
        Wed, 30 Dec 2026 19:06:54 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm24677226a12.30.2026.12.30.19.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:06:54 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Support longer per-event filters in bootconfig
Date: Thu, 31 Dec 2026 03:06:49 +0000
Message-ID: <20261231030649.509029-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

A sched_switch filter that ORs together 16 tests of the form
"prev_pid == 30001" takes 332 bytes. It works when written to the
tracefs filter file, but exceeds the 256-byte buffer used to copy
per-event filters from bootconfig. With the event's enable key set,
boot-time tracing then records all context switches instead of just
those of interest.

Accept filters shorter than PAGE_SIZE, as event_filter_write() does.
Give apply_event_filter() a writable copy sized to the expression since
it can modify the string in place. This keeps the stack buffer used for
other event options small.

Tested with sched_switch on x86-64 under QEMU. The 332-byte filter
read back intact and a separate instance recorded only switches matching
its own filter. On a 4 KiB page kernel, 255-, 256- and 4095-byte filters
were accepted and a 4096-byte filter was rejected.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 kernel/trace/trace_boot.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..b2bba8888f 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -580,8 +580,15 @@ trace_boot_init_one_event(struct trace_array *tr, struct xbc_node *gnode,
 	p = xbc_node_find_value(enode, "filter", NULL);
 	if (p && *p != '\0') {
-		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
+		size_t len = strlen(p);
+
+		if (len >= PAGE_SIZE) {
 			pr_err("filter string is too long: %s\n", p);
-		else if (apply_event_filter(file, buf) < 0)
-			pr_err("Failed to apply filter: %s\n", buf);
+		} else {
+			char *filter = kmemdup_nul(p, len, GFP_KERNEL);
+
+			if (!filter || apply_event_filter(file, filter) < 0)
+				pr_err("Failed to apply filter: %s\n", p);
+			kfree(filter);
+		}
 	}
 
