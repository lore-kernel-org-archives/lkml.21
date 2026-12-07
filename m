Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642135;
	b=VDsx7/1c9dsF5ACIg7LrXuyAe9UK4JjzepATYK0OQhXArt/fKdz++inHkliprdq5rbtZ
	 PqDHArXWEzt6YSHpTAdaFG82htMVju+Tned2x70POE/IJ8iZ3/eb94M0yNCM5f2PM5EiM
	 DmRUg4OBHEs1Wa8LlMm5ChlAqWv2CcUe2Si4s3BMT4meCIJIbgr7R7Q19yfWaQWNAGxhs
	 IgORQK3qtHqUMUZsgA5NLcv35+6JzjWrihwaqrgKEQph8uiTHcOfO1vne4+Z+Hpj16k4w
	 jqemRN2Ipcca/VdajZOyE3jQW/rWTHrTjOtfuP1So1lA71FcFV7X5q62rBpmo22epLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642135;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Qf8SbZQEJcklYxr29YNqxIVGlQZcrTn2Ao6X1gvtEk4=;
	b=Hukbg40+GgorOAEzkGsm1EGEGpexgy2mB0P9QAYNSwIhYcmHjja/6o8OOhWATUlFivAl
	 vnk4WecZ/ipUTYl7oDI/6c2XqM6e4VCW5MpIrYcm0+b+zIdOsdh8Q9tfnLRaYxo6nSaKO
	 6Gd3WD11GSgO7GqV5dfk26adEj/1EJIQkjYHYxUxkNH+1UDp+T4YYApL5dY1h77/kQnMc
	 kl0jJ8SS1UKY7S2wIZVZxrqFqqE2Rh4vhD5bFSBmnrQcxwpqKTo4TVM14jtoGra1BO999
	 J6fzPRdAOazOwPy8qCJduD8YhFELxo8cqrByI3Fev7wFIjHCqTEMEM3JSZAbefssdKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=egHT18pF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=X6vBFrQg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC7C606A332;
	Mon,  7 Dec 2026 11:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC7C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=egHT18pF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=X6vBFrQg
Date: Mon, 07 Dec 2026 11:15:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642133;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qf8SbZQEJcklYxr29YNqxIVGlQZcrTn2Ao6X1gvtEk4=;
	b=egHT18pFVi2WNO4/b2MsPCJltTkGCHTWFbaYKdt5a3xaKg/kKhkd4P7DtAuTzo+Ij/XR3s
	wdJJkJQZz3aFK8KA0wAuUIqHRVbq5sgT2s/arO/juZnQizliE+7Vh6KxjBHi5DyiZnG+Kw
	FS8517KcTrP1MoegCr/0A4DiHnlvFArC2YkQfmogXq68fOLRpI7OXC9w7QBaYk5G8WVE0U
	p+sE7qw8cwavHsN7eZbUyGrK+MIv+HEeLejYlwzRiPFK2XUXqFtMRqe6GsfpbOf4V6eALY
	oWPwhr5P7OBByqsGJ6PAQblgaoz69B6XLOPbYZ28I1UJyMu+uYIUXMZW6/30eg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642133;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qf8SbZQEJcklYxr29YNqxIVGlQZcrTn2Ao6X1gvtEk4=;
	b=X6vBFrQg2Vshrtc+xHHhfCFenSdHpBb/yMrzcxjJLt5htGiDht/AvVASZ+HBPrGJc0EroU
	sy0PNmPdA5L/ucAg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] clocksource: hyper-v: Explicitly include asm/clocksource.h
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-vdso-asm-clocksource-v2-3-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-3-b18f58d1758b@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664213136.2286038.890335116239080956.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     16f75f61f044e981e7c9ca2ecba58e6b912be66b
Gitweb:        https://git.kernel.org/tip/16f75f61f044e981e7c9ca2ecba58e6b912=
be66b
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Mon, 07 Dec 2026 09:54:22 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:09:28 +01:00

clocksource: hyper-v: Explicitly include asm/clocksource.h

The driver needs vclock_set_used() from x86's asm/clocksource.h.
Currently this header is included transiently, but that inclusion is
about to go away.

Explicitly include the header.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261207-vdso-asm-clocksource-v2-3-b18f58d1758=
b@linutronix.de
---
 drivers/clocksource/hyperv_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/hyperv_timer.c b/drivers/clocksource/hyperv_=
timer.c
index dddfff4..4abb98d 100644
--- a/drivers/clocksource/hyperv_timer.c
+++ b/drivers/clocksource/hyperv_timer.c
@@ -25,6 +25,7 @@
 #include <linux/export.h>
 #include <clocksource/hyperv_timer.h>
 #include <hyperv/hvhdk.h>
+#include <asm/clocksource.h>
 #include <asm/mshyperv.h>
=20
 static struct clock_event_device __percpu *hv_clock_event;
