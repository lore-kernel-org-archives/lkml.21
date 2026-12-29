Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578498;
	b=DMMUkQLvbZ/KolkCgPiv7mOvyOVJaqQOZwj8tJu3oj69arsp1NdjYzsL7fPkKAYN+WCK
	 vXXKPntAAmhKZqvc0T1Pb1CTGZOswhyOyLXJGaWpc1fNRALF9KkPjm0X4tx2p35tjmqJx
	 sw221xecxXYD1va7D78tl/DcBH46k7d8ZOxt+GnlaXtHVc4rseZJ726adO3ie8U5Tj1FX
	 3Oyqucz5+6p7MBmRk+dGJ9NZ74IAhQgNS9C4385s6HrCKFCLE+hJGyOgnuc9S+v4ACbkC
	 87WcHwasCoGaWbz3e81zZJwCzcYNdFZCIzwDJZfzAK9Glf2bW/lf6g1auVsmGxjUuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
	b=sMWLObx/73YGGvqY5EkFns4VXfzBOBOVivCS6r+P6RFS6hIL+H+sDsl2SG0HQRijyah/
	 tiQ2HM1SZ4CXXzWAQFqkxSSjsZAuCe49eoZfx35x0EEP5ioCOkmypC65STYY5IK4dksk2
	 fVxtjNlWa6KPFpTmnp29eKNB60RtSoNirN8n9E1YKlvTKyxrOtCW2v99ovBc6pIZEib0J
	 n6vX9S8EqUiK+LL+tOczyBRFnf1OZWXmS4GAJ4wZXMuhO5FDCZ00sK/VOo87J7UDaJKAd
	 glIZiK4DilseGSogE8h3yyb7V8SaGYIyegjf+nnp9YTmUSxdFf/OQDYOFp8n50g/aFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a0DDhjB/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC08D606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC08D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0DDhjB/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so60159215e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578496; x=1799183296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=a0DDhjB/zQ6LD6JAif2DJwtD+HcU9YABnjxPabTCKmGxyE1s7Tn5hhihqJHbUpBbd4
         3x/sllx3RiWTZnmVq+V1g4JelaN+kpvOHxTF7BFaQYYykrL/vDTBwTxFatKIRzpoUfzU
         L9l8hGu36HjkzADFlHJbG4UJXdGzl/YF46Mbzq4zB20gg17CGwbqaWBE1kFuQXg5mgjx
         eeXKEHujYL0NJdd15XAmX4h2nk3S4XyskW+aDdS7Uncmk2V0QUweaz3kOul8GXk/QD/7
         SNQCzOsocTBqTuk+daY5TqACddbWp25x/bJsX7T0oJqlBLaOIu/c+8wc7bU3cM6WSz7H
         oVHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578496; x=1799183296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=lAnw8tJ7vw4NHSrCjeWumXAnmMhsSc8AmNh0ojwGe6MIU6hnCp1Lm4qTiXJn54bJB8
         U7EwtJxid1Jb5DS0ujH1erpAP8HT5szwdWhWHCAUqABFnkoFwSgfaLxVYFfP7YcV6mKW
         gFKypZdekuYeSH4y2OTsKiPBpYjEfzXPxRcIP2Mt7JSCguvKt6W8yfVvCvePmL6OCBJN
         f8epXcy/X2o1HN1J17HyKy3iJFkidRNu34XVB+1IjNVB/WH0FW0ru8/dWumeCJjctgSD
         ng2Q6eCCm4nop+YDvmuRSN2hoy5t9b8spTgjJa0qM8pgL5+0pCgJmZ9IqHyyK1f0aMAW
         SDvQ==
X-Forwarded-Encrypted: i=1; AL+hErFlIpcpWNNIv5OaZUWPppdBmhz1TKHMPzH1AGd9BTCwn1d6ddKYgac4MZY33O84TH3kAfzNhSmGYRjr+vI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoTQexbjyHcv6ugfoienYYA+bCCYhB+QObLMDOPpEaAWcixiky
	zX004TLPETxxT4t1QiieGurPxD4Eu1hc5D7SDGywS/WjH49wcnzUjJym
X-Gm-Gg: AZFdTZeBMBKXn63J5e2UV1TD3KursYr9wnEjUhsvBExeKUFQI+gI0vA3J8Fm5i89ME6
	apv6km7V84k3meWFXaOWcwNTV5dP1MBEo9PnxXLTAPoDKI2c3pwwfjUpfbZ5gcZ8prijOZwVF6B
	msNCzwLc++Q6Xkp2tiq9MEUN5Bzc4ynHlzwyNvCxLVg9rkb4ByanLSpU/ie1yLPlKOSYrTFNyxh
	r9cMxXZQtu//F+beYCelnT8pdc1lu5xBPgwNuaH8GwYk8Rbs445cREdJTqY9YuRcrhdGzZND3a/
	S8BO3vs9w6yyAaZ/HbGS2jjurgFppF0gZFa3GpSuq1I42rgVydjNtLwuxWOwROkOgX582mCGC47
	tZYHO8vNg5BvJCqUr8x79GD/U+Vds5Tx/+oi6xV2aYr2pEgIMVjwyY8vVr7qQfheljJdVfYKB9F
	MG6lG96ir3Hab+wkuLJsbKJinUdtYKuvldpfv5vXPvdQpoB6e/+c1lCkCvadKbJKp1VND5zvtrg
	ToC8V4yicC1suR3eoWyB0P+3bFT5wisaIJ0b9WB1fGh9e+qqhdHaZifC8hE49kVWzRNVmpID1Iy
	v723k7hHnRpeeJ7Z+x2H0R/b24UmxEY68ZJxGcSMCIpv1hZ7/5PyY0LfEaubraAVKK3LzJZij06
	+C9Q5LUqIxPBeLFAArsAwTPeTawV4gvPShexqZo0acMU/HlxNYt7oBnKTTg==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr98633905e9.11.1798578496119;
        Tue, 29 Dec 2026 13:08:16 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm66180665f8f.23.2026.12.29.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:08:14 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	megi@xff.cz,
	felixonmars@archlinux.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Igor Klochko <igor.klochko@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clocksource/drivers/timer-sun4i: Never program an interval of 1 tick
Date: Tue, 29 Dec 2026 22:08:05 +0100
Message-ID: <20261229210805.189766-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A sun5i board (PocketCHIP) stopped scheduling during a long write to NAND. It
still answered pings, but every sleep and timeout lasted forever. The tick
was overdue and no timer interrupt was pending:

  TMR0_CTRL 0x85, TMR0_INTV_VALUE 238271, TMR0_CUR_VALUE 1

Tests on the unused timer 2 of the same SoC, with the register accesses of
this driver, show how it gets there:

 - The timer is stopped when its counter is at 1. Its interrupt is already
   pending at this point.
 - The next start has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly. Before that, min_delta_ns kept every event
at 1 us or more, which is far above the limit at 24 MHz.

Raise the minimum delta by one more tick, so that the shortest interval is
2. The start after a stop at 1 still has no effect then, but the pending
interrupt always recovers from it.

Results for the sequence above, about 780000 runs each:

  shortest interval 1: stopped at 1 in 31841 runs, dead in 31841
  shortest interval 2: stopped at 1 in 32379 runs, dead in 0

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
Validation and text for this patch was AI assisted.

    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the sequence
    above: 15393 of 15393 stops at 1 ended dead. The bit was never set when the
    timer was stopped in my tests. So this may be a second problem, or the same
    one.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t
    
    An alternative is one more start and stop in sun4i_clkevt_time_stop() when
    the counter is at 1. It also gives 0 dead timers and avoids the start without
    effect, but needs one more register read for every event.
    
    Kernels before 7.1, and the longterm branches up to 6.18.y as of today, do not
    have d6e152d905bd and should not need this.

 drivers/clocksource/timer-sun4i.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..9624b9ab3 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -207,8 +207,13 @@ static int __init sun4i_timer_init(struct device_node *node)
 	/* clear timer0 interrupt */
 	sun4i_timer_clear_interrupt(timer_of_base(&to));
 
+	/*
+	 * A timer that is stopped when its counter is at 1 does not count
+	 * after the next start. The pending interrupt gets it going again, but
+	 * not if that start had an interval of 1. So never program less than 2.
+	 */
 	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
-					TIMER_SYNC_TICKS + 1, 0xffffffff);
+					TIMER_SYNC_TICKS + 2, 0xffffffff);
 
 	/* Enable timer0 interrupt */
 	val = readl(timer_of_base(&to) + TIMER_IRQ_EN_REG);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

