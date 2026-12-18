Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587903;
	b=PHNlu8WHr76c3hDs+cjnYHmFHwqmKEOnYqadjA7q5/6yGYY58OMOFBGA33zEucF7RA7n
	 JC44gWcAR041phTvpwRGNg7TScvG1aOn3XSEeqy6byB5MOYFDWMEj/qLecy2IzkBc59Xn
	 ivYCTGmoMP7dQ+EnrWfeokYF5DLQwh7ZCyVF3J+ATe6zdi/gOtq6v9EMbPjanG6k/dmcy
	 83ZGIun7FLBSSWNEKhsXMHfMBRSHORl15u1y/KgS/wpuirbWmw00X1RAexCuTZTyLR9qP
	 Wi6m44XCN2DygsHLK+EwsW4XgaXeFgiFFbNcgikpjdE5kg+6ZwgTsoSXjedqXgOV3Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587903;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4seBJGkSHU1T68A3xhgWlgWRk8K1CCWAaqn18V/c0uI=;
	b=xOzi160gDoZCE8wrWla3dPMT8gkuAwHhZj7u/NqhWuqJLoP9GXaXpTogPOHndtQM/lLn
	 9e+363B69XG5tIyi1EfNG9u4eyVbeEF75IFzpWbm2mTuBVbh973IAuQBGZIDCJ4gfRlRs
	 bef3wJcZe1ydxuyNni0/aZC5guB4TQ8JAY9Eo20LQ9xiZN3mo3E+eX2XGhC124/LH8lqs
	 bBzq45532TvuMC4sISSVmBOMTJZ4v2ex2J2DEgbDIvSCjhn21YasYBhvizdYZUPqpUYa4
	 07/1O8ECmzSJc2+J1PdZZepEKcvnJRrS2Jvy1gUAlQti59GyWjJbTytPmPfrRMrF0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t6uWRnTi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K4TMTHKd;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F57606A336;
	Fri, 18 Dec 2026 09:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F57606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t6uWRnTi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K4TMTHKd
Date: Fri, 18 Dec 2026 09:58:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4seBJGkSHU1T68A3xhgWlgWRk8K1CCWAaqn18V/c0uI=;
	b=t6uWRnTiOIoETzG4TgrrhUyFpf8KTq2IkDFsfXMd5MnVn7GL1Ff0c03tCxzY/R67+jCPVL
	TF5+SCoBJD0dGHngIwvTWvFaevPIbIwHDJccKd81+k34GtI/Sw5SvNhkcPXCOMyXzJ/z5M
	gr0ab95mef2RpPc9oc6fktgQv57EI/NP7+VMACVkuIhpa/YuQ1msGf4vhJ8GBf+8EPQWA0
	45/sGxaDZO30/giliMpjkfzp1KJVudo4KW+o0sKjIXA0Dvf60RoWcrqJDlzdf4GyVQ6ERM
	5ghCmD4HjWtXdRoHNviEpm4cHVwxh/8Tc59DFNW3r9Oemw9vMO7czrJq/wUoGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4seBJGkSHU1T68A3xhgWlgWRk8K1CCWAaqn18V/c0uI=;
	b=K4TMTHKdWEAYZYt64e5/e10IqCvIQRwDN9Qmc58iZ2iMtgsB4KSh0BiX2/5ZRv5hjI51xy
	33vGDiwKkJb6fVDg==
From: "tip-bot2 for William A. Kennington III" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/clocksource] clocksource/drivers/timer-npcm7xx: Register
 timer1 as sched_clock
Cc: "William A. Kennington III" <william@wkennington.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Tomer Maimon <tmaimon77@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128025224.2680046-3-william@wkennington.com>
References: <20261128025224.2680046-3-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758790001.3929465.29249972116660582.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/clocksource branch of ti=
p:

Commit-ID:     f9cff208a8a7337d5627f14b907f30e76a845aef
Gitweb:        https://git.kernel.org/tip/f9cff208a8a7337d5627f14b907f30e76a8=
45aef
Author:        William A. Kennington III <william@wkennington.com>
AuthorDate:    Sat, 28 Nov 2026 02:52:24=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Thu, 17 Dec 2026 11:37:57 +01:00

clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock

timer-npcm7xx starts timer1 as a 24-bit free-running down-counter and
registers it as a clocksource, but never calls sched_clock_register().
sched_clock() then falls back to jiffies, which leaves
CONFIG_IRQ_TIME_ACCOUNTING disabled at runtime and gives coarse
scheduler and printk timestamps.

Register timer1 with sched_clock_register() using an inverted
readl_relaxed() callback matching clocksource_mmio_readl_down(). The
counter is the one the clocksource already reads, so its 24-bit wrap
(about 1.3 s at 12.5 MHz) is not a new constraint.

Tested on an NPCM730 BMC, where sched_clock now has 80 ns resolution.
The driver also binds nuvoton,wpcm450-timer, which was not tested.

Signed-off-by: William A. Kennington III <william@wkennington.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/20261128025224.2680046-3-william@wkennington.c=
om
---
 drivers/clocksource/timer-npcm7xx.c |  9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-=
npcm7xx.c
index c7377f3..f4b828d 100644
--- a/drivers/clocksource/timer-npcm7xx.c
+++ b/drivers/clocksource/timer-npcm7xx.c
@@ -14,6 +14,7 @@
 #include <linux/clk.h>
 #include <linux/io.h>
 #include <linux/clockchips.h>
+#include <linux/sched_clock.h>
 #include <linux/of_irq.h>
 #include <linux/of_address.h>
 #include "timer-of.h"
@@ -166,6 +167,11 @@ static void __init npcm7xx_clockevents_init(void)
 					0x1, NPCM7XX_Tx_MAX_CNT);
 }
=20
+static u64 notrace npcm7xx_read_sched_clock(void)
+{
+	return ~(u64)readl_relaxed(npcm7xx_to.of_base.base + NPCM7XX_REG_TDR1);
+}
+
 static void __init npcm7xx_clocksource_init(void)
 {
 	u32 val;
@@ -184,6 +190,9 @@ static void __init npcm7xx_clocksource_init(void)
 				"npcm7xx-timer1", timer_of_rate(&npcm7xx_to),
 				200, (unsigned int)NPCM7XX_Tx_TDR_MASK_BITS,
 				clocksource_mmio_readl_down);
+	sched_clock_register(npcm7xx_read_sched_clock,
+			     NPCM7XX_Tx_TDR_MASK_BITS,
+			     timer_of_rate(&npcm7xx_to));
 }
=20
 static int __init npcm7xx_timer_init(struct device_node *np)
