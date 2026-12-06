Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583599;
	b=GZQ0i+4QM+dbko4aYMhng3FM9dCuRScaOf1VqEXL81OWpAXODTA3gLnbw985ywU4bLOc
	 43sNuqo5jlijy7Veu3oRMK5+7i7/xOfdjEX65UzhvJtw1zmQs2g/1ewNXX/rxTtC8AICl
	 /PiEQQjMeJwIGQDWCPOmXjda2ROMH0P9Tk7/lIWC9rjsT/cEyIhqzPWKqp4eeC463bZ2D
	 Ea9RtjbTo7l7qwcSIJ4gntU8hCRTPGP0qnpGQK92v9t29uR7W4tmo4Rv920SQnEQRy0+0
	 TShvTkDQZqoCIalYaYA8euVTZwAUI58LOxe8OUCXdt8sXdOHxgZ2EQoMemqMbJU5dZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583599;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=1vTQ2BoA2NZVULTNIHBuM/GiPiaQtw8afeMkcqk8KEU=;
	b=IwDVP4Bj80TTVQtEy3XPa7BpzXmBUu35iemMUjLYM4AI4IK/rg0sxq1x63iyM+TepmAI
	 qdtMts29/GkQjgviSC+WJsYCqdPiatxfQibNswOAL7c/fonfMiFPw9VBVBv1lKrmLEMjf
	 nw8/PnYvUJtADAd1cinP6c4JqxnlFvpuI6cPRMEbi/trJ6Y/AOv+8OBPcN88dtC18FInz
	 ahgjj6h6eSFQNoo1NYI+vMvKdnHWzaU4QbxO2kZu1JU/yaB+qeVOci7FHO4w+xLNeKTT0
	 03bcE5adxD1fLgM6mpAfqUVWc3NQ+GR9VXzVw/qAaN+5MvEUlYWOMx/Ed5wMdPlycHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EZsIOscf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3KhDDc7g;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C2F60A2616;
	Sun,  6 Dec 2026 18:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C2F60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EZsIOscf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3KhDDc7g
Date: Sun, 06 Dec 2026 18:59:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583597;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=1vTQ2BoA2NZVULTNIHBuM/GiPiaQtw8afeMkcqk8KEU=;
	b=EZsIOscfj0HlRYjtYJcLJHveWb2FG4Mklq/WXyhpv8kGKSJHBHBoLICA2KnQN+t52rnIeJ
	Lk2f9A6vsQPL5doFawU1KnaegTh0/kFwSR51coYtfjbLBkgMamyeuOaDFP2lnjb5ZIdvf+
	STbP++54g8pjCkNivACe4Kqc8MsmWD5JKkqZIhZuWOJTYxzrvA0F9XF9SHKe1WwD7k1N8t
	kX/BJHA1vKFqZ47xZNyeLm8lIjE7XyzSLmL+AdWJkoej2xj6C7iMdSYRtQZmHjiQrbHk5n
	z6aNC5WO16Em4rM+yIByc9xqixsAi9MXwQLdN4AbAny6OpitKrPgm3T8S26NXA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583597;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=1vTQ2BoA2NZVULTNIHBuM/GiPiaQtw8afeMkcqk8KEU=;
	b=3KhDDc7g3TJFX5edQyAS5HIcQfU5nv3bvnzzkl34cKurtT8H77VrE8ukVPdULRhCZEokOg
	W66aOOC3pWJn2fDw==
From: "tip-bot2 for Thomas Gleixner" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] alarmtimer: Cleanup coding style and fix kernel doc
Cc: Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658359561.2286038.7300630601509565056.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     e6276ebbc7ca907dcadae9fccffa28d93903fb3f
Gitweb:        https://git.kernel.org/tip/e6276ebbc7ca907dcadae9fccffa28d9390=
3fb3f
Author:        Thomas Gleixner <tglx@kernel.org>
AuthorDate:    Sun, 06 Dec 2026 14:56:26 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:58 +01:00

alarmtimer: Cleanup coding style and fix kernel doc

Mop it up before applying further changes.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
 kernel/time/alarmtimer.c | 42 +++++++++++++--------------------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index da6b302..69522a3 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -164,7 +164,6 @@ static void alarmtimer_dequeue(struct alarm_base *base, s=
truct alarm *alarm)
 	alarm->state &=3D ~ALARMTIMER_STATE_ENQUEUED;
 }
=20
-
 /**
  * alarmtimer_fired - Handles alarm hrtimer being fired.
  * @timer: pointer to hrtimer being run
@@ -192,6 +191,7 @@ static enum hrtimer_restart alarmtimer_fired(struct hrtim=
er *timer)
 ktime_t alarm_expires_remaining(const struct alarm *alarm)
 {
 	struct alarm_base *base =3D &alarm_bases[alarm->type];
+
 	return ktime_sub(alarm->node.expires, base->get_ktime());
 }
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
@@ -199,7 +199,7 @@ EXPORT_SYMBOL_GPL(alarm_expires_remaining);
 #ifdef CONFIG_RTC_CLASS
 /**
  * alarmtimer_suspend - Suspend time callback
- * @dev: unused
+ * @dev:	The underlying device of the alarmtimer platform device
  *
  * When we are going into suspend, we look through the bases
  * to see which is the soonest timer to expire. We then
@@ -291,20 +291,12 @@ static int alarmtimer_resume(struct device *dev)
 }
=20
 #else
-static int alarmtimer_suspend(struct device *dev)
-{
-	return 0;
-}
-
-static int alarmtimer_resume(struct device *dev)
-{
-	return 0;
-}
+static int alarmtimer_suspend(struct device *dev) { return 0; }
+static int alarmtimer_resume(struct device *dev) { return 0; }
 #endif
=20
-static void
-__alarm_init(struct alarm *alarm, enum alarmtimer_type type,
-	     void (*function)(struct alarm *, ktime_t))
+static void __alarm_init(struct alarm *alarm, enum alarmtimer_type type,
+			 void (*function)(struct alarm *, ktime_t))
 {
 	timerqueue_init(&alarm->node);
 	alarm->node.expires =3D 0;
@@ -389,6 +381,7 @@ int alarm_cancel(struct alarm *alarm)
 {
 	for (;;) {
 		int ret =3D alarm_try_to_cancel(alarm);
+
 		if (ret >=3D 0)
 			return ret;
 		hrtimer_cancel_wait_running(&alarm->timer);
@@ -818,14 +811,14 @@ const struct k_clock alarm_clock =3D {
=20
 /* Suspend hook structures */
 static const struct dev_pm_ops alarmtimer_pm_ops =3D {
-	.suspend =3D alarmtimer_suspend,
-	.resume =3D alarmtimer_resume,
+	.suspend	=3D alarmtimer_suspend,
+	.resume		=3D alarmtimer_resume,
 };
=20
 static struct platform_driver alarmtimer_driver =3D {
 	.driver =3D {
-		.name =3D "alarmtimer",
-		.pm =3D &alarmtimer_pm_ops,
+		.name	=3D "alarmtimer",
+		.pm	=3D &alarmtimer_pm_ops,
 	}
 };
=20
@@ -843,9 +836,6 @@ static void get_boottime_timespec(struct timespec64 *tp)
  */
 static int __init alarmtimer_init(void)
 {
-	int error;
-	int i;
-
 	alarmtimer_rtc_timer_init();
=20
 	/* Initialize alarm bases */
@@ -855,22 +845,18 @@ static int __init alarmtimer_init(void)
 	alarm_bases[ALARM_BOOTTIME].base_clockid =3D CLOCK_BOOTTIME;
 	alarm_bases[ALARM_BOOTTIME].get_ktime =3D &ktime_get_boottime;
 	alarm_bases[ALARM_BOOTTIME].get_timespec =3D get_boottime_timespec;
-	for (i =3D 0; i < ALARM_NUMTYPE; i++) {
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		timerqueue_init_head(&alarm_bases[i].timerqueue);
 		spin_lock_init(&alarm_bases[i].lock);
 	}
=20
-	error =3D alarmtimer_rtc_interface_setup();
+	int error =3D alarmtimer_rtc_interface_setup();
 	if (error)
 		return error;
=20
 	error =3D platform_driver_register(&alarmtimer_driver);
 	if (error)
-		goto out_if;
-
-	return 0;
-out_if:
-	alarmtimer_rtc_interface_remove();
+		alarmtimer_rtc_interface_remove();
 	return error;
 }
 device_initcall(alarmtimer_init);
