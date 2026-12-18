Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587903;
	b=KCrZO0B0ruRgxPzyVCnjahMsZW/PLD/13LBPS4z+2cOFwMhyUHEJ3TA7GtiTEWYTHpHd
	 8nxzuw9JpDALyGO0Xfg287FDdMSydq8yrPglGtZIVrwlSS9+pZxkc2umrnsAhpzHvw8TF
	 ztbWQFW2Ub9lgQ4Mn4wa8vQ0Gvb8XV7vbAFanc7UCGoS3yOBRha71T9PD9oD++nC/t5wg
	 QKF2D6QjapBJGLfbbAa0YFu9+cQ8QUdSHCdKKXm8rvx0kmjyo+zEWE97O9S3WvMrZlSxK
	 bnRPMqlssfC9ad3nAh+/WcBRbxJHgDjXgtpnz28c4HTGZ+cSaMBKTMz2BJGNJAAsyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587903;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lkqY/TsdD4LS3AbesE8ifX1AWEi0uM0dMuQVqnJdMiQ=;
	b=Tc1GGF7VKqoKFn9w2ULdxC9JSJRb8iT/rd5CZ0a7vDyadWlPNyEPGnTj8zi2b5qf9uKH
	 H4Bucrzrex/giFTfKiqKCFPkOnT/VuRmbqvR4+G9ssVm0FNYP5pg8ekNmvNcjRT9Y+ehL
	 z4w1Eo7h9OMNj+Hxz5d8KEYmgRywm5vlK0+WvZRXnGFJICQLaMxB0LoNzb3hUonmPS7vC
	 lVtGIOoIIQhqneFK4BsfH42Rk6xsWjdV0W0zyclObu1oWZnjMym7TOgc1hmuDkqs3xwL4
	 Hyx0uNCpT2AZg8MsNW9eO2WWhEeHijtrm6jvFOR1l+blKSjYgQUqijiP7jfh8OoIMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qGy53+oe;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lyc4BfAn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87033606A6B1;
	Fri, 18 Dec 2026 09:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87033606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qGy53+oe;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lyc4BfAn
Date: Fri, 18 Dec 2026 09:58:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lkqY/TsdD4LS3AbesE8ifX1AWEi0uM0dMuQVqnJdMiQ=;
	b=qGy53+oeVhaLf7Oc0MCqRim/kQyl7t9PoZzOpsHqGFNeJqlV0U63jweLmeUaTIZZZ5OLfq
	H9on7zB+tzx0xxDMVaMIOSx1mb8OI54HGwromrFLZaXxo/5xxd+lVNDygwCQLudqA6cPKm
	8cGeKUVdkOC/rvV7Lz999JPo49w2DemKHvhFaZguIxMLvaC7we3R/ykiQq82sfdXL1zPDK
	o+ZTZ2qu3rpwlmXUEXtv4JtywkcmEK/krASOI5dT5nr0puquvRpW93XMCThqYhrgV+XOz0
	cJm+NkeErLcg5Htbxakir//ui88PpUS2Qn+5YOkz/Y6SFI9gYBUilTR/JV+/6Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lkqY/TsdD4LS3AbesE8ifX1AWEi0uM0dMuQVqnJdMiQ=;
	b=Lyc4BfAnGmQIht19zFlopgloyjfHYgCwvEGgmo83b9H1Y2IbbAcvDBYhzv3iguem+MjXPI
	njQzf8PrfV4sTDDQ==
From: "tip-bot2 for William A. Kennington III" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/clocksource] clocksource/drivers/timer-npcm7xx: Fix
 spurious timer1 clock warning
Cc: "William A. Kennington III" <william@wkennington.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Tomer Maimon <tmaimon77@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128025224.2680046-2-william@wkennington.com>
References: <20261128025224.2680046-2-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758790022.3929465.11153189529053104082.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/clocksource branch of ti=
p:

Commit-ID:     ae114fdce0c3c275f17d7b7bc2645c97b6c8c429
Gitweb:        https://git.kernel.org/tip/ae114fdce0c3c275f17d7b7bc2645c97b6c=
8c429
Author:        William A. Kennington III <william@wkennington.com>
AuthorDate:    Sat, 28 Nov 2026 02:52:23=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Thu, 17 Dec 2026 11:37:51 +01:00

clocksource/drivers/timer-npcm7xx: Fix spurious timer1 clock warning

of_clk_get(np, 1) returns ERR_PTR(-ENOENT), not NULL, when only one
clock is listed in the device tree. No in-tree device tree lists a
second timer clock, so the existing if (clk) check always logs a
warning on boot:

  /ahb/apb/timer@8000: Failed to get clock for timer1: -ENOENT

Ignore -ENOENT since the second clock is optional, add the missing
trailing newline, and check clk_prepare_enable() for errors.

Fixes: db78539fc95c ("clocksource/drivers/timer-npcm7xx: Enable timer 1 clock=
 before use")
Signed-off-by: William A. Kennington III <william@wkennington.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/20261128025224.2680046-2-william@wkennington.c=
om
---
 drivers/clocksource/timer-npcm7xx.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-=
npcm7xx.c
index 9af30af..c7377f3 100644
--- a/drivers/clocksource/timer-npcm7xx.c
+++ b/drivers/clocksource/timer-npcm7xx.c
@@ -202,11 +202,15 @@ static int __init npcm7xx_timer_init(struct device_node=
 *np)
=20
 	/* Enable the clock for timer1, if it exists */
 	clk =3D of_clk_get(np, 1);
-	if (clk) {
-		if (!IS_ERR(clk))
-			clk_prepare_enable(clk);
-		else
-			pr_warn("%pOF: Failed to get clock for timer1: %pe", np, clk);
+	if (!IS_ERR(clk)) {
+		ret =3D clk_prepare_enable(clk);
+		if (ret) {
+			pr_warn("%pOF: Failed to enable clock for timer1: %d\n",
+				np, ret);
+			clk_put(clk);
+		}
+	} else if (PTR_ERR(clk) !=3D -ENOENT) {
+		pr_warn("%pOF: Failed to get clock for timer1: %pe\n", np, clk);
 	}
=20
 	npcm7xx_clocksource_init();
