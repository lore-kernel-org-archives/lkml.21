Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083667;
	b=sjRRmbl15Vz6SOnUA+E57p11nIBKQoGPt8hqGkwD/DVHk+mUkatrN+rZqlbyWJCSieMY
	 40Vu7TVgv979rAApiYlUgAjU5kpdGVrXUliLIi+yC5z9jVmAd7W23/z/+Dwsxfwgjj2oz
	 XbKlHkXdBllGbg38muLlfaHqGq21hBi2Fs3fD3EcO/tmm77L48Q7UOoycJYRZqRI6gFN4
	 CTvTxQgzX2qSfOdnyeIVmnrEt5Q3dsC77J2+IbRg9ORH096nS5oJkZSvUaPhvMU5505up
	 CWRw9mrZrwbqVpv9jXsMkRh65hb89vZ8Fjt8UXU80vrGIw4PaVlPGI1Iu7WvNAOe+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083667;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=KKV5zWowOSrZ0b4vrBtx6+2jjMqW/B1HX6EEbKIfbvNL39TcAtgT1Iva0e9xCX4isRUS
	 utagsdS19+047Ck1iFXa1b7ht/on20gHrQn7MX72/CW2D2h1IgQk1lwDGah8azXj7OTa1
	 pp255TVwfUtqDudVvdCZwLw/OeRJVwK4IyY6SL2EW2EOddXHvPByIbIxmvj9Q+oZQY7em
	 OQB64perNSD8iUpqkpgwXD0MT6fT2KaaNhKJPbHjkYHGcM4+gXICt2aWVco/k5wuZUoyS
	 NJ+dCY+szTZl/4HEAogmzRHZwDmnVq0qRt+iwnXor5vouGNPX0RIldL5tIb+6lnzKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6955606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6955606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e156fe905so7521233241.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:07:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083666; x=1796688466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=BT4H6mivCRPgJJUCYNYNdo5KSzK32J1txoGHntdI6WfIvJF3L+kTZOwL69AMwLK1Gq
         aYrqtGUGCGWHvv1XMjmJg7jTMhJBVpXlrCDHKTAyoB8dM+FhH9LbVhM6Ig/VAec4dwv6
         FeZAKx9A4Z9y2rT/eND4TQ6w8k5v/1Yg33mpoJ0170DnGq/QVPCUHiWtrVD02TPyLflR
         AM1GKJPsXQmD2w6eerlVrDsJ7VKPG24F8G+i8mGfA3yj6EvbHuq1+WWUPUo4cnVNoHlA
         pUOD5v1O1h2kxn/MAT2jGoLYxOdL0Dqn2h+NpG36HBHoRMVpoaWL+56NXqJ/JdmDoQxv
         mi6Q==
X-Forwarded-Encrypted: i=1; AL+hErFZJ3mLwfedDgIt/+eSJs+SCFZQKETxtSEmp/1aN+WRY7MMgL0ycm16Or5kdTDqsurXhbga9Ide5/Hjg78=@vger.kernel.org
X-Gm-Message-State: APuU4Z83gTmAmAaQxCytxgXiVBTk3dH7l1rRR5FhlAPRft1rvE10z5LZ
	0nPTQ2hDB02EKShrIpadMmJzVA8PGbfMGUEwvg2m8eRBMeOmprXIr4tVQ5n0g9Jp/nU=
X-Gm-Gg: AZFdTZfaDBxCP4lN1phFPPd3qTlyaTeDaM/tT+2YqEJEzDrRavq3qPByEsH+SpknmyS
	1NK9DumhZQqnYciB3ZqI3GD36P7sAxf82tJ8iELJBLfZzFPiH7SMVsqICz70Ov2Rzpao3Sg7aPe
	3N7InLL3ztAws7pZX3qN/RI6sK8ltT7K5dWHLjH6i4ygi9Neq6qe5+Ub9RJ9wfPXGYFobK0zVGT
	stmZ2tv5zDCfQQpYYQfj1F21viXSu0y6zqD1qlY46x1/BpDKZ14dIKfRNWR8nQsisgUFiwbQdh4
	khv3u95yCrJe7H7+3PDvqtLB5UXJJN5927Fmhi/+SfcrsHKek/0DCGNmioU8EfG3ZENGWXTBEv3
	yxpSAE2tbNo663jaFd7jCz01hzc5UJ5nsA4AKNa1F9e9KQuIf7rnpUUNOFM/dECNviYKqIT+Pab
	mH5SA1y21KWbaLoxcQw+2w51pDgwSnv2iZP27bPpms6+JJ2k3Bs5WqEx/dEcEEs1WRo4RReeovk
	7JkIxyHW3OFz53Yq+vhZJqt1KGjiktQvuWN9FPCPyab6qAukG1z5smPpPD4cGghdm1KA705qS2q
	w97zUtq2uYH3QoxrumKKI1gespkoTZc0LAPtJ8B4AA+wkx8tqLIOVIDko6U4ppYaRCF7g60JFFV
	KbfZEJ+WwcE5RGlviZMtR72435fXSuzUJO0Of/DUzGSSCTaTAjdu6figC0rR0o/MmPP/RiHqA/K
	i+8136T1qWWgXjvYzCS+Fosu8=
X-Received: by 2002:a05:690c:593:b0:8b0:6722:6734 with SMTP id 00721157ae682-8b52051c958mr131110657b3.34.1796083263688;
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm137743917b3.20.2026.11.30.16.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 19:00:59 -0500
Subject: [PATCH v3 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-omap-mcbsp-tdm-slot-v3-1-f2ab4752fb03@telaak.dev>
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
In-Reply-To: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

CLKGDV is bits 7:0 of SRGR1, as its comment says and as set_clkdiv()
intends with CLKGDV(0xff), but the macro masks the value with 0x7f, so
a divider above 128 is programmed 128 lower.

Mask with 0xff. The only set_clkdiv() user, omap3pandora, divides by 8,
so nothing changes for it; this lets the set_tdm_slot() support that
follows use dividers up to 256.

Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 sound/soc/ti/omap-mcbsp-priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/ti/omap-mcbsp-priv.h b/sound/soc/ti/omap-mcbsp-priv.h
index da519ea1f303..324c5d7d431d 100644
--- a/sound/soc/ti/omap-mcbsp-priv.h
+++ b/sound/soc/ti/omap-mcbsp-priv.h
@@ -136,7 +136,7 @@ enum {
 #define XPHASE			BIT(15)
 
 /************************* McBSP SRGR1 bit definitions ************************/
-#define CLKGDV(value)		((value) & 0x7f)		/* Bits 0:7 */
+#define CLKGDV(value)		((value) & 0xff)		/* Bits 0:7 */
 #define FWID(value)		(((value) & 0xff) << 8)	/* Bits 8:15 */
 
 /************************* McBSP SRGR2 bit definitions ************************/

-- 
Git-155)

