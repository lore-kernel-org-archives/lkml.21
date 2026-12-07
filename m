Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641804;
	b=k9I9DLCmz7hBDOIJy4NCeTnIuiEr7DgcHR+nkQKYaKcP80G8DUQVWVH/kzetpgpy90Y7
	 6JtNPVr2kIweKTXxcuQWRc3tWE0kdBvC4CBT2Y4zXdeR7RHrs+hsPmOphf+2Xbl56v6ql
	 EMTHwJZliY3oOt+WOb0puhfiZ9/mXZ6YmkmhGqZrdQuPw4PfPYfGO47aNDHZ1bzeokYnL
	 tcpVbHYxVu7Z759ogKThF6jnjMYTtxpFX7ChRQm/CZY5TV9HVoeNdTQmoEl4Lf+P6j9zU
	 sxCQaFItgiOnV2XODbZ6YlYtQtMIUHZo5ivQHqozPQncHPWQmS31sd1QOGI9pvxH6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641804;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Bnwi4XTeJvLWeb5D09XFGAicpABjmhhIazgyFhpxhcw=;
	b=DBWrbcf3wUu8/0aFQLmWRmUO0FtzYzoaYLtmsI58zwnJqCOsSnDzP3zLcIQkDU777Iy6
	 5k08E+b59TfEIOCfS/OHWu1fPtyMLtIjOHhiOnyqdcuHLIAkz1H0fnHq6Zzfs2i/CSgF9
	 aV2+dA3qBQL86uFhNHmUhKf5BZ7AU1ZPXCK44oBzwWA9NGJqhDJqN/gtDsvc6m3fRi4b0
	 Ig9InjPyrNnBYHzAfbaR9nZNTZruAYD3sNea3FaBGqgMb7w2LWi/XgDU+6CNHIk/sE70K
	 BQoSe872H6OQiTfwYY3aAWq3egudwi0rmTh+xYrZnmdHd7Q+q1EQoUcBEI3Vx7ccmsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UYzfULmE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kMaic7JN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE3F606A31D;
	Mon,  7 Dec 2026 11:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UYzfULmE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kMaic7JN
Date: Mon, 07 Dec 2026 11:09:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796641795;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=Bnwi4XTeJvLWeb5D09XFGAicpABjmhhIazgyFhpxhcw=;
	b=UYzfULmEXp9zqPZCu8OUZnVGDDT7yzEeR8/iP7UFjqIenndq6Gnmoy0f2CZ6vK/K723Kbm
	vSk5oF/Esu+AYP0Qx1epl9wU0IX36oair+ZDcq+LudWmZDi11kE6xK5Kw6YiMTlOFn9wOc
	Eu9/5T/Bu6N7p6joquPUuI6X5HH2gJKP6qZ6Y/Zr3JBMSHuFVnfXCKrf3S9ikglUersDFt
	EziLB5AjhmgLGxH+HvNXDgqS7g2zldAVYOnGWE4uLVFqFEMpu8RcVoXmlnxgkB9NUibAjr
	wpl/0RX/2m7fafRy41rYecBrJKYrOz8AqXmcYArx/NviM7NlQk91i0oZid8btw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796641795;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=Bnwi4XTeJvLWeb5D09XFGAicpABjmhhIazgyFhpxhcw=;
	b=kMaic7JNnBQefLFZqq3Zz3oS6q0xO64NHKjKeBgBgn8xH7bkHNflGztkAhtrgxOe3HtAXB
	GVtZhnrfAgcEhnCw==
From: "tip-bot2 for Thomas Gleixner" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Avoid plain 64-bit division
Cc: kernel test robot <lkp@intel.com>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664179307.2286038.14208025199028421632.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     a4a28ae0657155778d652c3bebdbd658512521e1
Gitweb:        https://git.kernel.org/tip/a4a28ae0657155778d652c3bebdbd658512=
521e1
Author:        Thomas Gleixner <tglx@kernel.org>
AuthorDate:    Mon, 07 Dec 2026 12:03:27 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:03:27 +01:00

timekeeping: Avoid plain 64-bit division

Plain 64-bit divisions break the build on 32-bit.

Replace it with div_s64() and move the unreadable code into a helper
function.

Fixes: 740289e85965 ("timekeeping: Reinstate proportional correction of ntp_e=
rror")
Reported-by: kernel test robot <lkp@intel.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207004857.RXNm4tE5-lkp@int=
el.com/
---
 kernel/time/timekeeping.c | 53 +++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 91d340c..c5fe88f 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -2646,6 +2646,29 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 	}
 }
=20
+/* Re-size the proportional ntp_error drain for this second */
+static inline void tk_resize_err_drain(struct timekeeper *tk)
+{
+	s64 lsb_sec =3D ((s64)tk->cycle_interval << tk->ntp_error_shift) * NTP_INTE=
RVAL_FREQ;
+
+	tk->err_drain =3D 0;
+	if (abs(tk->ntp_error) <=3D lsb_sec * TK_NTP_ERR_THRESH)
+		return;
+
+	s32 max_drain =3D (s32)div_u64((u64)tk->tkr_mono.clock->mult * TK_NTP_ERR_M=
AX_PPM, 1000000);
+
+	tk->err_drain =3D clamp_t(s64, div64_s64(tk->ntp_error, lsb_sec * TK_NTP_ER=
R_HORIZON),
+				-max_drain, max_drain);
+
+	/*
+	 * This accumulation may be running from an idle CPU's interrupt
+	 * (jiffies catch-up). Make sure some CPU will honour the per-second
+	 * deferment bound while the drain is active.
+	 */
+	if (tk->err_drain)
+		tick_nohz_claim_do_timer();
+}
+
 /*
  * accumulate_nsecs_to_secs - Accumulates nsecs into secs
  *
@@ -2696,34 +2719,12 @@ static inline unsigned int accumulate_nsecs_to_secs(s=
truct timekeeper *tk)
=20
 	/*
 	 * Core timekeeper only; aux timekeepers are not covered by the
-	 * timekeeping_max_deferment() wakeup which re-sizes the drain
-	 * each second before it can overshoot.
+	 * timekeeping_max_deferment() wakeup which re-sizes the drain each
+	 * second before it can overshoot.
 	 */
-	if (crossed && tk->id =3D=3D TIMEKEEPER_CORE) {
-		/* Re-size the proportional ntp_error drain for this second */
-		s64 lsb_sec =3D ((s64)tk->cycle_interval <<
-			       tk->ntp_error_shift) * NTP_INTERVAL_FREQ;
-
-		tk->err_drain =3D 0;
-		if (abs(tk->ntp_error) > lsb_sec * TK_NTP_ERR_THRESH) {
-			s32 max_drain =3D (u64)tk->tkr_mono.clock->mult *
-					TK_NTP_ERR_MAX_PPM / 1000000;
-
-			tk->err_drain =3D clamp_t(s64,
-						div64_s64(tk->ntp_error,
-							  lsb_sec * TK_NTP_ERR_HORIZON),
-						-max_drain, max_drain);
+	if (crossed && tk->id =3D=3D TIMEKEEPER_CORE)
+		tk_resize_err_drain(tk);
=20
-			/*
-			 * This accumulation may be running from an idle
-			 * CPU's interrupt (jiffies catch-up). Make sure
-			 * some CPU will honour the per-second deferment
-			 * bound while the drain is active.
-			 */
-			if (tk->err_drain)
-				tick_nohz_claim_do_timer();
-		}
-	}
 	return clock_set;
 }
=20
