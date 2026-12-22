Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=WowGkjaMSnTQPdW/m0QuHuzRE0o3vid7f9ZSAV7tsEkURJzYBp6zB9yF9zkpH6P0yCtr
	 yrW26KgAvRJADwnQ97t+hwL+gTBNXErtGuSKT3k5uJnx5n7vU0w1RBTVMlQAG7YIHVRjM
	 8d6QV1T/0kBod+BCKgKsrmGRZxUMQAPNdvznqtskq+Ba/S1FAFSCCGyRJOpvxudq3mTl1
	 S+f+iqUzPc8D5U7no7lNRA9fpn6TBtHu+v1H5rkc8u6f2/r07wen1venLaxNcz752N2B2
	 IvfLp0sap/nHa+/yOVkpdN6lRBwVcJIR07KXm7Rv0jTTAFxu2Pno2y9StucF3XrUfIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
	b=jKnn04FaI7Yszzoa7grhhn+eFaYT9hQHdgQs29/jLHrcG9B7+lvmaofa+goM1yeT4nN9
	 56Ra7JukQdW2CHJTIwWvZXMeCNelNobmeJL02vTf948BucdZm3bhfC//W1WmnUHOUHSbO
	 MZLyNuxqbPWDFXXbpw4f3ZuuVj2+l1UjZrhUvS93Bf53h+COOfldACTMwQPWElgm/E7U3
	 n7b0sWkxQQi5Q5oJE5FLv45VSfQBiOn5NIjt0SoDttn9Ubol2y/3dnOew8LgZ5jQOrQtn
	 OizdkCGhb14B+byopFrWpki0gtGObnbPk69mU3rm39P92RmuzRVz4JkWDDId9/lLTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6001D606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6001D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566cf8359cso145859266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=5ddINsHeoZgJBwt7VkYIjr3xrmedEiImxcHN5C240EbJmNzis2hPzlIK4nyDmrNHoO
         g5btFxGKU7aRbMjCNaqTXK4SR4DsxL3gVAQKambE/8o9UDVIoo10sQxU7HQjds65g2UD
         u6A3fhecDZNoHMdraPo5OmAeMSoc+ZzxyRl/Be7SUOCnNLoMYCBtg/NwrJjZYdwgk6ca
         R27GRkIWCJAuK6iFHgPTAp8BUF9vY9NQ0bbYbEbQsKzg7fAtZSgP2x/gdAGT2XL5kVpO
         UyCuk8vtFlSoB9ZpXTiWgHo57UPlKoPgSaHEz8G5XCcJVprRESEulonEm44nJ1PRsIP2
         YrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=Hgcmuvra2sZ2tPG2bD/ztqtmQ24XAJuAnbfoJrCHlz6aI11G3+VDhY7dn5YstmoGNr
         M2VKSBsRo0dRNBqAxY4MKrL2KCcGUBBuX2XTujIFrbQK2plZoQ3ghEGhJjzgBR7M8mTX
         TZWLl8qGQKLFiDY5Eq+DIQB9PmebhamYO8FhpRYCCPQBa6uJSZs172M84lKTA4rNd51p
         F3sMmspGmqx/fK4Aa8cjQd/9pERN8l5Zvg/6AC775nP2l3BO2Fy5K+2EBxd/ei4vKe16
         XSV35iz0GMFpI1cOli6jPLAx9FJpuVDXqNkMc5/lT3puEVZtw/aNd12KtCN865SVcaSJ
         rjBw==
X-Forwarded-Encrypted: i=1; AL+hErHmse72XMcrdHOyWxoE7ntNioNdpnJ8qt8OAI7YNYcmHN4RUtxEGXbvsG7p51K9YI91lN8zaZBoz1ZNYpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbv0hKtm45jbXQesMKwQs2ZlKPWvgqN75N+eww1VMn2VsFY2R6
	DsSh6ATuRh89qOlSbc4XBjPfWXMXKgSskBrBGtmW95SqNCgu7GzwJF4z39SqAv5MskM=
X-Gm-Gg: AZFdTZdd+I/lqCigZ0AlS49qbtpmMD2RoTF4Rf4G3aHsb94Chm/WQqkcpWASiH8sOwr
	B6X6d4nAhdOFWdy2D+rLTPnfubUTCcuYWYO2dKCK/GZSZ8HcgbaAnotg5r/gd+UAJXIP0cmoHL/
	jssND0EBzqBVEm2LCDWMLjhQi+GaID+l4ayJKW+Bzevs4OJ0XojAkg22wIvUDaJA6wHdfUOgelx
	qRRaH+i0HgJvTI34M335wZ6n1yoz84a6qg3EALcpNDhdKcWnUnqjXPnJzMVQ9TxkQjalfq9Rg1W
	YTbSOMCNiq7z02RnXP9LKSSgEFyGRa1WbQsz/IT4JfNVmzwqzgVY+OakxXedIQNh8ZL7CrMfsI3
	lmDUYtk45RnFffksNlGiC3JpPQh0KhqYrDWUdcIjSO9NDKJUN5X6oPbYBt8sl2esgvVYbTpIR+l
	2gG9eBJRMGXfQ3a1Z3Ri0rO9SgMphqqvV0ngz+N0f713zoOh3/YcY6WVq0iurOxIU3T3+ljJnVw
	ypBujDmI/vpfCFqx671bQS6kwR1bRCNUnXz+m3po++ITRWgwhUgTcJLPD1aKULLJRmRVRQ9ul/l
	UqYwx2C19tK2O4E60Sicen5Tm99E1tK9EqCR0jYMbDxFoRTKu6aLHY+S+5d5029tV2qEJ/GNXkJ
	BnNCPZxRaEqUnkPlEOxMIAEioras1
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c59ea7c064dmr169980866b.8.1797949942682;
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Date: Tue, 22 Dec 2026 15:32:15 +0100
Message-Id: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OSw6DIBRFt2LeuDRAW6qOuo/GAeCz0kSwgMbGu
 PfiZ9TRzUnub4aA3mCAMpvB42iCcTYBP2WgW2lfSEydGDjlgnGWk37KRRKhaqRaNAW93iGZe4+
 NmbaiZ7VzGNQbdVzTh8PjZ0gLcbeBkgGJdl1nYplZnCI5VgSsFa0J0fnvdm1kW+L/xcgIJajFT
 RQoL4rpRyON71tn8ZyKoVqW5QfIV11H4wAAAA==
X-Change-ID: 20261218-px8618-6bde0c6f9047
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3009;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=yzfPphWQzfA7XrudnysHHhOZFk69M5zrRrcUtfnMy80=;
 b=xHd7RFYGW+kXW9KAWlBgJT0/D+bh2sNnymHmM5OT0jdxScS/7UHJs2vKMF5RKe4HA+kgNnFR7
 1URlgOPqVzUDuFQME/EupxezxLbEdc4WKIMecM9eKkOssEN5s9k0sT2
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 +++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 227 +++++++++++++++++++++
 10 files changed, 575 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

