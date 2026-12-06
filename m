Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555244;
	b=t4yMTbuHTZ4YSMiKyO910MAX28p4OVGjbt9Jp320ZzNpSUmJh5rj8ku1TA2kj6sWCzzV
	 LvRHEk2Cfjj6U+Puii4kR3v3zB/QWHtoDI2zAzTg12hFIItAwPRNOYIouC/5Y4Fdguk4V
	 5f/iqh0CfBm5JCH7R72yeYkXQcIHv0hlOH5yqgZJ5IB7/ZeY/pMemlFUe+JAyWjWAHMsD
	 Vg1p2ltnNeoiZ6vTIvom/Bfe0lrE1mS8JgVxZU9fox3CYICpgRqgYbAqmgLoEgkB/CsMq
	 oGmYyINtjmK6BexdwEDdEKqlXffC4ND5kIpWXaVh3AnCDJdxlKmxozVwbedbcix0+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555244;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=g0C47gMGC7LwCtpUeq/r2ueqBhLjIGwa37gVQwhOO8Y=;
	b=4rynqxK2JT8mkKUBNefD2Z7ixzPvxr67qy9mGyQ2fU/Ie7ccQ4AMkvMDSNjJABw04reU
	 aI+iqgcAVRDCkxBtpBSH5EqGJEBoploU2ZW5RF7pPSa/CxfpEZRaW66gOGBGCMgaELt6e
	 G2KZpl5po61W4DXhHC9psZW34Cn5uvglSI2sBtIckwvyj0mVnb4VZZWhICAngw3DjhEGo
	 EdJaVCgBw2y+NxdtC7Hialqe+jdqo+J7KguoUVpXvsEkRxF6IjEYhxlQefHMD2R4its18
	 ZChsngdtai0ax2sX0Owuzy5GcWyvpT0yBwaQR2wg0PQK/stmNiHgBHPZe5OdoEkpMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=N4or7EQi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lrmR7dqh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C88606A32F;
	Sun,  6 Dec 2026 11:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=N4or7EQi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lrmR7dqh
Date: Sun, 06 Dec 2026 11:07:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555236;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g0C47gMGC7LwCtpUeq/r2ueqBhLjIGwa37gVQwhOO8Y=;
	b=N4or7EQiAW7U2Qp1ZHCGziVUI4PzO6N0igktA94HsKM73w2HPVGicjkE+4F6P0/qdC9SBU
	zu/qMOTolZafRXjj7BxbOMuNTj2ZbtZIsOABSgUcDlOssaN8E/isOcY9IT58/DzUvrWCwL
	wHUbVUQp93fkSQJYU/xdkxQnPD54bx3e512BG2TkUqi+Q8L2RjDvY7l+jH4z2ycFbuB0ZM
	v1wBgXMFB5p0ihmXMvBQSqIM7jsecV2t54j2DRqPgyeI9+kGXJTzpstdYzLwBEnMeUZ6ot
	it+Aspf9CYSJOG2JpcBx9eLOim1MDUp/2Hc8JNff29Kv+6SnacdkEgIff1wsBg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555236;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g0C47gMGC7LwCtpUeq/r2ueqBhLjIGwa37gVQwhOO8Y=;
	b=lrmR7dqh+e/TsE7/1HD6o3fZfsOVWxE2Rmz5ki2UHATcxaO358u40Ra1pSVxa7Nv3Y5JPY
	wv933mkcbo3A/UDA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] s390/vdso: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-8-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-8-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655523476.2286038.7049421238766738077.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     43312cc1e4335834df9ff2fac4c164c3dcc59139
Gitweb:        https://git.kernel.org/tip/43312cc1e4335834df9ff2fac4c164c3dcc=
59139
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:35 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:03 +01:00

s390/vdso: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

gettimeofday.c already used this pattern.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-8-8f4ed31bfbb=
d@linutronix.de
---
 arch/s390/kernel/vdso/Makefile     | 4 ----
 arch/s390/kernel/vdso/vgetrandom.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf29..8c43fde 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -10,10 +10,6 @@ CFLAGS_REMOVE_getcpu.o =3D $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vgetrandom.o =3D $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vdso_generic.o =3D $(VDSO_CFLAGS_REMOVE)
=20
-ifneq ($(c-getrandom-y),)
-	CFLAGS_vgetrandom.o +=3D -include $(c-getrandom-y)
-endif
-
 # Build rules
=20
 targets :=3D $(obj-vdso) $(obj-cvdso) vdso.so vdso.so.dbg
diff --git a/arch/s390/kernel/vdso/vgetrandom.c b/arch/s390/kernel/vdso/vgetr=
andom.c
index b5268b5..dd7e0fd 100644
--- a/arch/s390/kernel/vdso/vgetrandom.c
+++ b/arch/s390/kernel/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
 #include <uapi/asm-generic/errno.h>
 #include "vdso.h"
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, voi=
d *opaque_state, size_t opaque_len)
 {
 	if (test_facility(129))
