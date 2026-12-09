Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784357;
	b=kwGZsgmooSIfaEdpqcEQLEcPNqKtGXRujfXO0j/smqJeup4kfllDNnBS5J9l2AvZJIvR
	 GkvToEdwY7ysFqtx0XGYEsVIcOhW1IEyh5SKZgpbn7tX9+eZCnM0x3PDELqRldkPanP3E
	 T30/z67zAx/wGgOz4kgtVn9KNTWn3JhqupE7Vr4pDvkzKC2DoD7DH2H8FNcCfY6XLiEvY
	 XhMgEbDSwX23JAxkhB3TarsClMTS7pSgZFCCdpq1PNVIkVuguFJ1z8LauemHXXpjBSZ9o
	 2q8eZw4DmBZZi8yKe9El5sxqumeBfcmjxFZS9hUdxuEpNmK0+7nl793YtE0icbUjtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
	b=yNkvbLsVWK075HtF3IUtJJAl/4IutHfbx2t+M2m4m8NHAhkXKwbRb4KhxSOsZUN/dxqk
	 H611jbvEXzCyx/ecnV5L5tWBDyphjVd07FHIi51DcxE4QCuZcp7nwhkv2t0Cd1B/uA2Y8
	 We+x3XCg1f6Y/qOFgMs5IZPYOIulCwRYXpY+lRXPCK+JtrGVgFZW0ZZ6iiFkglaGiGA1q
	 pnxSYKJnORhDzfwucbA0KvxurDrpo5e+1EWcoDCvczasvPxgfNElSGTThSOuMdaI39rU0
	 QBKPIJS8EJVYZT07IvZM146/sQBMcM+jZV/rbGwT25WFIBMOmfYz7M+HO3mq3i3sr2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E93606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E93606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f046b0adc0so3415035ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784356; x=1797389156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=BqQqpu47yamljwSD7GWEu5WUwMASY6nl3wlPbOKAC8JP7W89bejjUfPU6YTDVe1Bhx
         +WCdwMagf7EYLNemgrz37aFf+nqvgHpo4pg/+9YHITy+Rd1RYp2iw0jCg6UYrRNQ2anx
         7aVfrUe32czJZZSkMhSCzRobeOyBgJmq7zzr91eRgoRYgWgponFI9cKLwYhi+34KNz7F
         38VnpRdGtjj3jqbb12M3ooSBLlynTdFFrd5DxkCyHDd8Wp425mAJQhachJ897keVqVln
         tGJLogeZDf6la/ndeMkwAEiaFxk4epppG4uGw3UD5WwSSyw+/aresSAh91VMzx3A+LjJ
         d/UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784356; x=1797389156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=uPWMFUehO+6TetFEBpGtVsz7whBWYZivBun/Bp03WurVQrejGnvDRmccStcF9rlriq
         BgymXvhiRRKenV95EU6I8LFU6ZgOrVX/nBy76aQQenl01mpxm16z0QWlzH8VwRl3A2eo
         +kPVPSuT5OqSKa0txKuGQuuaC92N3ynSTaGoXg9yB14HupR4wVAM4fLJLYfx3/ScZYDC
         MNAUgY2Mv7zG161KvY5Gqv9155RTzPrCifhDVoHafQcXidOsIFO0rYyscMDEY8sTUHVi
         zsjkZW808ry6PfBFwn/Wxg1lfDd222xCiwWSU6R2CA7nRnMoiDufqU3+HUMfCqoR2P4M
         q9qg==
X-Forwarded-Encrypted: i=1; AL+hErGCN+FNXKq64F9kkFLNN5ZTsqvm0ZON7m7lCw99FY3VqQ0gVfuPWTaH6bk8SI+nvwV6eP54emqZnt+XS2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmv1xiOPJrRWSzbVbHOVWKZkr3HgTs3jjH7dvRfmUcEFtC/TmD
	U0IGLBCRVhDyby93iOpZOxcSVlsuNxbmSPAxrzVOXj8WbeQRqfOerrcx
X-Gm-Gg: AZFdTZeD1zpfy70HThMxOQvnA1CLxjW4wzs17hQb0bKrK5VcXFRHc/FVekk+LqgTUqK
	stakjBgtYqrZ3KYtaPUN2jhAJyHtcQukUC1MEmAkMYdqPoGqMENmDYdpBSA9UZx9q3kwvAMhHWd
	ZvEhVXL2iKJNtYavOI+gp0LvI1VPqyo5dBhEcnnbhXCM3noDgi60J+1tEHtKvQA0VrLXs6KsFTx
	17xxelKoY9w4fztac8Wr6XjBz9O3caLhqnLp4zqjBzK0HrrvETpI5W/7yiuy5LCxnV6A9Td1j6M
	XwmwKAHbeOeZOWsmu4ERASZ2fpp2AmYqgkV6enqXSE0DJXDoU2fsn46Sl4fFOvuJcUnoPi/pw7H
	+dzt1Zy4XetUL6/w302x1eOZ42F3MCV3niiFV1S4U00hT4mWDsbC5B7+p9eaqKIHSMwd58aY4LP
	ziWicCvvTy4Y9w1r1i03qUeOfcJxTRhbQukFFkpRutPFqHYNp7Sqa9yi1qNn7G33H9ki2Morimq
	Da6gS5SZOT+Sel2t+9qCXe/a3MgBjot7YFh4eZVcFDcAmH+NyHXoowTaI9t6ETBwgkklErXM9pN
	uCQIvKWkpqY6UYCZ7aWWIHv1UBJZDDCb1gwe68k6LqjNP40mpVmIVEvB/M4=
X-Received: by 2002:a17:903:324d:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f42c436158mr12878105ad.45.1796784356056;
        Tue, 08 Dec 2026 18:45:56 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:55 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:35 +0800
Message-Id: <20261209024535.1817372-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Read the snps,axi-max-outstanding-requests property and program the
CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.
Peripheral transfers keep the reset limit of one.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  5 +++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..04d50ebf2203 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
 			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
 			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
 	}
+	if (chan->direction == DMA_MEM_TO_MEM) {
+		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
+
+		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
+			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
+	}
 	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
 	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
 }
@@ -1446,6 +1452,16 @@ static int parse_device_properties(struct axi_dma_chip *chip)
 		chip->dw->hdata->axi_rw_burst_len = tmp;
 	}
 
+	if (device_property_present(dev, "snps,axi-max-outstanding-requests")) {
+		ret = device_property_read_u32(dev, "snps,axi-max-outstanding-requests", &tmp);
+		if (ret)
+			return ret;
+		if (!tmp || tmp > FIELD_MAX(CH_CFG_H_SRC_OSR_LMT) + 1)
+			return -EINVAL;
+
+		chip->dw->hdata->axi_rw_osr_lmt = tmp - 1;
+	}
+
 	return 0;
 }
 
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..518016f96e86 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* Memcpy outstanding request limit, encoded as count minus one. */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,9 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* Outstanding limit fields are shared by CH_CFG and CH_CFG2. */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

