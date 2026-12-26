Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781835;
	b=q3G89nXMmmfGgyOVnqmgfUCAyH5gd7+0CDu1uLCRAGz4Thhow/k5azO9MGVkPrtC7TWA
	 ftUbsBb+Rn3GKYyYcn7scHvUhhJoGgdlMC03D0gFMDDvvMhVKusiorAK7H8CC1SXix4r7
	 d9HltKCtGIGfAkePcCYyC1EGC3iyuOD5mPDel7rdQce/L73R7iJTZIHnTuLhVkNi7W9sj
	 Ct2BfS84/JOABWZVhPM8R4tYA59v+Ik2HAoBFw/FLKKajPcREnvAy7Zu6KxBWvuzGvg1m
	 nGm9Bl2IwD9/r4Ytu9afUDTWoGY+/9IYEXb4a8DmnE9iE7vn311hWF/XvaQyCkayjww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
	b=GrsFycxrmvuL39+Sqg9kIdO/hrVIYhQckhZSAY2oy+F6p6UV7Jw8r4uVqHA4tKA4X189
	 UAqChaACyJrYvWVWrjwwsAJ/JZDC2aZiMEBDQ/QMzZUZg+s4FMOnHcEFMQlUnZpqMrLZ8
	 04A4lQ704xIT9QUiwuf1XbD2z/G5YK/SnlSwmFqx1uHTH8wNZUZ4wcLVSPgfqkvNYxNHf
	 QLrxGpa/dH4WFKmbpw9CA2rkhAT9VIaW9COp3u1OYG3rdvMXFAZRVbfIhuM5Rsd31bqEE
	 8w/+I5xwkYJ90ZR2qlHdOpPyPtZxSIJJqZQuFoFjEOVT86Wf/BRUKlScpNuxHuC7C3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElJM84IN;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C463606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C463606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElJM84IN
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so6055605b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781835; x=1799386635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
        b=ElJM84INVcoM+gW59dm43eSLTLqHG3+J9UxTJhTSl4sIZ2UjRa/LXpmjwcwP10xv6J
         iPgZ4GeIraxFARswPsQQAQFr77HC+ynfyEd1hpcGYoIhHu+gjRgZl0NsI/lWdMchXQSH
         ScbXPXvyebTjfsVb7RA1vvjO6wIMVycC82Y6dKeHhnqjv6RB/PQHmICEVoLpqT323e0B
         dS65+s3sha6d2qT/MFo88gAbQGiOmCCeyg8inxKS3DxFlgYVSWweS2hYdhN1qypIs/iV
         bSEA9QSsEBmaZNzHWSEG7WPYUQ9N/UPOjaZ8vFcfpvfBV7gsD+DySm95/NY5LgHiCTRM
         uybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781835; x=1799386635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
        b=XX2FtTWkYakFaDuPYUnd8qeWNu4mA2ZGq9YEaDvqG4MLZSAXZoXCKQRFVgZt0GFUFr
         /oBgAeRdvjfleR02aXN2eqZbQNZoN9weI9h7Pi8Tn3UTFA4Ao0cTKZ+Vdw9HgA0i8zHs
         sJmNvFDg/KYCSLjwiskQc4pOBlM8Gv/eRMS16/t2H3waErP/B1zx5jAJXR9V0q+dBD1y
         iZD1gpGeImUH2sgaTaz7mcutjC4KDGRPx3jxzVJs2OZPFRn4C2IzJ1IRMOT3lZJ1GNn6
         bZC9VCz7GSnTVxb+X/fh1zAM1O8OFp70xHc0Cx/Nu1oiRAeb+j5cRzbZR3HZuf5FGU/j
         yvDg==
X-Forwarded-Encrypted: i=1; AL+hErGo7eVwQcmNyl+4vu8qM72oKvJCeZlCqyQCbBoZQPoROwknURJtAgcmPnQiHy36er4CaKIGREQ4FyzB/ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNldqbr66af/9W3cdvPXQFYc1eGWtpf3p8R5ZHKk7xEF2XuByY
	Y0qRY+wEJ23/WcmttrX10SBjyB8H10YJPJJyYGKvpgxEn4JwEOicaLz+
X-Gm-Gg: AZFdTZcPcv5l6Mpzxs5ZPqIxFG4e2zLx3XPCogF1S5CS6/98/KCt3iP6cAdAt+p7UFU
	slylD7VeMMRSpqAIybIm3CkReTrBTCVzTdkIW4jAlTF9KEV+YnPdlyOmSPhNQyTjUr7hTrvA11J
	73EoaHbb+8TUEIRaIiyhJhqMyA8DxR80TO4XHZvDNx9/TO990z5aNfoTz6dfROcILunTLVQRP+E
	Izx5lYR/xUqdp5eFiGov8Be68ZeXm+o9nR78IYyXwzzxTeZSBHcykdvWl6pPt0cbp2XMwbtcZNk
	aW/QkJfx+aND9UR5zGUjTEfuz0HGJ4Xf5F7J8+ZRuaBOmT0dam73F41fHCw1GyNcdTRiY92uPbr
	71JpzkUf4hW/rLjlRte5LiEw4dqQsspgO25y+EtKmt9dW0nw6R9eY9Y4A23tz2/ILPT7PsFH2Jw
	ZJSb8N9/w5GXK2Z9aqlv73mIKOKHGb+aX+J5NcCwCj/OT3d8i4Sd/9rvVanR8nDetb7crakc+fd
	8zso2Qb3xYqCxN7sU1I08FznpcYzi7Dct3GoQ8DQ5WlRFcBzbsjRlXXmYmwchKk7copKGbr9CIa
	4Hwq7WV6KNBnAzdvc6kclMwmP7z5BXruQsZ/VE8Jonmjy6s=
X-Received: by 2002:a05:6a00:3385:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8f274dd33dbmr23162128b3a.9.1798781834669;
        Thu, 31 Dec 2026 21:37:14 -0800 (PST)
Received: from hs-server ([211.174.93.93])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm28165374b3a.8.2026.12.31.21.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:37:14 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	andriy.shevchenko@linux.intel.com,
	djbw@kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH v3] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Sat, 26 Dec 2026 14:40:16 +0000
Message-ID: <20261226144016.558096-1-gustjr7297@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When runtime exceeds UINT_MAX microseconds, dmatest_persec()
halves the runtime while doubling the numerator, inflating the
calculated rate by approximately a factor of four per iteration.

For example, 4300000 tests over 4300000000 microseconds are
reported as 4000 IOPS instead of 1000 IOPS.

Remove the scaling loop and use div64_u64() with the original
64-bit runtime. The fixed-point numerator fits in u64 for all
possible unsigned int values.

The calculation is performed only when reporting the test
summary, rather than for each DMA transfer.

Fixes: 86727443a04f ("dmatest: add basic performance metrics")
Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
Verified the arithmetic with 14 userspace test cases and
compiled dmatest.o for both arm64 and arm. No DMA hardware
runtime testing was performed.

Changes in v3:
- Move the verification paragraph below the separator.
- Add Reviewed-by tag from Andy Shevchenko.

Changes in v2:
- Remove the blank line between the Fixes and Signed-off-by tags.
- Move the math64.h inclusion before module.h.
- Rebuild dmatest.o for both arm64 and arm.

v2: https://lore.kernel.org/r/20261224075123.546994-1-gustjr7297@gmail.com/
v1: https://lore.kernel.org/r/20261222165213.534173-1-gustjr7297@gmail.com/

 drivers/dma/dmatest.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 59001e833aa2..79e5b208b4ee 100644
--- a/drivers/dma/dmatest.c
+++ b/drivers/dma/dmatest.c
@@ -15,6 +15,7 @@
 #include <linux/init.h>
 #include <linux/kthread.h>
 #include <linux/sched/task.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/random.h>
@@ -494,17 +495,10 @@ static unsigned long long dmatest_persec(s64 runtime, unsigned int val)
 	if (runtime <= 0)
 		return 0;
 
-	/* drop precision until runtime is 32-bits */
-	while (runtime > UINT_MAX) {
-		runtime >>= 1;
-		per_sec <<= 1;
-	}
-
 	per_sec *= val;
 	per_sec = INT_TO_FIXPT(per_sec);
-	do_div(per_sec, (u32)runtime);
 
-	return per_sec;
+	return div64_u64(per_sec, runtime);
 }
 
 static unsigned long long dmatest_KBs(s64 runtime, unsigned long long len)
-- 
2.53.0

