Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790114;
	b=icEUctkvsY+zaJIiWEAVx/NcaxylPrwe7vVzgMD4Dic2zA1V795Vp6M2ZQsAKnCXLfim
	 Y/pqolZE8Jfi3FWQthhlKUZB3GcVEo82mRVCOReD50oNWZJSYbwJgUQkIECfcLcgkF8Ri
	 FIwo2XjSghyv5l3dzcupMEIpky7ok3yU1QxA8DSSNooQ/CF1iaCZLeqafC0qXWS3ZyA9J
	 yyTKk/wrl+qR+gd1u4kXI/y3r3wYluDufa8TxGLV0CsmokflBHx1qmddGrluaF9bxCxtX
	 9H8UKOoMid0p1QltML5lOUrHH1qe55ps97ZEbw+m+SWS+EebxAv2EzUq5QJoKsxBq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4wLx047Af0AOW0Zfa31LjYMbl0IRcSqtNw48g4bIRyw=;
	b=BoNxSNNK/V1MRgINc/YeullSh4mpoPbaD5YEASKqiD68tOAp6R8DzBkkACeWyM0EoYaX
	 U/O0g6WG2aOpZrJ5KjDcOJPHQmq18rF33Y5/znEEdf86Wq5ICaTyUbe0w08MmArxnA9ET
	 /w5tNIcOVwLohVjdvVYz7QO4WUS/KstBh2bnmxBxQc04oLprrMcax04TrNcYsanaCCotl
	 NKKG9zsIl82bMgmnzQFY7eOazN+9UPrUbNl386LN+oGtAZaRPg4eDlWSryuPjfDW/AgHF
	 MdaSdBKHSCJ1SzqNsduPlk6m4CgHi+RVk/9W10IqBWqLHX9WKfUfUhW+NYdki0L6ptQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNnnQslA;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD96A606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD96A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNnnQslA
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bec6810a57so77639921fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790112; x=1799394912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wLx047Af0AOW0Zfa31LjYMbl0IRcSqtNw48g4bIRyw=;
        b=mNnnQslAU4U9aXPRbAvpPxwwGEbxBJkl7a8jpLjwV9cMrzE/AjnurHvx9fg3cnDtx7
         IwOYnl4Uz1EacckqTREf3PMxztAVvCIdibFagJf2TfRX75IsqOUTXFDnjIY+pBfhrIhz
         4nfd5fxgX7kcwiNW1tHZUBsLGsHgsBnSPQ4pX7kAk6J2Qew6xZ1i/nPGgXNbp2RAUL9f
         km1koXV5sbKM7OgxMWf3xoCplI9UL+9bXWof7Ywr8BXmu/W7LvGcGCP4WmbO7uinGSsi
         25tfEIkKlP1fUruFN73cyU392i+8Tp2b6DaaA6N2ClLSVUtLjCjhb3oiCZRYcjYrepbz
         2T9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790112; x=1799394912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4wLx047Af0AOW0Zfa31LjYMbl0IRcSqtNw48g4bIRyw=;
        b=rkP1GBeY2WnbF6VMXp5Nw1Sg80bMj9wpdsYS3kv0jIvAmN9o6fP3YgruvdppYxJ3aJ
         kUENTSBaHYdNPAYDIgSHOeEfliCXV5QgeKrPju6OW/lbzhHFfd49rOqzmmRVU2C5PEVJ
         +CEtbMt637DOTAHk4bN6zkpsKKnVhLsq4p7BkFBu4vki8LiRR2YBYfwf5BeyKvhYui9j
         qNRAVmaRYSOq/Drc1nuDKeWTelIPGPyB0KuFCG5xZKICsNHW5fY7VmZmEbUhOO8fzEeh
         1FmCjSNoqG7Pdk9XRPQi1Zun/RocyWYyQjJnRoywL0F+364lw72vOBtLUzoW1CsjkpiP
         xzRA==
X-Forwarded-Encrypted: i=1; AL+hErFWdSq7vzk4DsXM0CE3PhVqfCzE/C9BEgT5DuyiiB6e9vkg+34goEkNgZu+pGjl/WyJyEt+8Lk377cQCzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMwSN2+EGDogISOLhaLiXl+KsFF8LQ0eaoWfw7UGNrzUu4KNjF
	AKUH2WntCbZ3wJ1KEcS9cDEut80aJBBKNzukl1cIgSi9VvGHuDTuaRQGw3RZBryWqUPIAA==
X-Gm-Gg: AZFdTZcvMFz3lVayAO7djVmclzzgk8tHXR4NTjffpdlbLQcdUjkMt+t96t/GIqmflVC
	4L1SyY39oKABvHzdEkqynyv8fNLFwx4Q2OzUgh8rdokgoTiOGoy8aMqQEiHBFdKa2iWi1sSTIrB
	gO1MW1Q5lvrAzZVgi7w8/zoBFEpwWuJOtK43jZnuzz7h7xb9kCqRaihzhV1D/57IF5UJDYjw6bV
	dJYW2aMdHWJldKXriHp+4pc5IFg23/rUMaMriSzJdj+fp3XrENLolRexr7KsqRoK7VEVST9PBj7
	hD41UjKD9HirjdszGETafqMdnmT9UClOKUEKAhQsJQ2SinaZICYlYKZYWLKEj9uAUbvwQ7V1J6J
	eO9jYg/cLMuiZzv2wPyycdeMnLCSOX/V7erqRONMqb3uE8yYy+M8Kyk1GBiOifta3dicmJH9497
	O4Zk73NuOI6qOpz0XgmHRJbd4jGPJRhfJuI6QY1sv4TBc9ZLv8V5lBb9NN2SuRXifQDKT/PK6Va
	8I00pXWkUdvK2g97RJq/WCXo5ez5E6w/2uY5qtSY+hUoXx0KPT0Up+Mx+Fr3NvW+KU2KBsHekRH
	mb2AszroWJiv0jQWy+v3PFjcVy6pR7NcTeS2O8YpEHFTod4Zvqo=
X-Received: by 2002:a05:651c:a148:b0:3c4:fae4:8bc0 with SMTP id 38308e7fff4ca-3ce71f3a032mr12640481fa.25.1798790111859;
        Thu, 31 Dec 2026 23:55:11 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:11 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] regulator: hi6421v600: return invalid mode on read error
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.88-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.88-1-liu1298662399@gmail.com>
References: <20270101074555.88-1-liu1298662399@gmail.com>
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

Hi6421v600 get_mode() tests an uninitialized value when its
SPMI-backed regmap read fails, and can report NORMAL or IDLE as a
known mode. The callback dates to the original staging driver; later
access helpers made read errors visible but left this check missing.

Return REGULATOR_MODE_INVALID on read errors for LDOs with an ECO
mode bit. LDO3, LDO33 and LDO34 lack that bit and always report
NORMAL, so avoid the read for them.

AI helped review and draft the changes. QEMU injected a failed LDO4
read; no Hi6421v600 hardware was tested.

Fixes: 42f24d9d446a ("staging: regulator: add a regulator driver for HiSilicon 6421v600 SPMI PMIC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/regulator/hi6421v600-regulator.c b/drivers/regulator/hi6421v600-regulator.c
index 52abea0b6c20..3332321d2d03 100644
--- a/drivers/regulator/hi6421v600-regulator.c
+++ b/drivers/regulator/hi6421v600-regulator.c
@@ -122,7 +122,11 @@ static unsigned int hi6421_spmi_regulator_get_mode(struct regulator_dev *rdev)
 	unsigned int reg_val;
 
 	sreg = container_of_const(rdev->desc, struct hi6421_spmi_reg_info, desc);
-	regmap_read(rdev->regmap, rdev->desc->enable_reg, &reg_val);
+	if (!sreg->eco_mode_mask)
+		return REGULATOR_MODE_NORMAL;
+
+	if (regmap_read(rdev->regmap, rdev->desc->enable_reg, &reg_val))
+		return REGULATOR_MODE_INVALID;
 
 	if (reg_val & sreg->eco_mode_mask)
 		return REGULATOR_MODE_IDLE;

