Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051539;
	b=hMImKKIOPvteqmtmvtn/ta7Hz2wUwOeoyiGHE2XCHZZUOQdBthNipaB7Hsrynbogvl/A
	 6wN5SolmjOXo8bqBd04mTRHedCArcfnBmsieUVHgjux7oi3ORLqKJwD6a9K2EsQT4twgB
	 YiZ22tlbt/3kOfM+VflMUx8PRif6c71Y+/aSM6A/4Sfbq2WR6nSl3tstnC2GdHOC9heTj
	 Kwueiv+y7tfbMuGetwiRbG14zMoTiz6VINqeSD08oxrbV/GClcnWOmdp13f/Bc4kKmCJT
	 Xx5IW5cWJ190XSa0sM1v7dytDulhTQqu2VFmbsVzWHDnbocdt3+bZzhehIA4ha5iSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051539;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4SK54SQ2rMPxMjnDCuZreQ/qb0Gw3WViBXqC8fpnLog=;
	b=b3/sAe+DT2/lg/hbpbLFyJ/Ux1UHEIEcjnac5rQPwxSdi8OZT6c4I6cNl8o7a2YU6o5u
	 U8KJHvQdbmHolt93frXvVZRsCd3duhA2qRLkRccJyqzHU1XrfSjKf760nWLCR93GLyRuX
	 uJIcuhQPZmBbHxbDmUGOVG+85cRNunJRp0hzLevgfuHrfs0tJpPfzTjaqJHyiq9PCtoS6
	 JMCXkuQQllOmZr5tLRieAe/7/nHon+hSFso3QBI7Uj2DJxaKwEUA8fmQH+xkG6TIJmDSH
	 BbFlowsOL+xbAjPO/T6+sW80uslPtqAv0D7EritsndEoPKF68zMjOATbLW4M0pm0k+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dj47ZCdm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yl3Dot1w;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21280606A687;
	Mon, 30 Nov 2026 15:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21280606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dj47ZCdm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yl3Dot1w
Date: Mon, 30 Nov 2026 15:12:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051537;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4SK54SQ2rMPxMjnDCuZreQ/qb0Gw3WViBXqC8fpnLog=;
	b=Dj47ZCdmrj17CG0KWFeQL4EMi9bX2Ym1fnogsSAVbLog8l9hUJAm/Kh3HqGDJcIN6YBiI9
	gJxdC8xT3Vb+gwOTS761q0oXowkglgqAAXfkBhv90X73rKn5gLn9mVThOiQ2gtr+SsLy0D
	mjewqhUnykwtnsU75h7Do/N2hBSRNMUbj+aGV/3tOVNaCarwEpVKsrYeZkVIyaPVQOX5P4
	CyTcRyH0NAJh+2NFf9Z6l6938Y7rGtITMw/bLKhBw9XlTLY5tg8YKiWozrEbT5nu78z6Gk
	pWDpju19Vv+fumqL3cKaQH9kvc5S5q3CydRRA/Rb2J03zrWrOX88C0RBX8xXbA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051537;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4SK54SQ2rMPxMjnDCuZreQ/qb0Gw3WViBXqC8fpnLog=;
	b=yl3Dot1wj3GXbYwVYIfUyGUHcAamf0vgcrZk3z6H0xGh9L916DCkZw3WL/Vzb6FCeqGW0J
	6iI5egeyC6gGiYAw==
From: "tip-bot2 for Breno Leitao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timers/migration: Read jiffies only when the
 migrator walk needs it
Cc: Breno Leitao <leitao@debian.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-tmigr-lazy-jiffies-v1-1-6b7eaa38b0cd@debian.org>
References: <20261112-tmigr-lazy-jiffies-v1-1-6b7eaa38b0cd@debian.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605153614.1190409.2511131185358608115.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     fd53edfed1fe74298d47a958de6635389c4e79ff
Gitweb:        https://git.kernel.org/tip/fd53edfed1fe74298d47a958de6635389c4=
e79ff
Author:        Breno Leitao <leitao@debian.org>
AuthorDate:    Thu, 12 Nov 2026 07:58:27 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

timers/migration: Read jiffies only when the migrator walk needs it

run_local_timers() calls tmigr_requires_handle_remote() on every tick,
and the function starts with get_jiffies_update(). That reads
jiffies_seq and last_jiffies_update, which the timekeeping CPU rewrites
on every tick. As the ticks of all CPUs are aligned, every CPU takes
these cache misses while the timekeeper is writing the lines.

For an active CPU the value is only used by the migrator of its first
level group: tmigr_requires_handle_remote_up() stops the walk at once
on any other CPU. With eight CPUs per group, seven out of eight active
CPUs read jiffies and throw the value away.

Check the migrator first, as tmigr_handle_remote() already does, and
read jiffies only when the walk is going to use it.

Fleet profiles show get_jiffies_update() at up to 1.7% of non-idle
cycles on the largest AMD systems, almost all of it called from
tmigr_requires_handle_remote().

In a 72 vCPU KVM guest (AMD EPYC 9D85 host, HZ=3D1000) with every vCPU
spinning in user space, get_jiffies_update() calls drop from 367k to
46k per 5 seconds. tick_nohz_handler() duration drops also.

Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261112-tmigr-lazy-jiffies-v1-1-6b7eaa38b0cd@=
debian.org
---
 kernel/time/timer_migration.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/time/timer_migration.c b/kernel/time/timer_migration.c
index f920e73..dfa936b 100644
--- a/kernel/time/timer_migration.c
+++ b/kernel/time/timer_migration.c
@@ -1195,7 +1195,6 @@ bool tmigr_requires_handle_remote(void)
 	if (tmigr_is_not_available(tmc))
 		return ret;
=20
-	data.now =3D get_jiffies_update(&jif);
 	data.childmask =3D tmc->groupmask;
 	data.firstexp =3D KTIME_MAX;
 	data.check =3D false;
@@ -1208,11 +1207,21 @@ bool tmigr_requires_handle_remote(void)
 	 * set only by the local CPU.
 	 */
 	if (!tmc->idle) {
+		/*
+		 * Bail out early when not the migrator, to avoid reading
+		 * jiffies_seq, which the timekeeper writes on every tick.
+		 */
+		if (!tmigr_check_migrator(tmc->tmgroup, data.childmask))
+			return false;
+
+		data.now =3D get_jiffies_update(&jif);
 		__walk_groups(&tmigr_requires_handle_remote_up, &data, tmc);
=20
 		return data.check;
 	}
=20
+	data.now =3D get_jiffies_update(&jif);
+
 	/*
 	 * When the CPU is idle, compare @tmc->wakeup with @data.now. The lock
 	 * is required on 32bit architectures to read the variable consistently
