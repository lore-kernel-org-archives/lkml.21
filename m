Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898441;
	b=nmbWy0u2ESM53ZXmllOQ2aK/hmAX1Jpx202mGKiOD8bb2sT3I/rj4BtH1duZ+1RwzzQK
	 fKF6ybNk2aiXhdSiXy01Jmvw0R4lDMi9ltHY3WRCGYQrpkzXGHxcs+/YqTmLDg2zq/z0B
	 WDOzAgMZMROHb++0Fk15Bpg4sQSBVGC6NNk7/wFkQb1dfUuVdRuzop8YdTWBFMz3cKEKo
	 eCNst7DWOYaBVWNLV1utzrqAfvg+bilCwyZNx2Nr+dIRetPYGJgpnf3Ha18h4ln8zlLNx
	 0NMpdhucNocGMWGUQdWmAaSrwLfuBe/hbowC4S3n5PxCXtknbYBHiKimz6DTQnyshAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
	b=SkQgCtzCMjcSMjktIPCBICaVrUu2IazDd706HskKxFBeXi7wqkDDRL4r0buelj+LCfpf
	 PN7qrHzc6zR2YZQal8xGXyEtkHdY0VsWHJRCYWKXO0bFYIqbkci+bV1KUGH5U+oCotWdW
	 AUWldu6pa9ACrlsiCk5XGk/KydcloMiaJKUP/krpELtEEaeLCtAO1XDTptKt60S6yhFUo
	 f2a+EpTzNX+fDm7JooCMe02ok/j+ttKerLq2astZXbS/U1n5Uwc1fLPb991+XmL0P6+nv
	 XudQ8Q/CXgQf/8j22RmXZ4U3s+hQ6a44rasQPvDdFOw93YFbrkESfrh+C3DFSjjg0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=V2nxUcBq;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1BC606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1BC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=V2nxUcBq
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so917836b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898440; x=1797503240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
        b=V2nxUcBqkylqG+Wkzu8aXnsTY42YDCkJBfJUzL5Tcp/jnWQ5m/afPCdBywl1fAscKU
         AYKF+44+2c+aAd75kPcNp0fF38RQzHrFJpK+QDoukdE7YcYJX9EdeZjxQlWyp4FRGsj3
         OFzdhkRpJwTitoUjkSwyfHpbJjHZl0IzUDmMw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898440; x=1797503240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
        b=C6uy2fMMAfTKHmk9e5oFi8dM5A90vor+jzRh4zbkst5zael+nm735gN8zGyrLzKVA7
         W2GZc3zzkbcC2nJp32gc15vO2jNXhNPCyjk3DVoF7sc4MKNYjy1zbSaV5FNikXy3aygC
         dhgimzQ8JE+UGqlffl81q/hc0lo+qoAJlP8PuIy9kfQC7G/nLZuYLOUWKlcRKEi5OxCM
         HYd35CSqLgOVT+2v5R1IWgwY2YKQwmMtExTQ0MOZ63diLCvLQgkG0yMCrEQZy6gddwxF
         DP7nFjng3uB+gCSqruk33MnvjTuZDy8uPvfL8T47RkyNdRzg3GvN/L1uYyGTx4pBTqCq
         iIOA==
X-Forwarded-Encrypted: i=1; AL+hErHvm5mqmBMCgYZPwBZbo9P7fiPRHaz0o37DXizBdFq1W3mzKQvZKf04zAtou0w+FRG/6l8n2rsE5UGC1ao=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFts51r49FjvA3i9/qDRSri8QuoWfOgPseZ2WpTMbqyU8wrfY5
	JYZhXCsNmC7RkVY7jJv7X31JgZoZ0oaRpDTFpToxuGFBJbyiavST/+gbCmAcjbHNwPc=
X-Gm-Gg: AZFdTZcY8Xk4yg2Rntn/fNiLsOzWJIVM/TrKMnmbqvXyIwGG5ypnQe3CjRt0iKpedZz
	u4Cd5Ql7OhJW869xW8ZRpHdcVg5dFholJ049QurD5Y0+F7/Y4ErywY3FZGHMOK3qbO4EYQsxr5H
	Xwa9iKzh/WgTm37WkVtuwcuTIcMA4BDRaXn82XgkZYzkHAp2hextdM+wbFTgfMYQL1rTOgRNU48
	jbtU6mF6ulI85OrUyhA3Mv8NDY/ouCOxcn4NIHvkReFxEcNQP/cVIFX1SAogMpSy5Y6RIPlW5M8
	uutoL+ih4Z4O97cpNQ1/jaP3Jce1qO6OxXcb1GRZzbn3FSeyYjskg0FvnQkOIiSkpC7BnFOUGpK
	FcCVQ9gtOF2x+4ABlkQDkSpvlVR0alOGckxiqLq4Sg6sZz/D4mUTCXMkQ0kMOzvF8hKcUCAVqEU
	u0toaJb+qYeQCiLjEO6slDS3O/bd8IPeKyfxOWbw78dwHsARMcLmlEeGaX9GP+7YfQphnRnb8TV
	7RwXuzBbHhsv7YXWRcUg46M8QfSxFBFQiI4NDyGxQEnlIDXR2z5jtj/IDruxFCiAeAdqqcsvZxZ
	LycDcSq04HavkdismyvMzsFlkqZOXi9RXJO32YXDgmLcrolKxrfE28WzMJbzldFMbgF4gQ==
X-Received: by 2002:a17:90b:548c:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b86f177c52mr4896276a91.7.1796898440594;
        Thu, 10 Dec 2026 02:27:20 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:19 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 2/4] m68k: Add and use defines for 68060 PCR register
Date: Thu, 10 Dec 2026 19:26:42 +0900
Message-ID: <20261210102644.3643649-3-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add some defines for the various bits in the 68060s
PCR register and then remove the magic numbers in the
places that use them.

Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/include/asm/m68060.h | 17 +++++++++++++++++
 arch/m68k/kernel/head.S        |  3 ++-
 arch/m68k/kernel/setup_mm.c    |  6 ++++--
 3 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 arch/m68k/include/asm/m68060.h

diff --git a/arch/m68k/include/asm/m68060.h b/arch/m68k/include/asm/m68060.h
new file mode 100644
index 000000000000..1c51e4951ee9
--- /dev/null
+++ b/arch/m68k/include/asm/m68060.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_M68K_M68060_H
+#define _ASM_M68K_M68060_H
+
+#include <linux/bits.h>
+
+/* From MC68060 User's Manual (section 3.2.2.5) */
+#define M68060_PCR_ID		GENMASK(31, 16)
+#define M68060_PCR_ID_68060	0x0430
+#define M68060_PCR_ID_68LC060	0x0431		/* LC or EC */
+#define M68060_PCR_REVISION	GENMASK(15, 8)
+#define M68060_PCR_EDEBUG	BIT(7)		/* internal state on idle bus cycles */
+#define M68060_PCR_I14		BIT(5)		/* Reserved: errata I14 workaround */
+#define M68060_PCR_DFP		BIT(1)		/* disable the FPU */
+#define M68060_PCR_ESS		BIT(0)		/* enable superscalar dispatch */
+
+#endif /* _ASM_M68K_M68060_H */
diff --git a/arch/m68k/kernel/head.S b/arch/m68k/kernel/head.S
index 502eeae49eaf..7d90069e9af1 100644
--- a/arch/m68k/kernel/head.S
+++ b/arch/m68k/kernel/head.S
@@ -264,6 +264,7 @@
 #include <asm/entry.h>
 #include <asm/page.h>
 #include <asm/asm-offsets.h>
+#include <asm/m68060.h>
 #ifdef CONFIG_MAC
 #  include <asm/machw.h>
 #endif
@@ -1484,7 +1485,7 @@ L(cache68060):
 	/* MMU stuff works in copyback mode now, so enable the cache */
 	movec	%d0,%cacr
 	/* enable superscalar dispatch in PCR */
-	moveq	#1,%d0
+	moveq	#M68060_PCR_ESS,%d0
 	.chip	68060
 	movec	%d0,%pcr
 
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 51b5881078cd..7abff6266837 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -9,6 +9,7 @@
  * This file handles the architecture-dependent parts of system setup
  */
 
+#include <linux/bitfield.h>
 #include <linux/kernel.h>
 #include <linux/cpu.h>
 #include <linux/mm.h>
@@ -35,6 +36,7 @@
 #include <asm/fpu.h>
 #include <asm/irq.h>
 #include <asm/io.h>
+#include <asm/m68060.h>
 #include <asm/machdep.h>
 #ifdef CONFIG_AMIGA
 #include <asm/amigahw.h>
@@ -232,10 +234,10 @@ void __init setup_arch(char **cmdline_p)
 
 		asm (".chip 68060; movec %%pcr,%0; .chip 68k"
 		     : "=d" (pcr));
-		if (((pcr >> 8) & 0xff) <= 5) {
+		if (FIELD_GET(M68060_PCR_REVISION, pcr) <= 5) {
 			pr_warn("Enabling workaround for errata I14\n");
 			asm (".chip 68060; movec %0,%%pcr; .chip 68k"
-			     : : "d" (pcr | 0x20));
+			     : : "d" (pcr | M68060_PCR_I14));
 		}
 	}
 
-- 
2.55.0

