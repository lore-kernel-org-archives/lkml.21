Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351045;
	b=kVaZ9ryNevJc8ZSS2zkI0Y15gPHqe5i2IvvDx1LFNJJ8q0cVOzIrGYe+/H40AdCcJ6RN
	 k+WRmFyTKshourMMkHzywcMy7o7NEQboHTpLc9jiiCUenFjXop/6QzYOcryW1gyf5bgzE
	 EwMHfeDRkcn3lQ8xKc8Ahd6WuLMii647+o0171lXuhyHWUcRncYOavl6youYZw7KCSYmp
	 X2r3rle6DEBL7m5kvFjMdEmSJgK3G8LiQGJsn4e2RwfsKoQx06fruIWZUilAhpmcLcAcF
	 yeNO9SPEmg/gSUGjgCb7jDmATmP4qU4ncTqfq2m+lsbFD6JYvC8HpX/J4weKb/w7UhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
	b=gkpXC9JUarxrI3c1SjGR69qtLLjS+DgGa67zOY3Cd7L6KWuPkrEAyhQGVn8+Ct1cDXbG
	 tzJPrmbWNG2coMhQ/lab9IdOMKE/oQ6Zf/oCTF16prZvFVhANZxydTLEYk27ewORG1TLQ
	 XFE9ZqdLFU/x9zNBLOHUdsNNyxXN+/HxSZCN9Bf0iOMK4qRiMVYPFR33D8Z0LQmNS7OYu
	 GysOjGas6ypX2UsdHAOrIoWSpT8zWWQkWeTeiXI0HQsm06HT8W2VGDv5CoC6G6zTtRmOE
	 HC57UqtvcuLEx2+9qVwxu0NarkXKe23RqzZ0P+5t+2kSYlFQ4RyElAXgwOrWzrtWM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUGFPhqZ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA09606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUGFPhqZ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so216481a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351044; x=1798955844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=CUGFPhqZuuCcRZAbjpPx8guKXtnQo5jfgUUWGY9mdpk2F3J0T8Cr9TRz1H+aeBmURu
         rF3+NccVR08iZSJY0uiKwHiQh2zBxq3VsCqL4bzZDU72FmQmOQp6r8iqfdzt8bL8+6bo
         rRYteibMt7/r67EeRfCvt5fEc6G8A+tkTZulARmZPVcPBluJB5p2u4+XK1Www5UpFDN+
         8dp4QyAVUr9NcLZWTCzVuSvTvIN608qjE6Fi2eOY7IcUwR02vcqytw8XcdUevBODziNr
         KCghyviaTkhP1/DnWxygYnVqpvYPpXgJr3jc9wUoADBoQI2867RdHX+/YGeioW4pvkyZ
         dUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351044; x=1798955844;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=bFTnG01psyNYaMwWJwf7Kijp5LOolyWJuAV5skcw0D2uC7v+vfnFCUAEo7PsmeBFHU
         SDlNuWAy8eZT04Rv66QFqOy7dK3+b0jSxl3PuTx/9QEBhek9kMohWfC89qud0HuzPRKt
         Y5FsK2AZ7Fhf7L39X9ieYXDYthQ36Udauna52J71hqoxl1BtMdaxU66e3nb5auMqnCdu
         +KKCa24QD2J73S+NvC+zjLky4tEsrlaSUrs/9CXchggqGeuiDTa5CBusZE59oVQQlXUy
         boFoILUPqsplzi7nwq8OdsQo8g9oRHaPL7FuyhWtlcifPqfYZHYHWLwFPhSOALlmkvDz
         TvdA==
X-Forwarded-Encrypted: i=1; AL+hErH8HN+W2CPx3sMGSujwBGdtORA/EfjBk9KE/keoThEU+COHJtSMuklyXYwZBqBJ7Wvtzl6LgKYPu2Md3qM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+jLdJVxwUu0KjoR80Om28CTpeOsJc5iM27rs7ZHEsTev5aOE2
	fOg1w37Rnk6sEQ4LZvZYKGBBAIDZoqra2dvkKywkH34yNa1FrIYWkU4F
X-Gm-Gg: AZFdTZeUALhSZYZBzCk5gtmFKcOme35PGAdHME9bszYOf6U6rXaf7aVkCkkAB96VvRU
	oC8wwzqWbYbwAwU8Mp7iD4ckrccUxnxsLmzMbIac4rKxe905H+kko8B4+qZQ+DE+tzK62RgD5OG
	vUEuPArTjuVcN45j+g6ltD7vnQ0XluTFRzxOq/Li7phbB1NvaMNNg2G7kgzF7uwEdxDmm1aM2wL
	z2A1eOFFt9QzaUgGqMRrmHGhq0Qomo6Fo8FHMOhTTdHxddD162y3w+VRt9xI9Od4ee+ZLgoVXQk
	gbASRqEy8A83h4Wjiq5TRyjVF7aue38lObkmpbRXRwvM08SRRWcCGoHZJPn3PZEsb6K88OJUDFn
	+ZOgFFpEOtWN13kyNF0l5YSnXQnLmMqN3uqB9C1OgnDH26Dp0q5KWS+8R2Zz+3XIBAjOkQub7dA
	6eRMveV532eNHJ5MD5we8XxhBWGr5LH0RBn1keiCsxIcyygI4nMVLfgMl+tyyOWUhhuG1bhKg75
	lZhMoAcZIE1Imyb/k/BmhLFduYz8t2QOZByMhpQ55Vdplne+ArTOdOVXPTbDir4yZxacukPxtTN
	p1FusUXLIfmnhyOI6mhAkZ5I9GHDwMxhrLx4pDST+jobixFw8qrpCUPbp+F+gjs=
X-Received: by 2002:a17:90b:1a8b:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3bbbb6b947emr13347475a91.42.1798351044146;
        Sat, 26 Dec 2026 21:57:24 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm35883287a91.5.2026.12.26.21.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:23 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <a27bae8b95a6eef42644ebf1a78bcb21f72795b6.1798350957.git.chaosheng.qu.linux@gmail.com>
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
index df98a7d8ec3a..1cbc7b9f0388 100644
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


