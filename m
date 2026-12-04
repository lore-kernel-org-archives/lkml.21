Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396167;
	b=arA09fURXxf9K8QbITFRbp5vPB9kaRYKs/5idsnNRWrpUTywxwlV8X6IkONJHI5szs7P
	 dhNCwTEFqckTAhhV9sgk1HtAdGcD82f25vQTmiCp0u20Hkva2hK2EzU6Nu7BJeB9QK2d1
	 /nDMCdNsGStSAfm3/uTsIFEKPePBxxJtD6pTWRMJBrrWWd2aK1VPEA7kf2llT07hcEU22
	 civswv7P+RTaSaEvKnr1O7YnnWD21RvBr5y+X9yibzS+5QDAoHPctGlL+Ie8DxFuOB4L4
	 o4twwuMUSwUfWevJab0CgGwOqX22y5II4QRVXJ2PNHXiY2os7yQt0Su6a7FjJyMn3/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=;
	b=Lrdv5fzFCHW2/WjwzGP2TM2UzOdxg+mKLJ2GQHAQkmQO9Q671cpfZSvbiDVr0+WSmWJr
	 XxhJW86z/PQVG38nidy3JSFDgIyHXkyr0gLQZDvN/u6Y4k0aiU7qvS8ZFs056Y6ElR0Tc
	 qPdoxhfvEcERJpnlu1uh8CNNUthMQtUIPB3TFcI9aOBZhU9U8LhF977R9rbgDeKv8hiWK
	 716kP3bgOXYpyaG++S8epZTQmplbfKmUAj8z/npSip67G2kPfSBsQkhlAJS55X7oZ/MA0
	 pYir6jauCb7kHiMsADjo1PZufkdzIBzLkjXF0mNotwHRS1FjQKy+shRFYm7ArcAzNRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="RQcBu/nf";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43C9606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43C9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RQcBu/nf
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso8692625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796396165; x=1797000965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=;
        b=RQcBu/nfLycSFbuYSPEgVHfIputV8F9iZICk5xmGCk+0ZfrEQgmp2XsjOr1jYh91Hj
         JvcGFOyDDTZQvQoqyv4PnLWtF99IA85dkx5H2aAMaKt/xZRoUMFH2eNWaIlnMuac1nsG
         fsxmZ9SaBtfQB4HogGP5zjjQNjR3RYQCltpYQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396165; x=1797000965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=;
        b=hlQAB0vuRqat5TQXiYlCwemC7FgZ+bllwzi2ff/M5Uz3XolUM1XEoNYKVj3Em98Fn0
         MsLXoBemWfKa5guVKZX+ThZkqTKNEEtZ4xbE83iNLLZf3d+ll5cRZEt/LEfA3h019Oxm
         o3LfJAw4qT0hFksmXZerHirIBPzcooZiMdFH79TMVLE+2oE1P1GqDy04r3yH4fQGjFn9
         s6Wd+nBFzD4dQCoL1f/tEV01Y3/UWuEKREKyiivFuE8gsGhGbH47xNVEH3fk3xZIuYHf
         Pwj7bx/KbMrOGxZ9649orJIwstfe562io0y8Sbl1U2E+fje2bHiq8S/lzY2t4hRcr3Mt
         1RSQ==
X-Forwarded-Encrypted: i=1; AL+hErGIcSFfEizMZi6Qb/64JZqdNNb4Cz0v27DmfgQASASxKd/9FuDC2dkkvIHziU61eHgWRDuJCJI7X26aEMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lsO2dNbYyOUi8Qh97Vt+O7ZJ6obK0I1m1XYA+cYAd5Tatm7m+
	0uQWH7SMp5toxQJwoGMqYfSg/2hOc8Hto1a1N+AF9vYMKj04112J/LlgCelO8L2Yux4=
X-Gm-Gg: AZFdTZfqYY7nVInmnS4Krx1SniAOU1rIhgi8P8lO58vBAyqv965ZCXyFKw+SMelFtwb
	bFv2tD0IXjJR+k0QfxOf53lg8UsjQAmsu863rCL1ugKOodfCyTDHuV/P32aPmYm4093w7Go46Hq
	Lnp9q2S/JderyfIh2CtpHciaQ0nYRlA1ANN/C4sb2lCOot59MUEeaH0LrQv0SpFs0hCzTSTIJy7
	BRgMwB71a/q3boZ2Zq2eNRvc1drvEcd69klY71yqmPWN6o4/qw23QLM5irdAw0bAC8Ee4FXaKK/
	5P/VQGsc0d8yHxvN7MTCNaEhs1qrI0/LlUH1AjEPnjtm/xWMcF0wg+YfHiE4OEnnzln+cS2+sPI
	RuWFGcPf3tqu94yVB93tcyy0LkogPtSEChCG9zsIrJwSDq4YHbwIUoncGZeOBAMT2poYxbd/MP+
	2Chr36az9q+leptCVz99l64oFcphYWEKFgphtzQETK93AmaMYVoWp0nAz8JyqOS3tADsRJCrTKG
	ZAQw98EmaazoF7ejVwzd9CrAy5a69H+eON/B8DP+wu/MMk6irXS4h8DR6nM0p4fR9lz9HRC2fSg
	Chnfd5jcZOkDwMeWsfigronemqIXm8sSkofqELawe3IyPJi8PV+JcrmtEGPzz7zTH2sazGYIcrd
	iwDLA2Y/MFwIKhmF6TBdEX2i58YfdZv+uODzXwlfeCsiKjJmTGvviBLYqp+cOYfiadu/w7UmT4I
	a6Nq0q+QqIzpXrFmn5C8sGXJEFcA==
X-Received: by 2002:a05:600c:621b:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bbeb87c0damr44132565e9.6.1796396165044;
        Fri, 04 Dec 2026 06:56:05 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm155657755e9.4.2026.12.04.06.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:04 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	linux-arm-kernel@lists.infradead.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Michal Simek <michal.simek@amd.com>,
	Sven Peter <sven@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [RESEND PATCH] arm64: defconfig: enable STM32 RTC driver
Date: Fri,  4 Dec 2026 15:55:50 +0100
Message-ID: <20261204145600.699013-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

Enable the STM32 RTC driver as module. It is used on the
STM32MP257F-EV1 board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..40b5c4990c4e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1389,6 +1389,7 @@ CONFIG_RTC_DRV_BBNSM=m
 CONFIG_RTC_DRV_IMX_SC=m
 CONFIG_RTC_DRV_MT6397=m
 CONFIG_RTC_DRV_XGENE=y
+CONFIG_RTC_DRV_STM32=m
 CONFIG_RTC_DRV_TI_K3=m
 CONFIG_RTC_DRV_RENESAS_RTCA3=m
 CONFIG_RTC_DRV_MACSMC=m
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
branch: arm64-defconfig-stm32-rtc

-- 
2.43.0

