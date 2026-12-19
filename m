Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661685;
	b=I/PMz+KxVy+o6MibANLpou/4w2QCE+F1I+64LfMzrny7E34NoxdeozLoB4A6umedYqjL
	 I2EbLrg9/PqvAOb/WFS9T0dWxG6AMA+mSgPI7X/jWuHQJSFjxORgtmVk+1cYFj+Qe2gyK
	 52LkDRb3IJ8DlxsjMw+V/jZTOTJTxl39zC4j2LUa24fQMrPyBT/hlr003km97muTqgGKj
	 4+qQHB1urJVA/8QC+q2cnXiiUm1p6KEH+2wg/JWBMZhC0PLuc+rKTKxQ1qMAdvAG5a3ZM
	 U4wmsrMK4g9BYQ7I2ib+gZNyxIDZMkMlVJIW/dgqQ3D1vILc4jYCfd5+DTPsXlYR/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
	b=eOnVAdlwiXPOqsT1Y1bTHJ30QRDyMT7xO4lUNTbbfVCO5DARCC9I16cbet0DhjevwtoZ
	 QrL6I7D+sJo09WTYIsnMr+HKKza4IjpALjofKaCT44HH8gwQF8iciAPDrocGIBWOn+6Pf
	 /cH+u4cpTg0/KpssLWMSgAdW/A3JHxbV1xGVefjCNt9aDbyhFPhaG67wcRTavSlJZUO6x
	 PFMh1ze5T4FlDAK7A6c3xYnPfa74TVHaFFBUxo1B/I3CRHd22ShSj0JR5u5Rl/nt9yfJ2
	 pjqydK5X6NsM0XxkMcKyTiL6lbmPDwUldf6qkT0ZfltLqiskXnymbyFbEcKrCFgdqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8drbZlf;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70485606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70485606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8drbZlf
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f2384e6587so557631b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661685; x=1798266485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
        b=K8drbZlfW9X7/qwI/OhGm/qQ1nI9hKl1nWInhaoePzimr2Qflq+tddMAleMO190mZS
         C2mfjyMuSLiQS5cGG9nwm6/iySqV4otIJ0CQ32oOBoOk7DVRDm97+onrf/0B8TCIMKkW
         l9lLdtqq1PuK/fIF8WeWliOGq1kxm3YKQhqWCRY1zpZhGbFdBQ+z60O/2nEEBXV6PN/E
         fn7E6kUf/EorG4/osoDPSXGOH8NIrIdoB9X4JmqtGQ9FyznLeMDePZyjZl49WM6Jcvv5
         nvB0nUltFnt7sLIOPraAJffcamP7GWaQD5Z5JhYtFBKzPQSMB251/9lMTV/v6A89VSre
         9lhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661685; x=1798266485;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
        b=SsmW4yFBGTsGoJ4Bv19E6JJeOzbMkZM+sIL63vubnHBDSCAtVlt23RG7B/Sl/ZfJGo
         t9KNMCMjWXQATgfxP5JQMMSAD5oOEG8QD5D8Ct4BNpcwyCbQIl+vJGrzZ7Oa9VzAYwJb
         q384jRsR8jyVhAtjro9lNShPafiA0AzoVl2uaPOHQzbhppdcNKHvUH9+nO+QgtX1fHFt
         vs715/+IT/FQ2x6R8hJ585yqhDa2iYy1AMnKXz7//XTQbWiA0JjSE2UzovKTrAukwyXj
         uHv3mkK2QCe55p9XSemXL8jA+mMOIxF6Hgov05iT7WdPJMPG3x7x2MKWrtznzS0aUdfM
         Fl7A==
X-Forwarded-Encrypted: i=1; AL+hErH+SvXPr0BJx9mdQKAdmcCgXJ1epAIWWaH6rpkJsNsk/KJF52vlInuRGemZI2QgR5gFS5IPkTopO57a4lY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtUo3cZUgV/+sD6K4I6wIaH1iaFFEJF0Y6AhZZb/burGGvSD3E
	sdRrcn4hwNU2h5riVXOlz9mXWgb9oO1x3SZcrDHB1wDRAxsBpeCEcn2pcf7IeNHoHUE=
X-Gm-Gg: AZFdTZe/F2jBALZrKkmaUD+EV9GQkCo2hktcaPYJQxFMqWfD9QlNlnppfleENmXVLcz
	VNmpzoW1QqBAIfAZ/QLRWnUc7ywTo6tMe3iw3Yx3Rb8UHtKMCUWAnBaaybX2r3NUAD8GDuu5z8p
	P7oOrEQldV8lRjCDdnJTZNbNTtcxs8RM7CBv4S7VhSVJlwzgi2X5wb5hI147xijwEbckOntuoSv
	Z2G/PAm1w2mYTD0P8nXan4QfyvDFCAearLkl5MRgW5NiFsUZHbfeakJhYFYK5i1AoqWKF1ihvpt
	Rh5z55WT/lxVcJm9c51AtVbDvQF2m+gqof7a9tvQ4GDL0bwRmn2GmV9PrpJw9+0DzZBjc3POAcX
	W44Csar9q/P9u7L8Fll7s+M5ERc2BgD2e7eZoqaxjITYNWCtc4KCdTOh4UzOufAJl2qvhZbb/QM
	71Xjzzqe38ivfg4Oro8xv1vmUzBNaU6d2PNoNIPeeEXVy0qPZBgYvZ78DGchTcgNin9FuOi7kw3
	qWFyptlygiGgZIpng4G3BoDTe3+bMBGI+F85qPIf2MpsPJg2YMKJB3NzukSArAbs355Ep7t8dAf
	TCVZTy14XNry1pyHOmQyPsDD46JRzHRAX6V+DJt3k41TUd0T+Uhd9G0bT2nLwQ==
X-Received: by 2002:a05:6a00:8f0b:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8f246dad134mr523212b3a.44.1797661684660;
        Fri, 18 Dec 2026 22:28:04 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm522273b3a.27.2026.12.18.22.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:28:04 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/3] rtla/tests: Test the -d/--duration option
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <c1c3911f30602e1c9d7993aaf27b9073c373680c.1797661487.git.chaosheng.qu.linux@gmail.com>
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
index b53d8d440..21eae115e 100644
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
index d196e72c9..c7ac5b0a9 100644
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
index 34f59dc13..fe53950ca 100644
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


