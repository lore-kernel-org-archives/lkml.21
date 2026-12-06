Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583602;
	b=Qa+ZXQz1SdiyR33ZtR7Dbo6Goh7hfqQh4tvJIx4DdzT6spS9+FAUEWxSjzyXIyQzOJZ1
	 F04qE3oPb9b89VnEsdWETn16DAagilZJA+a3sGr307j4rW8EAKXujFrn+gGKADYXjJ64Q
	 mIkTqpkgaKFN1SDswvb6wA04UapGctunD0zaw/9q4d3sJZiY5S7dlFdzJVzNKV8hLM0HC
	 6By5s8dSibcaiY3NaFj+QoDPwDiUZcE5EM109Ll8W4a0Ui2iMJzYoKHB7OVydYrv5CuOn
	 8mKY61HM79oArPGbXjyLQHEPnaS/fEexLLBjl+/ypTvwL/L2uTERXyNEtS/YJe7aLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583602;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=NCsSW8leIgCZnbX37HRYOcny7DFx/VblDkSZNVAymto=;
	b=2212HE096VmLZwtmapTnUzJIG53dhcq7Lj08X89YQ7aVRHbOMEDXjXmV/MlLFXponEyA
	 GobgwsCW/ES7G+L6bhuzvSBa+DLaGDuWGFPjgUYO9iKX6Nyt7ROdsW+a4nAhPxtGmr7TS
	 5C3qRUf0OyCn8ScnpAERucTMtWuiZomRFoIef33VeJ0BUXJ2dXcZqVdPWGkj5q9ewFJ2d
	 qtzjMIuXW2jdD5b2LCEjLcONuCyRYdn7HyJv0GyzJ7zzKEeNzcZBwcKb54g/h0fLs/HDp
	 fYNcwi29CnXjipQ/+RYP574ZOI0y1mRCp0PHElj/5p0hGp2B6Gb0cEafqZF2HUFW3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JIjPXqGl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UJQC89KW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425BE60A2630;
	Sun,  6 Dec 2026 19:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425BE60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JIjPXqGl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UJQC89KW
Date: Sun, 06 Dec 2026 18:59:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583600;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NCsSW8leIgCZnbX37HRYOcny7DFx/VblDkSZNVAymto=;
	b=JIjPXqGlRO+AlLIpdZ5GZvtJsbGmQZNkDqVMHIRJIMwL6qDeyISdvLk2prRYPKYF1WDj/7
	rTQUCEPiNipypdA/CJKsGVeFV0eDQ8e3fcneezI3Mf6SN7+UFrfOP3Y5a7wglVRzXbzvig
	hkVNEzLHPTurGbvrm6sfqvJcu67/yK/9o2J4kq+SDpVsPbILtnD70qKhNbsHxmZN0mdUPM
	6e4GMa8Hk/5mw2/sE0VtEdmjdPWZ9pvWJ3CfDySQ3xoudFsNexc78CcCEBLeF92wB4Ub09
	hPqbXy1O2bRtmv/LzU8zh52qCqo3HahKTkTWIdZ9HSPbirCZ4apXAY0yxKtzzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583600;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NCsSW8leIgCZnbX37HRYOcny7DFx/VblDkSZNVAymto=;
	b=UJQC89KW2JBHxHHjRHW1kP2AvV0l7zeCOC9AzWxoh3BKeiKDsvK6TCiHjHDn2GzGN+fWTL
	uHDxMeGjOnz0W2DQ==
From: "tip-bot2 for Chris Down" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timerfd: Support CLOCK_TAI
Cc: Chris Down <chris@chrisdown.name>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cf7d42197b65bd98166440c75fff0d42d366fc377=2E1795855?=
 =?utf-8?q?037=2Egit=2Echris=40chrisdown=2Ename=3E?=
References: =?utf-8?q?=3Cf7d42197b65bd98166440c75fff0d42d366fc377=2E17958550?=
 =?utf-8?q?37=2Egit=2Echris=40chrisdown=2Ename=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658359910.2286038.17314776453897682694.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     2cc845f406273d30586473dfc9282227e5281f01
Gitweb:        https://git.kernel.org/tip/2cc845f406273d30586473dfc9282227e52=
81f01
Author:        Chris Down <chris@chrisdown.name>
AuthorDate:    Sat, 28 Nov 2026 01:36:59 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:28:33 +01:00

timerfd: Support CLOCK_TAI

Despite hrtimer and POSIX timers both accepting CLOCK_TAI,
timerfd_create() rejects it. This usually corners userspace into one of
two bad options:

1. Convert TAI deadlines through CLOCK_REALTIME, which reintroduces the
   leap second exposure the application was trying to avoid in the first
   place.
2. Abandon timerfd entirely and use POSIX timers or busy wait approaches
   that do not compose well with epoll based event loops.

Avoid these bad outcomes by allowing timerfd to support CLOCK_TAI.
timerfd arms hrtimers directly and hrtimers already have a CLOCK_TAI
base, so nothing else is needed to queue and expire the timers.

TFD_TIMER_CANCEL_ON_SET has to work for them as well. CLOCK_TAI moves
along when CLOCK_REALTIME is set, and it also moves when
adjtimex(ADJ_TAI) changes the TAI offset. timerfd_clock_was_set()
cancels a timer when the offset between CLOCK_MONOTONIC and
CLOCK_REALTIME differs from the one recorded for the timer. That is the
wrong offset for a CLOCK_TAI timer in two cases:

 1. adjtimex(ADJ_TAI) moves CLOCK_TAI, but not CLOCK_REALTIME.
 2. A leap second moves CLOCK_REALTIME, but not CLOCK_TAI.

Compare against the offset of the clock which the timer is on instead,
and put CLOCK_TAI timers on the cancel list. clock_was_set() already
notifies timerfd when the TAI offset changes, so the timekeeping side
needs no change.

With this, epoll based applications can arm TAI based file descriptor
timers natively, and can have them cancelled when CLOCK_TAI is set.

Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/f7d42197b65bd98166440c75fff0d42d366fc377.17958=
55037.git.chris@chrisdown.name
---
 fs/timerfd.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/timerfd.c b/fs/timerfd.c
index fe845af..8c09099 100644
--- a/fs/timerfd.c
+++ b/fs/timerfd.c
@@ -55,6 +55,13 @@ static inline bool isalarm(struct timerfd_ctx *ctx)
 		ctx->clockid =3D=3D CLOCK_BOOTTIME_ALARM;
 }
=20
+static ktime_t timerfd_get_mono_offs(struct timerfd_ctx *ctx)
+{
+	if (ctx->clockid =3D=3D CLOCK_TAI)
+		return ktime_mono_to_any(0, TK_OFFS_TAI);
+	return ktime_mono_to_real(0);
+}
+
 static void __timerfd_triggered(struct timerfd_ctx *ctx)
 {
 	lockdep_assert_held(&ctx->wqh.lock);
@@ -98,14 +105,17 @@ static void timerfd_alarmproc(struct alarm *alarm, ktime=
_t now)
  */
 void timerfd_clock_was_set(void)
 {
-	ktime_t moffs =3D ktime_mono_to_real(0);
+	ktime_t moffs_tai =3D ktime_mono_to_any(0, TK_OFFS_TAI);
+	ktime_t moffs_real =3D ktime_mono_to_real(0);
 	struct timerfd_ctx *ctx;
 	unsigned long flags;
+	ktime_t moffs;
=20
 	rcu_read_lock();
 	list_for_each_entry_rcu(ctx, &cancel_list, clist) {
 		if (!ctx->might_cancel)
 			continue;
+		moffs =3D ctx->clockid =3D=3D CLOCK_TAI ? moffs_tai : moffs_real;
 		spin_lock_irqsave(&ctx->wqh.lock, flags);
 		if (ctx->moffs !=3D moffs) {
 			ctx->moffs =3D KTIME_MAX;
@@ -154,7 +164,7 @@ static bool timerfd_canceled(struct timerfd_ctx *ctx)
 {
 	if (!ctx->might_cancel || ctx->moffs !=3D KTIME_MAX)
 		return false;
-	ctx->moffs =3D ktime_mono_to_real(0);
+	ctx->moffs =3D timerfd_get_mono_offs(ctx);
 	return true;
 }
=20
@@ -162,7 +172,8 @@ static void timerfd_setup_cancel(struct timerfd_ctx *ctx,=
 int flags)
 {
 	spin_lock(&ctx->cancel_lock);
 	if ((ctx->clockid =3D=3D CLOCK_REALTIME ||
-	     ctx->clockid =3D=3D CLOCK_REALTIME_ALARM) &&
+	     ctx->clockid =3D=3D CLOCK_REALTIME_ALARM ||
+	     ctx->clockid =3D=3D CLOCK_TAI) &&
 	    (flags & TFD_TIMER_ABSTIME) && (flags & TFD_TIMER_CANCEL_ON_SET)) {
 		if (!ctx->might_cancel) {
 			ctx->might_cancel =3D true;
@@ -434,6 +445,7 @@ SYSCALL_DEFINE2(timerfd_create, int, clockid, int, flags)
 	    (clockid !=3D CLOCK_MONOTONIC &&
 	     clockid !=3D CLOCK_REALTIME &&
 	     clockid !=3D CLOCK_REALTIME_ALARM &&
+	     clockid !=3D CLOCK_TAI &&
 	     clockid !=3D CLOCK_BOOTTIME &&
 	     clockid !=3D CLOCK_BOOTTIME_ALARM))
 		return -EINVAL;
@@ -459,7 +471,7 @@ SYSCALL_DEFINE2(timerfd_create, int, clockid, int, flags)
 	else
 		hrtimer_setup(&ctx->t.tmr, timerfd_tmrproc, clockid, HRTIMER_MODE_ABS);
=20
-	ctx->moffs =3D ktime_mono_to_real(0);
+	ctx->moffs =3D timerfd_get_mono_offs(ctx);
=20
 	ret =3D FD_ADD(flags & TFD_SHARED_FCNTL_FLAGS,
 		     anon_inode_getfile_fmode("[timerfd]", &timerfd_fops, ctx,
