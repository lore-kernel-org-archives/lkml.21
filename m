Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661737;
	b=hVOeVw5kAkHzZX4Lq/5XcGdwvaP1qBeeiZdMWwBegy4m00GvBSGsEhkRcy4/fOZMYiP1
	 ARsGXcCv3/sPpnBc5ZkiK7IAm7Qi17Km+jwjphosBw1956usKZDfHfnauShtnNi6SNrEy
	 BXDPggsyEp64t12Rk48H1iFH3v3X4tgSjTbDWiwRAJMPTgTzqIj1cnYEIXn8K8CM4sOIF
	 hcIKBbeq0ee9xSePMXAnJ0TKKKbK5hiqNw12WEZGGo3+hQZl8yf9lLkZb65quiXHnEOb0
	 jwsUilNzXz8GFsL79XUnu88bWpU7J5N7zK2vnhKd4mUxsQkUzBiiaqTttaF2FBzSt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
	b=KPaQh9TKvwIUaegS0uqgbQlDiOI72awge+KFj/zKGQGWV6j2GpxXwnxXPcKNB3/OVJii
	 9xPFgBXaPTLCJRfrfGXvoncFimgf8cz01cf/nmFiK3ngvFzVel/l22IsYycu5IRS6WNBX
	 o6MXxCak2SCbPhrO24to/pWtyvD6M8v1oTfhheKJNjupSKz67NQvpRPmqqQbma+LiqL5l
	 GAqudBwCmjsT6L28d6AdIAoQNfoELelVDhZI0NCg7dROvbDy9qu/4/QaY12c2G+NO3Obb
	 PmIX8pqyW1kYilCrgufH7ZaxLD9wB5i+5CY1uNpwjgrB2ldmBWxw0WscpOTCvG90ZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gom+ssEO;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C246C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C246C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gom+ssEO
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e647b688a3so785075b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661736; x=1798266536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
        b=gom+ssEOErQ56sBqf63j4BlGEXabCB6yFTYvt6C06OZiZKrPJWen7sKV39+4YIRU+z
         CRR0ujuPtKSlVHRymkAH2KoIzwCCAiSEUQV4B/sasZR2lOM4YM5OTKSemZ1FU/6XfjJG
         Ihv17U7GOadFh1UMcghygW6MC+hPVCrSO/s7phSFfgcOhHzO6+OYATXTLyg9MFqSq6gt
         9sVDxBFLu9ig65DLYeB0IUSy7om5SctIETU9/mLP4ghk6mYfoOlR+mciIBwskHXFYw3B
         nPSu33zahF1ExcNdLOHQlhIEEiHesaF6cP4da3QB8K1JmNOxhZW8ouN6SKDsJczS9/jg
         kpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661736; x=1798266536;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
        b=FjbEYnx3GcnjIQLg9+12pnFLU5FlJKqFpeslRATecUnwtkSkIpXPiWYWF5aHeaud74
         3AdX8SInb/ghDvQNcipHlOseoTN7ukQSLJaCis1Kj7mghp5O5MfJLjhbkd4BYM9rCg9o
         vPhBX5weR+rOSvDM3r7moTzVqdKkrhY7dCdXPGooMi8H27UKGAzN03VXFlQqMIFI3dZL
         5TK+MvdhorhCFgGY8Yws+ajn9VCoZaiBFqUNqqyqdeLFVh2mtRYlyS2JF4YBYvQ+a1wo
         pPuSaAydf+UXejN0Yj4NluvqXQhLlnCCnHiUn6vn5xbWVrfDqD78W3IFGCcT+yqrWWit
         7XXA==
X-Forwarded-Encrypted: i=1; AL+hErHwKvFmzS//MKxEcJXh35aRP4eS160qJR+i2GX/HEaAR0H9ph4+eAJmhUKMWprKtpXcbs1OZwHn788MADw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmc48MFLE5158A6+E1ROg/KaVEMQXY/SSZJrF9yewgEcED7q7l
	XhaObKnQA7IIe3buqLjrq/Ef+uXxkOcpbeflywwBZsUQ0/nbAPC4Coj+
X-Gm-Gg: AZFdTZcq3CjMrQuozmyWu2JbEDfFFEcZKdFCP6mk0zw0qWlbvW/VNAGjpTUl1Q2aZnC
	G7WVQ5mH32qU2RvqBHd5YayyhCUnB1Spc7RQp1CMjSCeCwUFQToXBVzsCWgaW5rwJ0+agUw29e7
	9CcaWZXXIuykAtIwdTYXNKZzwDDrXzw8H+VljmJvf/fjB0hvs/b3Xkx0EEwFzjU6vLf+fDlKJ4A
	XqJzI5fm9rWyewNnAkueNVZXfJaHPttNU+nXoo9J4YWzS0ToqZizPsp31iwytIxNCI0E+BCsVK/
	4zZ2D6T0dAZp+xYs4UKG+l6Z7gHDuzyAkQJ04d2z/QFD9qG8GVHvJa0Ns2wJI13YqAWnKXXORHj
	KPKIGuZ3uOYCr/2r5fWjxYU1Pnk3a9R4NlJ6GfwJ1MtxNPjzRm84agE/zzTk8Xs23btTnvx07Lp
	ik/t/Hk16eOq6ZSW8AjEAePIu/7jTIJM6/5oM7yulhJ4rxp4K6om5lAH/a7Zh+Ak9IIHST6z0XD
	EiZvRTG4Yn66TbcPrilnZmGNzemlPix65d9v7RS+tItIdvvblo3/ecr1/WxDHnbTBdG5JI6cbYL
	uMACGjoqp/2p63ndernG0jq3tGpE3wBEcXJc1iJiNGqlS0nKUoqO230iQiSoGg==
X-Received: by 2002:a17:902:fc48:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f5805b4ea6mr13863745ad.0.1797661735899;
        Fri, 18 Dec 2026 22:28:55 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm5121185ad.42.2026.12.18.22.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:28:55 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <54b7954622ab517f4099b31ab4fd091f5baebcd0.1797661487.git.chaosheng.qu.linux@gmail.com>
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

timeout sends SIGTERM by default, which rtla now handles by going
through the cleanup path.  Add tests to osnoise and timerlat that run
the top tool without a duration and let a 10 second timeout stop it:
the SIGTERM case uses the default timeout signal, the SIGINT case uses
a new set_timeout_signal() helper.

In timerlat.t the tests are inside the BPF/tracefs loop, so both modes
are covered.  timeout exits with 124 when it had to stop the command,
and the cleanup check in check() verifies that the tracefs instances
were removed.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh  | 4 ++++
 tools/tracing/rtla/tests/osnoise.t  | 9 +++++++++
 tools/tracing/rtla/tests/timerlat.t | 9 +++++++++
 3 files changed, 22 insertions(+)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 1cbc7b9f0..97114ca4a 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -179,6 +179,10 @@ set_timeout() {
 	TIMEOUT="timeout -v -k 15s $1"
 }
 
+set_timeout_signal() {
+	TIMEOUT="timeout -v -k 15s -s $2 $1"
+}
+
 unset_timeout() {
 	unset TIMEOUT
 }
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index c7ac5b0a9..3c93bf4cd 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -112,4 +112,13 @@ check_top_hist "with trace output at end" \
 check_top_q_hist "action with no threshold" \
 	"osnoise TOOL -d 1s --on-threshold shell,command='echo BAD'" 0 "" "BAD"
 
+# Signal cleanup tests
+set_timeout 10s
+check "cleanup on SIGTERM" \
+	"osnoise top -q -c 0" 124
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"osnoise top -q -c 0" 124
+set_timeout 2m
+
 test_end
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index fe53950ca..c46ca7e92 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -166,6 +166,15 @@ else
 		"timerlat TOOL -T 2 --bpf-action $testdir/bpf/bpf_action_map.o" \
 		1 "BPF actions are not supported in tracefs-only mode"
 fi
+
+# Signal cleanup tests
+set_timeout 10s
+check "cleanup on SIGTERM" \
+	"timerlat top -q -c 0" 124
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"timerlat top -q -c 0" 124
+set_timeout 2m
 done
 
 test_end
-- 
2.43.0


