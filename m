Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205891;
	b=nCT1BMxTtvJayTkYbcDtuZyV4w0bmhbJKKJhlYbif3yX5A3GAt9JSqPHsYfynXVe9+yt
	 m6/YqtDwmnxbnoXucRYq00V0BJuAiHyPe8oTSpuuNMJ4AnpjWHoduaDLR2Bg3T9XrSKRW
	 x3N+9PCb3uofK7ntBXA5a3XtoqqF0nNpog4gzzP9syREZxzOaUDeK1qOb2ead6dsPIBGE
	 94lHn3a4lXZWzLaK29BTvJv7ObdUxC8kB/KTf430wSmwT1/1MMiWDotZkiV3V/QQIP4o/
	 De01RXQ5DUT4cocBKD43GU6btVueRVoDTyqTc5sp1L8mCrZG2YewHIztye0LyUpZIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zE/i7h3sWSwZ/xQvKIfhwY/1XgG1n/DcUayBMXAm0CM=;
	b=UbP2xvHig9HB9mZonRR+afNE31Dqr5t3jmvV5FsxyvqPxwyOfTK9s41My+u9ddW/I+Qa
	 cdVwf6UgYUuli82RPkvZWFhn/d8hxcN7gTu3byJhTB7OgZwsME4/nIc0OJoaiN1S1AXpX
	 fQoUhQEoyXnKPsvYR5NUBb3DofxjrIn9FOdU8btIAhABIlWrOAfSHYQG67GY+a7GI67xg
	 40u0d01mDCCfR5FrOuHF+4rxHig0vkVzx65aijab/hdrtUAr64M15Yq3XAygHRKLpDvzh
	 WzYKgbs7hzVh7qjmP0kdd0GHkTe2Bg62yx7WDkTgyk/ZpHz78TfE1p3xLtMIhRT4lLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AVYeRp1u;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E32606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E32606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AVYeRp1u
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso118870475e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796205889; x=1796810689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zE/i7h3sWSwZ/xQvKIfhwY/1XgG1n/DcUayBMXAm0CM=;
        b=AVYeRp1uDrIx5v2Cz9MI00cjj3KndsKyoHdLLt7OxdUcfSQXhbUi8gGi8Dm9m3F7Qc
         bhgVqCnbNpFbtUEd8zIyrGnkgoofNutBT/9JjfSJ192i+jwt6vPYPpmk3BR46ynk96Wm
         FuO5H1PePeEYMWdVb1yt4fc0eJnaBl7EZR63s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205889; x=1796810689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zE/i7h3sWSwZ/xQvKIfhwY/1XgG1n/DcUayBMXAm0CM=;
        b=GaMOXzb230JCSUflsIsGM8/nUlC+luLeUUvPo0D+8Kllg3DqZ1sWZHXz7ptkj0Ir5q
         krSMJTXwYilTepT7SSh7DHRRre4Q3qZAmJVcp2FzMkHgL6N/StIUxaRHNq4PJukpOUR5
         8YysizvFS9b7M1Kn/iCCnVjXGP3ew4WABGuFbvh1WZpPKrsd0yybaMfFnR21B898OEAS
         jtOkMgmgkimYgH+BrV0xpXBh2ALr5G5J92+Jp6uygDqPDswpTdNjDzg2a5vd7i+jkIFn
         QCAyrjj/miFm932lnHrBDvIhDD9fJ2v8vVZDevUqNt3jYNmm3bCwub6biKGwkK+FSI5j
         Yf3g==
X-Forwarded-Encrypted: i=1; AL+hErE2YNJUcGhHUgq/Tci1IwiSVXozAcMfdO6W6TqsX9ykE502rE4e2YRW0iNOemAqZL4U38iVzacDjZnSGZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bibk+PlvqI4H7hTbDYA8R9Gkul0vyb6X9lQPLoiIOBi2MOmpO
	GJ8lR1DzjMJS0uxnWr/LT7m9msd4kYCVT3+a4Wldgnt1JAMtpbghsSt5L9PCKcPKFGI=
X-Gm-Gg: AZFdTZdaUcABuTTTXBCQ1M+uVXHKB4PcwiwsiqDWvpE3H7QUVWZQVvN+MnZ5f93F4xV
	BWsD7LT9Vl0FACQM01dJ/QQbZseydLXH3yfKB2HTUq+m89QJWBGGXDhLNXtyrtw4lJfGn7bM/Kp
	U/9KVaEpM2XgZOfJ3JoHWqVxnNSDJi5xFpHxoD0IGYHXCEKidduoA3a8Osy/PZj+8vO2iTcwgZq
	NoaoMwwIJ1RT/Qw31IxUHbpm7HFK/V6jc0FC7orz5ae9aSozkypJeZHFHv24ADptrXLzD9GvewC
	Sz6RUfrMfGjx7TrCDCoZ2XVGCx32rBVCWYEwb2NZpSXWzXA8usUiHBHynhQNd9YFLkBPRmUH14L
	OeN+yJ702FFhCOyjd10JXoMdJahddLtzmr6WzDPPvM100Jq7AMDG9WaF/USrjyFx7X67lyEcBvH
	MlanHfyX2pDl9glfe6+7nCg8zdd+MtuZxQu9VgZ+snOuOyFLtQ3h40GvbySVWZNJG/rBKhDimq/
	BnR0UgszugybMxUG4sE0jJCqOUsPQaWCdoJ7WxcczRcx98LrJQaWaJZKMDyTzGKDTamQ5poIO4J
	Kbo3cLLNaC04bCICXXH6gaYpnG9gCyfqmSTWhIDaf+sQOKo13TIQRg/HzOwZBknqAm7IfqPYkwv
	vtSArkJnYFE3tXrZsnTQ7
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id 5b1f17b1804b1-4bb88817f77mr769540135e9.24.1796205888925;
        Wed, 02 Dec 2026 02:04:48 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:04:48 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	simon.holesch@bshg.com,
	Valeriy.Yatsenko@bshg.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] drm/panel: synaptics-r63353: Fix the last line of the display
Date: Wed,  2 Dec 2026 11:04:21 +0100
Message-ID: <20261202100443.565075-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

The last line of the Sharp LS068B3SX02 is never shown with the right
color. Add a line of vertical back porch to fix it.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 73447d7b15d3..685ffb2df37c 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -190,7 +190,7 @@ static const struct drm_display_mode sharp_ls068b3sx02_timing = {
 	.vdisplay = 1280,
 	.vsync_start = 1280 + 2,
 	.vsync_end = 1280 + 2 + 4,
-	.vtotal = 1280 + 2 + 4 + 0,
+	.vtotal = 1280 + 2 + 4 + 1,
 };
 
 static int r63353_panel_get_modes(struct drm_panel *panel,
-- 
2.43.0

