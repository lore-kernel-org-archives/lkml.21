Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217322;
	b=HPrQzu3dt3UrHwxZ/G71gNOtw3kiA47f3/S1Y+LyhI/JAjF2I2zQw2eIKv0glHc8huOu
	 w2phIpBqOBuRmT8wV/RIlxIGGiu9EY2HvYKV9Px6uaEY7EYoFF5Y7/MZKN42lChFya5bU
	 fAEvb0olM3j/YdhLrn+nMDJw4h33ipSunLf2ge8J1MsVieodsK/YrHfAQfF2llYs6++JI
	 XacTqy/AhNDwOhdddRdDDnQq/DPbm7oCMNsYEaMKvp3KAU91iNeDoWNCXphF/zwPnhqlm
	 doiGTzNON51+eTfqsxt6+7dnoYiGZyLecaWOlGW8OfSyMIHA5clUXyXSQqHa5qp2gaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
	b=pt7Zl8+4G90bGSH76VvNFAL/PBZLo1CyahXe5ycWCR/+L/fqYB5l4K5/BTKXhk0kprp8
	 +rlEPClgHhk8NQyVMfKCg3c/UQWkTeU5T6nJVigKIo9Em330yBJBstHVUzgXshIQwdeKl
	 YZsdIb7GtQM5UKhCle2qaWqSFRPwxM17G0UbvwMu6g03bRL8ywW5HLCGBf7/tXO1wbYY2
	 HLtho2rA+gCDbR5tNioV87oc9f6/0cXgKnQspX9u3Nm/dYBlm/x2z7/ioYhwmJ80Z56Ra
	 NalM7lQU2bpNzgPP52Ut0Z21SIzJ/5O5aFX5ZnUAjybysxxhaXVzTeggP49Kh1WwODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFdSWtHq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24116606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24116606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFdSWtHq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so99378905e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217321; x=1796822121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
        b=mFdSWtHq1/RfBpBe5mtrrMcJnvYQGJ4k8er00YV73yB3Yzi/M2jkhP4NirZGASkJuX
         RsR9pNDtiGgbUIRbv+2M6MWeDh1uG+SMjZirwDunu9Ksm6/j0k6aO/76TSxMynk/5xwi
         N7PrOZDAOhFQugGq7bxhGfEBvV/XrBz7zR0cYH+epg6+HgBRqkL0wz7W5snKHwjXqHus
         0Hzpaxf3BI5v8Fx7wxtyZXmLkCnw7y7qbF7T0jqMUbE8pK6kA4Do1c3O6rps3JS90XVQ
         dB8iRCIV1V2ABMvT+OHFLFsT/jRJ8OYIIlTolvDEbrdRRQbp7jVM6kue9OCtHn+6/+Vd
         EQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217321; x=1796822121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
        b=xGiL8vzpB+xrbXYydtkQLbbJ7DpNaJgbfEhOPRBnAfFLeVE6EtyAGKLxFDV4Do5j8D
         8hM1wbL2NM+QpEUJrxOrJV1pXP1SM8R+6fv0JdpfttfsxLmUTS/WBFUQrGFoUc+Qpt10
         dB0OB6nyY2iiBMyCZwhd1jkpYPm46Ad5lJx7aGWXQH5ZO/wulBGHlItxDSMCr8gK+ywS
         bycOAwEmoxbK30sB3HUaYj2qukW2FaWOi4ADKMQKey5l2DTGXmXgBucnz3IVoWxstbjG
         /89ZpPcNyiI8NWnYctEAKT1CBxt+8HQnTXfv2se+EmOElTedceSkmGcC35/DjD2siGsC
         kgCg==
X-Forwarded-Encrypted: i=1; AL+hErE12dxN7oKaAfUh3chDwN0x7fCkSxxfhdKMfEjXUAsq87bMsYAmN3BEBaOViP+6gWlVmwuZRHT3zHaSt8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CGktcCSfBed4mVBYJ2va6zoHcsyQhe4ycAZxcSKtaAfkPXi4h
	sSP72Js215tQN0OUSeb3UbcokUFWw71A53L9Tna/iBl64yrDJR78EVbG
X-Gm-Gg: AZFdTZfW3320PFHAHp1Bgk1I98q/qCZlIjO97d3mriNGFMUhjFnwGlsIjV0D9kmCwtG
	3vGGECQo0+AzaHNa7pwaWExB2YAxCEuRXkBtFJJgPMEy7suaf14FD3sXA8FuqoouAC60dONLaqY
	5sNwvMqgBFxgFXGxIGLfgGZmTL+dT2tgoLw7Qh3fdvcH3yF48k9vpuVX2+5mlVjl8kKgE+IuBBW
	kRcC7qJFAK3IYFvwq9OVp5z+zvIRGnCAHAbHFRTQfW1JXh+UidHNXu1pkqSBhPRQMJe3BWl8lvo
	bNTrZm4BEeKf6VxVY9UrOh40hb/3b5FqnIEgyqnbA9bbJKLWUQqdIvMJOoiW4AP2yJHL4kj0qeL
	mzs9JgpSuQJvPYaYLsFw+Ggq2Gfw6yKAqAPsSHTfZLKS+fwrQgRtpaUmMHGhmkO7pVd8Sg03DUp
	Wju3BW+zfhCi5z7s293lz2yFk6wZOBgvgAXY1kHSwFGnn+vyEiMSLKvUBhiHXRBWKgGN382TyP8
	bekYfS9n9Pf6XyGJeCyOsyWuRSSXQ97/PXEgma/K1AKxZ8Vc08z0VPCQmY/ELvaA1vJG+eyfpME
	gM9wnkEG2SZxi4zHV3wB3EfS56NHdRBOaQJ1TIO1vBjTeNvK8zQjsg==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr788561565e9.3.1796217320470;
        Wed, 02 Dec 2026 05:15:20 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm676358975e9.3.2026.12.02.05.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:18 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2 2/2] MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
Date: Wed,  2 Dec 2026 13:15:15 +0000
Message-ID: <20261202131515.3630964-3-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202131515.3630964-1-orgads@gmail.com>
References: <20261202131515.3630964-1-orgads@gmail.com>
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

cvmx_pko_initialize_global() sets PKO_REG_QUEUE_MODE only on CN38XX,
CN58XX, CN56XX and CN52XX. On CN63XX and CN66XX it stays 0, and the PKO
splits its local command storage over all 256 queues, 8 words each.

On a CN6635 (CN66XX) the PKO then latched PKO_REG_ERROR[CURRZERO] after
3 to 15 minutes of heavy traffic and stopped sending. With mode 2 (64
queues, 32 words each) the same load ran clean.

The Cavium SDK sets the mode on these chips too, with the same
thresholds.

This needs the previous patch: on CN66XX the last interface has no IPD
port, so the old count would be negative.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2:
- The queue count fix is now the previous patch.
- Shorter commit message.
- v1 was 1/2 of a series with an unrelated device-tree fix, which is
  now sent on its own:
  https://lore.kernel.org/r/20261201042313.3010724-2-orgads@gmail.com

Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel, both patches
applied: the register reads 2, as with v1. With 8 queues per port on
interfaces 0 and 1 (72 queues, a local change) it reads 1, and the load
ran clean. The transmit path that triggered the hang is ours, out of
tree: it hands buffers to the PKO to free, which mainline's
octeon-ethernet does only when it reuses skbs. CN63XX is by inspection
only.

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-pko.c b/arch/mips/cavium-octeon/executive/cvmx-pko.c
index b1b0a8a985d9..6fd5c3a924e5 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-pko.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-pko.c
@@ -208,7 +208,9 @@ void cvmx_pko_initialize_global(void)
 	 */
 	if (OCTEON_IS_MODEL(OCTEON_CN38XX) || OCTEON_IS_MODEL(OCTEON_CN58XX)
 	    || OCTEON_IS_MODEL(OCTEON_CN56XX)
-	    || OCTEON_IS_MODEL(OCTEON_CN52XX)) {
+	    || OCTEON_IS_MODEL(OCTEON_CN52XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN63XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN66XX)) {
 		/*
 		 * This runs before the interfaces are probed, so their
 		 * port counts are still zero here. The queue numbers come
-- 
2.53.0

