Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555249;
	b=gMQa53SDxtDqg1c+2Yl06w5HB1PMfZZSE7vAo9TMyjwvAITquURj5ybFGoKUR0IpVpoQ
	 AADwAWAlfncQOzGvQcLiMy6EXwOofugLxn/2N7kkHA+FAnbF8BjOfvrN9ej689ARP84te
	 sx75TBqdYIQg2eDVn52VjmrJ2LtMsTlD9sbDl++vE7/q/jziFzFHD7175ojyPocbDh5Mx
	 gUNXbO17G5qXlmZb1hDEtIgYs8BsM5XkDXEs0pVr61u0ZLyp0YnwkMQ8EQTDKali6uqdI
	 zXQBqgzBRla0q5hu9or6A9G38p1+Yx3ycZLBpMbPXE7rTgO6HOs8IWBtBn7e2zsF/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555249;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rJoKs1zNJTyX+myd0Ii37OU6pj8nOV2PF/P0ofk1rgg=;
	b=pVYp6JyQBdZXnq3ryYRa++sqMcdPPsXasBn5q+SiL4en4AGbHlNgBLdXmk1tttqta2xb
	 QHIo7RMAFZmCHUlXKvTefaMOn8n4CP/1cCzGG6B9R9FTT/5OE8TBLyqnaOAVgwcdUFwUz
	 svndUEAhWKgyDBW3PP9XlfU/FYLEoWos35lJQ/CQ6d01q6To01RHvO1yJbfD5kqUeAr/L
	 rsrRDXL245jvxPmcpjeGU4kITzmt/ufUPiq80Coep85RZtZtmcIKyZ7wky2rNrZ1UlaLz
	 jm9xVaJEo0+bJjG1hKVRgkloRyDEjX1HfQQwz8fTVAe0H2cniCIUlOCgjfAqCXsVg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=38M+ypla;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mcoqXrev;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBAA60A2638;
	Sun,  6 Dec 2026 11:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBAA60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=38M+ypla;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mcoqXrev
Date: Sun, 06 Dec 2026 11:07:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555247;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rJoKs1zNJTyX+myd0Ii37OU6pj8nOV2PF/P0ofk1rgg=;
	b=38M+yplatgCSfAEFEvq4JIveYSw/D6I0y8il0qjDGujofbx4o5J/yaEl3IAz0DMIjpZKux
	+YhdQRfnAa9wLZ6aomfwzJObOfE1OYOvfyDKSaiQQrg1NTMDXdkN125Kr/7gbWebOKoETh
	13SIefWVvcB22/uvsVgWk4p14SwWeeluAiVebDR2HOJYtqXjLHwiNZRMsOnEYKT7oSN6C8
	V5sYUDCjZFPUbYI87ScQKnJS8BEzBtool8eR4O3Ll614m+zcNblfGOoxzu0ipQgh3vF70X
	IQNnxnbrNPH5/OP5BJQrZZf6E80EjKruSjPX8hPi6+tMi5JXsL3Lu0xvjFxnFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555247;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rJoKs1zNJTyX+myd0Ii37OU6pj8nOV2PF/P0ofk1rgg=;
	b=mcoqXrevPMWAriuLvoaqUsqwtBPjHNAwEoLjtRXow6ZgWvMXCmau81jRejvf2xf3bxypnE
	yKXY2dMm3oG5PVCw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] csky/vdso: Remove all gettimeofday() remnants
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655524572.2286038.15233459556932435292.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     589315f2f454608d37b5c230f58c56820c7fb8b1
Gitweb:        https://git.kernel.org/tip/589315f2f454608d37b5c230f58c56820c7=
fb8b1
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:28 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:01 +01:00

csky/vdso: Remove all gettimeofday() remnants

The CSKY vDSO does not support gettimeofday() anymore.

Remove the remaining, dead build integrations.

Fixes: cf12469600fe ("csky/vdso: Remove gettimeofday() and friends from VDSO")
Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-1-8f4ed31bfbb=
d@linutronix.de
---
 arch/csky/kernel/vdso/Makefile |  9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/arch/csky/kernel/vdso/Makefile b/arch/csky/kernel/vdso/Makefile
index a304228..77c7085 100644
--- a/arch/csky/kernel/vdso/Makefile
+++ b/arch/csky/kernel/vdso/Makefile
@@ -1,19 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
=20
-# Include the generic Makefile to check the built vdso.
-include $(srctree)/lib/vdso/Makefile.include
-
 # Symbols present in the vdso
 vdso-syms  +=3D rt_sigreturn
=20
 # Files to link into the vdso
 obj-vdso =3D $(patsubst %, %.o, $(vdso-syms)) note.o
=20
-ifneq ($(c-gettimeofday-y),)
-	CFLAGS_vgettimeofday.o +=3D -include $(c-gettimeofday-y)
-endif
-
-ccflags-y :=3D -fno-stack-protector -DBUILD_VDSO32
+ccflags-y :=3D -fno-stack-protector
=20
 # Build rules
 targets :=3D $(obj-vdso) vdso.so vdso.so.dbg vdso.lds vdso-dummy.o
