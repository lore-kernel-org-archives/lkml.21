Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504085;
	b=VGF5cQEywRy5+MHuMKeutN82ADBhAKU8csrcd4UoidRKOyuiv2LY54/inqeHhN0PK8B1
	 9fYPBuKn54sttHRtLstJmyTIOzfNjRJEDnWa3EanG4OC6wRVN63Bo69yADzwGAxg/hVk9
	 IWfH0UUAkOEjh7IAr9SmJlWd9KWDhlhz7NfQSSJAKVPAoNSz3GvfeC0Zvcmbx/QYI85vh
	 ZogA0IqE1QTLFmsE2FjKet2UdUfSAcaMWytLBosngf/1M/k5jw0EgZblH4P8OBb8tfpDP
	 VyohsYSfOziHl7y8Yg87Un2+UsfHwxpijRVfdRl4bEiVr7uNR7b+HWkegOda13JbZcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504085;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QBzpRroV/ytHFriQNzzTAgusgnYzPwo6HT+6t0I9WoY=;
	b=PwUVLBDkqMNaN7/gR5GvUNzR6D/UVfNBVaFoI3mJ/wpkB3QZ/cUXv5ysUyHsZStZIJjj
	 vx5CiMNeIPtZHjLSrPO5KrmM0mNvUhP0i36cF/XtW0NlL4a+kXU36peHYcJcK+Mdzh4RN
	 XZqPkdvJYi9ucsizzBywiC0/dGEQokGxI9g6PtARzgiDIDNaPzVdUueL2HDgonuBqv/QR
	 qqBPq824zR1bJGgDWBghCDgWn45fjzlFOlmknNkXaeh9X03OPfGrKab10U175UZWtqDHw
	 wVA3z1xJYToSzxwyEn12PNP08jVNc/sXSVq7FzqZcQnQjR7GfxQ12Tl1XJIwqBJRFtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItN8QLOH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE60F606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItN8QLOH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504084;
	b=3XwmUkbfMmmh2L7M4HbWGEfO2aV1U8b4ddl6eQjpZrVB2kADEARDCPAFwUxesSAHJHLz
	 2fqkfy37sSafHkbRb74UKNiS3+QdNUQ6cpstrvMOWkUX6xD5Zn0/TewxUvJYOmshXiU/Q
	 b35Yz71hS09zPdSiXdk+Xd+shto+NpmX35uXw8HfTfjkwf20HCCzUKty/9+86eb1wcCdE
	 D/IDcvZlh0TEPantMCuzANuVnXvfqToRgbgEctk1KqOQZVbCovwKyR4hh8RFamKWnQGTq
	 Y5m8mI5QLzY84N4coVL9K3LFOT8i2r1EkQ9XONCyX/duVqyF7Rmi7/bfgJYPIWeUGbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QBzpRroV/ytHFriQNzzTAgusgnYzPwo6HT+6t0I9WoY=;
	b=AoEGngXKMerO6RLRXYBLLhEEInjxzwqIoB9NhKYzvjpoqTxaeWD8vjLwfDiEbe4cB5n2
	 d5QbBTjMWymBjn+ZAHgqi6kS2XE1si+v9IUiykdVyazomoPZs68aYlNntV/utkjqc0RyC
	 kNaaO2TjMlOAdG+0uMshJexhDEAPENLydLQDnnJ8aylzrspl2QN+DQSiS3EllbLatcfgV
	 +xurWTxJK5FlchHTammgd/RgII1h5NfbTDLYNqLW36V4JzT6gbrks+LIQCU+5cG4Upv6e
	 9oULtpm4gyyXdeQNx1AYG/8RtUhpcg4/QmV9vyQK24WOletL7eMK/I/kf3wB0iZKMrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AA0F1F01566;
	Thu, 17 Dec 2026 10:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504084;
	bh=QBzpRroV/ytHFriQNzzTAgusgnYzPwo6HT+6t0I9WoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ItN8QLOHZyJyMXQZ/2k7fcnI1OxOjsQyXcGnwhlEX9mG12Xi/2Jl9cHK+eX7ORICy
	 heWKx0KMZJTrzxhZ3Iz/GFdVNhZZFr+VLrMx6mwDZVkRofZYgmcA4M6eYxRjwQ6uWT
	 3U7sPyWgAmFFSFoLi0IhxcHustSbyoBqJinOXWOT6X691xvu1q3fE+pCvUWJOP6TAY
	 dXETc4b2WRQoulqVGZcRQ6fkyjUTM5XgW1XJqFA596waFveu7O/ewVmF2PbY1qMAHJ
	 jkLSpinuW3nH8OF5hACHzt1Hzfh8ohXkQ6rKStHtYSt4Qu5J3yOGAJ2tGygc7xiS+w
	 LzvyJ/mNeLjmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B40154BC0;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:40:35 +0800
Subject: [PATCH v2 3/3] mtd: spi-nor: erase by die only when the dice split
 the flash evenly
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
Message-Id: <20261217-b4-spinor-dice-v2-v2-3-c3c9f1ade589@gmail.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: miquel.raynal@bootlin.com, tudor.ambarus@linaro.org, 
 linux-kernel@vger.kernel.org, richard@nod.at, vigneshr@ti.com, 
 linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504050; l=4266;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=izJik2ZOqiXxwGr/4Z19Ha3ub/PEzJXr3aZWIfTSnto=;
 b=KBMs3gXyo6/9mppwc5pQqmEmhto6A8yz0QEx6jmreSxRHVQEd5jvqmoI5DxVGeoHC3QMJ5Fje
 HVU2rzKL3lKDCzULOq3bQG+v1xoIj6UvOe40mojeAk5uTt0fKiqayQZ
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Reply-To: ericyunlinchiang@gmail.com
Content-Transfer-Encoding: 7bit

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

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
erase. Without die information (n_dice is 0) nothing changes: only a
whole-chip request takes the die path, as before. A whole-chip request
when n_dice does not divide the size then uses sector erase too, which
is slow, but it only happens with these tables. So does a die-aligned
partial request when die_size is not a power of two: slower, same
result. All in-tree flash_info sizes are powers of two and the in-tree
vendor die counts divide them, so no supported part changes behaviour.

Found, fixed and tested with an AI coding assistant (Claude); reviewed
and submitted by the author.

Fixes: 9641423174d0 ("mtd: spi-nor: add erase die (chip) capability")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v1 -> v2:
- The die alignment check stays inside if (n_dice), as before the
  series. v1 moved it out, so with no die maps a 4 GiB erase whose u32
  length truncates to 0 took the die path (sashiko-bot). The older u32
  truncation itself is left for a separate patch.
---
 drivers/mtd/spi-nor/core.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index bc9c413df..c932f674a 100644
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
 
@@ -1729,12 +1730,18 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	addr = instr->addr;
 	len = instr->len;
 
+	/*
+	 * Erasing by die needs the flash to split into n_dice equal parts, and
+	 * the alignment test needs a power-of-two die size. Neither is
+	 * guaranteed: the density and the die count may come from SFDP.
+	 */
+	die_size = mtd->size;
+	dice_rem = 0;
 	if (n_dice) {
-		die_size = div_u64(mtd->size, n_dice);
-		if (!(len & (die_size - 1)) && !(addr & (die_size - 1)))
+		die_size = div_u64_rem(mtd->size, n_dice, &dice_rem);
+		if (!dice_rem && is_power_of_2(die_size) &&
+		    !(len & (die_size - 1)) && !(addr & (die_size - 1)))
 			multi_die_erase = true;
-	} else {
-		die_size = mtd->size;
 	}
 
 	ret = spi_nor_prep_and_lock_pe(nor, instr->addr, instr->len);
@@ -1742,7 +1749,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 		return ret;
 
 	/* chip (die) erase? */
-	if (len == mtd->size || multi_die_erase) {
+	if ((len == mtd->size && !dice_rem) || multi_die_erase) {
 		ret = spi_nor_erase_dice(nor, addr, len, die_size);
 		if (ret)
 			goto erase_err;

-- 
2.53.0


