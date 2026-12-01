Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120895;
	b=koPUzazEbQiUJcPJf1P3FAafRpF6Z4F8jYIejDJjyp0JiT7Ulp+qgh23cIuY7lZfxHmL
	 jknvZXHWwI/7Dk/GvjdpkWkvRHmSa7mEyWtR/aMCtEw9gF5RCq4taQeiNlcPwHvpYsBZF
	 eJcvxxOCyFiM5D9qTjMk0MNVTBcD0dTMakWQud7VgwODgplfly28XXg1IWCtGkCXnYe+3
	 ii9Pm5AmqogROgs92YHbRSanv6ohpgDEd/h9+b/By2SflOQ7IINiPGOoNLBAEP42ypoxS
	 CvIUvOS7ZhBHTXDCGM3nsWAN9xR0ixxkB/DLs6UXDsIzR3MyzGHbycU8J/+VboYUhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120895;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=x7vdtOcrkMVIte9l75Z7is25m4yu4U18klKAYAPecko=;
	b=G6CoPR7UVkhZpmGGcBUM2jFxOrNGN7LYlfiCIjsPGBzHvBys7ngHrUHC7KCcBpeuXS0Y
	 QwrIZaGZooytnFCZxthaYH95WoRG8dT/M6tmItWjlVB+jtlk+7IgJQraKthDpcE9ASd09
	 J0ooMG+WIpkUoZZ3qVPae94mKGvJVd8k6eq9Cv6h38lb0rYrU7yXmHCd+5AveKaVK1Fca
	 swRIw0T/p6thXMQVQ+rco357ubXYAhq0FBc6sBmF0o/GZNqaO2NRxC93FbCzVYGHzLurn
	 SHpighs9OJ8x0NtlY50LsWI0hHm4wuPBDeNjTSgf9Nrzgw43E1x6uZ/QKY/cA4m82ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=29fVv2GP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="oSwa7L/a";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24725606A68B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24725606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=29fVv2GP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oSwa7L/a
Date: Tue, 01 Dec 2026 10:28:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796120893;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x7vdtOcrkMVIte9l75Z7is25m4yu4U18klKAYAPecko=;
	b=29fVv2GPzAth3wmAnCESaGgiL3fsgAfEViIAiC4IqpA5XHb39MHgKS2UaI4ojYeEnQAa/F
	ZDVZ/dtutYDSSH+v96bFrGrQhux+VB838hH7/ryOB5w0xtVyolbDQvyjPsnojusqVzdOol
	OfZxCNs2KYWejXLvuDfb+WbrRaXAbDaHHx/lS0v0rL9Ghe5czzpmFU9ZR+YKTm9G+14mwD
	1AYSTM6+W0R7R7Gf5kW7R+lqtmqYdrWJGahLme19GLrMP/K7vG1lJWDvP7Vy5bat5k9SPW
	52XzyFsvt0WldRb1Bs+tUDNlgi/+MurBvmArXEeEe4HU50IUD7cGGvIhHqzxag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796120893;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x7vdtOcrkMVIte9l75Z7is25m4yu4U18klKAYAPecko=;
	b=oSwa7L/afwcAh7zh4w0L+BW7FCYUMt7rD+o32tAnz2ON9x7sl0W3wX5TScOkFS2gI6PC5c
	lr9nI81uoSQTnSAg==
From: "clocksource-bot for Enric Balletbo i Serra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next] clocksource/drivers/nxp-stm: Fix
 max_delta overflow on 64-bit platforms
Cc: Enric Balletbo i Serra <eballetb@redhat.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.com>
In-Reply-To: <20261105-nxp-stm-fixes-v3-1-8129b912e74b@redhat.com>
References: <20261105-nxp-stm-fixes-v3-1-8129b912e74b@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179612089171.1190409.16931175861342925769.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     9579481987f29a9e4702d94c28974f7d6603070d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//9579481987f29a9e4702d94c28974f7d6603070d
Author:        Enric Balletbo i Serra <eballetb@redhat.com>
AuthorDate:    Thu, 05 Nov 2026 09:18:32 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Tue, 01 Dec 2026 11:10:59 +01:00

clocksource/drivers/nxp-stm: Fix max_delta overflow on 64-bit platforms

The NXP STM timer has a 32-bit counter and 32-bit compare registers.
Using ULONG_MAX as the max_delta parameter for
clockevents_config_and_register() is incorrect on 64-bit platforms where
unsigned long is 64 bits, as this exceeds the hardware's capability.

Cap the max_delta to 0x7FFFFFFFU to match the 32-bit compare channel
width, avoiding potential timer event misses or unexpected delays caused
by programming an unreachable compare value.

Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System Timer Mod=
ule for the s32gx platforms")
Signed-off-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Tested-by: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.=
com>
Link: https://patch.msgid.link/20261105-nxp-stm-fixes-v3-1-8129b912e74b@redha=
t.com
---
 drivers/clocksource/timer-nxp-stm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksource/timer-=
nxp-stm.c
index dcf2bc8..87ae0ae 100644
--- a/drivers/clocksource/timer-nxp-stm.c
+++ b/drivers/clocksource/timer-nxp-stm.c
@@ -342,7 +342,7 @@ static int nxp_stm_clockevent_starting_cpu(unsigned int c=
pu)
 	 * minimum ticks =3D (rate / MICRO) * 2
 	 */
 	clockevents_config_and_register(&stm_timer->ced, stm_timer->rate,
-					(stm_timer->rate / MICRO) * 2, ULONG_MAX);
+					(stm_timer->rate / MICRO) * 2, 0x7FFFFFFFU);
=20
 	return 0;
 }
