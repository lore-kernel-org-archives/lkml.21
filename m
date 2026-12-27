Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351051;
	b=NNhB2b8g36jI4Z+BJ/bhsn45EqGlAe6W+NTR/EmFmWKVI8FmlWWaZqTAH0QYBH8jBuqq
	 k0Sm8uk+gBqj5I2/L+BxUA85unAphTExrlvP2WhDtH1IUvzqvccp2SC2B+LvTH2osBuda
	 F84+1X24BUC4wg+gWuxf2QoD8VK5QBNkrOOBecOBDnwjCr6PuA2sCj4dbo7Ka0yRnqzOA
	 aCiNaZwcPVfrhHENSMTcTZ2qu0NKBm2OjD9v2sT1mXd9SQQvACPYTJEGj8eIiZt1BTt2J
	 Z3bCcw3oY3Rmx8zvXyM15RRdNfwvVqgnstlxIAdKApAn5cjfJz3rt6F97OodmkLmYnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
	b=M78STZgwPTAf/hAsLOs5+X/s4HK8XHCqiwPnEuSCqH/dh9pG9flU9WIciurLR1CI4In4
	 g0PMv5xaSDurGNCtunT9gvrxgQPAoWXXy0ctOiiAPp7S7Hg9+ryQ2M6v/0C4r+C0EWiRa
	 LztMHeMRYbzWuD6WUG9KV+lLUe186bhaG3iA4AvLS3L60iILDp6vkzA07c7IosQBXWulM
	 mPJyeb30uPNLXzW1/REGRnb0V+hwVAdYpU/aQ7mJmEHgqhwRtgWo4t0vSL1UKHRV65R19
	 SNWlhZZcaLsX2K4Ol7YukNgg4VSOksXGgp2zgds6OI+FMfD3K7ZiAQcAm6nFWGXf6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAw15uu;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C0D606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAw15uu
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71743cfafso26042895ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351051; x=1798955851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=sjAw15uubd/U3xSwIeaR/zSjOyVxZ1JeNREyaspG97LZsQenoqsNuZQjV37vz5h9E3
         cnE+ZefngQBjwE1bafGscOnIIxw+E6CvldX9A13+rBH9ycJigy1FYwEPrW5DYPRYUbJk
         0iIiKR/ro0DDm04x3m44SuqlvYubBTEJ2KMtoPlIPsIm1WXyqBvLwBqixu6ZytvarLJF
         LA/WYEHSIR4Q/OMpTvE2olLkq/IOvxyEC46WPW5rUucrrE+cWFI1vn73vmaWKqWgzbtT
         BDpvIjN38lrADTztTlWgEXClnWTKA1e8D6D1EC4Lg2kYpu+bBAYn1djdwNdriLPqo+5y
         2zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351051; x=1798955851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=kzRn1eVCWYpork8cLOlbzYsbXtMl1wfJfObvQ0Q5c7bso63/i1AHSiPsHPEsbCXE1E
         QM9nIwvpynSwXCSRNGyhQMzhTMj8fi77tmb4qhRAD0bleNJUHwvOMKxVL/eVsbsqvOrl
         kEqez/OZqWvr2pQL3VGXQ6wT5cbm3xE7V3fNCKRHRRz4DVbu5RSZzNTnnB4747tTukSO
         2QXMJaVLxrHS5MBviyyLAsFIkKF6sbapIJbWzbkOyqz8uNv/S5JOEA9bd06gxK8IBGc0
         cBhN+2NFHCmwEaG1t0IZ7G0CbtLnZrHyV3+FD6OCQCOn09wb98TA275NXFA4e9H3qtnw
         pWRw==
X-Forwarded-Encrypted: i=1; AL+hErEeHquJXCmCOajw2MpRMntybcxCCZKoudo7HJtwYG4CabDC/8Qtoi102OBx7sVzOQaZJ1YbN3gwLXPCcak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKMOGoumI9Ijb3Kdy5b5leUL0ilOkX/rOafecbNh8nntegaur7
	Vmo4G9vAF4GXlljKOuDWPwlCPqnKAX4fVL6R6BF0p3re5hAIkeDsPoHO
X-Gm-Gg: AZFdTZeFYE+kS5r8WF7TepxPWmQ7ne50ow7TGoGlAMAHivXFxQrVAQCbEwDm5l87PFl
	AsX9QyyjrReOnrTh2eLZzFeNZ53Hs/MnCqc0/ntEIskfpJTi9MUXlxiVEpi1tGaR1AieYOtKN3L
	y9LqVrWD1/dkQ66tFcXE8rzQmbNUYju46NtesTi2ULhMEpb7VFB9yldFu45MaYtR163mvgk9yzf
	YvdPnIWIBsrcQzCmQSw8kryw4LoviwzVj3NOCwlkcotgwB1pJvfE1V4Ia4qJLhbhE2bL4L3MprE
	yCafPPUQANxxXCZtcZ2j/Sp4w9OQSqnWCEeHlPRZk0WdoueXZAXSXV+fU5JY1quPcv98Ldhf3qG
	1ZevzKIw/0glOwrHKuFLPAbbLgnVXNYe9FKjzRLx6yZPTkwprPWCO4Kxzxjd+yH0boybFSPZc5c
	9d0McremgS4iXfRw8JEtFSrc2F22BaDHZ5T744B1hiWCH39LjeUYuFJPqil3fj+s+Y2Xgy4gvrj
	Q3JLDuNP+jjZGg8mHSSVY0uPFYnDFVB6BB8utAP1e5PIHAL6Urf06vonAr4c69I4ZZ/Lh5GVdZe
	ihztVAyAKWUSCCCuKSDfYbgxTxiuPtufle+s8+QGTI67W2qpEFXYnnkPcFPVaZij
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr136545925ad.36.1798351050760;
        Sat, 26 Dec 2026 21:57:30 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm133987875ad.57.2026.12.26.21.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:29 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] rtla/tests: Test the -d/--duration option
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <e260b2a97dbb068a23c116734ed2fcfe6ab86d49.1798350957.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

Add an explicit runtime test for -d/--duration to osnoise, timerlat and
hwnoise.  The test timeout is 10s for a 2s run, so a run that fails to
stop on its own fails instead of waiting for the usual two minute test
timeout.  Combined with the cleanup check in check(), these tests also
verify that the duration exit path removes the tracefs instances.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/hwnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/timerlat.t | 7 +++++++
 3 files changed, 21 insertions(+)

diff --git a/tools/tracing/rtla/tests/hwnoise.t b/tools/tracing/rtla/tests/hwnoise.t
index b53d8d440fc5..21eae115e8fe 100644
--- a/tools/tracing/rtla/tests/hwnoise.t
+++ b/tools/tracing/rtla/tests/hwnoise.t
@@ -7,6 +7,13 @@ set_timeout 2m
 
 check "verify help page" \
 	"hwnoise --help" 129 "Usage: rtla hwnoise"
+
+# Duration tests
+set_timeout 10s
+check "verify the -d/--duration param" \
+	"hwnoise -q -c 0 -d 2s" 0
+set_timeout 2m
+
 check "detect noise higher than one microsecond" \
 	"hwnoise -c 0 -T 1 -d 5s -q" 0
 check "set the automatic trace mode" \
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index d196e72c9b24..c7ac5b0a952f 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -9,6 +9,13 @@ check "verify help page" \
 	"osnoise --help" 129 "osnoise version"
 check_top_hist "verify help page" \
 	"osnoise TOOL --help" 129 "rtla osnoise"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"osnoise TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_q_hist "verify the --stop/-s param" \
 	"osnoise TOOL -s 30 -T 1" 2 "osnoise hit stop tracing"
 check_top_q_hist "verify the --trace param" \
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index 34f59dc1336a..fe53950ca58a 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -24,6 +24,13 @@ check "verify help page" \
 	"timerlat --help" 129 "timerlat version"
 check_top_hist "verify help page" \
 	"timerlat TOOL --help" 129 "rtla timerlat"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"timerlat TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_hist "verify -s/--stack" \
 	"timerlat TOOL -s 3 -T 10 -t" 2 "Blocking thread stack trace"
 check_top_hist "test in nanoseconds" \
-- 
2.43.0


