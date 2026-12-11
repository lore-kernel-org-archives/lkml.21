Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985394;
	b=Lm6qdcVh6WoCoNj2eT678VldbFqieVfATbxXf0XTF8qiW57QFgMDG7YFmOEUm/gEfAZY
	 XrnADmxXaCkWXEDcTYMzId7LvSGZR+tl7+305Ez1nPqfANQCmQkFwNqkxsKPRWrt3kDyP
	 W/CNUroFsd7Lyt9BV3DxA8OjacYT4OHFoHiVxtXk2UQ1pp0RXNYoEQlqOr4x/wPNCM8QR
	 nRb7YtE2xu2M5i+Y2ddDoEonK+/UQx20O2sN5imHH3y+H+lvteYRX2TsDuYTtdWfM4+FN
	 Htw5yF1ns4lGhxXh9IGrgdkwHxpoOGmwpNH8lllAu3Bd3MZZJvvakdTvoH2EivYcrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xIkrw37AO6X4i9L1cWHhFvVKC6pdjLKgzl1HqoFk9dw=;
	b=wYj5ff81OsUSVnSx8OmUlHQXliIxwKHyUnFb9OfEB0ENd+2JJFN9ASYxY+B4/lz70Coo
	 kSadPLCcEKhPr7xOuR/gXmkvMCLDVsC5IKRaljD17Za7f7Y6QkJgudR7oplbYkkeSOEat
	 8icaaFPDKFud9jl0ymuZUpN8R7HYS29288+yZxN08EIVqi3KDtgj0wCAxhqvs5PO/XMSh
	 xJfABOy3AbjczDbOuaYRZBxjfQQJVR3ApsT+lrfuCYWPJ6zfZkjsRLvG9kcpussIbduYb
	 8q38hPnGydSsuGKmNuwa9QzZ9Q0zawsaNLNKOSyYIqwn4v/16VEXEZ9wCL1wNRFj40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be3ciUMw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94769606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94769606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be3ciUMw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so6250605e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985393; x=1797590193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIkrw37AO6X4i9L1cWHhFvVKC6pdjLKgzl1HqoFk9dw=;
        b=be3ciUMwm6fdIa3rI7St90caARZfQvzEr7vF5N+gGMpkUD35gSqD4k/aDmLdpFe6J4
         JD7VlLAIEdeGHTck/xZfWyj8Jygdd/GxwBw67xSbU0EUim2c5xJIlCLAlZ+AoKgPrvEL
         u32cb1kyrsqnMymSMIJZX99EDMuz4AOOXXUXJ/KUAwWjdWew2CmAyH5qVaILjQ6TXgXT
         XY0vPrg728CByekPMo3S1T8F86YF8ZQT5LKWH0OO8YaC8Oe7Obc0x/AusflM5Z3O770V
         v3I/XDb6/IOBrnlXzF9NekZmsKoWliyfvl74SMYZh1kjxouk5YDDyouO0VY0Kx4D0St7
         fqOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985393; x=1797590193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xIkrw37AO6X4i9L1cWHhFvVKC6pdjLKgzl1HqoFk9dw=;
        b=UXeVxYKgjvLiDrtnV79AGbMkYMlaru8dBam0xg/9QP+cBJiZ/1YBgaaIwauEWLXqA8
         8k0A9GoN4lDgJitqVLnM5tzbGyCgIo1ft7SuvOyRm07VAUnuNP7BR9DYNPE6Nb6uHqLq
         DAzxSQS1D6pZiTunMfs4k5NMQNsVP8vQihRY5g8Q0spKvxmPUuxcyXVu0qxU8D/J4DQc
         fnKUo5eY0wAOxWA8GoJSOdgPsLDiVpz2Pf8U0zgN8GeZFWCg4JEgfRxbinlXmtnT3RO2
         yZIz5LKiJFkh/XRThs0TG2/dcUATARkd73/TmI8Mv0YGVXByRi8eis233ynE1ZuXTaro
         4LIw==
X-Forwarded-Encrypted: i=1; AL+hErHEFKFD/BzCGnwU5r3rTgs/35wtJCWRDq11ydwFcqhBb9xko/J8cXUoG0W3O5ypdEYWnvJvuvOfz9tpw/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RnihhGQ6RZVId+4ZckGGtPI+7Uh1i6+XcYkN7zXOyruACM9yk
	j1G7wh6YsNFIpcqGeLFYZ+LXKI3xUjJRy+wrWB7p3cRiOnXoxML+2CCjOqWYdwz8Vcs=
X-Gm-Gg: AZFdTZf3FWPz/4UgXF9fiUXFKTSN+/2V5B7VBX2cZYDlwAz8itIJ9hE9dgrrYM8zkFh
	lwTMV4D/ywnIUwCyjulXgqn7vsFdnN8sxLxpkScU5NQ0kgriYcPATfsB/n3FvU+oiH5VWicGSAd
	omcDO0vLHi1bwLwfkcxkb+yX3UJte8izaW+ctt+MMyP3LPTjFktpGem9ThK5W+6Z2V9STgQrkYX
	nscHEPEBI6GipiTBT6L+La7XcUma0650OjCI5kUElzCTB/DeIz3d9LYJpcjM+eFkYVzF69zs9Qs
	azKJ3wfsJwgUqiTxvayefzIgZ6zAl0mcs5Q94x8yIGBjBOzBlh/lALphXljjJSbOjbAkh1BCDSJ
	Wo1lWPprU/n9vfFQnQe/+BUsej0iturqeofe/YyeBZdOw25z3ah3htNCSApY8zQW2Gnl0qRlBbD
	sPauy3Y4t4wruI0T2mKzthCA7xeJ02B++geRTp8Dxk8Nv+5UvIM4HglivxvEKwHRNTuoF99h2rv
	b8ifBEda4MkXNUeRKMDC1+nqge9/0Xz69aARgAkQ0j9Cz5MIge4ziuS3o6CM2s13J+RVabs88tL
	d57zYs55tbDpqnjifbpFOH8tRRPJSb+0aUZX/lApY+Jxi0IgsP0=
X-Received: by 2002:a05:600c:1d9c:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc27a200e0mr42276835e9.15.1796985392915;
        Fri, 11 Dec 2026 02:36:32 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:32 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
Date: Fri, 11 Dec 2026 11:36:28 +0100
Message-ID: <20261211103629.353092-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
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

The FS35ND01G-S1Y2 has no QE bit. In the datasheet (Rev 1.4,
figure 3-26b), bit 0 of the configuration register (B0h) is reserved.
Section 2.1.3 says that the quad commands need a QE bit, but no
register has one.

The quad commands are disabled only by WP-E in the protection
register (A0h), see note 10 of table 4. The core leaves WP-E at 0,
so the quad commands work with no setup.

The FS35ND02G-S3Y2, the 2 Gbit part of the same family, was tested in
quad mode without setting any QE bit: the 6Bh and EBh reads work with
bit 0 of B0h left clear.

With SPINAND_HAS_QE_BIT, the core sets the reserved bit when it picks
a quad op. Drop the flag.

Link: https://datasheet.lcsc.com/datasheet/pdf/675207bf902e7778b52e6f0f18fb2d89.pdf?productCode=C719495
Fixes: b239bcea9269 ("mtd: spinand: foresee: Add support for FS35ND01G-S1Y2")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mtd/nand/spi/foresee.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index c12591395a300..b06e3b15fd198 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -140,7 +140,7 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
 					      &write_cache_variants,
 					      &update_cache_variants),
-		     SPINAND_HAS_QE_BIT, SPINAND_ECCINFO(NULL, NULL)),
+		     0, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
-- 
2.53.0

