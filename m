Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661630;
	b=bA/dqC1dTEtHFB430p5eyBzl7M/lfuflDjjmZSGeaWXabsXWnvhiXZbpNDlGRx5jg4aZ
	 8x46By00LI7SVFK0ZzX4bcstqVccrAWS0xASTlv0TkTc+7r7EmjACU2v/pZt19PPI9wbt
	 DCBqyezx17xIFD4+k+CBvVXHB5XmBqug2j/rdZEM99TceqDgAsKdLaW4mEIMz1M1yWOfM
	 GoozbASeZsgK0Tt1VZTxyFpe+i4hdYNrkmYVcGHBGp+gzeLg5p+lLaNGFGAzz73IETx8i
	 K+KEd+n4cwxrzMOk1Jj5hun48hPug60gx8t/6cb5oNj3Syot2IYMt7D/v+xj66rNETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
	b=vlEpIpRwyEvu1worFwfj9KPW2typvNIKb10QHx6RdqeeaoRGiOdcPdKOnPYRoNcirTIx
	 +EsHsnrpjNiXBTTTDqg6FQ8zEy9PoNkTi6L6k7tB8S9t6HlVRAlOBl9xFMUiExa7Qdlou
	 N9UFRVIOSBDB4rS7ACkc5h6Pcp1b/gaxpnG48/sxALjy6Mj1CgpGdxwwW2rFQLl+K4+yo
	 Su/GDGqSlgZZD/D/Q1tTEKCFRFZ4wchULH9vaxvLQ/McesigARuWUVJSbgGkepH1Jt/Ic
	 CncistkWVFqM6nQ1oNy2j6D9+rlzbvbiwaaQS8Dh3RaNzkElOmSGy8hqvemcWnpI9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ACbfpTR;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BBA606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ACbfpTR
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1839717b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661630; x=1798266430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
        b=0ACbfpTRW5XDWbW2z/gxCNRDtND1pLyU04yt2k5rD3YGw9uSlHWkZkVkjXthydE/JR
         n0+gkFKpQukZw3Li8Qo3r8Okhvar6kZEowN9GNEtW51N10X5N6RPewDoLownQQmFuWV6
         rb+QjPtQ63xI96aVj7bpH0ydJiKutkjibDay/nGXwmrKKY2BVZw3d/cYddp6LdtOqKYM
         3/rzMUu5BaIi1qUyz5apFiU/AVholdqw0yW+rMaqCT9/mPKxXNFddgPI8yvtQyWrAfsb
         SOTn0FPjI1hCkkZ5VE8VprxS5KYDHqr/V6NZk0lGNRYpfEvURP8hdb1B4lQs5cHtfJFU
         7i+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661630; x=1798266430;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
        b=ldjJSulGa6j6FdLfrJowTHw1bzlzc69mLEhvDSLTK/yJDRHqoKDnm0Zb2170D0VkZ0
         0pJZsZYIBjne2V5+BlkrbUk8oNilsG4jCNpNLS9m5NdTJ/+dAduUcYs27tlUYuPI3YWJ
         QugqezZeO63nIC32zE7hE+RHxSJG5mSo+TIRCz5ngMGTbTj178Lay1s/M3UYMkVlzR0E
         y0kNPOryi9TI3WNVE+gQPfLyZbxTLu+0RPBQml8SCzIPHleA/1eyTVPrbUwAUlb88MPK
         Pzw2t1diqktQkQlrFRgxbLIh3dl0Kx2+TbIayntbRSxVeW0v8B6+n1p8li5zU9kI+a0l
         Clig==
X-Forwarded-Encrypted: i=1; AL+hErEYWAWj7ctsYVa/xAQPds7/34L9HokUOMVdZb5Ajl56kJeShd0zTaDle8lKRc3Q8Ks+4gyQCurWfKlxUUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRR7+qHr8EhYudeIgbTQpiWJIZDp2Uv/CCNkppvFn/yI7yjj5S
	UiDd5oG75RYf+JX7o+wMEdt5u+Z2+fdS5fyfjdc4/4wq60XqtFh9PJOE3+KiL11LiEY=
X-Gm-Gg: AZFdTZdDTmC/czevaPXXI7b8YKgw0HJVjdjAphgvFdDhscM2mH02/fdx9Eyx+ntp68w
	JhCnOtH1r0p5IS5dGGqya19A9YHxMwZcJdqt3loMhiRNvoDlIp2vprNngl6kO1oepp3FJzbv1Gl
	zWdij/KvgDiIhYjQaRjmL+7Fng9Og48jrij4Qpx0jsYTB6wOCET1+dcxCVEpQYjOaSwgIv4tXoo
	EevMEMAnqpId5D0xsVFC9SSP8voHNELpdlhj0Sh/OTw+LSH2+Jd0xuhCccFyeBSNnz37ETQo5Y2
	YpJPLtYWFqO8dB8pSwjmDkAsiw4Zijtbwywn1Mv8l6esdLuNjWmrb14TIGYEDuHXZDYzIUzNTVK
	b6QhFznygh0BpPKQZdEaV187BKsgTVUS7s6ZHaoXL9NMeEd8zbUEyVO9ilAzPzjd67u24u6fIqY
	vGHTNVgj1II4mM6aDetTth8XQByNoU3OOzFR/0nw0WfWra8Uh2SIamGug88ozevE7qtwMANhgeB
	RMXWhHGRHv0ePmjO5E7TEHSyJeLQI4Nx9JOLvGHMEYcyjCZYR3buc9NdwSKzn3VSXAcRts1FixC
	dDPEKOyiiNpFJrdknVPN5cQBvti8yduGIhU7sWS7YQ0l5iHD3odPOWWvBpL6Fw==
X-Received: by 2002:a17:90b:180a:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3b9c1666316mr56881a91.44.1797661629843;
        Fri, 18 Dec 2026 22:27:09 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm509965b3a.16.2026.12.18.22.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:27:09 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <ddc365789e5d019dd120eccfc33b1cef8d4f264e.1797661487.git.chaosheng.qu.linux@gmail.com>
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

rtla removes the tracefs instance it creates when it exits, but the
runtime tests only check the exit code and output.  A leaked instance
can then be removed by reset_osnoise() before the next test, so it goes
unnoticed.

After each check(), look for the instances rtla can create and fail the
test if any of them is still present.  Also remove all of them in
reset_osnoise(), including osnoise_trace and timerlat_aa used for trace
output and auto-analysis, so an instance left by an earlier run does not
make every following test fail.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index df98a7d8e..1cbc7b9f0 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Tracefs instances created by rtla.
+RTLA_INSTANCES="osnoise_top osnoise_hist osnoise_trace timerlat_top timerlat_hist timerlat_aa"
+
 test_begin() {
 	# Count tests to allow the test harness to double-check if all were
 	# included correctly.
@@ -25,7 +28,7 @@ reset_osnoise() {
 	# Remove dangling instances created by previous rtla run
 	echo 0 > tracing_thresh
 	cd instances
-	for i in osnoise_top osnoise_hist timerlat_top timerlat_hist
+	for i in $RTLA_INSTANCES
 	do
 		[ ! -d "$i" ] && continue
 		rmdir "$i"
@@ -71,6 +74,16 @@ check() {
 		failbuf=''
 		fail=0
 
+		# rtla removes its instances when it exits. Make sure none were
+		# left behind, including on error and signal paths.
+		for i in $RTLA_INSTANCES
+		do
+			[ -d "/sys/kernel/tracing/instances/$i" ] || continue
+			fail=1
+			failbuf+=$(printf "# Tracefs instance %s was not removed" "$i")
+			failbuf+=$'\n'
+		done
+
 		# Test if the results matches if requested
 		if [ -n "$expected_output" ] && ! grep -qE "$expected_output" <<< "$result"
 		then
-- 
2.43.0


