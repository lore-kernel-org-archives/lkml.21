Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558060;
	b=f3ANfe3WAmUSMf7aK8BqXDRUVaKHSff0kUzO/yAs/mUCJVuBjfHDLKXeyTMrlghLAOa2
	 8q//ri7YML/QUZyb02nZYuFiLXu9xjY+Jpvq1Uhi+PQso2219e8zlvEvbcx0K4qoFT5TN
	 BxLIf87xcFE6FdkHrHDjCWxmdoL380KSva2V9vUOHasj5jhF1swlxRRgNW8bk/Ak3rpwC
	 Oo116GwsZv299DxzfyKd0OclwyLIKwh/W2FyO8A2oeNXBXAbAVAv5zFETDNIbka/wW9OL
	 GzOwPXZ21M0D3Am/tR9ulPXa4O8nkp6KXf2yAYtorNRcUwS05J8Ii5bvA1Y854uECWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
	b=xXkDRT71MmPF7Pe5ggCfQTqrmGg8pKCzPpubwWWZnaLSUpKYD6OSwGTSGL0TSVBGF3qH
	 j+4u9+WEz4/pWiIwfJtT0em7IRV/j4vbCI/q5W95Hk0emb9Eh5/j8VXp4mvSpOQBmtS89
	 UIF5uQdSGRpa476k8hkkDunmTapiVkECOi9n3X+Vj0UoThpnsw7jkxIV1X0eTMFRDV/kM
	 VvPJCa8CPhOC/Rr1lcl8izFMh8jqdAFimUprxv+6YPco4dR9Ezv4tMdyaswxqKUudBvlV
	 HXu4tn88UJ0zPK2T0qJ3iba5KzVna8aHCZ3cR5ZjNCCrQ6L4PPyCtMc4pgfYk2/S7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1287B606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1287B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so57974795e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558058; x=1799162858; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=jUftPcWkmaSO68v9u0Ma4zSQhyyMGMr/4G7xi7+KEbUPiUeq+WHh+ZkmRLaHfWB7zL
         hGKnwMGq/usj/8SaRaIREC32jHD2uN7i1hYsVAlTUSmRVBiY2OijDrR/aTXLBf6zcOtI
         qv30Uth3641bIk0X/mw2hSzbZ9czAZrbCtA6BlmDktQs7uimDrRk7GNenWJ8D+vGmF04
         V27B3F2U+BdrR3tBlr7kkVb7YKJ7KqiJvSO9Xc28F/9iRIy2ZnWpwjc5zSee4pXv3Iol
         kAtX0PwLA84I7a1ER6L2Ldg46uhchUlSmw+KYnIfEckgFSnIprcPHDWub6/VSD44mi2A
         bc0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558058; x=1799162858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=1jlVS3DTdJd8o5wgpNDnlg7OZhnArc/6xscEXHE0JQusZSJKPjQY94A26wL6do7fB8
         a+gGARB0jtAYr5lUMI6ify+WISM/HRjpen7XlaoV9VNpVVFFeDj3hp+T6M90hu/OGkEI
         ITpxLDaWhX9Gy1r0gXYsmmyTEfwCPJRBrPfl4LdrLVROfWTY4TSFdtMqHOdfly15x+3z
         Q4PRzJmSom1PgHa+wvJjjx82+YXotvdGApedtZwXFn/5BA/7xzrM2C9fB6FwHzV08G8X
         hgaJV5yxyFRH8Y66/OCXCu2plfDfxt8ZHy/PiA7x8i2j6Mla3mUv2E2TGM3rb6pC/+Tx
         F6iA==
X-Forwarded-Encrypted: i=1; AL+hErF3PBhoUT1+pTY4dbBAuoCiQUbY3Vja3heBCYKf5zn6r00hdJTQGCMucG/PrQcRG2cXqrPrjMUWT2SV/Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1LxcO5V5/uTyIiMpRQlnyatzQFE2lcmTfYw3Tp9a4tspqrPTl
	HQHLXt5IuI/OHZcsCn4yGvhUe/7VrU2U3fpFtBQf4gq16ySbIjd1pUty6yx2Tc0a
X-Gm-Gg: AZFdTZc8l8g3zRPkeEJd7Bed218jQaqdE5cyQ8jr/XHFl29swcJ0/7pd1xJWGWish5e
	sSFUGY2wkXP5PUgB4LfINq5AQ0ZiX4wZZFmDCVVMjca+lVKF/pL0/jQ+EGp7cL6R1gZldPLH55Z
	PMVEjXmejou1LuY84IGjhYvNxETmkwmffhWf5N4vGlrvZHwj+FGmgCe3LNrD3/SKFOHiLnrTXNd
	cyQCQl/HCBNtmgIBq88OoIXhMyq0gEaHBJG3CoMdsZpjahYT/X1dwVlqdHp5uvIAklwvmkiiX6R
	egLQ6oXKreJ8jlS0B175kb+ys9GQi5CObZDGNBVnZ1yANO/Xg8y5W0DUbIJ02T2e3l92mKTfFQl
	hcQZ/nLaCtJpbnTfWOb7RpwFI/rTRCoP0Xlb210lH/eqKqgpkpvY6N7mK+6NrtVmI8UJtXgEwWb
	Btxpz6CU7F77Y7c24DZFCz+whpm7oADYHMRCEpvSuuwcuSiY/Um+1VA+iCG0PStqEx+A0mFJorO
	is48dMOjr5iiuUvzExQpzD+a7r71t8PwdCbyJq/BxcVDJRan6GIaqHi4tJJRcYnHA0if9mAduLo
	8Oy+tjS+PDg7IVuc55+zSH8vMJqGFmldd1kVIwq+RkGB+ZHA73n7/+I=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr346030115e9.8.1798558058311;
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:37 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH 0/4] ASoC: mediatek: Add MT8188+WM8962 support for Tungsten
 devices
Date: Tue, 29 Dec 2026 16:27:20 +0100
Message-Id: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFjRM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3dyS7MTSlMx83WRjSzMLi5RU05Q0UyWg8oKi1LTMCrBR0bG1tQA
 pKubCWgAAAA==
X-Change-ID: 20261229-mtkaudio-c39688de5df5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1339;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=bb6v8uFagz6VxJ7h2uhnUgO/m7+KKYlUcjP4vObykIw=;
 b=KpES0IbaPyvGlzx0UnI+ULKtP5fWLHxNAcyz/yVV040NYN+IDdo/Mz+96KjSlTkae2Fn/UA+H
 b/TIQIZo5ECCb2Q/t4kUCp4/7Q77kgrchhdZ3rzvRxiGuyOcUBnmedY
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 4 patches:
1. small fix to allow probing the soundcard when the adsp is not enabled
2. dt-bindings addition
3. wm8962 support to the mt8188-mt6359 soundcard
4. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Gary Bisson (4):
      ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  50 ++++++++++-
 sound/soc/mediatek/Kconfig                         |   3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 100 +++++++++++++++++++++
 4 files changed, 152 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>

