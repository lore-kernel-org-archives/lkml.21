Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555245;
	b=tFnV0+X8lIGlC13jgidZPqgyG8fONtvRadtyx6AclbNt9iqx6YMU+g/i62KR/l/YIETg
	 vOj/yiUOJRR8Nsoj1prePQFIg/ewyOcU3XG9xVGw7lXDoUZ8b++GvOZ90IVTnP22otcPL
	 R4B5Au1ZXfOFVDfX6B10Zgdo3nU61sMVAuyk4AzOGQbnaoNXegUxoJA7eXVIPpinaaLEV
	 kTE4OEdkuAxfhXE0MqAyDlLv8opSURVkppimJqUePU5wA3mQcCo6WhZK+hcbR+CwocE91
	 cTto5ZsmFaX/cFT1WhsefwIKwssFnf3aFzcrYpYWFmi4atOpQ/b8GCjQcs7XcArtyvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555245;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Mqrsj6n7cpiinSi6GsVeOFjTeGEwwoSXt4NM/tcRadg=;
	b=Bn2N8YKVhoxZodB9uyrfvxBjLXGpPIuh8aFr/1EPKcBGld7O7ojhGHKQ978KodfmjVT+
	 X5qtZjsXohCuQqMXwcDfCf9Yt8Z3fiBVvkOJoc2PrE3TZxa4YH0Xvy/jQt3bOaU0NsAJz
	 KsoWCCTuXy7S1CSgzWqd2Tta8hnVRgcoOj6xYjfmiS5jsXMO5+5818f07ZY5hikdnPTiN
	 w7Te572+idkTh62E6WHf1KcYIC/uyzw50c3xqYSzEsPeku6rOBR6RMd9Gz6kTIM3LrE6H
	 +6W8rzP3qjgengHz+jD4PyqRF9AyzWUoUcoVm2o0HWgARlfkWRtkVV1+cRlu7aUbKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LbHi7YKw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="aTF/sf6B";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BCB606A687;
	Sun,  6 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BCB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LbHi7YKw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aTF/sf6B
Date: Sun, 06 Dec 2026 11:07:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555242;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mqrsj6n7cpiinSi6GsVeOFjTeGEwwoSXt4NM/tcRadg=;
	b=LbHi7YKw4qL693sg9xo6c5wtOYVDiBc6XkXLrvplMhFPCfCcJXqq92uDdYR4/ayJYWzzCi
	NSrl9tXB+8BsTz2Z0GA0G9xREqM+owq1muJSyJ33x1BKrMArl2A8sVuH+tbJ09/RmM5k+w
	WlOpsPh3lorzusoQIcFqb7irpWFFReLRAdsZzt8xG9Jyc3znioy6v5SIgwXxIagi7zYOZw
	+BUuiPnDtSX41G9zHvt/CDuVVehfi2pXbf6Ut/toaAZ0bE7FNF5tQXgjPsuDwzxsjEDAVG
	iOiCfuly+yn54jlAzKyz4Rl3jaCPJtf55KrcpdJYqLqG2cBZ1Yu7IN0qylrzYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555242;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mqrsj6n7cpiinSi6GsVeOFjTeGEwwoSXt4NM/tcRadg=;
	b=aTF/sf6BKSGOMzHWRfOd8koMwSkcIgWMDtP7IiBE7MxxtnhzRnEFdYXD5FKcJ+UrgEh+pT
	TEmhsSK5eW8S7XBA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] LoongArch: vDSO: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-4-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-4-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655524104.2286038.17338144672327932957.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     f235667a4fa7f5124e5b3a34f4229d6112fb3488
Gitweb:        https://git.kernel.org/tip/f235667a4fa7f5124e5b3a34f4229d6112f=
b3488
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:31 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:02 +01:00

LoongArch: vDSO: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-4-8f4ed31bfbb=
d@linutronix.de
---
 arch/loongarch/vdso/Makefile        | 8 --------
 arch/loongarch/vdso/vgetrandom.c    | 2 ++
 arch/loongarch/vdso/vgettimeofday.c | 2 ++
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/vdso/Makefile b/arch/loongarch/vdso/Makefile
index 0b84892..7244c6b 100644
--- a/arch/loongarch/vdso/Makefile
+++ b/arch/loongarch/vdso/Makefile
@@ -34,14 +34,6 @@ cflags-vdso :=3D $(ccflags-vdso) \
 aflags-vdso :=3D $(ccflags-vdso) \
 	-D__ASSEMBLY__ -Wa,-gdwarf-2
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o +=3D -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o +=3D -include $(c-getrandom-y)
-endif
-
 # VDSO linker flags.
 ldflags-y :=3D -Bsymbolic --no-undefined -soname=3Dlinux-vdso.so.1 \
 	$(filter -E%,$(KBUILD_CFLAGS)) -shared --build-id --eh-frame-hdr -T
diff --git a/arch/loongarch/vdso/vgetrandom.c b/arch/loongarch/vdso/vgetrando=
m.c
index d5f258a..e72cdde 100644
--- a/arch/loongarch/vdso/vgetrandom.c
+++ b/arch/loongarch/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
=20
+#include "../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void =
*opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/loongarch/vdso/vgettimeofday.c b/arch/loongarch/vdso/vgetti=
meofday.c
index 0885c1f..250d188 100644
--- a/arch/loongarch/vdso/vgettimeofday.c
+++ b/arch/loongarch/vdso/vgettimeofday.c
@@ -7,6 +7,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);
