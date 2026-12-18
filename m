Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587903;
	b=jN7IHMTiXh/CiQlaHG6suIEIuBpuEGRpK420uSoE+TxWRI4qgtbHa/dJo/XeIjEVybtP
	 0kMutgvbf82yTxwOqOZxFzhMFp5gZtTu308ovJubVnD2W6NpJik3s15ADJkwbJHhK+TiS
	 LA76WwEv+Z23CtXnyrxXfrZLtC+Jrd1NfW/rTTlTzvoO+h2SYlCvsn6bxwEzvP9AClWBZ
	 d8UUP2wC1x7HD+Hw6i6z3CRuldKgziGpTGitN8eL2gtDtTYWhgIKELLHjuYwLGUMGuy6q
	 u8ZkbwzkFONSHsSs+27MwSLHoM8HSQBPswfXYFZsJLkYBhIVqUvJHwSx+2g+QMHApjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587903;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rWJtgQ9Sc5HrQZigFlGF8Bv6Cxxx5CU3IuMQfeKy/fg=;
	b=YZO3cYrlxHQLhAGV1ItrbYB0lcWEZWyC6W9cv+G2qIiF+kf93x9Qf5rr26vPHY9Eyhpk
	 Hx6sXxzyRD0lXJNMJ0kW2oZDtGg1WYNDHRv78C24bpX630FUbs3yoGEPgYkK8TmLnMsH6
	 XFdGna7/EssPXMvJos16gJPB8HLyCs5NikCBfhmeHnv8jWLqSOqJlK/RWhsqRI4bzpUan
	 GAk74/Lspl5sxelB+2iCzHppOVimY2hH1ajrkfM1BzSo1XE0UP01vlOb8dGG2aw9/VXfX
	 IxsbtP8sCI+aUKU5CQw7ij+QIXAO6Ka1XeWQiTYnyX5AYvSnaA81RIkUiXLMnydB6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eyiFwLM2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=E101WAYc;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB492606A32E;
	Fri, 18 Dec 2026 09:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB492606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eyiFwLM2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=E101WAYc
Date: Fri, 18 Dec 2026 09:58:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587901;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rWJtgQ9Sc5HrQZigFlGF8Bv6Cxxx5CU3IuMQfeKy/fg=;
	b=eyiFwLM27I9l8/C1mz1FWFgfObQRCsvrnB+iIdgD2CedDTd4wBbHIH5DrvI1R8nhZgqX2t
	1490TRkpVE3E/+8RkNZ5hIvzjHi9Z1MEwzIQPCnzUaUY2LreyJbcLXWSo6sIUFlwIPBnJJ
	LHAEGKhnKTJntW/puHmv0Ht8Q0QG0et1XboiX0t/4XT4CZRekwztew9zVl1wfLsTNX9Fih
	x1spgNUqsHsji4ICfpax1+pm50QkBqtSlY9BQl/uQ9hLUvebm3P76B/Fz6iy4LVfhzv9VA
	yl3SyqSBoglTkzub8NtBcSFYMhxCAQ3zfJ/A4MX7elqJ9teZbPo/GjEtXWKCmA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587901;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rWJtgQ9Sc5HrQZigFlGF8Bv6Cxxx5CU3IuMQfeKy/fg=;
	b=E101WAYclLKaK+BZz91gSZrUdW6KqlkH2AMj/51EPhGdx951cYGzD6bKHGhrmceJ5pfAWi
	+Po+yIXTsTaGo/Bg==
From: "tip-bot2 for Mateus Seiboth" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Do not abort suspend when pm_trace has
 overwritten the RTC
Cc: Mateus Seiboth <mateusseiboth@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216152628.3413013-1-mateusseiboth@gmail.com>
References: <20261216152628.3413013-1-mateusseiboth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758790105.3929465.11408844190921398560.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     136b61adb9b8993564ae4bc40a8229459080214d
Gitweb:        https://git.kernel.org/tip/136b61adb9b8993564ae4bc40a822945908=
0214d
Author:        Mateus Seiboth <mateusseiboth@gmail.com>
AuthorDate:    Wed, 16 Dec 2026 11:26:28 -04:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 18 Dec 2026 10:55:01 +01:00

alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC

With /sys/power/pm_trace enabled, device_suspend() writes a hash of the
device into the CMOS RTC before each suspend callback and sets
pm_trace_rtc_abused. Until PM_POST_SUSPEND, cmos_read_time() then
returns -EIO.

alarmtimer_suspend() ignores the failed rtc_read_time(), but
rtc_timer_start() reads the time again in rtc_timer_enqueue() and
alarmtimer_suspend() returns that -EIO:

  alarmtimer alarmtimer.0.auto: PM: failed to suspend: error -5

So while an alarm is pending, which is always the case on Android, no
suspend can complete with pm_trace enabled, and a resume hang cannot be
traced on such a system.

When the RTC read fails with -EIO and pm_trace_rtc_valid() is false,
suspend without the RTC wakeup alarm and say so once. Other RTC errors
still abort the suspend. Nothing changes with pm_trace disabled or
without CONFIG_PM_TRACE.

Seen on a MacBookAir7,2 and a MacBookPro11,1, where every suspend
failed while pm_trace was enabled. Tested with S3 on QEMU q35 with
rtc-cmos and on the MacBookPro11,1.

Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/326
Link: https://patch.msgid.link/20261216152628.3413013-1-mateusseiboth@gmail.c=
om
---
 kernel/time/alarmtimer.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 82f5dd6..94946d4 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -21,6 +21,7 @@
 #include <linux/alarmtimer.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm-trace.h>
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
@@ -296,7 +297,17 @@ static int alarmtimer_suspend(struct device *dev)
=20
 	/* Setup an rtc timer to fire that far in the future */
 	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
-	rtc_read_time(rtc, &tm);
+	ret =3D rtc_read_time(rtc, &tm);
+	/*
+	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
+	 * the time and rtc-cmos refuses to read it. No alarm can be set
+	 * against it, so suspend without the wakeup alarm rather than
+	 * failing every suspend.
+	 */
+	if (ret =3D=3D -EIO && !pm_trace_rtc_valid()) {
+		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wake th=
e system\n");
+		return 0;
+	}
 	now =3D rtc_tm_to_ktime(tm);
=20
 	/*
