Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985396;
	b=EAqFwFemiRQaa5eMY6VFLz2UqVwycGTTo0CwZeMPLGB6vBQInErivMjCuNWSLVPBLgI+
	 lkQYtFR2ZGVevNX9+Loj85zpXvCzjQY2Dplx5QD4HoCi/sFgbGUpQj9qU+VTyp3b7pc4Q
	 UcQyUOPeSpXtib85+6v+DAp+49UWWtjninqaBZBDSL/1qf3sMCPTGNEFoeMp4wC2mloQk
	 5tG9UgSKAH90KNUu6RorYK/0mqLUAMwahPg7FTCIFKSnUrhCtMKNHfZqe2Fw7uFtgt2Wu
	 NspqRixwXt8+TTdPGolGSWDR80E0NW2eHL+IvAsc6YO0kcFIf1A+04MgliDQc2C4o9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XkbtptRv+8G9nLJ9agM/7ZEIO7mmVXBQTd0GoyjYtGE=;
	b=reH20JSdDgEH1gQF+9jIOGXxYRutvb5kwFCyOZh9ZxtTvqU4EMRc7nE+O2Dwf74XGaY7
	 5fvvJu/fYhRrJF1FAlUQxq4KC87/zBuM2baNpw5uhmblHbCVprHyY9RnBdU+7MQ+h0bDi
	 aojBWJZu90v/wDkfsJohBmrWa/tUW78VEvQTJ2m+8rvsm1u8M+0RKjxfi7QR0Dd0wE4a0
	 eDkoIALg45E1abhrx0I6yHPhjibXrSEquL51IUxNG7FbSEbjvAIifAGyg/7PaCOtyRDBb
	 zVhkTZGHjZMDvDfPZCvaa8Jn7Q2B45TPAx/1bwvld4nQ6Fm0HSR8daapKlP01/3qPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3Y4uHlM;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8340606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8340606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3Y4uHlM
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6455055e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985394; x=1797590194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkbtptRv+8G9nLJ9agM/7ZEIO7mmVXBQTd0GoyjYtGE=;
        b=z3Y4uHlM73rSCp+2Il/Vqi7X3e9q7Ssp/7RwQ2XdIlXxoog6YEpzW6AXhPjMaYFruG
         4yq6XKgf1TzHL+XxPL5TZjdNDMhuz4/KdsI+5kKeKFTcEnKzaLUcLlFSWE3sI+ihxIto
         2IukQoFrAQH4l7CG1tYDIOiZJ69T2ODy5xfnt6e3Ay+BibYdUF3QXv+/xfWCaYyglkU/
         itjAwnh6p7tSdlTh5dosyerNlY9mtKqBhfuBbDHtEvNx6qXE56YvgyPgWKkIdI1/npI1
         65w8Bc0eQxplzgye4FwPVcomj7q6h8Xja6XVDRAGG4vBp3r2sM4mliBjW0VaGtLnb/o8
         QBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985394; x=1797590194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkbtptRv+8G9nLJ9agM/7ZEIO7mmVXBQTd0GoyjYtGE=;
        b=Hs7o1YSn+JTK3fgnIwJb6z52PDS8K1fNaS5XbLk6NbUzRFuUgZgwR7KHComuNFtdgE
         I8XnPBEsTZecVWrLlxeVT1mA0fGCH67IVLtu0B2SKIHz5b81WdRoSeytyWM4hUSlWzTA
         TwuzEink3HKZpwS3F+8eFbR7w7ikBRXz5GlJH3pAsp8v5/opUQyqPdTuDMGygSxoYAI2
         eNdCNT6E5Rx+J0Clc+R1PlPtC9tn6OwOFT962QzsNBEZfIGJHeNcljbzV59RknFkq/vH
         c9PMjpkp2HK4LOmNp7JZuPJUO/RnOKu2PD69dzFNFEWO/dzCAB9MCXZqQnDWaygJ0Fqz
         plzA==
X-Forwarded-Encrypted: i=1; AL+hErHbJ0uWqKYuoW+Eb6VJA+veUCk0lvgUGucA/TrrGhkqUvvdEUSsWvUrD40DYqHtgPA7zkscEUuhktv2mhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HHKvEyctUySZD8rbgmSHaMz/okMnpdE4a5nAuBRvOkwnuXR+j
	t6dZrLXGB/mLXO6meAqbCvDoDfH6IUeLKMw3gIc1+Ce0TMPqR4FW9Nw6
X-Gm-Gg: AZFdTZd3N8o86oQhlxJkhXCH40GlHY6W75yb2+m73RGCMU0LmFVcLslhlKerJ28YCy9
	IbcoxgfMkFmicHaWpSVBBz2880ensls15ndcKktOtXxBxER5nhfbW81f3NzgIf3JdD9UKhx+QyT
	7TZpYDzc3kdgzXWlAdbKF77Rea7NlV9MXJLc1zRjln81oFSLB+q7Xkm2h8WZa6SHR+27sxK2CKS
	9OKoRSvcXE6HPzBGp5yH6vltDVdQx5oI13c1zwwFK1W20NF64SUeCAR06SMqSPlYv6RTE26s+yh
	tBO1HHS3iShloDf2tXlOVh5kfdhQU4TeZeEI9jB7LuSjSPIRld/3qsFNcm4NqoPmLELaY47x9S5
	WvOWqgSXiMINnxaiBS0oaf272Fjmp63wH2AP0S4uEPsneuTk+sIsgU35lxz6MaJf2KmPObbgAw5
	fEzWy6TkmNuKF+grsZI576fgNDlR3TAIpLf3W673SG4b3afcLsUkxxCB1XjQ64Kr44kR+mhFU9f
	2PAgWEfPBFa4FTJnpihSn9axYS6wiBVpI2dtaLH98rkVvM4a7uESdyD0d/+8g84GHdiepuW77fk
	5M0tYSirBksmI6iIVx+23n1yWrnmH3ycZwbPSj9JqUVoHOTbDbA=
X-Received: by 2002:a05:600c:4f07:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bc2d6b6911mr21605525e9.11.1796985394172;
        Fri, 11 Dec 2026 02:36:34 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] mtd: spinand: foresee: Add support for FS35ND02G-S3Y2
Date: Fri, 11 Dec 2026 11:36:29 +0100
Message-ID: <20261211103629.353092-3-angelo.compagnucci@gmail.com>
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

The FS35ND02G-S3Y2 is the 2 Gbit part of the FS35ND01G-S1Y2 family.
It has the same commands, page size, OOB size and ECC requirement,
with twice the blocks:

 - 2048 blocks of 64 pages of 2048 + 64 bytes, one plane;
 - at most 40 bad blocks;
 - on-die ECC, 4 bits every 512 bytes.

It is the flash of the SigmaStar SSD202D boards, like the Industio
Purple Pi R1.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mtd/nand/spi/foresee.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index b06e3b15fd198..ad7a254ba92a5 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -141,6 +141,14 @@ static const struct spinand_info foresee_spinand_table[] = {
 					      &write_cache_variants,
 					      &update_cache_variants),
 		     0, SPINAND_ECCINFO(NULL, NULL)),
+	SPINAND_INFO("FS35ND02G-S3Y2",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xeb, 0x11),
+		     NAND_MEMORG(1, 2048, 64, 64, 2048, 40, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
-- 
2.53.0

