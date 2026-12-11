Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949428;
	b=qB2F08VIXFk1QjSlj72fQQirC2r6GJRj9KMznWohOgR2aHZl5+NNiaKyskGuv+Vk5QF9
	 mXxMYiAZZdd4JcRJXN3+cYovKkG+H4tvUNSqNyXwqfZORZMv7QXJ6ZrQznqlgvAX7RcZR
	 cd2z6nKME/OriGstn7xLIl5gJlz3PcomJps0jp6kFFBoJjc78k188zsY54txn3w3quvCf
	 GhoO1sCvYhG6QjvAFn/Y7dAtqZrg0q73n3Ig2FEdj7DmbIvfO0L5ei2LMUIIQTM8ZM+xG
	 G6j4nrf6MHKoXCKkeomi9EfoJvroz6dFYSsfadEKb4c+fNndWlgEcDg9ke3/8rxEyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dK6ZZLw9oKCoDbF6aPCy3o7bYVbcknaJWPraVl5xagM=;
	b=M7c8TFwC9t+AYFR3/g1wR/b2OYtEptgStgaljQ7uxr69Bc/P/ZxofbOzckKOXzgi7HQA
	 AQBlwHeZdpnYgEUZGmExYP7xXmdi1TsxPUW0vSsSM2q8aocjfd1VVWAOh+E+blAP4mHzM
	 xLn+AK3qcDLLNnHBF2NZrTOtHy3Psn9snM0dPEiNbOCUVXOalp/56JUeGRxql5B/4brpm
	 +m0mbbFjK/6wgr7vHe0JO/5WdSixuTq5K0ieWpRV+CCglG3XgUr+Jz78u43i2FwRGp/+g
	 +xkuqiMXvS8/mDLd+C7TF69Fl7suPbWaqWWfm0Wd+08t8FL1SE213LRJw8GFmN7g/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egeLrsBj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34AC606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34AC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egeLrsBj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so36459b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949427; x=1797554227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dK6ZZLw9oKCoDbF6aPCy3o7bYVbcknaJWPraVl5xagM=;
        b=egeLrsBjdadrpN+s+Bp34JuqUQ6Cv2GsLTKTm1/3L/wPm9reFuaQW+38xGbAErbfKY
         x+9rxZrwCelK/ulWl7kS+F4ngzDLt2yqtw7CljpszpbK6r9dERT7ZLpUFYwZ0a5hS3Wj
         vTKT2eokLFFS2/PL0/GPb4IQZ1eikfZKnC3CX7656FlqB81QOfvW78+y07lJL6M4mCN/
         M5zs0iDwkFJmVmhq6kmo8/H3ejEdbTdKItBHbihlMMZd0P6AOAlI9hFxUp/l1m4EA9x+
         NbmJx3FaNzM8IkrE89ThfhJKcgYTCI9n2+wzMeFc1tNEltRDVtYqxns4EwPxDdpmGnMm
         /gZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949427; x=1797554227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dK6ZZLw9oKCoDbF6aPCy3o7bYVbcknaJWPraVl5xagM=;
        b=E15HBqAMx8LMx/1syEXorpr+JPUVshTwOb3GNO2IJ54+PyKaBxzIjeVJMyLVOXh3+a
         /D0SSgXr9LmqhT1bi/3+8tgf/1LcDkp3q5mF8+Za17EGUQSmXOqA+KudGlYzTsZ74YLE
         ZdhIuHcVeDaCZW2tV4kXGYvvzY2t87qXe24mice0hsowgFrgGh4Z7iPiedfw00/i+bK8
         xtGGNF/baEvG0i/a4sBO3RecyUAruMPdEROr2d4kFwc7pEHNWVlxAopah0rbT2c0ZBtl
         +TNmCs3Osyzpbvq1CVZZOZtcDgoykqmKyAoKWea0Ezf+6+tTWRN6jLViznREH4g70DZs
         wu6Q==
X-Forwarded-Encrypted: i=1; AL+hErGHMeuBkv/BTZsUKgqXWCAKgl+iRARyQMsI/c42kqeaB6cs3d8GWnwi/rs8X5oVCY1GEaiPqoilhu3mMTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI9ZGqlpkn+6oP8C+3DLKYN45jfC9i4pHKLCz/cTIu4uPp2i6E
	11LFTstZKytysENkRIwvCIzwFKr3XBT9lXzoEPg5riGr/x2Cg9RpaGW7
X-Gm-Gg: AZFdTZeURREWA5a2CMjfddbKmbfQx4Z+Kcth24A4yURP42SUF215CUKpbpY7gxxLOeH
	VHsNwsvtEy1TQQahqa89Qxz/+HC4WpbsgvovXSNV6O+VX8TnVTVHpHL1pXrrsCq6Dz/2l4r8Cd4
	8hKphV4Wl9uWQG6u8HEs/TMwWdvJmsQprKnzCqNb8xMgCu2zkl9FTaUKjvXFqz4m4iW2otEDc0/
	VEmG6EwJ1Jmz6+kiio9RI8HXfbtasVUqcfZvWfoBSqUpgJT4j8fMaePCKLWY+WcmHAC3kskY0ue
	OLoc9b74XEn9LuQIKeBwGRqlZmdJoPI4xZ50TBXn1cnUP8RIL8cZ6uY1hUEgG3U4UeqHMJPJYwJ
	1/QyleV9Y7uZiZVUrj0dQOl6oBcrNC8bkCBX6WvykH/TKC3Ksvll5h1Y6F0vLCeeGDPIqmmD1kt
	BmlKYjggJxX0J2aQV0+XYAQxRGVql7EbLj5+mji+r8O7X5wEnV0hW+URjT5rFkJ2tMR7Fq5hM34
	WC3U/LMv9I3siclnKlDXu4EtpKO8qQNExTBXjKGdTODz6BrFm0W9npCfBmmRdqDTlGddnYQOl9G
	WkS+TZFA37zbihvkke0EZkS4b9IAoIK2FWFKp9h/h3aJx0yh61Kvf5YN74uwZvs1FQv82Q==
X-Received: by 2002:a17:90b:2e46:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b8ba85dc07mr615370a91.50.1796949427242;
        Thu, 10 Dec 2026 16:37:07 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:06 -0800 (PST)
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
Subject: [PATCH 3/3] mtd: spi-nor: erase by die only when the dice split the flash evenly
Date: Fri, 11 Dec 2026 08:36:19 +0800
Message-ID: <20261211003619.178630-4-ericyunlinchiang@gmail.com>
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

spi_nor_erase() uses die erase when the request covers the whole flash,
or when addr and len are multiples of die_size, tested with the mask
die_size - 1. die_size is mtd->size / n_dice. The size comes from the
BFPT density and the die count from the SCCR multi-chip map or a vendor
fixup, and nothing checks that they give equal, power-of-two dice. When
they do not:

- the mask test accepts requests that are not die aligned. With three
  dice on a 128 MiB flash (die_size 0x2aaaaaa), a 64 KiB erase at 0
  passes and becomes an erase of the whole first die;
- spi_nor_erase_dice() subtracts die_size until len is zero, which does
  not happen when len is not a multiple of it, so it keeps issuing die
  erases past the end of the flash (in the test it stopped only because
  the fake controller refused further commands). spi_nor_erase_dice()
  takes len as size_t; on 32-bit builds the subtraction wraps and can
  reach zero: with one die and a 96 MiB density, a 32 MiB erase at 0
  issued 43 whole-chip erases and returned success on ARM32, while on
  x86_64 it ran until the controller refused.

Take the die path only when n_dice divides the size and, for a partial
request, die_size is a power of two. Otherwise fall back to sector
erase. A whole-chip request when n_dice does not divide the size then
uses sector erase too, which is slow, but it only happens with these
tables. All in-tree flash_info sizes are powers of two and the in-tree
vendor die counts divide them, so no supported part changes behaviour.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: 9641423174d0 ("mtd: spi-nor: add erase die (chip) capability")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/core.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index bc9c413df..3396eb014 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -12,6 +12,7 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/log2.h>
 #include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mtd/mtd.h>
@@ -1713,7 +1714,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	struct spi_nor *nor = mtd_to_spi_nor(mtd);
 	u8 n_dice = nor->params->n_dice;
 	bool multi_die_erase = false;
-	u32 addr, len, rem;
+	u32 addr, len, rem, dice_rem;
 	size_t die_size;
 	int ret;
 
@@ -1729,20 +1730,25 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	addr = instr->addr;
 	len = instr->len;
 
-	if (n_dice) {
-		die_size = div_u64(mtd->size, n_dice);
-		if (!(len & (die_size - 1)) && !(addr & (die_size - 1)))
-			multi_die_erase = true;
-	} else {
-		die_size = mtd->size;
-	}
+	/*
+	 * Erasing by die needs the flash to split into n_dice equal parts, and
+	 * the alignment test needs a power-of-two die size. Neither is
+	 * guaranteed: the density and the die count may come from SFDP.
+	 */
+	die_size = mtd->size;
+	dice_rem = 0;
+	if (n_dice)
+		die_size = div_u64_rem(mtd->size, n_dice, &dice_rem);
+	if (!dice_rem && is_power_of_2(die_size) &&
+	    !(len & (die_size - 1)) && !(addr & (die_size - 1)))
+		multi_die_erase = true;
 
 	ret = spi_nor_prep_and_lock_pe(nor, instr->addr, instr->len);
 	if (ret)
 		return ret;
 
 	/* chip (die) erase? */
-	if (len == mtd->size || multi_die_erase) {
+	if ((len == mtd->size && !dice_rem) || multi_die_erase) {
 		ret = spi_nor_erase_dice(nor, addr, len, die_size);
 		if (ret)
 			goto erase_err;
-- 
2.53.0

