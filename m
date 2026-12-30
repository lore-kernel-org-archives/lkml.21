Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656432;
	b=ZBbtmSxymwNhSbtrIo7UaUiN70V9+Tp1KypRtV49akqLZSchyyrs/YA/018D23Dk/QaI
	 cDBlHHiROHEalzwENpArntc5r8Ch6yyr7psk9EZ+4xFHsimUSBU8qQIMZJtUEOk/qOVFr
	 6zS8yj5cCKRqIghD6k4+rI2yDcJ9Qwn4LD5HoHR9ak4ah4Vlq4rtySevn0yr+ar5XBNOY
	 Fex57LBBQrVUcVo/2jC5OTelN3fMWexs3VbOuXiQd0/OeGuc/FrZpEDQzdIKEJ09CaQ/0
	 ZwmdzO3YipRaiWG/cWsd1nwtNi7ckSyRKaH2UCnUD2eb/Q6P7CKg3RlnpOTPdBoG1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
	b=dkf2FXfYJJaV2CyKdNkB52YICJq3fC6iMjAH9Klj72/8Ltx6ysUOwAUY9/jIInlzAfbQ
	 9DGlqHX5H+bhpbSpnA1ECBDbNBIj5i9DeyX+WbRvPQG4jXADKbUVELy1J6OULatBSfJ5a
	 TyTqDJLCuU77K7+wiSP+TVik4H8WZauruSUd1/5tkQGUajDtuOIPxlUskmCm/XzVSnJFq
	 uIhbHioC9YYHoj2+YPMM+MbkhVLhFsDVdEc0Fn9rDroQ9fVloLEGSKVYn1QJxbgH0026/
	 mhExOy16MZtmYamqY+IaUQzZ5tt5IbaOOCCESCQOWoY6PVyCL7DS3FKY97GrzA3V+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYdsmVqc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A36606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYdsmVqc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so4753115e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656430; x=1799261230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=HYdsmVqcPC8cbBEjSVp6Hv9cPQIANI4WC6FOTspr6BNmgaP9Nj7wzGHWr7Mkdt768c
         8ubRfxYOalMIygPN5Dt/M3nUcNtc5TVkAwxCQTdqFAUu5bxbrQWc8MYFBj++Es2+SM+A
         KZ3yK+ojwnMfJaqQsvDV7PdrPoyzZGDrGNNJa4BsNScs81itbv3bVZYjW9CHPAjQJ8AA
         sBOZM9KS0wothpKNMCdCn6OtzPZzSO3XKLx8s58/9pMll6obyz7aN4Yz8rmzP2MoLGRl
         020OJgxohXzLWi50PQi2OlqnVspIbclDCjjrL4tiyrQ/+r6YzNADv9ojq7TcESKVaH28
         Ezhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656430; x=1799261230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=QKXfh7zU+aJgE3r/OMGXwkrZSE7rsgz2AG8+V0gQnA/DzbxQR1qra5l3vNWhPYrYSz
         iREcnHL3OkTD0cUIXHKS+o782T24nDk81lVhKMfCEu1tg3OwffIMC7tsDg1B6CU8tRkx
         oFn6z/noLvs7cwNQa6dprxL8GYVyEFXC1Cp7+uQA76fXxhtfs9SL1jwWte+zJUTHpBeh
         u8dECVLo9GAwf2YKkB1yIyAUoJP2WD7K2pCbDlsRBWU5mklDlSzT5IOcujSuxsfw2P7O
         7VDa9wf4F8XDW6bQvtiYr4+EK1NkVIjcLlh1l6AKdlshxPDjynbapnkGOaPq1S96Hbad
         nOsw==
X-Forwarded-Encrypted: i=1; AL+hErFTVb+mGQpr2vxtcY4JDB6NZd08GbrVpM0J+mDUBOePHSU0cIMhGxbVPdh1XGYpyJpnneAKKmnUi/67Qs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVpBu+ASjUV0iy0eusXKggFWA5hTzKvNEFH8yhC4rK6+ewxS5O
	/jSI6845S9NMDyVmyo74Bam0x0qvEUWZeI+EGMrBbnXUrV0fNrQa92oq
X-Gm-Gg: AZFdTZdmjTlv7wFLQaarkMhIxxT8asn9Kr7h0kG5Z9pjVmgRcdZ9VXrGxS+YT3NJRil
	FjhpaaLuAa/UaBC1D4LfM1oh7o7XH5EEOVoFIABb4LfyECtWq+t2iXsFpq2wmbnSb45dCIWyQx2
	F2fdLiAb6Ccqt1p7WQPFZ2tcnvs8724wqmGu7PqDuiCffu0uzszxEFAOEXFP1JiOTondZlRt6UV
	LrNWVLWog53b94peO8nBYT6nrqjm1BaZRstNSkvpAT9WNR+hw62XgSk2v1NawL15lIx3SaVZZ96
	ZyRpTORNt8tiq3zzQNfq8aTYqVUO1OMixNd/APt+v38NVFggvQn20MuCjiRhJaZh+4s2OyPhUF7
	3pKeUy2VB26dxbDNK37hwWWLjAwxId+g2nv8CMuPv2xPGwETbQqwNhuymJJtNq6EEtEVyV4xREr
	HUXaInkpJ8OjB1q9BMiXVUiScJz7Zonjsv6hF2EBvhkk4aqq2SAaACtEJ2AlSJAt6/YPr3bGy9Z
	myE7GMn+NXI4utLE5yBtuJgPNl//nGxhPBFpAVQ738gVif5RbL9B5jnnB+/MpeGaFHhrUUtE/to
	dy2UXf5yx1G93fw1BKw+pouczRqhRhKONzXdIr3yvJzbYfGucFra24I3CFOXQE7rKBAqzsIpukb
	jrfwiASNmi1bWu1A1AQAgwz+VvbIeF6Y8IcFUZSPkDP09Unx/bUSadL++Lw==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr396553085e9.31.1798656430269;
        Wed, 30 Dec 2026 10:47:10 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm890199385e9.9.2026.12.30.10.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:09 -0800 (PST)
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
Subject: [PATCH v3] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 19:47:04 +0100
Message-ID: <20261230184704.226384-1-igor.klochko@gmail.com>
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
 - The next start in oneshot mode has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly.

In periodic mode the start after a stop at 1 usually works, but in rare
cases the timer stays at its interval. Nothing starts it again then, as the
handler does not program a periodic device.

So the hang in oneshot mode needs both commits. The periodic case does not:
it is possible since the stop and start sequence was added.

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: 96651a0732d1 ("clocksource: sun4i: Factor out some timer code")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
    v3:
     - Change Fixes to the commit that added the stop and start sequence, and
       drop the version from Cc: stable, as the Sashiko review of v2 suggested.
       Explain in the changelog which case depends on which commit.
     - No code change.
    v2:
     - Recover in sun4i_clkevt_time_stop() instead of raising the minimum delta.
       The Sashiko review of v1 pointed out that no handler starts the timer
       again in periodic mode. Tests confirm it, but it is rare there.
     - Add results for periodic mode.
    v1: "clocksource/drivers/timer-sun4i: Never program an interval of 1 tick"
    
    This was found and written with an AI assistant: it read the
    timer registers of the hung board, wrote the register test, and wrote the
    patch and this changelog.
    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the oneshot
    sequence above: 10496 of 10496 stops at 1 ended dead.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t

 drivers/clocksource/timer-sun4i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..5a477bcf2 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -58,6 +58,20 @@ static void sun4i_clkevt_time_stop(void __iomem *base, u8 timer)
 	u32 val = readl(base + TIMER_CTL_REG(timer));
 	writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
 	sun4i_clkevt_sync(base);
+
+	/*
+	 * If the counter is at 1 now, the next start in oneshot mode has no
+	 * effect, and in periodic mode it rarely fails too. The start after
+	 * that one works, so use up the bad one here.
+	 */
+	if (readl(base + TIMER_CNTVAL_REG(timer)) == 1) {
+		writel(~0, base + TIMER_INTVAL_REG(timer));
+		writel(val | TIMER_CTL_ENABLE | TIMER_CTL_RELOAD,
+		       base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+		writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+	}
 }
 
 static void sun4i_clkevt_time_setup(void __iomem *base, u8 timer,

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

