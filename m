Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300539;
	b=hGchJVahAay2OxV/iuQbRRYdOWmCu8n3UYtEjxjrowkNRB3QuVsqYeQupq0/OWlBDk8T
	 B9Rxg0lUHpV5o/c1ChMU9ENmsd5CAPJ+Cafr6wRbctYhOXYDbYAH5vtgnBk2adtgCu6vQ
	 JR46b7UA7ZVNpUd9SHiYZQNa08Y5GaLV0jIVNcP1RJp36e0W6MdZhX7tpu5aX223+F5L4
	 zOfyeMRN+FdCIh64p6QoeUizmfIIq3/q9SbdgdOlFdCffKz6GSe4+USy5v2pKiSCjw57n
	 M5WBdZFAej1mUXhxkHQMrh+zmJ3Et8VTzZLGLo6LedK1VyQaGu2+bj1wKG1HkAZ9lGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300539;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=;
	b=fVdabTxaXrIf6Lp4TAwabo/yuf9c4+lBaGceIfbknuw65mV35XrxWizzZ6UX79UyURWe
	 iLHGEpqZlJBec7fTscAkSzAA4qk2mwZRHFf8NluJ1P3l8TcpfkWBBxRSdQVrIavYQvpFN
	 6hZ9pmPL7zqa0NZ9o2VjB1oX6mS13WaBBpxb13s76gGVriIteQ3N7iO1JywnNb+IsTC44
	 pujwzbzKwJp8SBm3XEwSqstL/xvHn48XnJEDk2vdP9a1v5heu5wP/0uDNQDmrOjcTZM7+
	 qV9GQa1p/Wl/n5gPJpDb1RfQg+lgFUmYc39Php3McRYUT7eUilem8Oqo5TghYSRxD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=iFSg0fDm;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=A2n0nBKr;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2B5606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=iFSg0fDm;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=A2n0nBKr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300533;
 bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=;
 b=iFSg0fDmCWQjQW2X2h7DDnPhO8jV00BSrVz+0gXx9Wd8tmsF/lk5gYu06J2XnAhnR/9On/qAk
 mC3YpPwOV9RmHq3LV66Q4Cl5/Q4GHO9jfGI7gwka/B5eNVAbRgnKFbcEB2qplXmo6zFBPSz+Gqn
 LZcoaJywkRD1h7LM/dmphuQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300533;
 bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=;
 b=A2n0nBKrgY8fFEsPZhcJvzwQ10pi5w/DoiLf2f06clxwr2Jzphr8wlcYCeWVLbwQ7qt+ds3QK
 e3thaKgupmzpUGRi/AaL0tbQTgE+xuXnYkgL6srIax9wK6ILlBIhuQybzM0ylm0Lx6/JFLWVTO6
 Mq3juc+WSxJywZIKAUDSzEI=
CFBL-Feedback-ID: 6b2fe37265b735d5819236cf:a2f312ba8857ea053a26fd858afa4948
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37265b735d5819236cf
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:10 +0800
Subject: [PATCH 1/3] ARM: EXYNOS: Invalidate the L2 cache when resuming
 from sleep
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-i9100-suspend-v1-1-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3

If VDD_ARM or VDD_INT is off in sleep, the L2 cache comes back with random
contents. The early resume code enables it without invalidating it,
and a Galaxy S II (Exynos4210) hangs on wakeup.

Disable the cache before sleep and leave it off until outer_resume(),
which invalidates it first. AFTR keeps the early resume code,
as it does not flush the L2 cache.

Fixes: 7c6035b63b02 ("ARM: S5P: add L2 early resume code")
Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
No mainline Exynos4210 board turns these supplies off yet,
patch 3 is the first.

Tested on a Galaxy S II with a kernel based on the Android Common Kernel
(6.18.70): 3 of 3 suspend cycles resume with both supplies off; without a
fix, either one off hangs. Only build-tested on mainline. Not tested on
Exynos4x12 or Exynos5250. With secure firmware nothing changes.
---
 arch/arm/mach-exynos/common.h  | 1 +
 arch/arm/mach-exynos/sleep.S   | 7 +++++++
 arch/arm/mach-exynos/suspend.c | 7 +++++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-exynos/common.h b/arch/arm/mach-exynos/common.h
index f4c0d33a2..0b3697bfc 100644
--- a/arch/arm/mach-exynos/common.h
+++ b/arch/arm/mach-exynos/common.h
@@ -130,6 +130,7 @@ static inline void exynos_pm_init(void) {}
 #endif
 
 extern void exynos_cpu_resume(void);
+extern void exynos_cpu_resume_sleep(void);
 extern void exynos_cpu_resume_ns(void);
 
 extern const struct smp_operations exynos_smp_ops;
diff --git a/arch/arm/mach-exynos/sleep.S b/arch/arm/mach-exynos/sleep.S
index ed93f9185..98bca5c1c 100644
--- a/arch/arm/mach-exynos/sleep.S
+++ b/arch/arm/mach-exynos/sleep.S
@@ -43,6 +43,13 @@ ENTRY(exynos_cpu_resume)
 	b	cpu_resume
 ENDPROC(exynos_cpu_resume)
 
+	/* The L2 cache has random contents after sleep: leave it off here */
+	.word	0x2bedf00d
+
+ENTRY(exynos_cpu_resume_sleep)
+	b	cpu_resume
+ENDPROC(exynos_cpu_resume_sleep)
+
 	.align
 	.arch armv7-a
 	.arch_extension sec
diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 22d723553..3510e98cd 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -305,7 +305,7 @@ static void exynos_pm_prepare(void)
 	exynos_pm_enter_sleep_mode();
 
 	/* ensure at least INFORM0 has the resume address */
-	pmu_raw_writel(__pa_symbol(exynos_cpu_resume), S5P_INFORM0);
+	pmu_raw_writel(__pa_symbol(exynos_cpu_resume_sleep), S5P_INFORM0);
 }
 
 static void exynos3250_pm_prepare(void)
@@ -543,8 +543,11 @@ static int exynos_suspend_enter(suspend_state_t state)
 	flush_cache_all();
 
 	ret = call_firmware_op(suspend);
-	if (ret == -ENOSYS)
+	if (ret == -ENOSYS) {
+		outer_disable();
 		ret = cpu_suspend(0, pm_data->cpu_suspend);
+		outer_resume();
+	}
 	if (ret)
 		return ret;
 

-- 
2.98.0

