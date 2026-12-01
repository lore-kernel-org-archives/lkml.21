Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120900;
	b=dnur51MhRfEc9xAiucpE4PHTOgBoMamA1MchDrxD+Pwmw63JP9VA2xwF7r3nUBs4a6Xi
	 +PPwVggLPU+P+Nyu1qR+Cz5DNw9gSyql6Kw2hdTHHl7510VpJfl4PJQdymHZozzDgmd97
	 OmRmamrEsXeX4nxNBPxeQQ5PucBb2dKuWuuQOTyv/P5INP5glDu760WdBXDrSH04YCPbM
	 pvRUFXp6mGMGRRZn3mNqSq8zIw0P109FiNwIRk6EiJpi5jOOXZi1LjckcJbyTEtgq13tf
	 lPzcZlKMHbW7rp2BTXkE0pGlPnUUXzPRB8Go8R0sIrGDuxlneuolDzugLXqDo7LIN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120900;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KmG4uTv8p0dSd8insT2kNkv12q0sa5r5Dy61DzMAMhA=;
	b=g85NPvS/WcjEiT6dOAGXeWBh1b9CIxVdaiLo1UJTxPOv1JZf2TwHAyWYfutfmTnfMssm
	 7wKzhPRllXyQQ8nUFHJDuTJoC+ASwEokHxwaFWh5M4YimSf+xvsgQEVGtWNInolFC+zUb
	 GfRUsUNKR+uxglWJ38deDpHj0IubVcnc5qwRUQF8K5a8JCfSiNEh3iOZNje69eGJjQ/1r
	 NIVWd5oACK4BWOmRI6zlqrj50vZfx5GVll80bC86ZlbKM/nDanVHnUBPsihrInqTK60XF
	 GdRl/bS7frm6PM5k8NYW4vna4mwElIY+sV8FIECopoowQYJpFY81+QE64w8n/8UOg6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PVu79bYa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fXwH2qpJ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC777606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC777606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PVu79bYa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fXwH2qpJ
Date: Tue, 01 Dec 2026 10:28:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796120896;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KmG4uTv8p0dSd8insT2kNkv12q0sa5r5Dy61DzMAMhA=;
	b=PVu79bYarbq1Mb6HuG0YxyFQEsoZb15OuN1oH1ODcSDuWD82Y5XjxcUDxc+YKm8Q+tVNj8
	zH0fSRZrJGG/ybBzYZ/IO3/RSe6T+rlHLE9uESpVtJuRVPZZjmyeNJZ8sU8nTnPJQowT4I
	WaDAVALOPyjTsR6BZWJzXVmRNSgJW+IF5xVk7IR25vH7euWinm8i3vUHvvYBnH6yZkLBRV
	SXLQIVv7ZTOo6N08o1VZFIo3qMX/LjQqmnzES+yNWBTpudQ4NnJweJ9X/kiyA5cMCcV04Z
	8UVCuHIJJK0vEzIcoLOjQ/6Jvx8U2k8gNbIaarH6FbUW1VZUzwLVuTdMGoU6Xg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796120896;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KmG4uTv8p0dSd8insT2kNkv12q0sa5r5Dy61DzMAMhA=;
	b=fXwH2qpJyI0QrMQqqFv1VKSSs7hAplZptzDDOZknSFQ0kEPgC0pVOBYEozSp5gTxyfXFnM
	SoqOnCUK6DFq33DA==
From: "clocksource-bot for Alexander A. Klimov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next] clocksource/drivers/clps711x: Fix
 clk refcount leak
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Alexander A. Klimov" <grandmaster@al2klimov.de>
In-Reply-To: <20260526184105.18962-2-grandmaster@al2klimov.de>
References: <20260526184105.18962-2-grandmaster@al2klimov.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179612089488.1190409.9359008194861443091.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     c08ff564ac1fcbfd33aa3a14e3768b879df56c4d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//c08ff564ac1fcbfd33aa3a14e3768b879df56c4d
Author:        Alexander A. Klimov <grandmaster@al2klimov.de>
AuthorDate:    Tue, 26 May 2026 20:40:57 +02:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Tue, 01 Dec 2026 11:10:12 +01:00

clocksource/drivers/clps711x: Fix clk refcount leak

Every value returned from of_clk_get() is supposed to be cleaned up
via clk_put() once not needed anymore.

Fixes: f0b7fabec327 ("clocksource: clps711x: Add CLPS711X clocksource driver")
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Signed-off-by: Alexander A. Klimov <grandmaster@al2klimov.de>
Link: https://patch.msgid.link/20260526184105.18962-2-grandmaster@al2klimov.de
---
 drivers/clocksource/clps711x-timer.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/clps711x-timer.c b/drivers/clocksource/clps7=
11x-timer.c
index 63ae3a6..2fa7ce0 100644
--- a/drivers/clocksource/clps711x-timer.c
+++ b/drivers/clocksource/clps711x-timer.c
@@ -76,7 +76,7 @@ static int __init _clps711x_clkevt_init(struct clk *clock, =
void __iomem *base,
 static int __init clps711x_timer_init(struct device_node *np)
 {
 	unsigned int irq =3D irq_of_parse_and_map(np, 0);
-	struct clk *clock =3D of_clk_get(np, 0);
+	struct clk *clock;
 	void __iomem *base =3D of_iomap(np, 0);
 	int ret =3D 0;
=20
@@ -86,6 +86,8 @@ static int __init clps711x_timer_init(struct device_node *n=
p)
 		ret =3D -EINVAL;
 		goto unmap_io;
 	}
+
+	clock =3D of_clk_get(np, 0);
 	if (IS_ERR(clock)) {
 		ret =3D PTR_ERR(clock);
 		goto unmap_io;
@@ -103,6 +105,7 @@ static int __init clps711x_timer_init(struct device_node =
*np)
 		break;
 	}
=20
+	clk_put(clock);
 unmap_io:
 	iounmap(base);
 	return ret;
