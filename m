Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555245;
	b=ZGCV3oQznOQcck+J5i8eE0i5kXyZlUAIXRdZB8WUOlHHyQNY0qS6+4DNBtS6WYIeSWxY
	 NlJsRGqX2XfrB04fYTMH8AVi274BpTcXN4e5xC/99NUvkoTsRQ5/uUbCSNcACw38cpJwn
	 S1iYNvD6gkHEM8rTpGGpEcH09vJGcja8bGGMDBQcXVQKdxLY9WeLHQt9Oyxt+6Yt1AdGF
	 MXfwPSuR5ketQ7HhSvMh+gc+yWbjfwOFoWqyq+VeU4VvEgc5bn0xcA1hWqiSHkIYyBFwI
	 fBNzzf/aO8+y8uNQHs787cKOhgBOiqij/5OY25h6t+J80GLKvalqBsJIi6+aEzWH/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555245;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dQBQn8xaXSmhR4r69nF9tRTOq1if1dr9Q/gQSW6J5mU=;
	b=SFmto3QaX8GdGqWTsr/za9y1gemfpRjUa+N5UPBfEBDA3qEzgVDUQa0jVq7TwLKrIdoj
	 zwHTF2LUHL5EzKJfc+mFzk86PUWH170Kn+0b2SjU84UtIPFvVFKbGYZ/YPxDeq8OV0Wnu
	 IPn5JTCz1r0YN2sLdCRqN1MchopRLM0pU1KTHLw37xxqfq3ARCAuA4RKHggIgFzpkWjLF
	 9mp9Z6kWUwdV4Ec1ei4650mywgIjOaXOifdmW9chpkrdpKYpQpGQ1g0zSP23yechZcElW
	 Zy3TgMp/NuDYPFhTK4dOWxfgcHaOQZVr29IG+zuOlVzP9loEtAYLqYBOdRczihCXvog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mXaKuazf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y1rKmzlC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6CA606A68C;
	Sun,  6 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6CA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mXaKuazf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y1rKmzlC
Date: Sun, 06 Dec 2026 11:07:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555238;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dQBQn8xaXSmhR4r69nF9tRTOq1if1dr9Q/gQSW6J5mU=;
	b=mXaKuazfb5qopg8QCJtZizHuT3RfQKxHP6bOi+fNlEw3GGmEu7C8cerJk2OVqxO7dDSp/x
	IkBdXIiIjvhhsOPWiDUghStn+XvYndioscF1OpZBQHLyPJRmNDoUBGnOCGWmpUhS8WXV+Z
	GzrwcfQ3NX0kq4QfhTQhqKVDvjhA0oVHaGUGJhnHyRpMgKDCRkTkbQSJQaRGy2z5GMjueQ
	pL1nSOvTWxxDg6+MONQHaYdWn2FoifKIBbQYW1HYyxLCKFqbRz4TYjB699hwkGmEdHkfuj
	i3K38uoWTrCx/FbDJ+M0lon80gMKhm/bH60DPHZGYHj0mTYuL3tQFJNrxq4ZdQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555238;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dQBQn8xaXSmhR4r69nF9tRTOq1if1dr9Q/gQSW6J5mU=;
	b=y1rKmzlCD0R7W9/ohksryQK8SaPV35hXeWXoNIerVe2U+VgGVq+ppEwfwbAKgCIUiWMkfp
	c5o/0S7l1H1ZgMCA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] riscv: vdso: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-7-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-7-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655523636.2286038.10493121622476407414.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     7885836d06b83e3a2cb48ad70c2a73a3f7c0316a
Gitweb:        https://git.kernel.org/tip/7885836d06b83e3a2cb48ad70c2a73a3f7c=
0316a
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:34 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:03 +01:00

riscv: vdso: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-7-8f4ed31bfbb=
d@linutronix.de
---
 arch/riscv/kernel/vdso/Makefile        | 10 ++--------
 arch/riscv/kernel/vdso/getrandom.c     |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c |  2 ++
 3 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kernel/vdso/Makefile b/arch/riscv/kernel/vdso/Makefile
index c023046..f9ce259 100644
--- a/arch/riscv/kernel/vdso/Makefile
+++ b/arch/riscv/kernel/vdso/Makefile
@@ -44,14 +44,8 @@ asflags-y +=3D $(CFI_FULL)
=20
 ccflags-remove-y +=3D $(CC_FLAGS_FTRACE) $(CC_FLAGS_SCS) $(CC_FLAGS_LTO)
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o +=3D -fPIC -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_getrandom.o +=3D -fPIC -include $(c-getrandom-y)
-endif
-
+CFLAGS_vgettimeofday.o +=3D -fPIC
+CFLAGS_getrandom.o +=3D -fPIC
 CFLAGS_hwprobe.o +=3D -fPIC
=20
 # Build rules
diff --git a/arch/riscv/kernel/vdso/getrandom.c b/arch/riscv/kernel/vdso/getr=
andom.c
index f21922e..05711a0 100644
--- a/arch/riscv/kernel/vdso/getrandom.c
+++ b/arch/riscv/kernel/vdso/getrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void =
*opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/riscv/kernel/vdso/vgettimeofday.c b/arch/riscv/kernel/vdso/=
vgettimeofday.c
index b350578..a7134b5 100644
--- a/arch/riscv/kernel/vdso/vgettimeofday.c
+++ b/arch/riscv/kernel/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);
