Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980769;
	b=IEAr7ON11tUyjTrzdzK4ITJn4MVsXUqRpLYjJKy09sLLN3n6o1kBVnELZjtnNvr7z6Ok
	 vhqBpYeRpYLonnSBl01IsduXRqgm4Shd9EXV4AMDt/gk0rhvaYiAnV66P5VabfMC0yAUJ
	 Q3139AOQsvYRcf8W/ngJYoUl+YwY6DUqkWY4cTp7Rq9SfxLhQdPZ+CSBk06EBvPHK84iL
	 iq8+8WJl6XRFurQcXoTL5izYaMMuktopIRu9TXN7EwG8rXpQMsc6415vPJSC49UiV2qAG
	 XycNDHfwd+Cm/hqHbBfnUFuWTG//TnCiR4Ccag3RVvH8Se640TYwYCJWQYuXs8yjbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
	b=CsKk5/UJ4WGiMfTHYS+IxWbH5eky5BYMJFd4qTZtN2AXDMaZI9qH+V9ngEcAGeTtz1V7
	 T1wKsX/bjQDoMkGKhkFHL0RaqnHrT+V1yVC5Tk64XcsBtLjEM+QJ/LZP3eujHJWGB13zn
	 yHXY5xAaNVePOPmaQeLn5j267E1kmbeSbh7N6jf0te+KtX8FVeqx48Vi+eUUNLoz9eKpy
	 UgU8IdvUj8+MhFggETT7+FQyMz1ONES5rU+Fjlrt333hN43XCbD0fKehydEGI5CPjxJbL
	 JLVbKk+Nsu1Lf1ObeH0P6EDNgYG6uczDyrojdq4ALO9Fq6rCnE2MPpQnHakoJqk2JCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRNuzzH;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C62606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C62606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRNuzzH
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae417eb235so81267531fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980767; x=1796585567; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=MSRNuzzH5Z12uzwBVCmGHmj0ao/X4I66rDrbWK6EY9lZL0WmrSWB5YUIrjZquvcTHB
         ZOgDuPI75VayvUn0rgwp5Dbk+Plo7I6Fi9BIj+VqEs2I4Dc3qnQF/3O/i+k6JxZUgMpt
         jwNrGltBf21Xt8Wx0WELtCK6afvILPn0sgbkszMUQwr86sfxrPNDI6kbmWVLgKTxaJ1R
         DRM3nZEPJQPv5ENh5j4s+mSL8ZCmH+yycadzpkWR7Ft6TjMTivRTcMDZCWpRW6GMgXAC
         qSXG6c4j3ktlDTAp6I6qxAZ6IhBxxulNltg5ke5nIRT9Kc+2E4Kc7vaFMPYwREHE1fxi
         0CKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980767; x=1796585567;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=l0NbPpyzng6XznMdL8kQ3tkdRxJGGryOTgzW2JakF7CT6ua2t8gEXc+7wsaN+D8xF8
         8kImNl206SJl8kz4E8DKh5nAaMDFHGJJAt0Fontt5kyhVXn8XVshA1IvyQdHPdngc7bb
         RMlxv/K3+uOupCb7zyBZDc7sNh9GHf/6TwLbWXT0RqRPX+fd/KjFNEK3wHCSCeDhvZRW
         ZC7yJHu9Hg5egU5mp/8/uanJEbLUixL7BUA4S43W3KUskUZzavaed23F14kV+eqOqDZ6
         YF+TnD5SJZRKi6V0MWVUH52PuuA78PnYOJ26a49Bn9qbmPApTw2tYQp+VlP/Kwign4bC
         70mw==
X-Forwarded-Encrypted: i=1; AL+hErE1kq0y0WTmbQbzoosgTK8XnAaPxJZVW5w7krv3wO9aJEXyexb3GoEsT3o/uGyUQktFmo1bnCJy7Fzla5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nh1KJYtlOmwy47DPEAz6iwr6jAArS2jZITMwJ00pzEnbOvjp0
	IdJo/+ut9ZZpjqX9DO34hzGCp0xJhrR435f5Mb/t6U/jKwOg+B9bOVbI
X-Gm-Gg: AZFdTZcOp5/whAhS4ET41wKp6VzSHPFc2E7yETxiYl2pBJQiOqtIiukkQZ3Hkfvz70E
	dEzSzHPXhUPBQhdIsC6lGrYyHzObP/sQvX9FqaVVNxvicsRFYE0gSlZWGNkc1izNVecsJmneH/9
	7bjxovX0x9NuPthUh9mRwvajFFuWTML/kKdWiXPbAux9uGUMuRtXmrofp45N2PO5aPNK5BwBxFJ
	XHpqxZbpMP5ly0FyJ3r+00ym526E9cROrmDdXjqkLKievVi+oc799CIvbVMon5QDmVpiMzDaVt+
	Op42mmCUNxlG+Y+gpJSYGYomOhwLpPNxr5xhJtMflTZAvdxZlgtcbbS5GzC8fgzoYITuUORtpOc
	mrsXoNGx+oJQ2qBVycKELgCrFNHPA+Mi9Lh+UiGFcE+jSsunUgJbLoTb+OIZUUDi/AvpGpuTeYp
	wsHCOPdzckJuEo4jNV06xHaZ8guWrul0nwssuK+BzFPJs51Fs1yYqZCof8xvq+8FtZq1ScNZ2U4
	Lp+ppS7jLl9t9Ii2TP+7Gaecig6r+GBw9jG1V4IXOpl3cMGiTN5XKS2hwObIjWq5dAiuBeC7Y/n
	Dxg1J6r7guyIHxCiCegP4lAMqtzktw==
X-Received: by 2002:a05:6512:3983:b0:5c1:5704:e088 with SMTP id 2adb3069b0e04-5c1bc80e60dmr9769204e87.47.1795980766927;
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The MT8196 variant can fail to prepare the EB clock if its provider is
removed after lookup and no managed device link serializes removal
with probe. mtk_mfg_mt8196_init() ignores the error and reads the
revision register without acquiring a clock reference. If the read
returns, the unmatched release can trigger the clock framework's
already-disabled and already-unprepared warnings when the respective
counts are zero. Variant initialization then reports success.

Return the clock error before reading the revision register. The
existing dev_err_probe() path reports and propagates the error. After
a successful clock enable, release the temporary clock reference after the
read.

Static review verified the error
and success paths, and the driver object built with arm64 defconfig.
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 093f8fac2a2cd..a52e71b3912af 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_regulators[] = {
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;
-- 
2.34.1
