Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002600;
	b=YYo5EPPjquNp1coMrxkRqDOhVaxWopxuqssuDw/xqTEQ1P4kmrxqSWPZvr3+3r3KsJ+C
	 ADIgwBS0lJhHNJ4EVsZB8Rn8rQaowi/sctvD5pg5mASnrFHiV5iBrDZOLcKNj+L6wVtLn
	 nn4IZd546E6rWBithYqx4KfYTN8dGgJEzx7/koGpAcnmdGQEnnbQVdFkc+fJaCGxe6tmP
	 CP86w+yEteOqt88ycUUBZCShAPP6Jqt4UnJFS7Lk2/Fe4jYBBxSUJ9cpGx6H8M6jUJxCC
	 NfNToo41N62UcFDK7LRgkypremT/Kbu6j8vxi1niRk+8yjLIY6+rJX1EAP+cQygefTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
	b=bJ3R6AClpStj9kQ3zdYI8yqXpzkJ/ZKpFPLZ2spNjBThHu5eEP7kjwjaP+Q+IsYWjpmL
	 XkaIkG6Cc2KsZLWhYAwAJSonySjVW3aeGOndQ5Kw+5KAnIQT5C5BXVgUBYdHLdz1/732H
	 AAZgK7uezKhslkUpAG6iNS76fIVpFGYRAomESEnaq1qWoYvwGJtwgvSs9KbMAZP+ocrl7
	 zE1cgJNUdriYTuGynKrTk+bPLXHdM8cntGZlR3ZnjkWAhzGO339OBdqGFuuSa2oq1eGP5
	 I/EMeqql2KwX4vVVKwiM/juVk26Pyc83Z+sTW29zxxlh9YXkkH3PdlOpiGynpZ/nMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmZKq35R;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9444606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9444606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmZKq35R
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10578145e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002598; x=1797607398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
        b=MmZKq35RDgrKp4dibrPKoXW0Sn9iLqLqes6Mb/Cq2p6Xfm61l6eDXktgKRaetXbCuD
         AXFvFO52fgM6mdx95uhVvBkLn3r7lpPK2bQInaL8qTJ12B+SRARohIojjjkGkIq+qdqU
         UYr2LQwRudSorR/X91Ku3z1bvr2U7jxGbAQYGhXoaCdg8NMcP9HJzMNE0CXfg5eMTUyM
         t5C3VQ6KkRARN0eMm3J29vVauvua3xRdN62L09OzvTNQAN/legBzoe6S26eZ+/X9cRHK
         Uj7+ZiNX8IvP8VhHEB/M1DxhT1MFqplmFlJqZrjdHGLHbvDqpX25RQlSNBsmwvFOu7yk
         +j8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002598; x=1797607398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nmf9oq4o1lOB57wzd65iZ2eSXuCRVES+WgMMv9fcfks=;
        b=deAeZ12A9r9q0nA3vc1fUE4ENlrPG398DMpZMnmM7GeLYVyx9ZzzGsyvZe8g52XNd0
         V9np7QSjdv4FXZ9vH6wFBXDSBF3u+/QBc57DfHOLZQdLyRci/2pH0wMNBnefjs4qrG1H
         ioK2JASH6sxXRkaFk9QKbDsqKBSv35MA/F1ElmqZ23aES9OsEkGqZJU393B3utxzCWps
         COHBlVQYilALfw8g+FKFkHus8eI7lWGzOD/UD86y+T7gdsTcqfKt3PWNuFjaScpRpeyJ
         9Kb1Z3JH4ETIeWHVG1Ye61M2NiXxGD0ZoKvAk8EcZPrQM2xjR1ypnMSi/HI4+1543Kdx
         KP/A==
X-Forwarded-Encrypted: i=1; AL+hErHaXFmhYGjhYhCv5B4HmlZxakmYxr5lLYkbdOckpYxo5dWTQXNkjzDbL7RO7YmET6jXdHe8lpeglPjF7Ys=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nPRWFadZhPmHUoVXszv35cmhz+uaFB439+Qsgs35f4sF1T5BH
	OyjxSCT81sscb64QuZyRVuFoUqzH/MccCd4m5WdJQV97HIx2yQnbqt79
X-Gm-Gg: AZFdTZezbRHeCy2x8QOCpniBzQS52thc1OgsKp4ohQLS8xcf3/bdvf+FmBskyd5thL/
	K4duKIFtu9YfnOoxafwYtVsSQmlrGyAV//ly4YlSXV/Z6USHEgLVvPN8l2+YU+6Pl9hXsqovZwu
	/Mkf8tdz3KDU5YvZagNhWvzG2u/okCAIWMA/m+dcyyyhM+sOU1LRwfRDHwEGMoAoDbUW42TbUfb
	hwSozZ9h/USdaY9ktydNeOQUH80Axmy3a0ln7DEbYe94josVuABBr2850yw+X1nlLc5IwVl8yYn
	crt/BAhi0j6xC3C9/rtN7KE6nk7iCruOxqP/oRqiDfT8TNGnMJRUgvmNq1GF//FSSxJ6e3wY3LF
	zVXjEjFOLz8M81OT0fO61BiMAKG5M4lItDIa2fgTAtn2mYk0aH0uszfXrwkK2BE3ZLoO7y1soQp
	jtEmxSKOmphQm6Vo/51jGdXZW0beum9Ih/DBOjTIWKzVb1rexFLkAWbY5sd2mJa3TgQ8enqZRhA
	UXlwQcoYjOKZhyUNMyhhSa/FHbVeFq+v83k3znX9KRk/mNAR9MkBsIdV1EK9Sjfj0zWJbT0uPDr
	SEJoAD91NLFni9AEft76UsaeZG+L9uLBxvOKaYsp2tE/yecx7OjajhdT6JJg6bqqu4215rlAp4N
	AWhHg3sMODn8=
X-Received: by 2002:a05:600d:11a:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc279a12b7mr43040195e9.4.1797002598294;
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:14 +0000
Subject: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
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
Message-Id: <20261211-sdhi_hs400-v5-2-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=5299;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=LR0NLrcBZVAttnQSucJjICGrnnb/ZOS8RLwxDA0E3Uc=;
 b=uj890igKs3JzrfEFeFKftSZTR89jxeT+VrO0IDiHuJdAD9k0BKIeaqOTqVk9fTUeQltet1Wnr
 78ozlA8x6thACibJ6LgYfdFV4iCLvBdWGQtykzyimtSLvjVTCnW+9c8
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v4->v5:
- For easy maintenance, started using tmpport2 rather than using
  OSEL bit
- Restored the macro SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
  added a comment.
v3->v4:
- No change.
v2->v3:
- No change.
v1->v2:
- No change.
---
 drivers/mmc/host/renesas_sdhi.h               |  3 +++
 drivers/mmc/host/renesas_sdhi_core.c          | 13 ++++++-------
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 ++++
 include/linux/platform_data/tmio.h            |  1 +
 4 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index 4f8ed1d8efee..a1e79cc847a3 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
 #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
 #define SDHI_MAX_DIVIDER_DEFAULT	512
 #define SDHI_SD_CLK_CTL_DIV1		0xff
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 struct renesas_sdhi_of_data {
 	unsigned long tmio_flags;
@@ -42,6 +44,7 @@ struct renesas_sdhi_of_data {
 	unsigned long sdhi_flags;
 	u64 clk_mask;
 	unsigned int max_divider;
+	u32 tmpport2;
 	u16 clk_div_mask;
 };
 
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 17ac01ff5e82..05ea1bb0dc6d 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -333,7 +333,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
@@ -488,9 +488,8 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 			       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_RVSCNTL));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       host->pdata->tmpport2 |
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
@@ -625,9 +624,8 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DT2FF, priv->scc_tappos);
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       ~(SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			 SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) &
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       ~host->pdata->tmpport2 &
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
@@ -1238,6 +1236,7 @@ int renesas_sdhi_probe(struct platform_device *pdev,
 		mmc_data->clk_mask = of_data->clk_mask;
 		mmc_data->max_divider = of_data->max_divider;
 		mmc_data->clk_div_mask = of_data->clk_div_mask;
+		mmc_data->tmpport2 = of_data->tmpport2;
 		dma_priv->dma_buswidth = of_data->dma_buswidth;
 		host->bus_shift = of_data->bus_shift;
 		/* Fallback for old DTs */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index eaf21f93f5d3..8d50b652de9d 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -124,6 +124,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3 = {
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
 	.sdhi_flags	= SDHI_FLAG_NEED_CLKH_FALLBACK,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
@@ -140,6 +142,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
 	/* DMAC can handle 32bit blk count but only 1 segment */
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rz_g2l = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 99b05c8c840a..274288a327aa 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -72,6 +72,7 @@ struct tmio_mmc_data {
 	unsigned short			max_segs;
 	u64				clk_mask;
 	unsigned int			max_divider;
+	u32				tmpport2;
 	u16				clk_div_mask;
 };
 #endif

-- 
2.43.0

