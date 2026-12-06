Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555247;
	b=HQvQZ1qNedHd7Nz6cOIFQjQBD45JxZh6crelaBEevKNyKHmEr9bNo77zH/buV/J6BecB
	 OztUjQRJsHO+OZyGseZDcyzm4PQPXQ+381YIKtkhoXars54DWL2mVRcLbQpulT78KR6yb
	 J0FvXyg2jmpA5rfdDWKGwKg1NWWQ+MlRy5vtGuexUzr0M54f4V9vi3ay6+jgNT2yJnGlh
	 Hy/u1hKfnslR4GaShcJl7gjImMjX102+cb+Qb6XA3lVCJtNcx/N0d9eEbC4nWj97p+mCt
	 7lWHsOYTqdCHqR6/BpBY5tlFXqIbgVIka3yiZ9xKjz3dEat58+iFC3SItvvLT5gMebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555247;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bLvJbLldPyaLMbfmkndUv5R3eBEVPPtKAmu8tVfuvCk=;
	b=r6fqPv12HDwgRb9/82YjpZ5HO74Mk6m7xDXaaHXQ+r0UffMZLAZ2ePyTbPj5Fs2CvrYE
	 rfrkEyST27iWt1vCLhkLz4FkLyiHQF5jNsFWxn6IxUtMoMABqWN58FqzptAhBl9is+UpO
	 5aG5v+HjqWzA4bvvXipZkvl72cZ1C+wIdigwEpm5fKlYvTB4GtC2OkNLswRz5Q06oOpQ6
	 22zjlEhzR1NRi3fvoXc5AJ8dznlNMmpcEkaQ4Fdv9BLr2FZP5PNHBxnOWrzXr/BsawAvl
	 yun37kRuO0ANRuSLGMZ96/3MR61nsjqmQMUy5KbJtEUJ+dc5qUcjfUO5wyzhtzV3JIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YLcPFvHP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wMpYnmX1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA060A2615;
	Sun,  6 Dec 2026 11:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EA060A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YLcPFvHP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wMpYnmX1
Date: Sun, 06 Dec 2026 11:07:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555239;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bLvJbLldPyaLMbfmkndUv5R3eBEVPPtKAmu8tVfuvCk=;
	b=YLcPFvHP8TrZZAEzVxvhXh3WR+bq31VgMZFtSUoz9g1OYWj9+cXlMldP5BJocphRXMqFuD
	kvhbtMOl5x3On/bTHWZx+N0s+OBG7bQVSrdfGKGIXo8UqkMrNGaa1HijbheRltHfbD6LFX
	A/Pw6sE6dZ4PqS/9YDl0ve4hWBF9SBiRHdn4ET/ZfZFPWrbV0GhFcpk58nPy5+w4JDZijU
	rBNI83jres2ZyRObGpMQfMnR45jIwX/C+uXsnCKw5NV2s+xtEQMZwHsSAG4AjtnIPGYiTX
	liG7W1GhCONVnt8s4iIxibIqi71EeWpPICWlB7lqoUOw9fS5xIhHEADLZY3xrg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555239;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bLvJbLldPyaLMbfmkndUv5R3eBEVPPtKAmu8tVfuvCk=;
	b=wMpYnmX1M1DD9fKGGMctqB5riec/FIrm28lmdiv9JWmV8aclVqy0o5bWlGp1jKZqZmiePY
	sVsMuJNfG6K4ezDg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] MIPS: VDSO: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-6-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-6-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655523806.2286038.18050276465173957109.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     258200bbd4d7398c4dbfc3732c0a29684706247c
Gitweb:        https://git.kernel.org/tip/258200bbd4d7398c4dbfc3732c0a2968470=
6247c
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:33 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:03 +01:00

MIPS: VDSO: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-6-8f4ed31bfbb=
d@linutronix.de
---
 arch/mips/vdso/Makefile        | 10 +++-------
 arch/mips/vdso/vgettimeofday.c |  2 ++
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/mips/vdso/Makefile b/arch/mips/vdso/Makefile
index 00d3ba2..fd07eae 100644
--- a/arch/mips/vdso/Makefile
+++ b/arch/mips/vdso/Makefile
@@ -35,16 +35,12 @@ cflags-vdso :=3D $(ccflags-vdso) \
 aflags-vdso :=3D $(ccflags-vdso) \
 	-D__ASSEMBLY__ -Wa,-gdwarf-2
=20
-ifneq ($(c-gettimeofday-y),)
-obj-vdso-y +=3D vgettimeofday.o
-CFLAGS_vgettimeofday.o =3D -include $(c-gettimeofday-y)
+obj-vdso-$(CONFIG_MIPS_GENERIC_GETTIMEOFDAY) +=3D vgettimeofday.o
=20
 # config-n32-o32-env.c prepares the environment to build a 32bit vDSO
 # library on a 64bit kernel.
-# Note: Needs to be included before than the generic library.
-CFLAGS_vgettimeofday-o32.o =3D -include $(src)/config-n32-o32-env.c -include=
 $(c-gettimeofday-y)
-CFLAGS_vgettimeofday-n32.o =3D -include $(src)/config-n32-o32-env.c -include=
 $(c-gettimeofday-y)
-endif
+CFLAGS_vgettimeofday-o32.o =3D -include $(src)/config-n32-o32-env.c
+CFLAGS_vgettimeofday-n32.o =3D -include $(src)/config-n32-o32-env.c
=20
 CFLAGS_REMOVE_vgettimeofday.o =3D $(CC_FLAGS_FTRACE)
=20
diff --git a/arch/mips/vdso/vgettimeofday.c b/arch/mips/vdso/vgettimeofday.c
index a1fb06b..6083145 100644
--- a/arch/mips/vdso/vgettimeofday.c
+++ b/arch/mips/vdso/vgettimeofday.c
@@ -11,6 +11,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 #if _MIPS_SIM !=3D _MIPS_SIM_ABI64
=20
 #ifdef CONFIG_COMPAT_32BIT_TIME
