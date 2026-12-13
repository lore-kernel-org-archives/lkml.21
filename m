Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=A1Sg7Rn1QA92FklZAQycRIviFE0oNpVZdNq3rdoT1nTo4pB7sQZ1fnHjOVrVM3qWifme
	 BBEfusI32OeCvd38u6aGG0rvuY7R78dVlJIQAAQ0hD7s8DNSj0+DzLIGg8zOE3Bkb+gzu
	 x6yXT0sD/H9tcjmO8x4ZC0RXNino2cCNeVJfN+wTjKGDjPVu6zXLo3tGXobXipfkz7iXG
	 T+u9y9ZjVOk0/uvYS0iBGgsgmjpty66LErQX+vqo2eM2nRDTwcXV4uJ3/Nv6QTYs0Yw2Z
	 ZunYn50nZCyRkpuhTzY9ILMn3MPVfb4vjiFjL+HEWjwQDoABZPwWgGgdfP3PF6mDIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
	b=V9Pq1xYowZ3O9/tvMoVnfBo4FUqB9aByRusaz4oFkPhoaq6vl3Dp7o5XsBbFoxRmFU6n
	 0SZmeE27yTiMbiFuMhsGYfEAU1+E2lGE4GHMcrl0xKsRs9A2ReJRmTdDuczZB5Y61nPhE
	 9kJKNLYRuuGN+l9euLopqUIgcJUHxfn+QcS+JjlIIsKNqgPmgk5o1ieUn+//D5Zl1zF2F
	 J2S81saBzDDlJoNO17xoqiCtBsfbZ1bZAkAKqyIf00sSsBGutZFwpqhEuAe7m6PZSnD1U
	 6GFg9r+VsanXoShQwpew4jVYqwM3WpCILaGRkoUna2KrJWnkC0/GNZnGShuOZSrrwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28D860A6F7F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28D860A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27727235e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=kSj8mkEw6CnFyT6hi5VPMJz1FwoXbdSfKmgJmprv8FMFzczqpbrqa72teBdm0fhe7T
         kI3BW5GZgYj9gCcTDhF2cN5B+HpZPlWE3Cn/E2pWOWe8P273wTIC90mjX1/3CtIwQAtP
         urRGxVncvsltFYEO0kKa8yD++XuPzv83AUqkuXUzj40HoTFzwWCR+Pjne7Xic/IS1Dtq
         aSd5TI1DAJlCTF7mOGk9GCo/Pi/jhKGMmVIU+Y/6/LMDkwejnmbjhICWXaEMEGFLIzFc
         Vpb2GBOb5iaWFBXEuRbx3qSPFHEonusLjNM/dW5VmMHrHnytrfr9tA8qngb0e8ELXTHR
         V18w==
X-Forwarded-Encrypted: i=1; AL+hErE2d8W/1fLIkzB9T95D9JZd166PO94VFyFUoamyx8LEJAT1ykwY8cRrdl+0OukeJLoRZtWiJwsmzFr8JFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zAiAmorHZ4DuPWLFt26PnNuyuhzSn4izaO50iiq7rAl5kaeVN
	OtAuqkqk2QiGcAsTW4xk1+f/8Kcp+rsdVCP/1W/xF8gQcYTXMcFmG0iy
X-Gm-Gg: AZFdTZd7xwiykFQZAoSYxQAMtm9aasG07HJlZ9ptR5weTFxOQQfch8cpwnPfp7iEbXn
	6S0SiAaxgH1E8nLHvLe5PFeI3IanwegpqzMJdCIfmIxFERcKubIs390FscnPzLawD/VHewmQJSe
	dpOT3TTa7vtM3mrTIFZDX/s0ajHYQ/EOABqq/S0e3B9GdxV/jgwYdhWNzWL38joESm8LnpTtdC8
	/Kys+Q7h7p3W3JT11D7jvd63Tfme7SLzL6Ao4bTUuqcT6zD2QmyjNE01piQ3v3Hgp+zI1gzNNQ2
	IgyhI4ilvHghSMe1At/guxIFQxF3MVj4fal+M2vpJ9ml15M2p324UtejHV9M6AYxZD9J6CMPVcv
	Y8ijjRjjiZp1ymHG397JhwiTY8JTMmaStCvXBML21RATRBFf/oCLDtiuWsuR7rZ7PXIF3w/six1
	9qqbbinvfxoremJmBDC2FeeKUOtRU0FJ7GXbDOQGdDnFtCnufupGdjCGXR84nhTSZ/EK53A/Mcg
	ckvwrSeLGS0cP1Tk7uOwkPpZ86neFd9oh8NeXsXXOxJSHegdcM60LDgjN7tNhY1V4buoobNjO5b
	IPGDRnF4NXA/QuK0aiVzff3M2mS+lWBXjVTqyz2hR2DgHd38UqRXXdr2x0Sd49BBhHtPszykGRK
	4rrePV62b1rn6vkzUVSgB8BSK/ddb2EkK6rozQe0QoHmZUQ==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

