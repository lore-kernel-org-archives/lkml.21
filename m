Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070493;
	b=huqwcsQXg0+KPYs06u0I8utQZLedfappptAbm3C0iK7Hx1rG42wH9d49CJ3C3STFMNKG
	 XhKGvbMeAglJ3B4tz4sSC8e85nVXcIhqI23puZ2HXHz/VLcnUi2yUZlu2vxK0q3aAdGCB
	 mu9BXIHCHZH4hRaBC2VYtQiL0Ab6FI7DWg6D91F5curDUGSNTeGB9AZEJzTm6bo/ocU7h
	 1XKc/+lHP7oVMZTtTSHQ7F7MMXbnZmWWYnBZ3i0Wv/MTQHUDBZo0W9GvliHpg15RlspHO
	 wAI/zrKlyasvTSpJVRot6J4fxJPEAd+CixqZ8xVdgPsTkch6GhhTpYsm/N189LRnjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070493;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=n1/w7Dx/IxbPkSA8PzxjH3IIdz8fgpP8rdzrt4Fy8y8=;
	b=aKYG3l6+5gnCc9npdTYzXObVZbKWfj3bkydrKj5qTsBtRBysr3nfAGnJL83x33UuZL1N
	 LrII+sMLL5tMc5bsbCpVs5hGWSpFt9vK1H8jQWlulYY6s+ngHY/I6dyCVU5Nwn8TzjiFg
	 gXLUkCarNmoL+IuG/FfAl4It6sCeMjAn56DPSQPxW7yjagUafZc1C7asq0tmVT1AuInlv
	 BLgGw2nc2K6kQL8lqM5M/N1Bi+QqMhbCCFR6AItKAWs8zVp60cfTlTZPuo01P+Su2KlCD
	 iaU5Wv2l52RJ7F+Pg/VGmWW4Ru3jS/TGL0hruykRfzY/8KUEV0+tdVF/yn2w6QXp0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G+v1j5uy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GWdlDZ7j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAB7606A32C;
	Mon, 30 Nov 2026 20:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G+v1j5uy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GWdlDZ7j
Date: Mon, 30 Nov 2026 20:28:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796070491;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n1/w7Dx/IxbPkSA8PzxjH3IIdz8fgpP8rdzrt4Fy8y8=;
	b=G+v1j5uyKj59jLGif5tXCcTaw8+hSFbrUSI67yLrEuOlUmTvNfrZpxK21LtkcXcWTtbCaz
	6uhgGYalxYYAvX12XvecUf449H99S/GvTrtBDaxmFGP5mDRZgIxXxxJ+DY+zfkF0FScAXf
	bHP87Tn1cTliCoE0Z74FU//6D6PpoOPFZR7Z36ZJBvOxJSNzs+UF9BKeVcdZKeYBK62zdW
	13NY7+JVFoE5SlbwoaHkfsObsGbcZr4yFzX3N+GQeAuitMqTXItLDdMfhZz82mfjKe7c0c
	zYkFm3I5xwNhfrHiT7z9Y7Bh7Y2NpmmDHhfiBQneVSkbk9jGL0yhAgG9befh2Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796070491;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n1/w7Dx/IxbPkSA8PzxjH3IIdz8fgpP8rdzrt4Fy8y8=;
	b=GWdlDZ7jtjclJ7yjuvI8Iz1SF6plO7UQqRtLZkkB9jYskmsv4gJSNuFPLMrogMIkmiROVx
	IeOvWmG21TJaooAg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] vdso: Add alarmclock support infrastructure
Cc: linux@weissschuh.net, Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110-vdso-alarm-clocks-v3-2-8f3c0c5b5a11@weissschuh.net>
References: <20261110-vdso-alarm-clocks-v3-2-8f3c0c5b5a11@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607048936.1190409.7291117654674345466.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     308b373c295853b367a42b6f62df0ab2007065e2
Gitweb:        https://git.kernel.org/tip/308b373c295853b367a42b6f62df0ab2007=
065e2
Author:        Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
AuthorDate:    Tue, 10 Nov 2026 13:19:33=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 18:05:18 +01:00

vdso: Add alarmclock support infrastructure

Prepare the addition of alarmclock support to the vDSO.
These behave exactly as their non-alarm counterparts,
except that they can only be used when an RTC device is enabled.

A registered RTC device can never be unregistered, so this does not need
to be handled. The basetimes will be maintained through the regular
update_vsyscall() path. As the basetime will have been set by the time
vdso_time_enable_alarmclock() will be called no synchronization is
necessary here. An unavailable alarmclock will fall through to the
system call, similar to disabled auxiliary clocks.

Subsequent changes will extend VDSO_ALARM with the relevant clocks.

[ tglx: Make it work in namespaces on a best effort basis ]

Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261110-vdso-alarm-clocks-v3-2-8f3c0c5b5a11@w=
eissschuh.net
---
 include/vdso/datapage.h            |  5 +++--
 kernel/time/alarmtimer.c           |  2 ++
 kernel/time/namespace_vdso.c       | 15 +++++++++++++++
 kernel/time/timekeeping_internal.h |  4 ++++
 kernel/time/vsyscall.c             | 11 +++++++++++
 lib/vdso/gettimeofday.c            | 12 ++++++++++++
 6 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 49d5081..ac4172a 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -40,6 +40,7 @@ struct vdso_arch_data {
 			 BIT(CLOCK_MONOTONIC_COARSE))
 #define VDSO_RAW	(BIT(CLOCK_MONOTONIC_RAW))
 #define VDSO_AUX	__GENMASK(CLOCK_AUX_LAST, CLOCK_AUX)
+#define VDSO_ALARM	0
=20
 /**
  * struct vdso_timestamp - basetime per clock_id
@@ -113,7 +114,7 @@ struct vdso_clock {
  * @tz_minuteswest:	minutes west of Greenwich
  * @tz_dsttime:		type of DST correction
  * @hrtimer_res:	hrtimer resolution
- * @__unused:		unused
+ * @alarmclock_mask:	Mask to enable alarmclock readout at runtime
  *
  * vdso_time_data will be accessed by 64 bit and compat code at the same time
  * so we should be careful before modifying this structure.
@@ -132,7 +133,7 @@ struct vdso_time_data {
 	s32				tz_minuteswest;
 	s32				tz_dsttime;
 	u32				hrtimer_res;
-	u32				__unused;
+	u32				alarmclock_mask;
 } ____cacheline_aligned;
=20
 /**
diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index ea5be58..161a4b4 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -29,6 +29,7 @@
 #include <linux/time_namespace.h>
=20
 #include "posix-timers.h"
+#include "timekeeping_internal.h"
=20
 #define CREATE_TRACE_POINTS
 #include <trace/events/alarmtimer.h>
@@ -101,6 +102,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	scoped_guard(spinlock_irqsave, &rtcdev_lock) {
 		if (!IS_ERR(pdev) && !rtcdev && try_module_get(rtc->owner)) {
 			rtcdev =3D rtc;
+			vdso_time_enable_alarmclock();
 			/* hold a reference so it doesn't go away */
 			get_device(dev);
 			pdev =3D NULL;
diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 42faeac..4880bfd 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -68,6 +68,20 @@ static void timens_setup_vdso_clock_data(struct vdso_clock=
 *vc,
 	offset[CLOCK_BOOTTIME_ALARM]	=3D boottime;
 }
=20
+/*
+ * Best effort attempt to provide VDSO support for CLOCK_ALARM_* for
+ * namespaces. This can only be initialized when the namespace is set up. If
+ * that happens before a RTC is registered with alarm timers, then this
+ * namespace will fall back to the syscall even when a RTC becomes available
+ * later.
+ */
+static void timens_setup_vdso_alarmmask(struct vdso_time_data *ns_vdata)
+{
+	struct vdso_time_data *vdata =3D vdso_k_time_data;
+
+	ns_vdata->alarmclock_mask =3D READ_ONCE(vdata->alarmclock_mask);
+}
+
 struct page *find_timens_vvar_page(struct vm_area_struct *vma)
 {
 	if (likely(vma->vm_mm =3D=3D current->mm))
@@ -104,6 +118,7 @@ static void timens_set_vvar_page(struct task_struct *task,
 	ns->frozen_offsets =3D true;
 	vdata =3D page_address(ns->vvar_page);
=20
+	timens_setup_vdso_alarmmask(vdata);
 	timens_setup_vdso_clock_data(&vdata->hres_coarse, ns);
 	timens_setup_vdso_clock_data(&vdata->raw, ns);
=20
diff --git a/kernel/time/timekeeping_internal.h b/kernel/time/timekeeping_int=
ernal.h
index 6d719b8..3ffda8a 100644
--- a/kernel/time/timekeeping_internal.h
+++ b/kernel/time/timekeeping_internal.h
@@ -55,6 +55,7 @@ long ktime_get_ntp_seconds(unsigned int id);
 extern void update_vsyscall(struct timekeeper *tk);
 extern void update_vsyscall_tz(void);
 extern void vdso_time_update_aux(struct timekeeper *tk);
+extern void vdso_time_enable_alarmclock(void);
=20
 #else
=20
@@ -67,6 +68,9 @@ static inline void update_vsyscall_tz(void)
 static inline void vdso_time_update_aux(struct timekeeper *tk)
 {
 }
+static inline void vdso_time_enable_alarmclock(void)
+{
+}
 #endif
=20
 #endif /* _TIMEKEEPING_INTERNAL_H */
diff --git a/kernel/time/vsyscall.c b/kernel/time/vsyscall.c
index 12d3518..fc3313d 100644
--- a/kernel/time/vsyscall.c
+++ b/kernel/time/vsyscall.c
@@ -141,6 +141,17 @@ void update_vsyscall_tz(void)
 	__arch_sync_vdso_time_data(vdata);
 }
=20
+#ifdef CONFIG_RTC_CLASS
+void vdso_time_enable_alarmclock(void)
+{
+	struct vdso_time_data *vdata =3D vdso_k_time_data;
+
+	WRITE_ONCE(vdata->alarmclock_mask, VDSO_ALARM);
+
+	__arch_sync_vdso_time_data(vdata);
+}
+#endif
+
 #ifdef CONFIG_POSIX_AUX_CLOCKS
 void vdso_time_update_aux(struct timekeeper *tk)
 {
diff --git a/lib/vdso/gettimeofday.c b/lib/vdso/gettimeofday.c
index 4d1d503..9fd9ac2 100644
--- a/lib/vdso/gettimeofday.c
+++ b/lib/vdso/gettimeofday.c
@@ -109,6 +109,14 @@ static __always_inline bool vdso_clockid_valid(clockid_t=
 clock)
 	return likely((u32) clock <=3D CLOCK_AUX_LAST);
 }
=20
+static __always_inline u32 vdso_alarmclock_mask(const struct vdso_time_data =
*vd)
+{
+	if (!IS_ENABLED(CONFIG_RTC_CLASS))
+		return 0;
+
+	return READ_ONCE(vd->alarmclock_mask);
+}
+
 /*
  * Must not be invoked within the sequence read section as a race inside
  * that loop could result in __iter_div_u64_rem() being extremely slow.
@@ -305,6 +313,8 @@ __cvdso_clock_gettime_common(const struct vdso_time_data =
*vd, clockid_t clock,
 		vc =3D &vd->raw;
 	else if (msk & VDSO_AUX)
 		return do_aux(vd, clock, ts);
+	else if (msk & vdso_alarmclock_mask(vd))
+		vc =3D &vd->hres_coarse;
 	else
 		return false;
=20
@@ -461,6 +471,8 @@ bool __cvdso_clock_getres_common(const struct vdso_time_d=
ata *vd, clockid_t cloc
 		ns =3D LOW_RES_NSEC;
 	} else if (msk & VDSO_AUX) {
 		ns =3D aux_clock_resolution_ns();
+	} else if (msk & vdso_alarmclock_mask(vd)) {
+		ns =3D READ_ONCE(vd->hrtimer_res);
 	} else {
 		return false;
 	}
