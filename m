Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120901;
	b=zlaHI047HYECYO5m6x6SLXq9RgQwo1mUROexfzP2UuHpImWQdq6rBNuOl9kPI/7TRrdE
	 Xfn5w5SzGBxlaSjhC4MPO/C0WydHMtDjxLuPZahPMFiB0zKsV+jPsLG7+nDhX3yr1nQAu
	 W+4zxEQ+OXomtL7gvtxjBUvQNYR6JJF5htQxMVcZzePWSUR5SUBqJVRDnb4AZJFtnDYnG
	 9oYQiIbOypRHWxHxPMXsOGGrHQB5lLpWEV/unB8d0MIfhfihGhT+PW/2crqXjOVT5IDZL
	 MNp0TPB865ye4gNqOda/D2BtW7ODoW31jgJAqCJJWBjqSUfRCTIIRCWocrUFKIS9j7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120901;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=wozOIS2iFrlj6CTcIINKRI9dOmogAqRQHdMhxlOjaso=;
	b=NiIBV6YYN7LeJ0qyAPvqVilfDPhocTSIgkE43MrFrKHJUPgopwGL5ncWvc+tG+EI7R9Y
	 VIUAY8+vfjVT1US0Kwuco2QnaOwG5hnSFz3Bdvai6VkXzObb0Ga3Tg9IOczLKNInz5CMY
	 3McOMgu0LFjdabeiuZuxSDTJChmkGcoB+423xY5DUukZbziSIX7vUMZUyNzOb2MpaC5ey
	 /ztzoia66JsRCAWTJGtD/lxSO1e48QMJWizP3rjUdEkszNeixaenWx2DDgS7y+cFU7L8G
	 CuVo47oNBGgmk6GPYeuHxfsLP8EyNUU75pbEhFQHyNiXPa1vbsQQF0PYO7trJGNXvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kAOUV6mm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lb11v8N9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F91606A680
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F91606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kAOUV6mm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lb11v8N9
Date: Tue, 01 Dec 2026 10:28:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796120898;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wozOIS2iFrlj6CTcIINKRI9dOmogAqRQHdMhxlOjaso=;
	b=kAOUV6mmpzpezVsO3DuBbxHOHiCWN9m0zPaVk61eUB0sDAx0Zc3+2CzksA9zkqhfpDEDwG
	JGqUjCOYghmborZ5/TCteb3Gs9diKFAuC9xyFmtSjHzRnxa2nb/ZFKOqVHL9qFufEby1UJ
	WjogS1diuoeRJEMae0LJbwgFkSkYZLyXIMKj8WTR7Yw9P2m732V/5ZWKCMhouxfcUGcIbd
	zwj8CkmI/2ph6n3LmUS8McF46nfuTZP1DpHG2VemZbDfHLbE2C76IaondmNGjRAUioOXYg
	DiKkV+6CROLC4pUxCkBfwUk41C1mDUPUkhAow5x0VqCPTgbIHzb4oippxoGvSg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796120898;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wozOIS2iFrlj6CTcIINKRI9dOmogAqRQHdMhxlOjaso=;
	b=Lb11v8N9En9weHQ91LdSzGlpqxzhhPjbt/fLgt/DuUW+RekTKfHzux1IYMQnQGBLJBvtje
	5WwDwVxQplxO47AA==
From: "clocksource-bot for Juhee Kang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next] clocksource/drivers/nxp-stm:
 Register sched_clock once
Cc: Dustin Black <dblack@redhat.com>, Juhee Kang <juhee.kang@redhat.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Enric Balletbo i Serra <eballetbo@kernel.org>
In-Reply-To: <20261015113738.435986-1-juhee.kang@redhat.com>
References: <20261015113738.435986-1-juhee.kang@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179612089652.1190409.17896410269289259769.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     8a74a63fe81ca03a0939e045f9f7ef3fef4c70b5
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//8a74a63fe81ca03a0939e045f9f7ef3fef4c70b5
Author:        Juhee Kang <juhee.kang@redhat.com>
AuthorDate:    Thu, 15 Oct 2026 20:37:38 +09:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Tue, 01 Dec 2026 11:09:57 +01:00

clocksource/drivers/nxp-stm: Register sched_clock once

Each probe updates stm_sched_clock before calling sched_clock_register()
again. The call then subtracts the counter value saved during the
previous registration from the new STM's counter. If the new counter is
smaller, the subtraction wraps and the timestamp jumps forward.
(e.g. from 0.4 to 32.9 seconds below)

  [    0.403653] sched_clock: 32 bits at 132MHz, resolution 7ns, wraps every =
16243448316ns
  [    0.404056] clocksource: timer@40120000: mask: 0xffffffff max_cycles: 0x=
ffffffff, max_idle_ns: 14456668980 ns
  [   32.890509] sched_clock: 32 bits at 132MHz, resolution 7ns, wraps every =
16243448316ns
  [   32.890882] clocksource: timer@40124000: mask: 0xffffffff max_cycles: 0x=
ffffffff, max_idle_ns: 14456668980 ns

To fix this, register sched_clock once at the end of the first
successful probe. Clocksource and per-CPU clockevent registration
remain unchanged.

Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System Timer Mod=
ule for the s32gx platforms")
Reported-by: Dustin Black <dblack@redhat.com>
Signed-off-by: Juhee Kang <juhee.kang@redhat.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Tested-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Tested-by: Enric Balletbo i Serra <eballetbo@kernel.org>
Link: https://patch.msgid.link/20261015113738.435986-1-juhee.kang@redhat.com
---
 drivers/clocksource/timer-nxp-stm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksource/timer-=
nxp-stm.c
index ca6c0df..dcf2bc8 100644
--- a/drivers/clocksource/timer-nxp-stm.c
+++ b/drivers/clocksource/timer-nxp-stm.c
@@ -211,10 +211,6 @@ static int nxp_stm_clocksource_init(struct device *dev, =
struct stm_timer *stm_ti
 	if (ret)
 		return ret;
=20
-	stm_sched_clock =3D stm_timer;
-
-	sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer->rate);
-
 	dev_dbg(dev, "Registered clocksource %s\n", name);
=20
 	return 0;
@@ -473,6 +469,15 @@ static int nxp_stm_timer_probe(struct platform_device *p=
dev)
 			return ret;
 	}
=20
+	/*
+	 * STM counters run independently at the same rate. Use the first
+	 * probed instance for sched_clock to avoid timestamp jumps.
+	 */
+	if (!stm_sched_clock) {
+		stm_sched_clock =3D stm_timer;
+		sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer->rate);
+	}
+
 	return 0;
 }
=20
