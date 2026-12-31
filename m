Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704859;
	b=3DWKvN4NiZMahX81e5/3uPcrhDJ6OSfKkuSKsIt4OWhVoRp4eBjs7tP7zXo27XvWRiJp
	 JM+37ZugHcoux3h8JoRqg0sH4v5Fwl5GwYkKdKixVTg8q48sY5z3PVLuYh47gvs//6fSt
	 HLnQAkxdofrjH+AaG4jxo77mjB8zmSbMJfhHITIEkrINnKfze9VyGtsdhNZWkqmBrBBTM
	 zfBe2P2eMgIP4uoVhSg6d8c6RrU8l93dIZzP7mVFcIXVSUjd4h+azpNmMVAJp/2YMcYBI
	 XhW7I2tES49y1hdsjKYE1OGfN3M1QlgWYdCe85FQK6TYN87YiM0pS/ep5Zosq8BGYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
	b=baZmeCr+7TIZZRtPoIZasCixeF8lcJ40Y8QOgTqU3rfJ6I1Ws5GW8njEKEjdutJBuVoB
	 XOC4IVszEbGktN9xSmqUY+pjfvRA4sGkFIzfwFBABFb6oPW23g060aeaGROQFSqXxG1z3
	 dP6E5sw+m2cV27f+UuVEy8W/PzML/Wm8SdYEWUsYd0AdKSbv7md3uN20BicytNzOS11EK
	 28cwPT2EftHb8+voW5cugtZP+swYcs91z8ZcYytRY+MtCMAZE72SJIcgY+xtDDah/1k69
	 SO1DxjMsl6G7u8BkTSd2hJ/1dhmmwUZFAwrupJC233hrU21X4x/tZaPSKebjBAllZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94610606A6AB
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94610606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so3830972a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704858; x=1799309658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=gqADqtmvGLyqAaxncmLYFdQBDbwNboQvOJc9CfnnATHW6wEIESZR8A1NdKCE4Mo5zU
         x5IJM9u5YiTR6LsIdmAc0gPJw2FuezGROFka+9gFPF2C/Jc/V3r0WTDxqzLKAvf7jgXR
         gnpx0aqiQtC3gyPsRnMAiV6v8mS4Ciyax7pvDbYPIkw/gbr6j8P7/be0maNx0odKPcT0
         fZwKduAGFbDFYoJp2WP9TAwtAr6tx8+UcIts/jM2xgUdR17N4mBmoWORiNo4F/YkHM3t
         +FL6eilhteHnsXaEWCjLz62lK4Sms9gwRCdcoLz7UBYleBnZEAHn1cNH7/wBRzdXcK6w
         7blQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704858; x=1799309658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=UoU3nSjrD7BwkrZBoLL3pQEkJKD1ZIf1yhI1JK6ThXe5vp5YVe332vMZPzmh25TXIi
         4YwyLJlcFN/9fNaPeIUSbWtwKM7U4WvOvji7NF8zPD0JEmfN1hl6ZpxuBnzpCTOIMJbt
         16gXX6Z0CuFlxovbF9GxChcszeWKabqIfOnjzBksaML8KS6F1u08AyXaFM8eGtFjbgCd
         JHgbCVr5cRaXy7+7g6ZRZOX78SRRZLC8+Pu1CMA/t234ieM1yQGioXWjGCxWZ/e/CoDf
         4GVYjl6qRZGmPiW/zP0ykxf2j+rG4ILkzSTTboRTIJ/VrPCQgD0wECVJiIVNdQalfsAG
         Sucg==
X-Forwarded-Encrypted: i=1; AL+hErFoNAt8VWeVunu/mxQSM59lLzIly2hUlI6tMw4pRjyHWurIwkibqoPjwiDPrZTUsP+ldgJHuvBciqCtq08=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF7bEVpWg7FDZZjhzKPK0KDy18u1a6PGZdwxZ+X/QYOaEEmJe/
	lVSQdkUguuQBhb5plufQEntJquNo56JMC9AIJDrY5Md3hIg1QVyVnUZW9qAOwvTnd7E=
X-Gm-Gg: AZFdTZeo/VGEmbDVfH6uIprqDb330lM5P9cihe151g19lRs2lmDrlYwt2EIl5FlSr1R
	irsxa4+jmNRi9fHgVBXv1NluX7kXxJAxhdr1weEKxAuiwqi96zznEuchSagUTLkC8mt8x5kHtKq
	oP3rImu6k24Qdz83u95ybEuJoVJ4OdDHsq1GNGrvknxPD9DAxkehwJCczo9Q8+ZUrlvwue097bH
	8BHlsf1QMHNP0DovT4rv65/tjoNNI90DFMk3XCQ+rlkQyo5PG+fg3mYiVqnG3TnIawXtZ5b45Qi
	Bmqll2zfUJYgcrfRtbNmQvGCZngC5hNlS9X9cZj2Cn1LxidNa9MAnbUEfOAM4QMYqUevbEEB/Mr
	kM19mWqWrOAqw7ZQim/Ot8ca5r++seIyFGUFPGOfUS4vbqfaBW7AI5rbfn9a9zMEpVQYaVMEnmp
	AOGe2RC+pFGQI/EOsVt6CpExWisoAeVejaYDYZi61OB6JWvrd5nYFRmSqgDnCaqxldeffcOW0sC
	nS8znNeG+PWPME5Vs1dLsmLXG0JYqx++m09qR0M+LQjYjg2rWwyDgSyzg5Mu1sJzjKdZDlKSwNv
	yjIGilnA++e0VN+DB9NHZJDShVkCavj8wyhNSADoneUAJ+jJBVbkb50rOYGZmnbcKwOKP/AOsey
	DFZ9VwOX9xlR2QDPGAkxC3BodYXl1vPRi7QE8MuVznECFdh0VePNPCmh92nNKLhLai0LaTGs=
X-Received: by 2002:a05:6402:1953:b0:6d3:12f:305a with SMTP id 4fb4d7f45d1cf-6d3012f3095mr13901728a12.12.1798704858049;
        Thu, 31 Dec 2026 00:14:18 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:06 +0100
Subject: [PATCH v3 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261231-px8618-v3-8-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=hLclEfgBGChRC5ZlMolWbL5r1rtVaD96ikC/8rXcP/s=;
 b=xu4VXZtNgUlzGusBPi3G1on1L800ecZAyQVhGlgUR2vN7R7UElLEL6CtVkRGK8FMjYV6Sn9SG
 GM7iFTmiMEHBNJCie3My7n9qs3mn3m2leUUDJ/foRYwUFvJyy6k1R64
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.98.0

