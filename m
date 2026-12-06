Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600024;
	b=NY8K10H2Rc/DxNTU28jIUMGsFoME2N33SfT0DtQkIozSShGNnO/prQO+vHDl00cuiquZ
	 UJa4uOSoKShltADBrZIvGi4Hyq9lBmvSJa+vBDxzQvUeywtc/EkYI3GWappvnW367N3WC
	 z2ZPQRx0QbExe0t/s2fD9k8aZ1dLVYqWLCaFYrZ9nQR2Vq/hEUFx9tnirRWIlgY0AIJBU
	 O+btjYlgLlrnGE/HHr6RQgMQZaNsDLqJgwtsn06hlD04PgDxXsKENffcS6b/FPg7KtR1x
	 oRJ79rpEfjV737q6nlovx6lN9415t7DxS5UjtY51AZlPVSg1iiUcJqxJSeD3RyhnXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=HdML72fgpTddxpFpKT1tCJ1bFNGzF4zYGgtALOOeHAU=;
	b=TbV2dpr4iqDCSdIj6ggdKvBwMHn8bTdVErW2QitqUAhYoL0BBWEr/vyAfptISZ2bNNot
	 xR/MKkC3W/R2bjzQqnrNUmMXfM3ic9yI2VpnbBCvQU/3NeecOTHBc4LVvBzcekQFTdoTk
	 wrZn2fhkvoYijkVTHBfKT7hV+vFwz42WmhsI7d/hwu9YLsGP85cKLufjzV/qNRBiJJYgh
	 Uh5txrSP1kBqrI18N/qWjBoxUcPF6ObxA1MqkqhcVQao3B2nS6m2dPsItGiSjOnFR39h5
	 RXfxsbPu3IQZdLXGi7tR1YKqJvkgb/M+V7ijp93jPb8SIknhj2y+wYT4f+yuUxlI+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mwpY/ZcD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4540F606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwpY/ZcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0601B1F0092B;
	Sun,  6 Dec 2026 23:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600023;
	bh=HdML72fgpTddxpFpKT1tCJ1bFNGzF4zYGgtALOOeHAU=;
	h=From:To:Cc:Subject:Date;
	b=mwpY/ZcDmoN1GlQ8yL2XJ3lxflgr9s0f7yvSd8549+XMm5KY+7p849kuNvFFLKz0U
	 LIfuJKOGx4V+JIbjdC1onzu7peLDpRRTeSUFIDHohycCt93jxRI0CSu3i+7RERF/ZD
	 PvwvLGZNZONeZnXERLDGPAD+ClVMgEH3HymXisouRPskwbNRylGvc6PYZQabvSS5BV
	 g8Y+Pa3H3+kJwReZND2ptwiunvmXHfUNfbjLhfN8+iMmDyEnzORc2sr9YyhGe57Nvo
	 XP3aEqZMjNp4oZcYQ8O51EZ2EOitaa9DqRAmSTS1qzrXX5zi4FJ5A9WzsNaQIZUfd/
	 p8msPSH7OMRRg==
From: Thomas Gleixner <tglx@kernel.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,Igor Velkov
 <iav@iav.lv>, Samuel Wu <wusamuel@google.com>
Subject: alarmtimer: Do not build PM code if CONFIG_SUSPEND=n
Date: Mon, 07 Dec 2026 00:33:40 +0100
Message-ID: <878q22kmqz.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The alarmtimer platform driver/device is only required when CONFIG_SUSPEND
is enabled. Otherwise it's just useless ballast for no value.

The RTC interface for registering a RTC has to stay because otherwise
alarmtimers would be disabled completely resulting in a regression.

Guard the code accordingly. The unused struct members are kept around to
avoid #ifdeffery all over the place. The few bytes are not making a
difference.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
Applies on 
    git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core

Also available from git:
    git://git.kernel.org/pub/scm/linux/kernel/git/tglx/devel.git timers/alarm

---

 kernel/time/alarmtimer.c |   90 ++++++++++++++++++++++++++---------------------
 1 file changed, 50 insertions(+), 40 deletions(-)

--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -79,10 +79,27 @@ bool alarmtimer_has_rtcdev(void)
 }
 EXPORT_SYMBOL_GPL(alarmtimer_has_rtcdev);
 
+#ifdef CONFIG_SUSPEND
+static int alarmtimer_setup_pdev(struct device *dev)
+{
+	struct platform_device *pdev;
+
+	pdev = platform_device_register_data(dev, "alarmtimer", PLATFORM_DEVID_AUTO, NULL, 0);
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	device_init_wakeup(&pdev->dev, true);
+	/* Store it for the PM notifier check */
+	WRITE_ONCE(wakeup_ctl.alarm_dev, &pdev->dev);
+	return 0;
+}
+#else
+static int alarmtimer_setup_pdev(struct device *dev) { return 0; }
+#endif
+
 static int alarmtimer_rtc_add_device(struct device *dev)
 {
 	struct rtc_device *rtc = to_rtc_device(dev);
-	struct platform_device *pdev;
 
 	if (wakeup_ctl.rtc)
 		return -EBUSY;
@@ -92,22 +109,19 @@ static int alarmtimer_rtc_add_device(str
 	if (!device_may_wakeup(rtc->dev.parent))
 		return -1;
 
-	pdev = platform_device_register_data(dev, "alarmtimer",
-					     PLATFORM_DEVID_AUTO, NULL, 0);
-	if (IS_ERR(pdev))
-		return PTR_ERR(pdev);
-
-	if (!try_module_get(rtc->owner)) {
-		platform_device_unregister(pdev);
+	if (!try_module_get(rtc->owner))
 		return -1;
+
+	int err = alarmtimer_setup_pdev(dev);
+
+	if (err) {
+		module_put(rtc->owner);
+		return err;
 	}
 
-	device_init_wakeup(&pdev->dev, true);
-	WRITE_ONCE(wakeup_ctl.rtc, rtc);
 	/* Hold a reference so it doesn't go away */
 	get_device(dev);
-	/* Store it for the PM notifier check */
-	WRITE_ONCE(wakeup_ctl.alarm_dev, &pdev->dev);
+	WRITE_ONCE(wakeup_ctl.rtc, rtc);
 
 	return 0;
 }
@@ -204,7 +218,7 @@ ktime_t alarm_expires_remaining(const st
 }
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
 
-#ifdef CONFIG_RTC_CLASS
+#if defined(CONFIG_RTC_CLASS) && defined(CONFIG_SUSPEND)
 
 #define ALARMTIMER_MIN_SUSPEND_DELTA_NS		(2 * NSEC_PER_SEC)
 #define ALARMTIMER_WAKEUP_MARGIN_MS		100U
@@ -352,15 +366,29 @@ static int alarmtimer_pm_notify(struct n
 	return NOTIFY_DONE;
 }
 
-static void __init alarmtimer_pm_notifier_setup(void)
+static const struct dev_pm_ops alarmtimer_pm_ops = {
+	.suspend	= alarmtimer_suspend,
+	.resume		= alarmtimer_resume,
+};
+
+static struct platform_driver alarmtimer_driver = {
+	.driver = {
+		.name	= "alarmtimer",
+		.pm	= &alarmtimer_pm_ops,
+	}
+};
+
+static int __init alarmtimer_register_driver(void)
 {
-	pm_notifier(alarmtimer_pm_notify, 0);
+	int ret = platform_driver_register(&alarmtimer_driver);
+
+	if (!ret)
+		pm_notifier(alarmtimer_pm_notify, 0);
+	return ret;
 }
 
 #else
-static int alarmtimer_suspend(struct device *dev) { return 0; }
-static int alarmtimer_resume(struct device *dev) { return 0; }
-static inline void alarmtimer_pm_notifier_setup(void) { }
+static inline int alarmtimer_register_driver(void) { return 0; }
 #endif
 
 static void __alarm_init(struct alarm *alarm, enum alarmtimer_type type,
@@ -502,7 +530,7 @@ EXPORT_SYMBOL_GPL(alarm_forward_now);
 
 static void alarmtimer_freezerset(ktime_t absexp, enum alarmtimer_type type)
 {
-	if (WARN_ON_ONCE(type >= ALARM_NUMTYPE))
+	if (!IS_ENABLED(CONFIG_SUSPEND) || WARN_ON_ONCE(type >= ALARM_NUMTYPE))
 		return;
 
 	struct alarm_base *base = &alarm_bases[type];
@@ -860,20 +888,6 @@ const struct k_clock alarm_clock = {
 };
 #endif /* CONFIG_POSIX_TIMERS */
 
-
-/* Suspend hook structures */
-static const struct dev_pm_ops alarmtimer_pm_ops = {
-	.suspend	= alarmtimer_suspend,
-	.resume		= alarmtimer_resume,
-};
-
-static struct platform_driver alarmtimer_driver = {
-	.driver = {
-		.name	= "alarmtimer",
-		.pm	= &alarmtimer_pm_ops,
-	}
-};
-
 static void get_boottime_timespec(struct timespec64 *tp)
 {
 	ktime_get_boottime_ts64(tp);
@@ -907,13 +921,9 @@ static int __init alarmtimer_init(void)
 	if (error)
 		return error;
 
-	error = platform_driver_register(&alarmtimer_driver);
-	if (error) {
+	error = alarmtimer_register_driver();
+	if (error)
 		alarmtimer_rtc_interface_remove();
-		return error;
-	}
-
-	alarmtimer_pm_notifier_setup();
-	return 0;
+	return error;
 }
 device_initcall(alarmtimer_init);
