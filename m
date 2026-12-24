Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099059;
	b=MprEcByK2AC3q0WIy0MTb4JsnpzwzhRhBkCxWSPZoSnU/sBluSiY6d4EPqU5MA1PF/GQ
	 O/QHK5aU+J4PhP41gda897slEAnNi4CoipqDXHgJflHSDFKS+uSxHT/41bGC6qCGTrM5R
	 3BadVWqJ4wnEq9z9uvtJVn12I8KMiH/tTzXpEYT/bxcOtTob5TSEh7YiyKGg/GX+8MCZj
	 aKqMbiA2l/VFcMf8SEtwfXGkNsTYRdzrXq+0i6EZ2nIlaIQtUl/YFSBkGFXzfLPXbB4m+
	 Z9rDJvhh7HScZq7p9vRCBwOqSGGB0Tds8kPklVQu2YvsNcicEruDwM47swOUkBH5U6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
	b=2N77ZiDijRjEYsQxcVGlt0foIru1E332sn8C83ZbeJayXjHyIOZYZzArR5mtOKVogjvt
	 n/2UvxTr+m/pS7RSZ+aCa9Mi0jbt+OzO5L/feVq07/p1X5fDVeoh35iPsHxMJEk5PuDi1
	 UWj2hjGYhqeS0bqJghwwo6oJhzYEVAadZH1OYPCFZ5iZfM2O1IM2EoDx/lM44+q3b5GoB
	 VJH4Vvgu14aY2vMJe7qQ8XNElcZWrg3ux3xep3eUWqJXDWCbSFsemq9yYKZjpZwoWJ2lX
	 aJ2GZ9gDaYcxFu+qoT/ADGictHwuLBnw420T+AGMTkUnpVNVp/Ivi9hQ8hRU3fl/ObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjP25NYg;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEC7606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjP25NYg
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso1179514a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099059; x=1798703859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
        b=ZjP25NYgm+XX+T2/b1y5NBTfDWYr6lx59BGWHBEqKYD7UwslqMa/9/Qg4PLoVfCMEG
         tUfu06geRH2Uj7UXEHMpGhERTVx5icnBY4cf7MTXjLli/vPd81qUqewIYtdzNsyVpAF/
         LQAMIbulZGusMdZWo4uwIAiCcgfsz+eMczQ4oLREu3JZTdP+OLC1Lc4K4dvdx+SfVGv9
         JEk0L6EfTL5SluK4QaMW4ofQ3xe1L1Vh85oXTEYa4GrnhVguDW01CkQu5VNnReho8fVZ
         gAaRlBFSyAFj/S5ZmM2eQzu6B2N0SmNb5mND/NlwFeOVVPm9nGMuxVzkIwMI1Lj9UPw+
         W4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099059; x=1798703859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
        b=H9tPA6tCVaJxXwQQbqiAK4+OZaLxB0KG1imL6lokcNlxXtaiHTS56d3o7tWvvp4tnG
         /WDn9i2uu/beZP3njlQmKurX/epweIrMtAiUsGq2X7w3EP2FC0dGM+5GNHIHA6ZDPDiE
         AYgIot2wkL9oQUxY1HdLypT2LVbO1bN4mqSURANFXiKTlut4DBbOOCEwusfyQjnkhHEF
         WmhwDDprCse4yS+3NeqNNG4/TzQICq7I+NYOH7jHs4wEf+w92v4ZZuxet9S7j5vq38Xp
         92OgrJVmiAVHUUynBIF8bNn+5HUxjbF/x/34OTUOKouFPdzfiyR1/00Yw70VZHzXomGx
         S8xQ==
X-Forwarded-Encrypted: i=1; AL+hErFcTFrOJEemO+S8syiGT8PCKQTXyAX3FwDoK0yGO9tz2+jXJF8RfYhVbhaEaAhkwkz7MRGHCVN+urA+GjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHub298w+Roht8upx6x4KbceEMtEAp4VQ7vyrh0ypxQxL8/uOBI
	rKcmdNEHnZla/e3Yn3A6dZSTVNfz3igEtGGVPYGAx1N5/LtUDjx6/r7h
X-Gm-Gg: AZFdTZeROjhG4GwuIYlwk6D26EThjhpagR0rw91WeqNtn4aTqJwYTBt+ZWyiVJ9xy0B
	mRDb82GDhaAGdCPa6cD/yVKJbY941k6F7bDB8jm+i9TI4gB5eg0dA30QGJGfQAZ2cwcl+GocR1G
	6KGTtHbrAYQGHiFqkeJbzybCQwUFkErAh7L+TkchDIfy6FdTR3/6v2qTkZAYDgVyzK3MKpjIpEr
	xSKaR3ui2q72ezZeQdkJ1wyGwm9Crzh0Z5vYW44IRI/4niB7eQNvotycD/GpQqHb4fRYngYopM+
	Y6dI3yyfli2xysuYDvPMkD5gK9X8ntAj//vDaKMB0OkS+cLo69s9xz+hav1CO0Xk2BihEHwhfL8
	Bu0hsTFrkU2oGjHV50/g/c0NdfCQKZt1bEflbYJglYs5WaXoKJYR2EoW3AS6fbS+n71894IBGAH
	G0aYSogSFLfbPrC+tm5PAE+UoUXVFZgycgtnDZO362a+Zb6qpk//xjXcRk9jkFOT90sGbF8Vc6K
	u0P+FXCtdI2PT+6XUle3X8CZVhhJrBpNvf0pi7EOYuV7177m2EijVWsLdyVhKsRGBTDcHR2s3r1
	clD6/KV/7j4nEzdQdHHd+KNXtrSysq4GMmD0eIcmL2ZXKmbxjA==
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr5979831a91.43.1798099058575;
        Wed, 23 Dec 2026 23:57:38 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm10120754a91.11.2026.12.23.23.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:57:38 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org
Cc: djbw@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH v2] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Thu, 24 Dec 2026 07:51:23 +0000
Message-ID: <20261224075123.546994-1-gustjr7297@gmail.com>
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

Verified the arithmetic with 14 userspace test cases and
compiled dmatest.o for both arm64 and arm. No DMA hardware
runtime testing was performed.

Fixes: 86727443a04f ("dmatest: add basic performance metrics")
Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
Changes in v2:
- Remove the blank line between the Fixes and Signed-off-by tags.
- Move the math64.h inclusion before module.h.
- Rebuild dmatest.o for both arm64 and arm.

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

