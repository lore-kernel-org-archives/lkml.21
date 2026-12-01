Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120892;
	b=aIaptZXyAv/p5A+pq1Oj0SLOrY3KtP6es7597xRyBcDWGoBxritNSnSZ52rfJAI2dtn5
	 hl7lx7/575bkbmkK3Sd/f6TeyuaG6RXrfJ6upMV5iRK1cMGf9i6gjnlCbga7r685qUffE
	 db4koQ5vQ3aBj0Zgcs3LWNBBajZmbjBR80O4hYAOV4+87FFoZxQ2posgttuL+iDwMCgga
	 82A/Ovf1p/omOhj3NNrI+Y8BdRC8TuakfHgnbOP2W+830aqSGeDZ0t9ed77OZjOwQV93t
	 IqPs3BhSXMLDb4U2bPiUZZen19CSlwPjmesPYp+oaOWU0Pb2TYuAXUbV+zVzDAp9swg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120892;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RnT5OLIb0XKYANIEMw7TCBezeQGDr/F3PfCv0lQ5zSM=;
	b=Ao55s4g6a7lxYNtO3F5nw6pvz5DJMHU8dEHzJ0jqgt4I6634szhCO3svSyEgPQnzE2IP
	 iwDHC49WoT2EmsnI3+Bcgx32/2rgUP504qf34YMOGOihZITmdrgy9AuWyEQP36OVtBz80
	 yYTxdgekoywTG5QS1mHzE/xuX0ypgzcwY4WPVDYcu1KVCEpGLiJqGCipYhom836y3k5yw
	 9pYWdjY8gayMEHmxJc4q9VIWKI4dlb+M7MityQ4hpgHAjAh6nGsrMxxi5N2k6YVXpYOux
	 z1LeTL52cgF7Ujgztn2KR8uPiUyhfb6/r2aSdrqlG8wHVUluqjWQdxQg/505+G8NqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CMTkbwSV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dlhCFA3E;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C813B606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C813B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CMTkbwSV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dlhCFA3E
Date: Tue, 01 Dec 2026 10:28:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796120890;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RnT5OLIb0XKYANIEMw7TCBezeQGDr/F3PfCv0lQ5zSM=;
	b=CMTkbwSVHK9YgXTtbO3/V7ivEKTyP6Swnkw5n5VsM6vp6CFHYcvVA7+Wodg8a2cq87saUr
	tWt0o2kuYaE3j7Octx2jL9UATkCah+G81rskLNdU1bH6oBlACP/DEWYr3u3B+fT6XL2ITJ
	1xMeTr8GrmkrijQutdXqjtjszAEkAQLnr1f0OYOKPeL+EziQ67bHecf4H4GKZ25fH2BfpC
	akoedxUYQaVcqidTWJr/83vTqaL/9nTHryrrThxeiEWYs5pI0u6MNQcRUF5lVr8Tm3fs7V
	UJt/EQyEqRz6n2/330Ka+VsW8gLYZ/P9lWo9sDYDt9x2vIuxK0ezDlBqYXQOpw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796120890;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RnT5OLIb0XKYANIEMw7TCBezeQGDr/F3PfCv0lQ5zSM=;
	b=dlhCFA3EgtVl649izLkodbaXrLgA+HSL4hsAqv+vJ5+0+3pbMIy7xBIx32aB9TS/ZBGG8U
	mUyWLG6btoRiI2Dg==
From: "clocksource-bot for Enric Balletbo i Serra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next] clocksource/drivers/nxp-stm: Arm
 the compare channel from the state callbacks
Cc: Enric Balletbo i Serra <eballetb@redhat.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.com>
In-Reply-To: <20261105-nxp-stm-fixes-v3-3-8129b912e74b@redhat.com>
References: <20261105-nxp-stm-fixes-v3-3-8129b912e74b@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179612088847.1190409.2928102075036254870.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     f4f1f56dc4e71a3403704888d581c1b8fbc41b83
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//f4f1f56dc4e71a3403704888d581c1b8fbc41b83
Author:        Enric Balletbo i Serra <eballetb@redhat.com>
AuthorDate:    Thu, 05 Nov 2026 09:18:34 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Tue, 01 Dec 2026 11:11:15 +01:00

clocksource/drivers/nxp-stm: Arm the compare channel from the state callbacks

set_next_event() disables the compare channel, programs the comparator
and enables the channel again after the overshoot check. The trailing
channel-enable write is a posted write landing after the check: if the
counter passes the programmed value before the enable takes effect, the
match is missed. No min_delta can close that window.

Keep the channel armed for the whole ONESHOT operation instead, and
manage it from the state callbacks, like the HPET driver does:

  - set_state_oneshot() and set_state_periodic() enable the channel;
    a stale pending interrupt flag is cleared before enabling.
    set_state_oneshot_stopped() and set_state_shutdown() disable it.

  - set_next_event() now only writes the comparator, covered by the
    overshoot check.

  - The interrupt handler reprograms the comparator only in periodic
    mode; in ONESHOT mode the stale value stays armed until the core
    programs a new event or stops the channel.

Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System Timer Mod=
ule for the s32gx platforms")
Assisted-by: Claude:claude-opus-4-6
Signed-off-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Tested-by: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.=
com>
Link: https://patch.msgid.link/20261105-nxp-stm-fixes-v3-3-8129b912e74b@redha=
t.com
---
 drivers/clocksource/timer-nxp-stm.c | 52 +++++++++++++++++-----------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksource/timer-=
nxp-stm.c
index 36b0a11..dee2623 100644
--- a/drivers/clocksource/timer-nxp-stm.c
+++ b/drivers/clocksource/timer-nxp-stm.c
@@ -250,14 +250,27 @@ static int nxp_stm_clockevent_shutdown(struct clock_eve=
nt_device *ced)
 	return 0;
 }
=20
+static int nxp_stm_clockevent_set_oneshot(struct clock_event_device *ced)
+{
+	struct stm_timer *stm_timer =3D ced_to_stm(ced);
+
+	/*
+	 * Clear a stale interrupt flag so that enabling the channel
+	 * cannot fire an event from a previous match.
+	 */
+	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
+
+	nxp_stm_clockevent_enable(stm_timer);
+
+	return 0;
+}
+
 static int nxp_stm_clockevent_set_next_event(unsigned long delta, struct clo=
ck_event_device *ced)
 {
 	struct stm_timer *stm_timer =3D ced_to_stm(ced);
 	u32 val;
 	s32 res;
=20
-	nxp_stm_clockevent_disable(stm_timer);
-
 	stm_timer->delta =3D delta;
=20
 	val =3D nxp_stm_clockevent_read_counter(stm_timer) + delta;
@@ -284,18 +297,16 @@ static int nxp_stm_clockevent_set_next_event(unsigned l=
ong delta, struct clock_e
 	 */
 	res =3D (s32)(val - nxp_stm_clockevent_read_counter(stm_timer));
=20
-	if (res < STM_MIN_CYCLES)
-		return -ETIME;
-
-	nxp_stm_clockevent_enable(stm_timer);
-
-	return 0;
+	return res < STM_MIN_CYCLES ? -ETIME : 0;
 }
=20
 static int nxp_stm_clockevent_set_periodic(struct clock_event_device *ced)
 {
 	struct stm_timer *stm_timer =3D ced_to_stm(ced);
=20
+	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
+	nxp_stm_clockevent_enable(stm_timer);
+
 	return nxp_stm_clockevent_set_next_event(stm_timer->rate, ced);
 }
=20
@@ -323,6 +334,8 @@ static int nxp_stm_clockevent_per_cpu_init(struct device =
*dev, struct stm_timer=20
 	stm_timer->ced.name =3D name;
 	stm_timer->ced.features =3D CLOCK_EVT_FEAT_PERIODIC | CLOCK_EVT_FEAT_ONESHO=
T;
 	stm_timer->ced.set_state_shutdown =3D nxp_stm_clockevent_shutdown;
+	stm_timer->ced.set_state_oneshot =3D nxp_stm_clockevent_set_oneshot;
+	stm_timer->ced.set_state_oneshot_stopped =3D nxp_stm_clockevent_shutdown;
 	stm_timer->ced.set_state_periodic =3D nxp_stm_clockevent_set_periodic;
 	stm_timer->ced.set_next_event =3D nxp_stm_clockevent_set_next_event;
 	stm_timer->ced.suspend =3D nxp_stm_clockevent_suspend;
@@ -380,19 +393,18 @@ static irqreturn_t nxp_stm_module_interrupt(int irq, vo=
id *dev_id)
 	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
=20
 	/*
-	 * Update STM_CMP value using the counter value
+	 * The STM hardware has no periodic mode: the comparator stays
+	 * armed after a match, so periodic mode is emulated by
+	 * reprogramming the comparator here. In ONESHOT mode the stale
+	 * comparator value stays armed instead; the clockevents core
+	 * either programs a new event or stops the channel long before
+	 * the counter can wrap around to the stale value (~32.2s at
+	 * 133 MHz).
 	 */
-	val =3D nxp_stm_clockevent_read_counter(stm_timer) + stm_timer->delta;
-
-	writel(val, STM_CMP0(stm_timer->base));
-
-	/*
-	 * stm hardware doesn't support oneshot, it will generate an
-	 * interrupt and start the counter again so software needs to
-	 * disable the timer to stop the counter loop in ONESHOT mode.
-	 */
-	if (likely(clockevent_state_oneshot(ced)))
-		nxp_stm_clockevent_disable(stm_timer);
+	if (clockevent_state_periodic(ced)) {
+		val =3D nxp_stm_clockevent_read_counter(stm_timer) + stm_timer->delta;
+		writel(val, STM_CMP0(stm_timer->base));
+	}
=20
 	ced->event_handler(ced);
=20
