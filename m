Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471112;
	b=EhZZTMHZL3gHc+Nv7sK5pRpD+nJnY/UkGlfwJiB4cBAETPoquBssXqRSiUFwGmfKpCSC
	 7R4Pp8mqpviIIxUqBAM+b9BiN+t5Rb6V5L8gBoUOoAUOFOOfvjipZb+QnPP5/pA4zgQR3
	 /Y4v51NNn/pWUM1+85po5cIlCj2FBJD8Uhk5npD645oOXPJw7djnANkpWoFeIYI+tGpcA
	 3OGPHb6/KOkvj4I0ozgHtexHs8NHL1PLEj5gt9eYFJZs4plQgTBAT+/A9Klx2lY8oXrpy
	 u3OQxTs8zdvarpHpLqxyyAt/QtEJDznDsfebnmRYYVGLhxuES+Gf55JIpYlMKusFI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
	b=3FZdyKcDzjaiwph8oGo8EIM7o0BgTtPZHKM5XTp5E6oZlsdJW+QAPX8hfQYcvMlZ3jo8
	 lKv0pFmXFvG5ZzDC5OMSTC3TSeQ6aKN4xiH0014zmSL2G/Ku/LqKYXH4guMorzFbEOKpv
	 cLWJHt0n80AKENEFGoUXB8oHLhdznrxvmqO+wVCeQjEfgaFotmI4T0QjPl8WhtOLsfwmD
	 UO8Ne1D4IzLXEv3/ruJXc0yaj5I6Wt0zLc4o2uowhAfj2F43k1lR+EoqAW0Tz4+XioWBK
	 +BhMAHSHyqHxYWbNWgjf9dZSSv1L6slHw86w2LR9D6QoZcaAgTVhvTycYGqiOZ7yJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JjZAFm9/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969DA606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjZAFm9/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so1570675e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=JjZAFm9/+VA0qwyHMljomMo8vVAby8A+BRLuRhBlZoRwJiovYuJe9p4gP9kbZVQ3Q1
         lcWG1VjSKd3FeCKUlUgJkKV9Y+IoBwX8+v5teVhmRIV5G4quZhRIKSftP5WMIXZv0HsF
         r5lEzLMkEIpn89jcLhSQoM3WQ0KtqeuHwuLYLctRwRBzEwU5pgDrBHlJWhTFQG6xBPla
         BT8J1/1OTJB0SvJtFPCn+PvHzE+7qmjzP3JDWXY8y7KEo5LGdfMh0ER7r2AE2Jbizq2e
         3qPc3Rthdjt4Yld+dt6Bl82FVZ7zJQDJRMUpml0cnZhYdhPvUSqkjptEw69gAy4Lb1S3
         BTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=Xy8h5/S8yRMxc1zrOyPNGjnB9egOP1aqvn9EnFTQPBhAyeUb7WE9j1p65HX8Z0VMPh
         AlKJySJZs1nakgsN1XMwS0fPWwPMREFdLM6+DNZx1dGXGUDzvVibF93le7RkN2r27/BF
         3B51mahmgqEM1vSejxK5b1AfVdHCpDQJBJgkaGjdArIMHUE9Pjk8Utw8UuZ1H3AHwAH8
         70RcMnqMkMUnKBiEr98O7GwVX0NM67h5RQ79NXy31hVS8viXBXliYsFSK9QGrn6GYxry
         ximv4qxnnxcNJ5ZtCBH8KJ0iAolHq+LfdyiBUI4Xb0qb33Rsx4Es31A6MsfsN49CiIjI
         uU/g==
X-Forwarded-Encrypted: i=1; AL+hErGYXA7FmD3vGoxf/qFA7wRsRx8uYK36Hrx25Pb9eNZLZtvgfhOj02GZHym5v8iws304M88IQpeYqbMnvw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8dAZF+u3WxNeClcNhzq8usNcPSKnwNZyS0dTtNKpcw7GbmUdy
	RZ6EvEDiKHulj5j8leS/fWVyT3OgVq5zS2bEigCc5YjFt2D38g0wKNJ5
X-Gm-Gg: AZFdTZcGDQMhmrt1E6xeONNLOwMH3p9CkxKk1BRuM58l4gx6Bm212ljYQmFZY0kJVz6
	rnHJ89LSG6Ug/jSQF9k+wJxWngJGNooPeD6ag8Pur0mf3HGYaIefe6uy5XKaqxQts0ZH0qsNbhf
	y4lgcUo7xPUNBkTblQga11C83rkelI/nvkPUz1jhJI71o2RYRssG8IaGIoBRwrpJZRIHPCOwPoT
	l35kdcnoQSeFaygQ/oVMDEAq9j+4nOHqTLuWz2AZW0LGfm8Xlilr6dcQVY4lNUryJcCvxvOODMA
	NLCmQvtQQeyKORd++SyAUSMuBeq6cag7mbrJwpPCQIE5DrBg95+zPQ94bAZms6eJG8zjZsV0QKA
	dOsVsn02BMi0b9LClbt6TKRe3FdoGDe1JR/Pl8FIZllsySZybZyxVhkWeQKLEzBZXWfXdmcTz+w
	mJP30D7mMNDsZqxeGIaFjsbGdMImeuWY1kmNBPAO9Cz7gSG9jxEsisBdauDIY6xKrQodw5YpPNq
	Ta7xBsLsxYqS2HVPMEQm2f0iQyfOwBg9/5z2YUkO8nvuJRnlBuQktmDowN7mZeYvOnDVLwgT+JN
	uKahnT6VzGZo/aF1grB6m8ry4wmVmltlmzjxSEBXeSYrSivZIdyrGM2fBXJllAdETD/5ZazUl+A
	xUYDl7uiWzusOPaAL+/HF/37aqkYmeCkMTIW7NUyaZQOYGnXnFuRJqHJCWfGJ1CARUWHfEtA=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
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
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1

