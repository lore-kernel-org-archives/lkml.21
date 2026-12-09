Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855839;
	b=I5oWwDCV1Wx+dXJiIyqw6DJxTQv5eJhJUovyw3hsEvqoY7/GTeSpMgqUvEFlheQThvWo
	 LZfZatqj2H0y0NpH8bJLOVcalkduxiGdOL4LnVOR/pZcOxZa7ji9f2XlQ3doL0IJPRlpm
	 9MngtcQu+eqnpq5yyEM8KcWpYeCYLgQy/IHRfuaSib6kStQHCST5zF5aTVtogC69ujhKp
	 dzmR7G97GTN8dZJpAE7RkPwwp/AP+VjbiCoPH0L6eHJnSOjZ6ZoVBKpPbXgrqpUi2l0u8
	 MIAb3grMz0yfrSVxl7lTRty/tivnBxlcB0jwBU7Z43AiixRvC0cyVl5yEyhO4Dt8ipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855839;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=iScCUGJ63GjZLhHTgpNS5lfrHHX2Y3xLzlWa40KMQuM=;
	b=OurwoD0XN0fTYzwxEOoyEPXhIozNriGlf+YiATKTczBhd4DEYH6vRql+8lJM8HPyDqPY
	 I7iuwb2VH/JzY5X2OvhmPIEBR7wD/oQ7mnKkAFxaWJCvIIaWDMtNdTtPsHqof12In1FSH
	 3p0eQnDv6xYDtT0TRYDjwHCjHBFFxHctxFZ0EDDv3mOF3eM6TIOpjio2uysBXVpELKXOU
	 spiT9/+k7/mbpPE+uTzitpL5ib+DFoyIXZT8sXtfQPc3Qvcvnw9OTX83UbD/BBPRkkkk4
	 wTwDCsSX4noJeB4ejlRjRRzHkRwegb+CPBwJYaYKvR0hps5K9oe/9dAADHnEVGkeM7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uLJyjL9G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0idAbf67;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7D3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uLJyjL9G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0idAbf67
Date: Wed, 09 Dec 2026 22:37:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796855836;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iScCUGJ63GjZLhHTgpNS5lfrHHX2Y3xLzlWa40KMQuM=;
	b=uLJyjL9GEsCloiX9P1ZSf5cDWuVnqgT6krmvknT2ey48BAICmNKCxPCAP4ElWQrgDiTmyR
	ZoUIfWO7SOEguqcMySx9sYlEa9aZ9B08n4Ri6+9xgZc1vZZOR3eIG0dHbvCctLjb8RvwJY
	m+A69vCU3YNQpsDsEgM32r1LXNb9hHXjn9xoK2Sg9SWWNFE+VLbt7LleSzuQMS0C2xh2/2
	zg3DPgmoYYKT2vr1owuah57ICd0HCjP4iTvRfh0ZOb7BCOcgDu2/apW3aorQYB4pGzc/8X
	pe3tLJbCmMBBVDMV55/8uS7pyYYv8iul3df6PQI3sw1Gh8h+aFS1XxEUZADSBg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796855836;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iScCUGJ63GjZLhHTgpNS5lfrHHX2Y3xLzlWa40KMQuM=;
	b=0idAbf673hc4SvqjoNrV5DU4Np08U1pHp+xO4slQDJpn5ZhG8wlEPR4zuiMEQO9gKgA6yC
	0njxKNOMQKgzwwAA==
From:
 clocksource-bot for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next]
 clocksource/drivers/mips-gic-timer: Remove remaining
 CONFIG_GENERIC_GETTIMEOFDAY ifdeffery
Cc:
 thomas.weissschuh@linutronix.de, Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To:
 <20261203-vdso-generic-gettimeofday-mips-v1-1-bdb73a8655e3@linutronix.de>
References:
 <20261203-vdso-generic-gettimeofday-mips-v1-1-bdb73a8655e3@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179685583423.2286038.3835224412109790880.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     405ebe296395ac9e8bef565a9d0e47c6edc07224
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//405ebe296395ac9e8bef565a9d0e47c6edc07224
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Thu, 03 Dec 2026 08:06:18 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 23:33:01 +01:00

clocksource/drivers/mips-gic-timer: Remove remaining CONFIG_GENERIC_GETTIMEOF=
DAY ifdeffery

Since commit 1bafc1f65972 ("vDSO: Make clockmode constants available
without CONFIG_GENERIC_GETTIMEOFDAY") the clockmode constants are always
available.

Setting the member won't have any impact if no vDSO is available,
but the code is simpler.

Drop the ifdeffery.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203-vdso-generic-gettimeofday-mips-v1-1-b=
db73a8655e3@linutronix.de
---
 drivers/clocksource/mips-gic-timer.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/clocksource/mips-gic-timer.c b/drivers/clocksource/mips-=
gic-timer.c
index fc97b31..f3e9f55 100644
--- a/drivers/clocksource/mips-gic-timer.c
+++ b/drivers/clocksource/mips-gic-timer.c
@@ -283,10 +283,7 @@ static void gic_clocksource_promote(struct work_struct *=
work)
 		return;
=20
 	WRITE_ONCE(gic_use_local_counter, true);
-
-#ifdef CONFIG_GENERIC_GETTIMEOFDAY
 	gic_clocksource.vdso_clock_mode =3D VDSO_CLOCKMODE_GIC;
-#endif
=20
 	if (mips_cm_revision() >=3D CM_REV_CM3 || !IS_ENABLED(CONFIG_CPU_FREQ)) {
 		sched_clock_register(mips_cm_is64 ?
