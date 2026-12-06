Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601112;
	b=WHzpP3Gwc7//ckg9wOfH+f++27Qng+LFACStE1VyVJ1oLT8EZy4zLJPODApqiiONS+mt
	 zajwMaWam2pZ35RZ48FD9cQ/fQsFhVxEyj4Ft7/NffT21/IH4VoQlHedU8I1i2IJCOIX3
	 1DBB84oiUtxq7puDtWZ0GaRa+ADG8jnTXSDa/Q1Nvzdckm/Hbzutc9NjDfzq9vavsWHXR
	 6nPGjw9yfUVl5EYUIrtHYpn3nI1knM927Y7NZdgGF39rLZQifoA4Dp/HHtFtKhUbxWA5W
	 +2HlP7xL8tTYUI4DFKcrnuTJKe4YuNy/eoIGo79YuPwEt8g3GyvWT384lgaMiV4eVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601112;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WC/an/Rf0ZzGEjY+TSTeRptAz0EV27KBDmG4rKl5Wbk=;
	b=R090HWlibEsKjgdCquUTovjKETX6ygARNqe4GkTg1W41Xp8lNz+1GQIt+41BfUIFyaN3
	 KZdbsa5IloIVXkAsmBJEgXwS+HO6ct7hC8/H2afrvIzDRFkKokiWasE75k9jn776qDg4B
	 1jiTuR2T3bgsbbLbmSNxUsMFn5lwo7y8bHQ6SgpEWaEvC4iZWW8BkMheH7X9XLGanjRDT
	 J0PFxMdFqYy/IL4fkqyfyo5GnZ5NSSVE+Qfk38/SyrFoQFvgHTrKwl7aSQN2C/Lok8PK7
	 ZsyPMpW5H+Nw0C6J1qo1+yLZU686qJWbVWyHHHslK+E04PNw2r9xaVjwAgEfQaFX+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fBYoMny8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OdgCAIia;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A9A606A321;
	Sun,  6 Dec 2026 23:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A9A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fBYoMny8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OdgCAIia
Date: Sun, 06 Dec 2026 23:51:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601110;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WC/an/Rf0ZzGEjY+TSTeRptAz0EV27KBDmG4rKl5Wbk=;
	b=fBYoMny8qh1sTiwP1Il9LBMUCsDPHqkZPQe6xWk6vWFIAw5xWFgS2i7fib2Dlt+xKRJpo6
	oNiz6dkHgQmsoeWtCUZoKdxVJ5o9ZB9Yubz+nQ4ZAftqbFeuNNdvm81wjRlGFaXSbvxXXq
	1gXfKfWNM5j9Kzbz2W8Yj2+mlvaHxaXGjbt0DVOELW9vb9tlwsGzOhBw0RmezXCOfqFg2y
	11Dbf/UnxZSn38626BjhqUnLsO5hYqw4jyI8aMA0J+78pZvNaAnXt4BN+P2dmdoADXESCG
	eARDG1dBF886PpT0TFM0lTtAjMZNXuFGYL5g7Ej3ag0gHgo763krYjhLXnLQrQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601110;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WC/an/Rf0ZzGEjY+TSTeRptAz0EV27KBDmG4rKl5Wbk=;
	b=OdgCAIiacdybT0tQ3sBqlw8P6S9opPGJYd98AI0NeY+IDKUXIg45T4/IuiHYGiyfu+V1sD
	Ch26/y12q2wbraAg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Remove the unnecessary tk_is_aux()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <20261130-timekeeping-conditionals-v3-3-3f95edbfec4d@linutronix.de>
References:
 <20261130-timekeeping-conditionals-v3-3-3f95edbfec4d@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660110865.2286038.1506078408537100850.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     338a698c2d2bc4595a78347b95c08fad044ffcfa
Gitweb:        https://git.kernel.org/tip/338a698c2d2bc4595a78347b95c08fad044=
ffcfa
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 17:50:02 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Remove the unnecessary tk_is_aux()

Any timekeeper which is not the core timekeeper is already known to be
an auxiliary one. There is no need for an additional conditional.

Remove the 'else if' and the now unused tk_is_aux().

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261130-timekeeping-conditionals-v3-3-3f95edb=
fec4d@linutronix.de
---
 kernel/time/timekeeping.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index bad9d9c..952683f 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -66,10 +66,6 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, stru=
ct timespec64 *ts)
 	return ktime_get_aux_ts64(CLOCK_AUX + tkid - TIMEKEEPER_AUX_FIRST, ts);
 }
=20
-static inline bool tk_is_aux(const struct timekeeper *tk)
-{
-	return tk->id >=3D TIMEKEEPER_AUX_FIRST && tk->id <=3D TIMEKEEPER_AUX_LAST;
-}
 static inline struct tk_data *aux_get_tk_data(clockid_t id);
 #else
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
@@ -77,10 +73,6 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, stru=
ct timespec64 *ts)
 	return false;
 }
=20
-static inline bool tk_is_aux(const struct timekeeper *tk)
-{
-	return false;
-}
 static inline struct tk_data *aux_get_tk_data(clockid_t id)
 {
 	return NULL;
@@ -878,7 +870,7 @@ static void timekeeping_update_from_shadow(struct tk_data=
 *tkd, unsigned int act
=20
 		update_fast_timekeeper(&tk->tkr_mono, &tk_fast_mono);
 		update_fast_timekeeper(&tk->tkr_raw,  &tk_fast_raw);
-	} else if (tk_is_aux(tk)) {
+	} else {
 		vdso_time_update_aux(tk);
 	}
=20
