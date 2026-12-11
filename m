Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949425;
	b=iewTJpmXAKyjRk7n0f/nvLwTXjIDFZxGC8q4P9aeShoTtFD6y4R8Hb4FjAGlkKO/LJ1B
	 pPgGZroQIuhcUDBI+xRi0r0GhdxY+lgusP0VuaT19MrSDQPN0CqN0EoM+4g/FDaiY+Gj5
	 O0KVQdb4Wi5YzZcmDQ2UtfHHAhYVtmMXKR7YsWXPmoZ8yC4N2cLZ2Fyif83fYXDgUI/S2
	 PRl/JO+2kZj6Pu+k/eYU7R0Od7Q/j1ZRQC61OBj+xijXQpEbnqdvWKPLxnhC5Mfip11Hv
	 Rgu50qiV187zFZXCsqUEnNsOoB1UZwd42+VWYCgp34qj506U7OpR1XQbTl6erYolsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HkGcgbfyD41WFa1dIPT+CXurncnLhst/3f9XCG5aK4w=;
	b=O9dg5vmiUf9C0mg3BP+uLunqO8BP7TrgLxG6Me1tKNYCLYNl1jivWMMdveywgwC5DOUV
	 DcYEfAAVhcyVKKNE2xg4cx36n4wiDJ7E6t7SV1OFy0iVbl5pp3KzGkKGKopqxuXP2AzGC
	 Hi0mQI7/koDNYwodD9Kni8wVRP4J2LsUpN/KDbcaCLsV4hkWlaKRbJZmQ9ujmNjpa8NKd
	 oTjyTqMgkFoIWekcF5VIV65CpDxboW1Sz4p+9sIbQWENm6HfDenVO2QctPYn6ZlxLzLbA
	 p3dvdkosFfZAAHst4qLPUDmZEBZMuHWRPgO5YCnZOzbg93Pi3ubI5FqVLRIoqL7gFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEsgLJ7+;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BA4606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEsgLJ7+
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso167315a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949425; x=1797554225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkGcgbfyD41WFa1dIPT+CXurncnLhst/3f9XCG5aK4w=;
        b=SEsgLJ7+OBHZmxw3atMiWpr2WqIuhPeO5UIVGyxx+oot+rChHDwJ8ezx4R5+ai1M+W
         OtIJe64Yjf+N4gVhZspceES9gRtmiaBx5Xu0WGCNz1ovTQOl6JNhdYJWm9paUXkOX0ZQ
         1NPzy6vo3moqN0NCeY33yeWHa5JHBBmQxHC+dF9//1CqTsAf6gwdoynC/QnsPVg4PmoJ
         ivVVed8XL16qoYibKJyuE7bzhsK4hv8WGjVDSnvVwQQQ+Azj+x6+AMfOLnE+SYAJSGl3
         mwUKBB2pk9yuF4eTfFlv/+1wM4QqSSBw2asB0EPzqie/vuAc5jqclPogV1nrB61d/Zno
         s5Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949425; x=1797554225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HkGcgbfyD41WFa1dIPT+CXurncnLhst/3f9XCG5aK4w=;
        b=HxwSYT/0kb5YNpNghBlsB3biIms0nIIP1bpsKbMOM9t+gcbmX3p49rYhStwGyIxf4A
         g+3MS0qI/CJKhssJpB0581/Sq23P80HbDtJYfG4703D8j09QUd1TC5Wi7ZZWBk606H1z
         6FF32ag6gHhgpq6uB5c4u4ct2h8qwBEtQZ2c+xtu/ChU9FH/vhDESOsOCr043bxeve8P
         y0J+hmA+FIk38zk7fZYLdXg0Enc3DJQyt1napTHX+U9PqRuuXG+smfQgJCglAcHEe3p6
         yP0Ysinb6La8ZrncCszpZS4UYsQNfhmgNMd83HpZTw+xz/yKeWaXJpFTqHvQUL3vbxOU
         q7pg==
X-Forwarded-Encrypted: i=1; AL+hErFhE3emy8KNhAh5/XTGjI7FQw7erJCqMI8gp04EUPDb+yVRK2rDF4zyOThm6Qu22VKVSMpZdfSDTsqy438=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgHwqeAtlhMf9tB0SdCtfnef8+rT0gGPSf436kWnjriFo9oOUz
	aK5vMKYTp+9Dfu1r2acrfM1+4nSH9LNGzWHcorvTg0cHdGJkio8XSHJI
X-Gm-Gg: AZFdTZcCvyXxXSdXcOd+Julji4ATabjm+dEmpGiUeOJzb5bXZsAdOB3VjAxMwimN62Q
	bQX2Zl57+xSJZe9waLh6h1AsU9IDAo7NA5Wc7FsPy4iPEChalwqAyctQ87zXexhPs8PyzTLuRp7
	g3Xjdj3ktWunermDQ+ow8SqYX/+2mgusgq3vgDMPnPuuyKojyfn/54Ly33cN7swGT5JB5DRwEHF
	KnFc8fRCnHhtE6LfJhrezB61BXofYiSjbSAFKJ6CWRxgsW4Ssv1y9VRRaGeWOB3cdPrEADCN+aq
	ydvxtykL32O7Q9MTBJsYXpHe0nsJ0JtwlNImLCCmxKBJkdywqSUh/8jmCpkHO6EtFSd8DX4qnjz
	Umo9sYQI0bxdY68T6U1hJ8BWWELKnolEnCeYxoKCxyrNWnVswP2gDrr7BWxmFQ5RoQfPENYJF+b
	AKmrjYDNbxcB6QmbnQ8dQ+zDllm8aztZZHXQl+iiLm6GzBU6/uQETziDW/BIC86jwi5zkmQXejY
	KNACs4VQaCPZIo55/00U4ta+O6OMMAh12PUgUC+I1P/B1KwNT+63QCjbdebA2Hw24Zr11DuXwLb
	Mlv3sMx27hL1jG6XhwhgwMw44zffnYYLp+pHwFP1alnUV79cr5bMHg8/XE1AB5///U3ZlpU4+SU
	Af6aihpNEx/UV0AI=
X-Received: by 2002:a17:90b:1805:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8ba1c66b0mr663158a91.1.1796949424537;
        Thu, 10 Dec 2026 16:37:04 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:04 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 2/3] mtd: spi-nor: sfdp: ignore the SCCR multi-chip map without an SCCR map
Date: Fri, 11 Dec 2026 08:36:18 +0800
Message-ID: <20261211003619.178630-3-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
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

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). When SFDP lists the multi-chip map but no usable
SCCR map (none, or one shorter than 22 DWORDs, which is rejected and
rolled back), vreg_offset is still NULL, devm_krealloc() allocates it
without zeroing, and entry 0 is never written. The Spansion fixups then
use it as the die 0 register address; their check
(!n_dice || !vreg_offset) does not catch it.

Reject the multi-chip map in that case, so it is dropped like any other
bad optional table. Tables that list the multi-chip map before the SCCR
map already lost the multi-chip offsets before this patch, because the
SCCR parse resets n_dice; that is unchanged.

This relies on the previous patch: with a table that lists the
multi-chip map before the SCCR map, the multi-chip map is now dropped
and vreg_offset ends up with one entry, which the 2 Gb override would
otherwise read past.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee..6755496eb 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1422,6 +1422,14 @@ static int spi_nor_parse_sccr_mc(struct spi_nor *nor,
 	size_t len;
 	int ret;
 
+	/*
+	 * The table only describes the additional dice. Die 0 comes from the
+	 * SCCR map, so without a parsed SCCR map vreg_offset[0] would be left
+	 * uninitialised.
+	 */
+	if (!params->n_dice || !params->vreg_offset)
+		return -EINVAL;
+
 	len = sccr_mc_header->length * sizeof(*dwords);
 	dwords = kmalloc(len, GFP_KERNEL);
 	if (!dwords)
-- 
2.53.0

