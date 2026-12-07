Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642137;
	b=CyEWaAW3C05BXiiaqNTL3qvRdE9bm40/btIe1hJh6uGVopS1fxEZHCEqhZ6s0uIVXTSm
	 zpZf4nUQ0G7/GfoxIY1eg5IpuLU6JDs4OTBuNWMp703QixX0yeCBNn7VaANGmfPZozYs1
	 6n9URiuPwroKJJ5xBYp7rPxBu1Kvzy/T/Eq5gBo2K3pM4IsFOwZETnwS9xOk606Nmza6g
	 lPtHC8RKaCeA8BZVfBu+clbxNP5Ihb7vJ2uwUa8JAIkD5CWTQfmpNW2OhHyJ6I4vjhD4C
	 /uhOokyiK6Olc0NUSx0yng4TpV/Usswp5V2YYcgcif6r1riC0ugOKtYYer5zLg0az/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642137;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TLv04WbO2cxDz2i8TX2eABgALhTEr4sYXDVCtchaMDc=;
	b=RVg5p+feHAgTZuPXLA80DpViNEdpEuugbXTupngG4DxP/giMl8G2H9fUAqnNhBJ8rSWP
	 Dqj/uhBaPiwixmLU5LZf+mPbKAYZN9AhXqWQbwBPvyHejYIqUdpzSwpGrPloS8tQC2Cu7
	 92kmDSjLN3PbH2lPsw0VdxWVDy/nf8nKbMv2HlkK//G5kMuU78Xw5FBlZqvMy8t2F/4eX
	 pAZ8iHfkcII1R/9QA3KmqIw5+2n1TdZu4wdrxLjymfwJcbbPdlx+J1Bc8IdmqXrG637CF
	 LmOFlEo2sKX0jRR2nlVZui1jNIshYY4Ff284KDWhVVhA4KcgMuI3fJuHY47QxQMxZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QqyoPH26;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qULNaBpN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FB2606A31D;
	Mon,  7 Dec 2026 11:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QqyoPH26;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qULNaBpN
Date: Mon, 07 Dec 2026 11:15:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642134;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TLv04WbO2cxDz2i8TX2eABgALhTEr4sYXDVCtchaMDc=;
	b=QqyoPH26vhP7uQTMNi+01ueeIi0SjRvJois/LPqaq8zp2HTUcPvakisPKtPEBhX0eObqgx
	n/rVhMYkyRqHS4V8VH7wMr7yWvRDejpd7bYDjO2QmjdzepDyMVbaqWAIyFY6jEVWJ7zzwx
	eu/t7+OAR2qkfWUOa3lT9kjQ/cJLtI9eWSDXGUEGsVgjYOs06rZODomkSIpnGyC+HZZjdZ
	ckJltAc58jdEgfvJf/jX08Pia52BKVaq1atXp4e6PF24d0Kw8w797AnNXQunWDvR0H4yqA
	MZKsstDPlZcZZLe0p0fR3DH+1mBvyl9JB9CXknob03/Z8rCobj6CbjRK4qb45g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642134;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TLv04WbO2cxDz2i8TX2eABgALhTEr4sYXDVCtchaMDc=;
	b=qULNaBpNj7HOchL37zfbOn+0ueGIHcCaam149cWmG7ZJPjwaDxnr0gfnbKYUlLJzuH33gJ
	o1QJX/m2ZNOlD+CA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] x86/vdso: Drop the inclusion of asm/vdso/clocksource.h
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664213305.2286038.11557299482240876455.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     8f4703a63ee8b02a4521db1acf3a1127488ba39a
Gitweb:        https://git.kernel.org/tip/8f4703a63ee8b02a4521db1acf3a1127488=
ba39a
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Mon, 07 Dec 2026 09:54:21 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:09:28 +01:00

x86/vdso: Drop the inclusion of asm/vdso/clocksource.h

The inclusion is not necessary.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Link: https://patch.msgid.link/20261207-vdso-asm-clocksource-v2-2-b18f58d1758=
b@linutronix.de
---
 arch/x86/include/asm/clocksource.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocks=
ource.h
index dc9dc7b..70f0981 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
=20
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
=20
 static inline bool vclock_was_used(int vclock)
