Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898444;
	b=YWPsH/+nRL2+8/r8btZpz4cga+uJNIPU3DGzg6A4wJONlkilNIX1nIMkdA2OtIVsE7Vj
	 /tNkQtV3Lls3trJ7N6XU/sn6/Nuxyk3/zpLRaPAO4LdDs81dYLRGrBMPPR2fuEKubFZMp
	 YRFG2NwRBHR25HHC9f5uYWYu2me6mNm0tmv6FGCFalV95qG45sQwcviJnQydhUTrw+cCx
	 cfvRsVF3QTRmTqf26rsDR7/8KZt6eqQjeK2zKl8TVlCLO2BWFPJn0M+8kffiXMpEL2TJA
	 mtW6BRUDJcEZtujmpLEDY+aT5ac9khfqwtbe3vZEwQgNNE6wsjjH/TyF/PVB96RuGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
	b=RIM5D+NDbBtGYruPCJsyS57qyl3tEh9+pybLSymB4ffTuZyi4R5id8zSdvavDFL4EtXO
	 B5hW0mMzbWKqBEnje+4i07Vq0+kbNMGOYmBK7xmaGwY/OmYfP4OHhE8fP4zhiIcfoojiz
	 Ny1BHiiIW/1BOZAlGzwJnivn+Iw3AXoS9BqovdcEkY2DI4GtMAR6mw5xu4R6uKm6ExBSO
	 893DYdN9MtjGs7SB72k3WTe37QaIHZ/ty7hJNlLP697bG2oix053KepFXYINDun5lOIJ5
	 y6MRp+yzJSK3LAbubgwo7kdbztxHwtZiFzgYYj2wBITgpPMlNtAzh+wZ9iS1tXPae/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=S9W8hHpj;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C424606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C424606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=S9W8hHpj
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1069481a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898443; x=1797503243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
        b=S9W8hHpjf4xszApPqzFLYXLASJp6/ENudqeD+L3L9pNMd+NeuGgnYDL5JsjNdTDQtT
         IUOcToHBK8FnZPENZL+6pbfWBoN/j2kYeOPAodWpJl2yIVK0f/hAhuEChjzJFbOU/uDI
         G/rX5QOL0kmId17W9WPHZPj0oNaufZJs53ga8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898443; x=1797503243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
        b=EMjhjrtynccUqpRuSsBriQs4u3BFLnMoOO9UG3N4cNtWuEmygWy+dGLQK0hey2g6l4
         k/ZAQB/gUdiw7hWvmNt4oXkvPrSZYqQNPr/+/g6q2loBNKi0IJEkHgDBxqwPk6f1uj+/
         fHavrhNpE/AF1PB3WbU46pv5NlWPFeOaumeUq/vmqGSltEizYUWtyufOxnFVTmqXfFOa
         mWT8tigf/KGGF+0C4o21atcADhUBe9Y86qAekBe8VMDdrksQx9uSTRU9g3r2DrhAndxv
         aOOtCHj0pI5ySGOek6UHiosAiBp3MrB4cVI3obghoAgkxrucIfDHYmCjeYCug0bFfK18
         6KxA==
X-Forwarded-Encrypted: i=1; AL+hErE3t+dsdrC8VPphcd8jKX/kdgrQMb7/CmBtEQPp5lLoUHTMt74Qb2t8m8vSF2RuYp/G3PbZ5+L6KaweqOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB3Vag/vDNdthxiB7KUmQwJ70RtW5xCMFWNaCaGOiMcTH2FRHd
	WLYu9rfXk1L5wh3yxRFAVw7zqgfmdCQsW4FAT/Iyscjo2LSbmq7jSvaxMPYVdt2L8iI=
X-Gm-Gg: AZFdTZd/D0gAUWA5qQjNDYk/2+nC8nLyLwrFsVzngqwZzcWLoUFa5BQ5jZfonhaNUCx
	UDHfEo7LhEv6z2F2SbYqN/Z0Yt8XuKfgfs9WjAgQTlfc0RAD00x2uSiptzZQ8mRbpi8tDcxg+MP
	fuEhUJV4cESETyTJdqbsavdo62j9T+QyE9b4HpDlZOGYZh5Zltu4arWTuVQNSqmUki6mTcIy9Mw
	up3xugIVfyuCnbko1f93KBXDLUIZQD8sUiZfi7D4lDY4k7124/3g7G8LfE2WkRXa8X/dLOfH1J4
	JdfqZOGB3HebxH+iQXrBaPsLptKbfq8yN/din5uTGsRJ4F1yFcTbP9Q6iFx5NdOhJL+3sChYF3s
	ayn2WycnPeIQKHSdpywVLUtqG1QzBfZ1cTmTDCHGqMzP6P3X8sR89k1xrerl7sG3Pa3kieLhvIZ
	S82Dw9tjBOlnD6WhymuUbOylNqgQs6TN+2wdXLpCQYLmKtYzV1vhnbAgjnlnCoeVTvVE1i1O175
	ygBHCRkSc1Z4lFWmfQIQYAuXwPq4jVRh2fZVX2Hf9k8pZP0UNYG1+Tw1bP7PQqqYg/PGHl9KCKE
	5clB3INJ5JXYLQYysxY2BtelSTd47S52ygD90qVbwy1+YmpIOjHReIb37bkDQvYAjMj1tcA=
X-Received: by 2002:a17:90b:5250:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b86f5197bamr5631779a91.65.1796898442917;
        Thu, 10 Dec 2026 02:27:22 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:22 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 3/4] m68k: Add helpers to read and write the 68060's PCR
Date: Thu, 10 Dec 2026 19:26:43 +0900
Message-ID: <20261210102644.3643649-4-daniel@0x0f.com>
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

We access the PCR in a few places and the next commit will
add another so refactor the PCR accesses into a little helper.

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/atari/config.c       |  7 ++-----
 arch/m68k/include/asm/m68060.h | 19 +++++++++++++++++++
 arch/m68k/kernel/setup_mm.c    |  7 ++-----
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/m68k/atari/config.c b/arch/m68k/atari/config.c
index bdafc86241b7..a63117891410 100644
--- a/arch/m68k/atari/config.c
+++ b/arch/m68k/atari/config.c
@@ -47,6 +47,7 @@
 #include <asm/hwtest.h>
 #include <asm/io.h>
 #include <asm/config.h>
+#include <asm/m68060.h>
 
 #include "atari.h"
 
@@ -512,11 +513,7 @@ static void atari_reset(void)
 		unsigned long jmp_addr040 = virt_to_phys(&&jmp_addr_label040);
 		if (CPU_IS_060) {
 			/* 68060: clear PCR to turn off superscalar operation */
-			asm volatile ("\n"
-				"	.chip 68060\n"
-				"	movec %0,%%pcr\n"
-				"	.chip 68k"
-				: : "d" (0));
+			m68060_set_pcr(0);
 		}
 
 		asm volatile ("\n"
diff --git a/arch/m68k/include/asm/m68060.h b/arch/m68k/include/asm/m68060.h
index 1c51e4951ee9..2e87c33c5471 100644
--- a/arch/m68k/include/asm/m68060.h
+++ b/arch/m68k/include/asm/m68060.h
@@ -14,4 +14,23 @@
 #define M68060_PCR_DFP		BIT(1)		/* disable the FPU */
 #define M68060_PCR_ESS		BIT(0)		/* enable superscalar dispatch */
 
+#ifndef __ASSEMBLY__
+
+#include <linux/types.h>
+
+static inline u32 m68060_get_pcr(void)
+{
+	u32 pcr;
+
+	asm volatile (".chip 68060; movec %%pcr,%0; .chip 68k" : "=d" (pcr));
+	return pcr;
+}
+
+static inline void m68060_set_pcr(u32 pcr)
+{
+	asm volatile (".chip 68060; movec %0,%%pcr; .chip 68k" : : "d" (pcr));
+}
+
+#endif /* __ASSEMBLY__ */
+
 #endif /* _ASM_M68K_M68060_H */
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 7abff6266837..41b595256ad1 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -230,14 +230,11 @@ void __init setup_arch(char **cmdline_p)
 #endif
 
 	if (CPU_IS_060) {
-		u32 pcr;
+		u32 pcr = m68060_get_pcr();
 
-		asm (".chip 68060; movec %%pcr,%0; .chip 68k"
-		     : "=d" (pcr));
 		if (FIELD_GET(M68060_PCR_REVISION, pcr) <= 5) {
 			pr_warn("Enabling workaround for errata I14\n");
-			asm (".chip 68060; movec %0,%%pcr; .chip 68k"
-			     : : "d" (pcr | M68060_PCR_I14));
+			m68060_set_pcr(pcr | M68060_PCR_I14);
 		}
 	}
 
-- 
2.55.0

