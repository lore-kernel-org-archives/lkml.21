Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642139;
	b=wXyxlDjkljnaTeVHaS+HHoYvZUv9UhNeUgbR/f3u6+H3hWMMJ/YL58uYscCoFFM16QUq
	 J715ASDIEymRLxksq8FVvlcgY7FLjrRXN51oB/0cDS+tNMmP9px6zo/uUBpmCRkc7FIYk
	 e+1sHMDoYz0CoR116c2LBCXN++jJkyBITVbe5rjgoJccAa3n6Pvnr9hwCiPwj7fda3HY5
	 DDWWwERPJe6SVzODEKsNONTLwkSOpE7GIH2qarl/NCLo0lEa2LKtkPrWHna6lc3C0jCZq
	 W4E7KRQNc7dD5OHqu7CQ3dtNJwhGBQM5f4pnrySdsNq8za7Ex/MfcJNBxzVn4cGih0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642139;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zanQcxSH9LgXVQOWCkfTYFiaWHjVxYgbLMfjmcyxvrw=;
	b=JZ4K1DT6/tg38d+bOD/pJk7dBiduLbzlYsCQKepX4zVAsi+azDOSNVOhfL06X72cr7Nt
	 HlSWQ34hAI1NUPAOC72VziQynyYirH3cBHvIaKx4Ni3Yr8oOZuX9t+qVUQz8gbNDphMRE
	 Gmb1dzDhPcdA4WFeVrfb/YXTn1svkqz36rWi7feereen7MxSKW0x9QEIjWv2vDxYYWZjF
	 fbkRnENC/rqiGM9WGjJB7XpiCWie8sRIuXuh2YDLqhj+sERpnRf4Bc4GFt1FpmsmmwwfH
	 frO4vWlK/aClP5Hb9O8m5vbez7EvvuX05xGCsJxnCNUFVWUSDq+8dBSzYl9XaotM/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B1YkIAOd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PLXEcMKx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B6606A32F;
	Mon,  7 Dec 2026 11:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B1YkIAOd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PLXEcMKx
Date: Mon, 07 Dec 2026 11:15:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642136;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zanQcxSH9LgXVQOWCkfTYFiaWHjVxYgbLMfjmcyxvrw=;
	b=B1YkIAOdP9S45HUxxJ92uAjJB8iuSB0dYrA75YXQBK4Pgb5b3T/PBA8m0m2jfas72EsA/A
	1F6CmpwEdmTfEtQ8RZ458drvzxk52g8cYWmSsUx9UgTxsxduCuhUfwRcaju08cixpTmLm9
	Frh5A0MZjSWPcB29uwA5mD2F/U/EFzknmv9gsn2XoZ9tBvDgnExc6ZIlK2pNQD2ZgQuGfF
	ZO5yNn1jfPY+ATlXsob8wIdWoZGdiNn/Y3HOS9vGrMPnYusCLUW5vjTBSlL6QPvhl+61qd
	S7mQy1+l76DWjkPciV0jGtBGSJPlPksiJlHGoDSkENcE4Ddd6WVvCGj3Dmerhw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642136;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zanQcxSH9LgXVQOWCkfTYFiaWHjVxYgbLMfjmcyxvrw=;
	b=PLXEcMKxbrECXegSXYfPOqPQ6/ed5xdfIPIIZmf/P/voOCiQ7d4phPFiWY3e+8p5TGO9r0
	92F3ykEJhDt5fcCA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] MIPS: vdso: Drop the inclusion of asm/clocksource.h
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207-vdso-asm-clocksource-v2-1-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-1-b18f58d1758b@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664213480.2286038.16528371404427535738.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     9758f80bff78af42aef744ac5c56144526f42d1b
Gitweb:        https://git.kernel.org/tip/9758f80bff78af42aef744ac5c56144526f=
42d1b
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Mon, 07 Dec 2026 09:54:20 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:09:28 +01:00

MIPS: vdso: Drop the inclusion of asm/clocksource.h

The inclusion is not necessary.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Link: https://patch.msgid.link/20261207-vdso-asm-clocksource-v2-1-b18f58d1758=
b@linutronix.de
---
 arch/mips/include/asm/vdso/gettimeofday.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/as=
m/vdso/gettimeofday.h
index 32d2d17..807cddd 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
=20
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
=20
