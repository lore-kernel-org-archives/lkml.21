Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836156;
	b=QPKptQnpe1h7CzSNNrqHiyQ9WVfiT8l2SsdHtLpemMq3uLkH4Qqg+JfwDIlRfOdNLWk4
	 klpLmvaxn4vbV9+OQLDU/dMC1HH8nsHqMqdGC7BGcCpAm4vDfAb82QLCHj7kOnwK8PZ3s
	 rwIDzYy3j014f87Lo4j7r+2GtH5hdM6tc61eY4ngxp43X7Ww2XagHsY8DAtfn0KHjz+iA
	 u5HgeVviSdmBKsH36kwqqHNM8oOucNHa9RgIz816/kJKT9Gyt9gchVnv+X+EVVEztgXjv
	 CqMz7HacqZx6q713YP/Ijw2CxbfZjsK5Il8PGIqlHLF5kvzCdkwiVJydj4wURX0mIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CDKx5KkY7q32IrlXfxxI7wkVk74kARjHs1EHnu5XwUc=;
	b=lQzj1ISd4PqWzQrqgH9lq3sWJBX1NAkS/MlscJJqHHfi4vUnG/N41IIWFBAxzJJLZj+4
	 O6N1zoN9Lnc31Zo2h9Xls/N3XC38sw0MEgQbjAhJvZr+SbK4/QFcWxSGIRKMqyO709MuH
	 3gAJyvK9vv95rFgT+pw5uUGOSimf/ftWSQkyPfbDfzQi7KmzmbX0FEhn7YcS3yjBxfgUa
	 yXKEdc13PEIXzogxEHSoMUmj5WSJE0bN7jpa2vkmgQ29jICxuVHVbz0b0ljacyIaSYwca
	 MdiDE8PywwuGnJZM8m/6a3pAPDKUELFtG3nQpO+BFyVT7GtYw/h0lpmYmVipuC/gQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csLtOgyW;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2A1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csLtOgyW
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so477093c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797836154; x=1798440954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CDKx5KkY7q32IrlXfxxI7wkVk74kARjHs1EHnu5XwUc=;
        b=csLtOgyWhNB9HzIh6O4bFwfW8Sm2maRJr0o5AIUrQxwfwl8e14+WQpKLH8RU7ybCcn
         KyxmDoBl7Vya5mTzNmijxuvol5ilzb+NgienlfN4nWfsa/YYSNRSR5EXQnHN9xipUkEC
         AhI/I6ZMoM1Wc1/1wVLKjhqEnxj4lfTUGTkN9s/ClhM5V03N+juG2BGBUJQ5aRvPP0IX
         l1WqiMK+zKOKM9qpkahBjgDBBCBkH+C+Vt43HiJNWhI+6/4LUibCTerYx7pY4nNHWDFc
         zO6BpyzQm0m/9jrNe8Ry1/MCCF7dArFSGU6as1eVWw4kPktF4auAOrFEZIKqFEsKsWg3
         aFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836154; x=1798440954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDKx5KkY7q32IrlXfxxI7wkVk74kARjHs1EHnu5XwUc=;
        b=afZhOlNLbR8+0sb3nTX94muStWfhQH//xiVdMQWnvTNegdgJszsqO811OPaoq/ktKD
         WgmCBzhF1dHgwFm1+9E2HT75yhTguptVeKJIGa9mCj9KlIzjndaFzYhFDyBNgTBN9Af9
         F6O7OItmP8tkLjIRFpEFJiiy54AORO8URIb3ZvClrNs3GEF51QoDNq9hC+z3/N18z3SB
         MsVwQqX7s7bc6DcipuIlxj64apr+YIxse8jaghF/SQutvQNjFtS2XmVW7K4Yqij9Juyr
         LwBYODpporMsrY87krNXVX3bBUsl/Ymg0fTOlFQv26n9ndXjenWpFXK0Lpme/HBdRuAs
         CwlA==
X-Forwarded-Encrypted: i=1; AL+hErFF+3/Ls4FBzoMryAt++aZJGSAHH9znXQTk7HxjMm17myq2UAq73anzcaoyGxmWY0iiDVraO2NzwK0IL0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN1TBQZZbPuawz0E8cjsyRPgJ+qsj/aWCdNy3aeuPX+zI6Ydis
	EuHxUfALpcHV3FXK5zCxvFks8fIYm5valwo4IKsyutg2yHavVWZg2AAd
X-Gm-Gg: AZFdTZfVH3GQ7qGDHbabO2bwPhOAtw6QBtJzdh5wxMHb1mU2Idt1qFLrY1cAvMDv240
	Qvd+N93VkhKk4zOaNQYk7pd27wlQioICgsP28lLTJeDJeweHvsZtMmU44QRdmKfBBpnSDicqXVC
	JqhwVP/+7q2Pl+90Uq7DFwDAQPZKb1a5ljiou+C81l5B2HUf+EXNSTLjaj2fFCLb8dIKXxjXiNI
	PLxUZZdkJYJarVQiW8SP3ShkSyc9ST1XW6zsCjYJHJJM+pouy0WoOuuLlt9jhznUlJhRHYcOk2V
	Pc66hiSvMX3OzgKMxGHWZUWgQaZyLEYw3NnOXVTim479xmPqZQFBVjOQNPA7ItP5bTh500peFhy
	uTKyP2CxmEbihLl7s8I0lWZaUKys467Qqge/ti1SEumcCpyCuAaO03S44aeCZqx23o5a0Mu/yGx
	hiJfYoRCXRgYxx5RePN/jjTFIwehBl8eVC9cnj8z3ZFv3Sj7ILfMBZGbt9DTquKj/Isf3aHrVzn
	3H/a4wo9GDW8AizYd7WN4dlLRfD24s5DzHTPe0OOEVFhgkWwvXvTi8OlDJshmpCEoru8BzMbu+i
	nIFxLHEwkdgTX5TAk63IcOz4aJjK2dscpuedOEMwApYEr0uKafvJUKAuYdN8DoSsSR4=
X-Received: by 2002:a05:693c:2d88:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38a9cfeb2d4mr9101589eec.6.1797836154248;
        Sun, 20 Dec 2026 22:55:54 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm21622331eec.5.2026.12.20.22.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:55:53 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Serge Semin <fancer.lancer@gmail.com>,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] watchdog: dw_wdt: Account for both stages before rounding the timeout
Date: Mon, 21 Dec 2026 14:55:48 +0800
Message-ID: <20261221065548.10486-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Enabling the pretimeout on an RK3588 with a 24 MHz watchdog clock
changes a 5 second timeout to 10 seconds. The first interrupt alone
takes 5.59 seconds to arrive.

In IRQ mode the watchdog counts down twice before resetting the
system. Rounding half the request up to 3 seconds skips TOP 10,
even though two periods of 2^26 ticks cover 5.59 seconds. The driver
selects TOP 11 instead. It also truncates each stage separately when
reporting the timeout and the time left.

Keep the original tick count for each TOP and compare the full reset
interval with the request in ticks. Convert to seconds only after
combining the two stages, including when reading the counter before
the interrupt. Keep the one-second minimum per stage so an enabled
pretimeout cannot be reported as zero.

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
On a TL3588-EVM, set the timeout with WDIOC_SETTIMEOUT, then enable
the pretimeout with WDIOC_SETPRETIMEOUT. The same DTB and kernel
configuration were used for both boots.

  Timeout (s)    TOP before/after    WDIOC_GETTIMEOUT before/after
       5                11/10                    10/5
      11                12/11                    22/11
      89                15/14                   178/89

For the 5 second case the interrupt arrived at 5.592 s before the
change and 2.796 s afterwards. Each time the watchdog was pinged
after the interrupt to avoid a reset. Tests in arm64 QEMU also
covered custom TOP tables and both counter stages using RAM in
place of the watchdog registers.

OpenAI Codex assisted with the driver analysis, implementation,
commit message and tests.

 drivers/watchdog/dw_wdt.c | 92 +++++++++++++--------------------------
 1 file changed, 31 insertions(+), 61 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index b9a34857810b..7124ff82d52f 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -21,6 +21,7 @@
 #include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/of.h>
@@ -77,7 +78,7 @@ enum dw_wdt_rmod {
 struct dw_wdt_timeout {
 	u32 top_val;
 	unsigned int sec;
-	unsigned int msec;
+	u32 ticks;
 };
 
 struct dw_wdt {
@@ -120,27 +121,25 @@ static void dw_wdt_update_mode(struct dw_wdt *dw_wdt, enum dw_wdt_rmod rmod)
 	dw_wdt->rmod = rmod;
 }
 
-static unsigned int dw_wdt_find_best_top(struct dw_wdt *dw_wdt,
-					 unsigned int timeout, u32 *top_val)
+static const struct dw_wdt_timeout *
+dw_wdt_find_best_top(struct dw_wdt *dw_wdt, unsigned int timeout)
 {
+	u64 ticks = (u64)timeout * dw_wdt->rate;
 	int idx;
 
 	/*
-	 * Find a TOP with timeout greater or equal to the requested number.
-	 * Note we'll select a TOP with maximum timeout if the requested
-	 * timeout couldn't be reached.
+	 * In IRQ mode it takes two TOP periods to reset the system. Compare
+	 * their full duration before rounding to seconds. Keep at least one
+	 * whole second per stage so the pretimeout cannot round down to zero.
 	 */
 	for (idx = 0; idx < DW_WDT_NUM_TOPS; ++idx) {
-		if (dw_wdt->timeouts[idx].sec >= timeout)
-			break;
-	}
+		const struct dw_wdt_timeout *top = &dw_wdt->timeouts[idx];
 
-	if (idx == DW_WDT_NUM_TOPS)
-		--idx;
-
-	*top_val = dw_wdt->timeouts[idx].top_val;
+		if (top->sec && (u64)top->ticks * dw_wdt->rmod >= ticks)
+			return top;
+	}
 
-	return dw_wdt->timeouts[idx].sec;
+	return &dw_wdt->timeouts[DW_WDT_NUM_TOPS - 1];
 }
 
 static unsigned int dw_wdt_get_min_timeout(struct dw_wdt *dw_wdt)
@@ -164,12 +163,12 @@ static unsigned int dw_wdt_get_max_timeout_ms(struct dw_wdt *dw_wdt)
 	struct dw_wdt_timeout *timeout = &dw_wdt->timeouts[DW_WDT_NUM_TOPS - 1];
 	u64 msec;
 
-	msec = (u64)timeout->sec * MSEC_PER_SEC + timeout->msec;
+	msec = div64_ul((u64)timeout->ticks * MSEC_PER_SEC, dw_wdt->rate);
 
 	return msec < UINT_MAX ? msec : UINT_MAX;
 }
 
-static unsigned int dw_wdt_get_timeout(struct dw_wdt *dw_wdt)
+static const struct dw_wdt_timeout *dw_wdt_get_top(struct dw_wdt *dw_wdt)
 {
 	int top_val = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET) & 0xF;
 	int idx;
@@ -179,11 +178,7 @@ static unsigned int dw_wdt_get_timeout(struct dw_wdt *dw_wdt)
 			break;
 	}
 
-	/*
-	 * In IRQ mode due to the two stages counter, the actual timeout is
-	 * twice greater than the TOP setting.
-	 */
-	return dw_wdt->timeouts[idx].sec * dw_wdt->rmod;
+	return &dw_wdt->timeouts[idx];
 }
 
 static int dw_wdt_ping(struct watchdog_device *wdd)
@@ -199,21 +194,13 @@ static int dw_wdt_ping(struct watchdog_device *wdd)
 static int dw_wdt_set_timeout(struct watchdog_device *wdd, unsigned int top_s)
 {
 	struct dw_wdt *dw_wdt = to_dw_wdt(wdd);
-	unsigned int timeout;
+	const struct dw_wdt_timeout *top;
 	u32 top_val;
 
-	/*
-	 * Note IRQ mode being enabled means having a non-zero pre-timeout
-	 * setup. In this case we try to find a TOP as close to the half of the
-	 * requested timeout as possible since DW Watchdog IRQ mode is designed
-	 * in two stages way - first timeout rises the pre-timeout interrupt,
-	 * second timeout performs the system reset. So basically the effective
-	 * watchdog-caused reset happens after two watchdog TOPs elapsed.
-	 */
-	timeout = dw_wdt_find_best_top(dw_wdt, DIV_ROUND_UP(top_s, dw_wdt->rmod),
-				       &top_val);
+	top = dw_wdt_find_best_top(dw_wdt, top_s);
+	top_val = top->top_val;
 	if (dw_wdt->rmod == DW_WDT_RMOD_IRQ)
-		wdd->pretimeout = timeout;
+		wdd->pretimeout = top->sec;
 	else
 		wdd->pretimeout = 0;
 
@@ -236,7 +223,7 @@ static int dw_wdt_set_timeout(struct watchdog_device *wdd, unsigned int top_s)
 	 * wdd->max_hw_heartbeat_ms
 	 */
 	if (top_s * 1000 <= wdd->max_hw_heartbeat_ms)
-		wdd->timeout = timeout * dw_wdt->rmod;
+		wdd->timeout = div64_ul((u64)top->ticks * dw_wdt->rmod, dw_wdt->rate);
 	else
 		wdd->timeout = top_s;
 
@@ -320,19 +307,14 @@ static int dw_wdt_restart(struct watchdog_device *wdd,
 static unsigned int dw_wdt_get_timeleft(struct watchdog_device *wdd)
 {
 	struct dw_wdt *dw_wdt = to_dw_wdt(wdd);
-	unsigned int sec;
-	u32 val;
-
-	val = readl(dw_wdt->regs + WDOG_CURRENT_COUNT_REG_OFFSET);
-	sec = val / dw_wdt->rate;
+	u64 ticks;
 
-	if (dw_wdt->rmod == DW_WDT_RMOD_IRQ) {
-		val = readl(dw_wdt->regs + WDOG_INTERRUPT_STATUS_REG_OFFSET);
-		if (!val)
-			sec += wdd->pretimeout;
-	}
+	ticks = readl(dw_wdt->regs + WDOG_CURRENT_COUNT_REG_OFFSET);
+	if (dw_wdt->rmod == DW_WDT_RMOD_IRQ &&
+	    !readl(dw_wdt->regs + WDOG_INTERRUPT_STATUS_REG_OFFSET))
+		ticks += dw_wdt_get_top(dw_wdt)->ticks;
 
-	return sec;
+	return div64_ul(ticks, dw_wdt->rate);
 }
 
 static const struct watchdog_info dw_wdt_ident = {
@@ -440,20 +422,11 @@ static void dw_wdt_handle_tops(struct dw_wdt *dw_wdt, const u32 *tops)
 {
 	struct dw_wdt_timeout tout, *dst;
 	int val, tidx;
-	u64 msec;
 
-	/*
-	 * We walk over the passed TOPs array and calculate corresponding
-	 * timeouts in seconds and milliseconds. The milliseconds granularity
-	 * is needed to distinguish the TOPs with very close timeouts and to
-	 * set the watchdog max heartbeat setting further.
-	 */
 	for (val = 0; val < DW_WDT_NUM_TOPS; ++val) {
 		tout.top_val = val;
-		tout.sec = tops[val] / dw_wdt->rate;
-		msec = (u64)tops[val] * MSEC_PER_SEC;
-		do_div(msec, dw_wdt->rate);
-		tout.msec = msec - ((u64)tout.sec * MSEC_PER_SEC);
+		tout.ticks = tops[val];
+		tout.sec = tout.ticks / dw_wdt->rate;
 
 		/*
 		 * Find a suitable place for the current TOP in the timeouts
@@ -461,10 +434,7 @@ static void dw_wdt_handle_tops(struct dw_wdt *dw_wdt, const u32 *tops)
 		 */
 		for (tidx = 0; tidx < val; ++tidx) {
 			dst = &dw_wdt->timeouts[tidx];
-			if (tout.sec > dst->sec || (tout.sec == dst->sec &&
-			    tout.msec >= dst->msec))
-				continue;
-			else
+			if (tout.ticks < dst->ticks)
 				swap(*dst, tout);
 		}
 
@@ -653,7 +623,7 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 * devicetree.
 	 */
 	if (dw_wdt_is_enabled(dw_wdt)) {
-		wdd->timeout = dw_wdt_get_timeout(dw_wdt);
+		wdd->timeout = dw_wdt_get_top(dw_wdt)->sec;
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	} else {
 		wdd->timeout = DW_WDT_DEFAULT_SECONDS;
-- 
2.43.0

