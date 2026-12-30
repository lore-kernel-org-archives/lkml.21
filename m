Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615636;
	b=IOfczGUK/1e5Tv/pwBtpGuW3Lho2k4DKnpbCGba2BZYhsiTt7pfF8pKZ9Sb7KfAqitta
	 0RYHBNwIXckJ0AtPvaECJrKIOhDHdgOXCK47pVhzJhNCjjxEQdygSsNSj3yd2mrI7jDH2
	 p58kVt8gX1uWIZ9JqparwF5NT0KZrAODqtiI4xyN0wCdhus/x/5SaTdKcl4V/MHxpk0SW
	 zsn5LY5g0dsPMCzh/LRVcz1c2f48Z4yppkgCh6pEi6Mlj3J5/ASJDyqOgVeqRM79BNUXR
	 A7Fe5HKjcVXjpQ+W+3C/BXmYFf7vFjNYWqWsRwhoJA6WkeUjdusPXsRVSctMVePdzsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
	b=ZDuMQBwFg5iuXj7qRmSk8rZl/Aoil0xdBgPzs4KeWltnUJ0vsZx31yRLu2eI47eyDh2k
	 FygUplSRvNV3hZZ7ov21uDnrRa6NfsgAhbTE15IgAUgxzMcnKwqKcmkierqW4kksPiVE1
	 W/JKv1O/Q7xgIUfbs/NrxNK9bEEQ5vOtY7z/Z8r0nKQYxcS54MX0BSmzYxldfINyviHme
	 dD0FaklU5hjxNPIalTszP0YpmHcuDaR5T4gGTCGyTVpmupCJR3o493ybCEk9RUbZgIZN8
	 aqdH+j8+JiinucBfpPxl7YFX7AMfgaIFfy0RhSO1nwF5OH0NB3UxceALxDFeQo/UpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7GXRmV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D01606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D01606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7GXRmV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so45237035e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615634; x=1799220434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=Er7GXRmV0tE5uhQPTCSr9kJN8PDq64OIW04t40aCWwFbdHcJRvmcHWWnjxVi3q9aHC
         hcpBwsG2UvyHug9ZGfnK/YxKWuozBK8EW7TCWLHCEY3lBxO3DRNlrWgiPx94ptLRbygK
         U/SiE7y2O0ugb932l1EZzxWxIC6GBIpChFn54L0GY50BlDwI+ruRlCuh8X0VplvS0Qga
         4UyBBg/1burojgELroX1lXP21QYaaYZZceios267D2Sx2ksQztFM7L4UKFeiIpaiW6n4
         2SJNxQp7L9a6V21Ev3SbXvYwikVQtL3R/cDGRSbL84lSDg2VFp5PIKUzZOBrniihqwNq
         /49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615634; x=1799220434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=0b57qzmFt2xAbWImnAcZ4E6YmxW0Qnspwh24QfBaX/NQp1uV5torHcoHNo+AELJkvN
         New+RMmUIWjRvpWlOim4G4s+KKTneKQMMP4J8bMXiez5VroQIYj7BhghmcWVyJyuP1l1
         lNOu+EzyXlEsg0LEKEBI33ry5dIJ8FlzUylVKyWn/s9R9mq97KlQg7t/Xdz/2jSMui1e
         R08FBjViL9cX+iz/n+HBhfi6bC8tFrCVBTq5WOjEfzN6CFrGJbbYe+yLNh5cwCGbgiWW
         MViAS8p+AMIhhsz1OQRhIhRFKfmTf1cAT7JuszMiMQ/F5kFM6KS4nyS21O2qknXI47xg
         DBkA==
X-Forwarded-Encrypted: i=1; AL+hErH+1LgMhH39uAiEs6OgM9E4SHCbOAMIusqaeCfmLJlItFGqiCCBdTywGvDCG2jR+EISih/EmEbrE5aPvb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVk++YlUNz4P1Hqj8h3fkKGtBjdWUYsKhdxF49ncb7O/o4kWCi
	TKPPiy40ymbV2shcQTfdHzvTYO20jIqwGe8JFvoJ6no5AvOHT3pCAqY4
X-Gm-Gg: AZFdTZepqu9Vd8eO50P1xMPMbayGxPkyRwSuyb2BlY5Z1ExW99KVT+NyJMpjLeuL0bl
	wf9S3o6LJ/jwXOrc/FQ2dHL4+Eie3qOQaaivgRhQ634PlnFBl1tI1AkRq5d9G3ZFpUPWKhwTAzm
	9UDc7bP7f2En5OaM4UIhQwTh8xUJffaI6TNPeRKqA5rfLOxd7OM9DRLfWH1TenPOgfE68qwaBoy
	mpVhIK0wwKOuAkWOrntt25fclBsvfDqZDNIW3Vg8ha2mZUEn84Xk63r+4r7wxoIna9Mh8dKUX/n
	EZwSXoV6JF2Id5t/DRHzovOACa69RSMtkiNe/5SkcnkTsnxy8XvnXPTQ6hGbIeyCqOqw8pyPGkk
	BBaWdR1ANHRA7qIexg9Q1BvkmB1XhRDnNRDe/R/38Ku+cqWDcRnClXLIUd2rptBX48YIAf/elsH
	ILHM3km1fNT3azUgJmST0ux7je20M0OJ314HAN3+oOpTcelCYTnQvzeU8nE2ypcE7yhSaNYUaQe
	6QMuf+fq7+j3X4ZY7xrNnCr1LYyD6YfknnlnGT1/w7HkhC0l4KfnN4ylksI325RqWPnfOt7W+qw
	UWZXrA61TrPnZA5dos+EMNxBUBuP/koKK5Vhfm1aKborApHd0hdJ7fZ3gvCPWBswZBMF5ZwlpWR
	dp1Jn59lVFOjOcPrK4B8hWHwSrt/V/jdgYIDdGVJ3cI+MAu1AFJ9wSYoyod0iJibEiHnuu4ZVLC
	EpK0M=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr375080565e9.31.1798615633721;
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm364913875e9.1.2026.12.29.23.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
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
Subject: [PATCH v2] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 08:26:38 +0100
Message-ID: <20261230072638.197381-1-igor.klochko@gmail.com>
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

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>

---

Notes:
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

