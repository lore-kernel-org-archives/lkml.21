Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147492;
	b=xTbCwRnV0R+c3/Gr1qSXFBV2FhGxRaUbGT9jLO5UpGXoGL9nOx4cjwHTIZCBe3qjBN6n
	 gk4HTZC/JldI5eNnu0cjnxnn25bHfUvBAD+Wu64JRPfMtx4uiF5Wkl8hEbGIA3TAru4eM
	 oDT1XEHmCODD4DNHPJT6myG/5aF3gNN7GUeEEr+iUUHfJoMAuImRBAoeTkjnMxmqD8rwX
	 VViDBJOKXjgQUPJvVLdrgnR7afkshFj70J4eqhZUDayBNjh6mt6uMlkt+JWzmBhiutW+g
	 SnlVnYtjYKOnrO/YI0S+wEFl4MQPIuiqtcL976Yx/lMkYeH5udNwYzHl/IQlQdNS1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147492;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=LoOcghS/lmKF4CTpBJboJdRhTb6FMLieU39beppyPR8=;
	b=IxwwK3V3qUBBfJ2npEhWeK6OrsgMTn3XCNoZo/BFx01e+LvEHiUxdY2oPIVYVQT+fojv
	 7qWCwbzFBXn0T1SAeEm9vhpxtpyBWSvSNmr23XY/3CVPFVr4unYFcb2p/1JxK8CugZZq4
	 j7LjLUVebtkwddPp+04jIY4NzSmTQN8AlXCk5diKvnb5WfO72IThO0Ap8ppDW2kTyRijm
	 U+K5GBj0ikhNRlX551eS6dJjg/aeseNreBaeGZYWNu/iaV00z7jPD3aHnJSM6eMaG3QCO
	 pxGQoxfdQk6XhhBuoWxpUq7zbphHvy8pwrYzvqqEs9qC74HIpLF6sgCgCYbyzKb7s1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VgAtxuw7;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C122606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C122606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VgAtxuw7
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cded697ba49so2036403a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:51:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147491; x=1796752291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LoOcghS/lmKF4CTpBJboJdRhTb6FMLieU39beppyPR8=;
        b=uvpRG5c9bULYkPsLEByrg8xvoEEA2zlNTDSfsqA/wKtI5T23gyoUP+QLIVji155/gB
         yb/sEPp7Qahaz2laompP9aVkGWStZd/dppEcFepMlLVYZE4J33OoTrI4nysVA4ehaSwL
         6GfAjoM1mjfj2mfNjaqKj//hZSwHV1IUPp7H8u/fpajsbVoCxyMSULXkgQSgrDoTFX1N
         exJBJbSJACcBxSWd4HCxkQhC0mipSAqLO6ZOcfBCzEJKGJe3pGrQdbTjOfW3i3wwG1GE
         q9EY/pvAhomm/xGuJwk2JXiyjUY08qxGvHdYGrk1hRtltMKPs6yy1oRaXh5zN0vDliiv
         2T7A==
X-Forwarded-Encrypted: i=1; AL+hErGwdoWTHsl1+Cl85rQaelCrWO7q07ZAS/46NWStuvJX3Xf1e7oqN/eyUjT3c4eFYnjd+jksGN8vj9QXa8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZtHAAsKAnqJR7F0KMqsmw0hbKsIPI2vRKIHtEXrhCxKdLvhLR
	dplCW5RZPM2spEda8p6J6DH73fpxeLYxNOS1IsQXIGFCoePRCfHxiA7Xe8DFaUgYZxyPVs7nWn3
	dTV62L6LB61HUXCN2ISsU1QEc2P4T90chFBfKPOWOLe3BskGB9XzqZySUWldkQoCwLaTpAsqmVO
	jx+7sojm1dt4XGiipePUqNwrV4+wQmPNDjRAqwL8bLLmle+JBxbFQurWcR5jdFAx2P3qtm3q/DP
	Xu4HNxFkV8CI0KweTZol4a5
X-Gm-Gg: AZFdTZc/P7mKrbH9AQCwhk5ZlICc9ii9MOfBfgJYkXYQO/YlSeZ8QElnaArYeY0RtH4
	SK9PFZ8byNntFfnCRvaeDVxzzej7yw3kVhDU8poxogGPuqOVj7/mEIDQ1xAC8Dx8rLrFpP0hZqB
	26RFF8A9Do8UOgwnxR2rqi/EhalMFhoSzM5fnguoF3c6iw3WTOjiDT5F7T9bkTvixSurkPCK5Xt
	M7dQFz7wjBRTrvUt0TKGK1B+lyGVsmKkG/s5gjfNaUsRbu1BLJ24w9MEFwrzrinE+wIJI/Aol/+
	EzvzmexU48fPh0VE4DW19pfvFu/Nn0IftcAR113tfS5Qk42M5DVaj04BzPVv3EBtsJAZWuX7ns9
	M7lWoR7idAPjHYeIafgmt1XYJuqymLeQdn+IxlpeMoroMqwY15LGXkPfQg+UCbRcIjQva3lht/Q
	iIH2rB+V7IpshOKL/sGqMRpdRljLwPRZBTVP70EDi9sao=
X-Received: by 2002:a17:90a:e7d0:b0:3b4:127a:2bbd with SMTP id 98e67ed59e1d1-3b41c8dc6e2mr36617796a91.10.1796147490610;
        Tue, 01 Dec 2026 09:51:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm23473431a91.8.2026.12.01.09.51.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:51:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so1031331285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147488; x=1796752288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LoOcghS/lmKF4CTpBJboJdRhTb6FMLieU39beppyPR8=;
        b=VgAtxuw7iljgd1G0iPrNC+HJt8zDY2bn6JFS1YgiEUL7hDpPhFtB9K6OnlFVFEHGI/
         8h7gvos/28Cj3bfN1/n0LSbdtST9N/nwAnF6GmX1IoJuRkmAjaT0SLu3/Rae5zxjiyRf
         LY33toi9A9BgIXriAqZJBDBZhYd/+XmworXuI=
X-Forwarded-Encrypted: i=1; AL+hErEH9PDE2zIs4s6wHK2Ea+YbD2IRYInvkgmZugXawKsrku2YX35qm1EGQJa3LWLeWCm3YWqrLgdL6pqJWQk=@vger.kernel.org
X-Received: by 2002:a05:620a:f0f:b0:949:57b4:388b with SMTP id af79cd13be357-949bab0eb6cmr7414563085a.41.1796147488315;
        Tue, 01 Dec 2026 09:51:28 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:949:57b4:388b with SMTP id af79cd13be357-949bab0eb6cmr7414555685a.41.1796147487707;
        Tue, 01 Dec 2026 09:51:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm2913344985a.24.2026.12.01.09.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:51:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
Date: Tue,  1 Dec 2026 09:51:20 -0800
Message-Id: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: David Regan <david.regan@broadcom.com>

Add support for the FM25S01, identified by device ID 0xa1. It has the
same manufacturer ID, read/write/update cache variants, 1 Gbit array
organization and 1 bit/512 bytes ECC requirement as the already
supported FM25S01A, but has a 128 byte OOB area per page instead of 64
bytes.

Unlike FM25S01A it exposes an ECC OOB region (64/64 split with the ECC
bytes in the upper half). This is the same layout as FM25G01B, so reuse
fm25g01b_ooblayout.

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:

- re-use fm25g01b_ooblayout rather than create a new one
- update commit message description to be more specific about the
  device's geometry

 drivers/mtd/nand/spi/fmsh.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
index 6352e9c9e502..a2bdf3a44503 100644
--- a/drivers/mtd/nand/spi/fmsh.c
+++ b/drivers/mtd/nand/spi/fmsh.c
@@ -216,6 +216,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&fm25g01b_ooblayout,
 				     fm25g01b_ecc_get_status)),
+	SPINAND_INFO("FM25S01",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(1, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0,
+		     SPINAND_ECCINFO(&fm25g01b_ooblayout, NULL)),
 	SPINAND_INFO("FM25S01A",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
 		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
-- 
2.34.1

