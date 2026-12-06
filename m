Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555243;
	b=bRnwa/YeJPZgAgFsxc+yzPWCU7Ly+m8tSD5mXGGaAm9LzjTa2YgF3mbvDCUt8i8nkmrP
	 aJQXFg+tPT+4mL0Mf6qBRFz7zDFXiu5MinlSWcURj76NtSbUL7dLqzSc/XaAS8Lh4rl6W
	 gNHXWwayb2kGA5R+t4M0WXkRBT5Z7XMBKz0NCUAIh7aASiU9XAA/erknYXUrsJi+4/iyy
	 USrCaT24JJ31n5BC3CXXaPqNO8vLWOAR5103TVnULEPJEv18hsNIshVxZdR9vYoF6MSwR
	 pBUGmG/17i3rdgaviIE34jtLVNqIbu/9NVL4tHqFUJXEFeW5+ouJMLiPu/f1Ad4AGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555243;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xYo1zMQFB3cIzyZElglDsMZ7CRWGVzJLnRDgw0ajyHI=;
	b=SY7PVvsgWDRG10FQBN+g5f7pIRavLY3/6EtDzQl7oYLdOia2KIMAB0ZVmKNgo9b224WI
	 tpTZzXuhNCjrP5fftFLnO2PzvYao6V+hpFrjiKtZO4TEaQw9yqoOsQT65ar/5afFor7Ch
	 G+zYTAXyPQwV4qIMDaUlLYxsUL6l7McdkwMjH/1sJ6NOpOxkbrZBFFLOcJgZLt1Y1he/o
	 ikBhttu1IxEs5ehsLJVXcLk/W37LGH5XtKExl/7YfB4ejYvyc34arVT3KfBZTMTY8u7jc
	 n+40t/s+Yu700ao1yfRWc2l/GGkQxGXxvTxzJhzQXN8aguJxGpKx+0bvJOV2ez2v2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zcFasE3Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VIR6Kbo0;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5AB606A31F;
	Sun,  6 Dec 2026 11:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zcFasE3Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VIR6Kbo0
Date: Sun, 06 Dec 2026 11:07:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555241;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xYo1zMQFB3cIzyZElglDsMZ7CRWGVzJLnRDgw0ajyHI=;
	b=zcFasE3ZJNraMoF8RwwQhUJ8mNvAYXcRhCW0zV5GmpWzPsixCG6TWwo5GIs0lcJ/q2777g
	HI9O79ru8GTUJdqhWpDXfJExOSblvNh3siMLDRw161hlbn/Zml8kXxSmpFhwKRkjQr41Jj
	r4Jg4SX5/TUsUQSd66WKQYMOffr6r4xDmdk2fiWfqVgTXbrOTR5AIM0OgmYVxf5JFhVjW+
	KkWBFm50PRD4QaYl25mlvwyLqjTm472S32qwDnpsp2Yawwhk50s6/i9/52Y+yrbrXM/0i7
	HUH2wgvJNvkTDhbMPuz4Cw18CF4iFUnpyZ+4tRUPrmsgU8Jrdq+1euM2NEybag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555241;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xYo1zMQFB3cIzyZElglDsMZ7CRWGVzJLnRDgw0ajyHI=;
	b=VIR6Kbo0GfqrmqaZD46gY6sskjGExnKAELl9l/s9/6V7ShUkpJdeCfHtgVdMLBGt5ptGRZ
	VyYVt3JOJgA7+DCA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] powerpc/vdso: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655523957.2286038.11227499205896137610.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     4e4e41a843c8daa54672c2298c47c6687a438afb
Gitweb:        https://git.kernel.org/tip/4e4e41a843c8daa54672c2298c47c6687a4=
38afb
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:32 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:02 +01:00

powerpc/vdso: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-5-8f4ed31bfbb=
d@linutronix.de
---
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 3 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Mak=
efile
index 0d1a495..386eb37 100644
--- a/arch/powerpc/kernel/vdso/Makefile
+++ b/arch/powerpc/kernel/vdso/Makefile
@@ -11,19 +11,11 @@ obj-vdso64 =3D sigtramp64-64.o gettimeofday-64.o datapage=
-64.o cacheflush-64.o not
 obj-vdso32 +=3D getrandom-32.o vgetrandom-chacha-32.o
 obj-vdso64 +=3D getrandom-64.o vgetrandom-chacha-64.o
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday-32.o +=3D -include $(c-gettimeofday-y)
 # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That use=
d to be true
 # by accident when the VDSO was hand-written asm code, but may not be now th=
at the VDSO is
 # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact o=
n code
 # generation is minimal, it will just use r29 instead.
-  CFLAGS_vgettimeofday-64.o +=3D -include $(c-gettimeofday-y) $(call cc-opti=
on, -ffixed-r30)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom-32.o +=3D -include $(c-getrandom-y)
-  CFLAGS_vgetrandom-64.o +=3D -include $(c-getrandom-y)
-endif
+CFLAGS_vgettimeofday-64.o +=3D $(call cc-option, -ffixed-r30)
=20
 # Build rules
=20
diff --git a/arch/powerpc/kernel/vdso/vgetrandom.c b/arch/powerpc/kernel/vdso=
/vgetrandom.c
index cc79b96..e164e20 100644
--- a/arch/powerpc/kernel/vdso/vgetrandom.c
+++ b/arch/powerpc/kernel/vdso/vgetrandom.c
@@ -7,6 +7,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __c_kernel_getrandom(void *buffer, size_t len, unsigned int flags, v=
oid *opaque_state,
 			     size_t opaque_len)
 {
diff --git a/arch/powerpc/kernel/vdso/vgettimeofday.c b/arch/powerpc/kernel/v=
dso/vgettimeofday.c
index 4b712fb..11a6941 100644
--- a/arch/powerpc/kernel/vdso/vgettimeofday.c
+++ b/arch/powerpc/kernel/vdso/vgettimeofday.c
@@ -5,6 +5,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef __powerpc64__
 int __c_kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts,
 			     const struct vdso_time_data *vd)
