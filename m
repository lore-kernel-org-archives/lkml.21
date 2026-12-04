Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419164;
	b=EYk6MWn4ivEimsFoq8u4pL5uemjNQC1pXmu0q5T7RHDyEpdqnzfrZk64FbsnvHq9vsus
	 DYpb5olp0R/swX2Q0JhhOhrHaci3U3K4IEQ7Aod/xJbwN2jz8kYPR6g48qJ4C1Xtk+9Lr
	 VuCjP/lwal4uwvM1rDL2bgplR5wOxIG5mSF0D2MbXeTVUhceoCLN+2Nmwl2zJZ2FIdAzr
	 xxwRQ860bK7t0UoJQWwlbmjFKoYT3SdbpQridl12Qemygtizn68QZk+f17Z+kXDiy7v6E
	 mY8BSM7uzJX5I/inO2AaPaMea9Lj0hZV/9Xw10MuwQFcfHFfnVxcL7YeOTrbQmkFOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419164;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=melg/Fdtyf0Bx4wx4Xcixy+sAz2JgLdTLI3KtQX/M8o=;
	b=hidp0cqXmvHNbax3Z4hKzKpmiV5W+8bv29/RvmyIUQv8qELmW6iuzsvaoFPZjuOeQA9l
	 rVJs5Tw+GMOe2UxZVMfjzL+hMYFckxKVhC2YHJlgBQJTYHQFRaXq2audwpDluhX9vyOrG
	 1Xrgf80u+GKn6NfLnoCfJObjQoLlO3tOZHe+bF4PU/x2+GefygPJ8R9Ecfx1Ely/NkwZr
	 OxU315ObDdRiUziKXphOx0D14NTL33wIPhd5BxJEZqziSPEsx7aPBdP+nFro2h+IgE+de
	 JAAy1SoVvHrUnbpVuG1ZdiSbUSMALJSwF24aUoQ1vF78mhpu46GQu5DQiz1GRK2iMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=02lmpJ17;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NFSTBex6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D9C606A32C;
	Fri,  4 Dec 2026 21:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D9C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=02lmpJ17;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NFSTBex6
Date: Fri, 04 Dec 2026 21:19:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419162;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=melg/Fdtyf0Bx4wx4Xcixy+sAz2JgLdTLI3KtQX/M8o=;
	b=02lmpJ17uQ9Q1oCPn+SNDk7m0hk/j+Y/U2i8vTCbi3wNYdx1/U+xxTNBAf6PhkfSUy3TTc
	rQzqUkTLN0ZsAr8jUGsIZz3Pf0CJyBlQgc3a9urvJhabiDE/1B8ojbYO2EWn73x6zB3znm
	VOVzxRbLD7HhFiAE7qWhWhgA2a19bO+IIdAGG2fjOBRC6h8xO1YmXy1phwj6osnfTGSBPt
	raBYGu7Um3OLRGwxfdHAJkL2fiaaUXJ3IQKRgVAwCdMUKVj/mhA7rOyJ2/zuzR9rZbPwI8
	V6ecUs+oXxUvY/kmP8+ql7RvjhDnQeO1ZikFXLZVd/0YHkCIiOEIJnWE6Wn7FQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419162;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=melg/Fdtyf0Bx4wx4Xcixy+sAz2JgLdTLI3KtQX/M8o=;
	b=NFSTBex6QpGh97G4kkdZVE7dnJSarf5nktMgfgHpBqeVs9BZAwmxuXEYhIO5UTbOKGt+2Z
	jOCmduU7dlC0hsBw==
From: "tip-bot2 for Marco Crivellari" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/nohz] tick/nohz: Reset got_idle_tick when entering dynticks idle
Cc: Frederic Weisbecker <frederic@kernel.org>,
 Marco Crivellari <marco.crivellari@suse.com>,
 Thomas Gleixner <tglx@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112163813.524336-5-marco.crivellari@suse.com>
References: <20261112163813.524336-5-marco.crivellari@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641916046.2082270.6028643730859982776.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/nohz branch of tip:

Commit-ID:     beac8262102498a431f44d463e5bb365db6fd345
Gitweb:        https://git.kernel.org/tip/beac8262102498a431f44d463e5bb365db6=
fd345
Author:        Marco Crivellari <marco.crivellari@suse.com>
AuthorDate:    Thu, 12 Nov 2026 17:38:12 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:12:44 +01:00

tick/nohz: Reset got_idle_tick when entering dynticks idle

A tick firing after the last tick_nohz_idle_got_tick() and before
tick_nohz_idle_exit() leaves got_idle_tick set, and the next
cpuidle_idle_call() then assumes that a later dynticks idle period was
ended by the tick. Now that the CPU leaves dynticks idle before polling,
this can also happen within a single idle trip when it switches between
cpuidle and polling, e.g. when it polls because the tick broadcast has
expired.

Reset got_idle_tick when entering dynticks idle, so that it only reports
the ticks of the current period.

Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Link: https://patch.msgid.link/20261112163813.524336-5-marco.crivellari@suse.=
com
---
 kernel/time/tick-sched.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index 8eb2c25..dbc70b2 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -1237,6 +1237,8 @@ void tick_nohz_idle_enter(void)
 	if (tick_sched_flag_test(ts, TS_FLAG_INIDLE))
 		return;
=20
+	/* Only report the ticks of this dynticks idle period */
+	ts->got_idle_tick =3D 0;
 	WARN_ON_ONCE(ts->timer_expires_base);
 	tick_sched_flag_set(ts, TS_FLAG_INIDLE);
 	ts->idle_entrytime =3D ktime_get();
