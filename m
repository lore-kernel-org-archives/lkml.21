Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555246;
	b=b8sWCl6Nhm2KnUVCN8cjnD7df06kLvMemNCLk8IQb/4i3t8kIlsGA6AY1GxzPYZazBl4
	 zEJS5BDXVURmr/Kmtnie1feppkkj7NIh6uzIf9YKbc6EVOKev34UQ+pYBbgjn+BX1Imtl
	 ZncAYODIrGH6XKqroqigN5oj9Vot6lBhT2nXKgVvH51fVUL8qeb/DRcnzYsWe0Wqerr/3
	 87rWHznbi7A8k0Zbf/S5XxakXuiL0Cvk5e9KUniem8JPthbkKslxjYiyXqbT1mZkbMmr/
	 qvLHXD36inj4DYAfpNzmoVVncjENX+3j/Pm+ax939wUnsybqIaOQej6lH0tcHDevIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555246;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=eADDK4nyePM3mZW8O5zaH9qUKiN6nouo4a088CDrTL0=;
	b=lt/qUtEAxMywEdFIPmOl17rwOLfHpAEVK6KNhFG+zbUUqrFEzkQ2Jl82nFKt6PaGk5c6
	 waUneTNxJcrKsc8cu3hKILuaO/F4c42ln8UsDr3cBuVICGX13nSQj/QKbts8hwdKJXjmg
	 thAhTEz1PVc6WyOjNprrs6BkBOcz0doPEjsymOQ2RGrvH3FjZ64CnPhANcqVS7Szmubgg
	 cF8ID7+ZAAeIJUxOicc5cz/z4mvyJBRXa60L3ofrfGczHpilq0aA7jGYV6NNnageTg3qn
	 nH2olXJJ+L4pvq/v6UTRFxcGDpla+m49Zwo0rzY5Efc0x0Qzp9Oe2BtERQt+xA8cSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BOnxuDew;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=noVm7mps;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD21C606A6A7;
	Sun,  6 Dec 2026 11:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD21C606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BOnxuDew;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=noVm7mps
Date: Sun, 06 Dec 2026 11:07:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555244;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eADDK4nyePM3mZW8O5zaH9qUKiN6nouo4a088CDrTL0=;
	b=BOnxuDewHUzITn8VxEbEmP7f9VIto/62pTUmIvQnPuWEH9RuuLPABVqZ2Sm3oOAFZ5Fwa3
	iEBlenq10FK15ODGaQ/L1i73b5z0Px71DAH/ytZBZtdUey/LYY2OZJqmz4b7EDGZvGqt6E
	DsnI+7tzBfWS0Ax3njJu6ibhqSt0LEh+MXmfi+FlSzqoF9NwSpdokgN6WkUUhTv8Ndz+z7
	RDxchMDuKKMOs2MQIiyqTQ4Quw982s1D3NNHVD1Jq6qLLLyBuXSDaB2IA818/xkPuo6bUw
	Iapn3dH/L6NRTa7CyklV78VeuWHMUwuDo8xPO11UP5XYZRWtTgXJI067+SUGPw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555244;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eADDK4nyePM3mZW8O5zaH9qUKiN6nouo4a088CDrTL0=;
	b=noVm7mpsvREt/W3tBJXvU6AR3kC6Zd8L0BSsuO7+uHbUEMhNP1xyuP8dmGA2EMYeJysz/i
	6qsbpPCQF5RNuDCg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] ARM: vdso: Directly include the generic vDSO
 implementations
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-3-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-3-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655524278.2286038.8433888528490379835.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     47d5c304ab3f2e4fbf0a03c22ec487697bde848d
Gitweb:        https://git.kernel.org/tip/47d5c304ab3f2e4fbf0a03c22ec487697bd=
e848d
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:30 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:02 +01:00

ARM: vdso: Directly include the generic vDSO implementations

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-3-8f4ed31bfbb=
d@linutronix.de
---
 arch/arm/vdso/Makefile        | 4 ----
 arch/arm/vdso/vgettimeofday.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm/vdso/Makefile b/arch/arm/vdso/Makefile
index cf8cd39..c1dc650 100644
--- a/arch/arm/vdso/Makefile
+++ b/arch/arm/vdso/Makefile
@@ -27,11 +27,7 @@ CFLAGS_REMOVE_vdso.o =3D -pg
=20
 # Force -O2 to avoid libgcc dependencies
 CFLAGS_REMOVE_vgettimeofday.o =3D -pg -Os $(RANDSTRUCT_CFLAGS) $(KSTACK_ERAS=
E_CFLAGS) $(GCC_PLUGINS_CFLAGS)
-ifeq ($(c-gettimeofday-y),)
 CFLAGS_vgettimeofday.o =3D -O2
-else
-CFLAGS_vgettimeofday.o =3D -O2 -include $(c-gettimeofday-y)
-endif
=20
 # Force dependency
 $(obj)/vdso.o : $(obj)/vdso.so
diff --git a/arch/arm/vdso/vgettimeofday.c b/arch/arm/vdso/vgettimeofday.c
index 3eebedd..610f093 100644
--- a/arch/arm/vdso/vgettimeofday.c
+++ b/arch/arm/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <asm/unwind.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)
