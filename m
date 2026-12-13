Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168887;
	b=l1Am1sa9co0QCxrCJzdgmSER1QwYFEYqsP34nXJJ/NlSRpHu1Noi4tbD+X4k9MPEwRta
	 H3iRaOxbf4oSN/k++/HlEZuR83fmFh88I8s9AxEKwZuSBTGKnbJ0TsRUlUv7XhAGBsetL
	 YrUoL1RYmx8ExH8CxQUBDYrDnygsg4ykU4/WnxmyhsSWtOUbmGEBbKvlci2RdjzdEvjvx
	 i1RO21nRFnLNYvyMWtjc9BECOYlwf+/vj5aKcn2H4wIYD0tJftGI9I9rjLH0IymROvO3c
	 VOBcUIovL9hl3LS0RaO+o94Qrnokdy3zMcfiZLGkSNZVkwlpj8Ib8SkPJN0/1/HltWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
	b=Ghi1Gx7Fg51IjEiP478c/7yJhl9AAxtz5lo/8ciO7HPFKvcIVEiH9R/W8/HdhpGwM3Wy
	 SXvVeZXikADBfF1TZu56YNegNnzDrxtgZLrou/LKH5SLmmDL60dlRlfDXKx9Q/epRBRbt
	 6BSZOkqyLUbdzz6WFNAEPKXWbMdP9frUp7hXUfJnJtOOOXPU6xRfJhYvML+ekBUAVdKl1
	 j+X6ikobuFt8GCryCDMrQWJkoP8lmMJnwte1/4n5knUwyI1EtQ1zmKZyABHTJcAaoEq8h
	 49TUdUKxnG0u4sM1wGFYCmAQiUln7e+6wc6OndoU6I4xexnpG8cAU1oAh5NtN4mappQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A103606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A103606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1600753a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168885; x=1797773685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=jsgyaaZDX6KPsrgk919fOaWpMtpTJyg13UKhgpj6xHDc51FCCbikYlTyNMp/FLU4ra
         vq/scFlHal1QZBWvrzUYnKTVci26O/x4SyRR7SPMtb/0UrTPFImHK2tHU9b49rP85ARW
         skCJT/RiEFJXY1v2SeQAEU5j2w2lVzjwPT3YOpYJ004+mnQCPk4ltUCFbZB5IY1l4pPc
         JLuTHXPl8POHAthO+vRayafW8eq4aKyT0+ObGVgEcR9BvkVTxDqQx3QZ6+KB0fSQGb2i
         YvjeBVUMQWK5qYSNGqFr2zqMr8UMTw9E0RmwCZbcDTbAvIn//1CIhtU4z0cxBol0mRqK
         sIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168885; x=1797773685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=TqU6KzPAiiRqnyXLfgl3ofRe3h5foHBZ+KbLFQLvMrfgYuHNp91CNhfOF7YirCY76s
         bpxi5VfWYVB6DchpUlmQh1XUflC9H7ZvTvXXD23/1N/JStsMxPTzXF6KIPT2slqEwSE7
         wpDM4vXuoDtNmg9oelElDBlwISdFgR+kOnoGDHvzXfjRCG2+PsQ5O4tnnjjNuahJ0aG/
         Uxv9iHqNu0yldOSTW2f2ilIUefDjcWyrJ6tqQnWX7WPtO+pmv2vbLfzOIp/bUFTaCZC1
         tTrkHJmThanLmwbbbGI3FvGhDr00I2JXcqdATXXIKxNXd6ubeeMNHk10avIjTM5LmaaM
         1dZw==
X-Forwarded-Encrypted: i=1; AL+hErE21SIRZSWM1o83d7jSNxuyl4BWtzgt1lCgvk4dsv5AoqaQbl9nwYkE9MquDYKMoZGWCENUQoq6IvPfvP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuRWCbvUtn5IwUPAPa9PvsNDBVm5JhZd5mb5fW4rrHrnviQtqJ
	p5ebeSIDDzm7lYTLUpPKH0vgICDgPVRTi/yBD9gzPrTTdIdDXpuMXXCt
X-Gm-Gg: AZFdTZe7v2pkcDY+ghvRBq4zbSb8OE5ZwCTQDxnl+BjiSjYBz5HcvOQve81M+1tcRlY
	qravL89DGbeR+lNXAYozKM4IET3Um06ZN9trtRQwvt+/a97QTduIKiqTPt+77copmh4fLi18/V0
	Xs56BcfcehTFqEr+B/hiRsJJhadK3CrhWV/Pj5uDhPEK2rz16F+r0Jn+oaSJfg6JNXcYcHF/YVz
	8+4jKUQvLWxALs/Z7L8RW4lgvrE+0APStup8rptOHnkvYcpXb4SoYoHr1e28SgEc4p2UO1WRzNL
	e+CsbMesmOFUoUq0M1vTx3yVMm1bBlYw5GAamYqUN8Rz3Pv3jQUQFwlth2OrIYlEWA7XEPcms8s
	Qu/yUxTXTIVLWVxTmw2FEmCYhCeHw63WO0k/qvvclWQEHdAQqa+blTi9G0WXj2zT7kosFBP2+Hw
	lZBFjpFytJXcTG941q/Xa3S39n22QzAqqiEvb9mdQ/0hT4TNKVigtseXwVjKclq6zDYlR8MZi16
	h78qR7XmfzSYiOuIGaIfMN2WzMtJtJfvcYnT30+69y4JDvpmCgnKWJPUa8h2HYdz0hwwUanU7MB
	gB9rpwdpuloq7XnnHPvjJGp9F4x08zr8ZQwIVvVFhPzgxH9omG2LeRVH6WC1znPcmlTz3/j5MXj
	ad08I8leu6/NXBdHUEteAzw==
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr3217113a91.23.1797168885486;
        Sun, 13 Dec 2026 05:34:45 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm11990117a91.0.2026.12.13.05.34.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 05:34:43 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Date: Sun, 13 Dec 2026 21:34:33 +0800
Message-ID: <20261213133433.19460-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14c)
differ from MT6397:
  - RG_HOMEKEY_RST_EN is BIT(8)
  - RG_PWRKEY_RST_EN  is BIT(9)
  - RG_PWRKEY_RST_TD  is GENMASK(13, 12)

mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
GENMASK(9, 8)). As a result, programming the default timeout (0) into
GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
long-press reset even when mediatek,long-press-mode was enabled.

Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.

Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
Cc: stable@vger.kernel.org
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3..422a1f429 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -29,6 +29,10 @@
 #define MTK_PMIC_MT6331_PWRKEY_RST	BIT(9)
 #define MTK_PMIC_MT6331_HOMEKEY_RST	BIT(8)
 
+#define MTK_PMIC_MT6358_RST_DU_MASK	GENMASK(13, 12)
+#define MTK_PMIC_MT6358_PWRKEY_RST	BIT(9)
+#define MTK_PMIC_MT6358_HOMEKEY_RST	BIT(8)
+
 #define MTK_PMIC_PWRKEY_INDEX	0
 #define MTK_PMIC_HOMEKEY_INDEX	1
 #define MTK_PMIC_MAX_KEY_COUNT	2
@@ -110,13 +114,13 @@ static const struct mtk_pmic_regs mt6358_regs = {
 	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x2, MT6358_PSC_TOP_INT_CON0, 0x5,
-				   MTK_PMIC_PWRKEY_RST),
+				   MTK_PMIC_MT6358_PWRKEY_RST),
 	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x8, MT6358_PSC_TOP_INT_CON0, 0xa,
-				   MTK_PMIC_HOMEKEY_RST),
+				   MTK_PMIC_MT6358_HOMEKEY_RST),
 	.pmic_rst_reg = MT6358_TOP_RST_MISC,
-	.rst_lprst_mask = MTK_PMIC_RST_DU_MASK,
+	.rst_lprst_mask = MTK_PMIC_MT6358_RST_DU_MASK,
 	.key_release_irq = true,
 };
 
-- 
2.56.0


