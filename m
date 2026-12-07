Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642133;
	b=PH4EkbNAYuo1hIlkw/mG4GllN+IBo9XXrlGX+mI6CPMZhEs79h3BMnaeXEU0fKQFb/QN
	 pdsDRPSYsfznX7VItUWd0fjxOnygUt8cUryKrfZoAJuBtc6E8pBLQtBeSEBgqCKayY9Y/
	 qqLDh32d/JAS+jCyDZoFGn6tmRBThrpcS0YwPxjPq8+hZGCFZ8FRy7QPWjOrZr3VcDqmi
	 eqrMfXybUQau0m6lMt7fDk6fY2TBXazQaypm87fNhVklv+6RsnRhoB0Kox5/1vNkJuuYL
	 lmKDvLbb5Gl/p2vimkBYzV5vEucld3Y93pmnfOTE5ygOXs8V8hSNnnJegTeH2V2zb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642133;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=S7GDMphSTTakb8BQCumo79eaoE1R7xtjk2zitqAbefo=;
	b=zgZQX7oi/PVq2vMuqqk1/GpgdD4IY5Xew4pqCfYmMABb5a9k4mXb0BmfCNIrBX2Lcsfa
	 PMcdx0fJCrE5THO8uom1F2+Z1LTByVNs+o/zVPJbmIjdubWW9n6LT1CsPXFtJopdJE9/y
	 IwpSRpZU+mMrdVcqkg3ei/ep4L+HXVeLhFn2tSh5kQI6g/Bsp4/mGJSrhKowYLiTAZYVn
	 qiaC5FFn+KaWo3fZUvm3CyQG58jkvUp2SdyZmqPMazzQet4xagoXHiE1v9LYgE45y2i29
	 VZBtsWiNbOC3oIFfWJnUSRGW1+0RZorCnRq9SMmuu6u153gZ6sLdFhIa6+T+s4J6sjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YqTGtc9L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PGa5I2xN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F141606A31D;
	Mon,  7 Dec 2026 11:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F141606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YqTGtc9L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PGa5I2xN
Date: Mon, 07 Dec 2026 11:15:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S7GDMphSTTakb8BQCumo79eaoE1R7xtjk2zitqAbefo=;
	b=YqTGtc9LNiad/DgOpR+yuwKz/+Lj6Mshcv8SsV2VRzGbSmCwWxFRnLbWA5okkEm3WyYHCE
	+gVHoYXTSOf5kmCjcpTsur8hw24PdXRM1IbxEBAEgps1r7WuthCaJCiw407E0t5DmzaW+q
	QqidjfnQBriI4MzTbNZTkWJiIQuXErS9UBnhKeVf4Tu3pIUCd1Dn0cWqKLcjwMaZX2RBFd
	IC6UGhYv89H+HG/2e46LTHct+Jdub2mJBSoteZHOTrzyNZzGMnqUv1xnL5uxdF+Gz87u1V
	hBNdFzpWoZleQ1+9BsH6ftoK546k3CBOchOVnZu55EFZvBZDl5D68TA3oetiWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S7GDMphSTTakb8BQCumo79eaoE1R7xtjk2zitqAbefo=;
	b=PGa5I2xN8J+d+T8tXOgrHP586332BxZBHZnE/wO3O6aRudkjFOklast1RaJMEla7p1c81V
	0i7m36NlDHdLdBDw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] clocksource: Drop the inclusion of asm/clocksource.h
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207-vdso-asm-clocksource-v2-4-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-4-b18f58d1758b@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664212888.2286038.9157705808392927193.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     1e8c597f99eeedc46548cc3321e4e766fbc67132
Gitweb:        https://git.kernel.org/tip/1e8c597f99eeedc46548cc3321e4e766fbc=
67132
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Mon, 07 Dec 2026 09:54:23 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:09:28 +01:00

clocksource: Drop the inclusion of asm/clocksource.h

Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
includes this header all other architectures are forced to provide it.
But on x86 all users of the header already include it explicitly,
making the inclusion from linux/clocksource.h unnecessary.

Drop the inclusion of asm/clocksource.h from linux/clocksource.h.

Also remove all the now unused architecture-specific files.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Link: https://patch.msgid.link/20261207-vdso-asm-clocksource-v2-4-b18f58d1758=
b@linutronix.de
---
 arch/arm/include/asm/clocksource.h       |  7 -------
 arch/arm64/include/asm/clocksource.h     |  7 -------
 arch/csky/include/asm/clocksource.h      |  8 --------
 arch/loongarch/include/asm/clocksource.h | 12 ------------
 arch/mips/include/asm/clocksource.h      | 11 -----------
 arch/powerpc/include/asm/clocksource.h   |  7 -------
 arch/riscv/include/asm/clocksource.h     |  7 -------
 arch/s390/include/asm/clocksource.h      |  7 -------
 arch/sparc/include/asm/clocksource.h     |  8 --------
 include/linux/clocksource.h              |  4 ----
 10 files changed, 78 deletions(-)
 delete mode 100644 arch/arm/include/asm/clocksource.h
 delete mode 100644 arch/arm64/include/asm/clocksource.h
 delete mode 100644 arch/csky/include/asm/clocksource.h
 delete mode 100644 arch/loongarch/include/asm/clocksource.h
 delete mode 100644 arch/mips/include/asm/clocksource.h
 delete mode 100644 arch/powerpc/include/asm/clocksource.h
 delete mode 100644 arch/riscv/include/asm/clocksource.h
 delete mode 100644 arch/s390/include/asm/clocksource.h
 delete mode 100644 arch/sparc/include/asm/clocksource.h

diff --git a/arch/arm/include/asm/clocksource.h b/arch/arm/include/asm/clocks=
ource.h
deleted file mode 100644
index 13651c7..0000000
--- a/arch/arm/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_CLOCKSOURCE_H */
diff --git a/arch/arm64/include/asm/clocksource.h b/arch/arm64/include/asm/cl=
ocksource.h
deleted file mode 100644
index 4821855..0000000
--- a/arch/arm64/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/csky/include/asm/clocksource.h b/arch/csky/include/asm/cloc=
ksource.h
deleted file mode 100644
index 54da0e4..0000000
--- a/arch/csky/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef __ASM_VDSO_CSKY_CLOCKSOURCE_H
-#define __ASM_VDSO_CSKY_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/loongarch/include/asm/clocksource.h b/arch/loongarch/includ=
e/asm/clocksource.h
deleted file mode 100644
index 58e64aa..0000000
--- a/arch/loongarch/include/asm/clocksource.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Author: Huacai Chen <chenhuacai@loongson.cn>
- * Copyright (C) 2020-2022 Loongson Technology Corporation Limited
- */
-
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/mips/include/asm/clocksource.h b/arch/mips/include/asm/cloc=
ksource.h
deleted file mode 100644
index 2f1ebbe..0000000
--- a/arch/mips/include/asm/clocksource.h
+++ /dev/null
@@ -1,11 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/*
- * Copyright (C) 2015 Imagination Technologies
- * Author: Alex Smith <alex.smith@imgtec.com>
- */
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/powerpc/include/asm/clocksource.h b/arch/powerpc/include/as=
m/clocksource.h
deleted file mode 100644
index 0a26ef1..0000000
--- a/arch/powerpc/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_POWERPC_CLOCKSOURCE_H
-#define _ASM_POWERPC_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_POWERPC_CLOCKSOURCE_H */
diff --git a/arch/riscv/include/asm/clocksource.h b/arch/riscv/include/asm/cl=
ocksource.h
deleted file mode 100644
index 4821855..0000000
--- a/arch/riscv/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/s390/include/asm/clocksource.h b/arch/s390/include/asm/cloc=
ksource.h
deleted file mode 100644
index 0343436..0000000
--- a/arch/s390/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/* s390-specific clocksource additions */
-
-#ifndef _ASM_S390_CLOCKSOURCE_H
-#define _ASM_S390_CLOCKSOURCE_H
-
-#endif /* _ASM_S390_CLOCKSOURCE_H */
diff --git a/arch/sparc/include/asm/clocksource.h b/arch/sparc/include/asm/cl=
ocksource.h
deleted file mode 100644
index 68303ad..0000000
--- a/arch/sparc/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/*
- * Copyright (c) 2017 Oracle and/or its affiliates. All rights reserved.
- */
-
-#ifndef _ASM_SPARC_CLOCKSOURCE_H
-#define _ASM_SPARC_CLOCKSOURCE_H
-
-#endif /* _ASM_SPARC_CLOCKSOURCE_H */
diff --git a/include/linux/clocksource.h b/include/linux/clocksource.h
index 283d729..f593922 100644
--- a/include/linux/clocksource.h
+++ b/include/linux/clocksource.h
@@ -25,10 +25,6 @@ struct clocksource_base;
 struct clocksource;
 struct module;
=20
-#if defined(CONFIG_GENERIC_GETTIMEOFDAY)
-#include <asm/clocksource.h>
-#endif
-
 #include <vdso/clocksource.h>
=20
 /**
