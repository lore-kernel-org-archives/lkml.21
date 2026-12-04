Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419165;
	b=RP/t8O9Yu/QH0l0g+YLTTz4tbgsvROKqEQCViORriP0GPzZLrw8HYsoRgUG4O1djmUOe
	 gpQd+JyOds0i2hZImzCwXxP8KwzUYw9DwgZ/QU03U344B2iv5IBRvMVp6QXj5GVTgSG5S
	 ZwDIehy2reRleNyqaP25lBfDgpG82tIddmuTkYwTgVpRB4EQEDp/pnUlVxxyYOeOkJy/t
	 WiA04TgCtxq39VPIKHGgQPkbjdlvWDYeYdDLYJVcaZJUqLd9f75sMVItIWni7zGgnAE0e
	 f8aSD9TH3308TENCCmyKQ9Nk56jqzPeyCvLXDUSAtNgddS+0RfIr+g/l5udpz2rCoSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419165;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=outK/MgSt3yU+yjshDWR/82cCecoQGe4wDDZRFiLsAs=;
	b=0S0YuoboEUWQAAhp9dJbwOrTX4gRG4Jeem3wYZsdwnKpQgV2JezvlV3MjKuzm4g+3SSx
	 kivhR0PgNLPOd7Cep74kCdwG123ejxJyOmsWiniGGTftJhxnX8fyWH8hBOx2bFWd8dfEK
	 UXtYc/3jl3WR9UyFkEIeW/ag4g6AdmHI1UWYI0F3uVFjtLC8OrVBoN8tjAk8CeKSDs2rf
	 1gn3O+Ml+Wve2G6Gj65xl7ww0l+dD2MinTOsvPk5YbwDvGebKV0of3EquBLq9stLtFGQ7
	 wVQEkO7FisZv1g5vZyX/4WHpDtQKjlaaI1qLQ5aA0HIi8DJfQ2VZYzkOyCNjTnDMNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OWY0xVwu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="dat7k+/t";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377BA606A68B;
	Fri,  4 Dec 2026 21:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377BA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OWY0xVwu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dat7k+/t
Date: Fri, 04 Dec 2026 21:19:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419163;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=outK/MgSt3yU+yjshDWR/82cCecoQGe4wDDZRFiLsAs=;
	b=OWY0xVwuF6/WmCr9RH3/EKDNJE68t8lERMjUjeW7WdAPWqaV4s7JgVKQJosJuTmtFDkVdE
	qv6hXc7Tvb6b9WbiQocSS3wQY+/pg2JNfq7cBrQrWpZIsYqo4oQXtS7dbqhxm6fRAgYPXS
	Kuyx3GiNr/ohbyOG02yMw+BkuY5Jsz/MSgOhCw00ker/Tpd4xmEMjyiYlL+1T+FQo0028R
	PcU/nZ6m8S77MLPrIF46+/50czHyYbZtDdMsiT6a5HE+xOa3QsB9R6Wsp/lWh1VHM7csZ1
	fsP0jHiZr/OCVbnXXC+DmrJAj1fpCL47Wk5zimwguBqYZvDChUxLZ5P9iipzTw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419163;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=outK/MgSt3yU+yjshDWR/82cCecoQGe4wDDZRFiLsAs=;
	b=dat7k+/tyKzVaIrs8lRp7VeXbX7DLza40AY3HWxla1pf32f6yWwMCLqma+vzoOfLC6Fkj0
	y9i8Gl5k0/FyiuCA==
From: "tip-bot2 for Marco Crivellari" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/nohz] tick/nohz: Remove tick_nohz_idle_restart_tick()
Cc: Frederic Weisbecker <frederic@kernel.org>,
 Marco Crivellari <marco.crivellari@suse.com>,
 Thomas Gleixner <tglx@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112163813.524336-4-marco.crivellari@suse.com>
References: <20261112163813.524336-4-marco.crivellari@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641916195.2082270.4397029056312404624.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/nohz branch of tip:

Commit-ID:     4522d5e12d76482f60c54c59ea89e7d79154f15d
Gitweb:        https://git.kernel.org/tip/4522d5e12d76482f60c54c59ea89e7d7915=
4f15d
Author:        Marco Crivellari <marco.crivellari@suse.com>
AuthorDate:    Thu, 12 Nov 2026 17:38:11 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:12:44 +01:00

tick/nohz: Remove tick_nohz_idle_restart_tick()

Polling idle now leaves dynticks idle through tick_nohz_idle_exit()
before cpu_idle_poll(), which restarts the tick where needed.
tick_nohz_idle_restart_tick() has no users left: remove it.

Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Link: https://patch.msgid.link/20261112163813.524336-4-marco.crivellari@suse.=
com
---
 include/linux/tick.h     |  2 --
 kernel/time/tick-sched.c | 17 -----------------
 2 files changed, 19 deletions(-)

diff --git a/include/linux/tick.h b/include/linux/tick.h
index 8bfbb05..686f7e5 100644
--- a/include/linux/tick.h
+++ b/include/linux/tick.h
@@ -130,7 +130,6 @@ extern bool tick_nohz_tick_stopped(void);
 extern bool tick_nohz_tick_stopped_cpu(int cpu);
 extern void tick_nohz_idle_stop_tick(void);
 extern void tick_nohz_idle_retain_tick(void);
-extern void tick_nohz_idle_restart_tick(void);
 extern void tick_nohz_idle_enter(void);
 extern void tick_nohz_idle_exit(void);
 extern void tick_nohz_irq_exit(void);
@@ -145,7 +144,6 @@ static inline int tick_nohz_tick_stopped(void) { return 0=
; }
 static inline int tick_nohz_tick_stopped_cpu(int cpu) { return 0; }
 static inline void tick_nohz_idle_stop_tick(void) { }
 static inline void tick_nohz_idle_retain_tick(void) { }
-static inline void tick_nohz_idle_restart_tick(void) { }
 static inline void tick_nohz_idle_enter(void) { }
 static inline void tick_nohz_idle_exit(void) { }
 static inline bool tick_nohz_idle_got_tick(void) { return false; }
diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index bb89c9f..8eb2c25 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -1372,23 +1372,6 @@ static void tick_nohz_dyntick_stop(struct tick_sched *=
ts, ktime_t now)
 	kcpustat_dyntick_stop(now, ts->last_tick - TICK_NSEC);
 }
=20
-void tick_nohz_idle_restart_tick(void)
-{
-	struct tick_sched *ts =3D this_cpu_ptr(&tick_cpu_sched);
-
-	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
-		/*
-		 * Update entrytime here in case the tick restart is due to temporary
-		 * polling on forced broadcast. The tick may be stopped again later within
-		 * the same idle trip. The idle_entrytime was updated recently but make su=
re
-		 * no tiny amount of idle time is accounted twice.
-		 */
-		ts->idle_entrytime =3D ktime_get();
-		tick_nohz_dyntick_stop(ts, ts->idle_entrytime);
-		tick_nohz_restart_sched_tick(ts, ts->idle_entrytime);
-	}
-}
-
 static void tick_nohz_idle_update_tick(struct tick_sched *ts, ktime_t now)
 {
 	if (tick_nohz_full_cpu(smp_processor_id()))
