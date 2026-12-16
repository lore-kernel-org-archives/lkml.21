Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427899;
	b=n8W9PLM+5RwRREDcYSDGn2rsFR4WoQbH9f5RRCYSl3RZpMKRspGhLo2CgsT6SBUo0uIS
	 f0YQGpJ354IdqQgy0EqkrKiSx6RaXlsxkCC47WcmNn9zeT3pitoGpWpRTuFn6eIhIakQY
	 As1vmodojtMlIUYzMP/XAA5qGfjWSX84IflK2PJkbyzvOTuZFMwukHTHBOsioSe39AVK8
	 zN7JG+41c1c+BSBfs91nEOhPI2NgHV12qOu9wmYMACuFaHxK0lTdCqHIT1/wVbDJ4pv+B
	 y2Rxefv6mabjXlO91LdGLbMz1qiCKGQh1nBmxvwrinSxWgUh3vBNwEJ3bt03mneuIkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427899;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ywE1NMV1+E/3fgaulThPu4okru1wNKFeyDubCEj1o+c=;
	b=PZR9A9CpFqrtYe3tJg7KKiVmeKXh8UHIGt7oMvdoRbmn+S81tYc3RK+D8ygk/qqObdKY
	 ZiJJB1ge3nvCpjELh1RwXN5/qye3NBc2vudlAFh09r3leFGkwadxtmSTJ8IJ2qJzqecSl
	 qAr4OuF+AIjz3MdlEeErToX5TqjCeD1f6B+0fbnAQMnujQOgr3PnVB4oovMthpmZC0YRa
	 2mpDwB11g9rIUnCfFbT/VkMkKdfMxjLZTZCsAIHYs2KD/r/iAz3B+OwWo1wx1Hflb4pOh
	 zwtAI6ami+VuZ/Ex7BejhfPSbIdn4ex+8ltIMyQEXlsLTkcb6oLW44mF+IzOXSKbg5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS8puEwO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F84B606A322;
	Wed, 16 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS8puEwO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427899;
	b=V5GEa+xqGlonK3u3xjeDU6bGXCPeLc6EUUldob2RjCWpdkb4rFv5IojjN7+Z9YwQoif1
	 zE1WbUXL/pDR45ln716YVF/0Mmp3Xmb8opGyNQRMsuMI1ARgzkvjhqhheav/g70EEQ3cV
	 GwCX49uAhDExRss7xNybJW2q8vip/rP37FmHJgm3A8e6ranaKUv1CBrIT+14jGK/za2rn
	 vhMOzgObgSK3tD8PExjoxwfWnXbCUg3b2Xw4He19cb0xHOa22qve08XBbgLivz7Z4GCVw
	 zag5il2BHf7sg6KW/ypgvg7zDNkPn+3jrnpTzLpV62Nj7rPdkhLEehrUvlvgB5o5FFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427899;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ywE1NMV1+E/3fgaulThPu4okru1wNKFeyDubCEj1o+c=;
	b=ZKd3VwDraEnDWKXhA4+SGJq/Qug5skY31+CvKsKN0pRUuYkYFKuHSva/UYqK0ZenTUQu
	 FAh77nGdFlnPPdiK6q1YO5Pe3juRwWeP23oS7++my6KEOLEVifG/pj9NapmHZC2szR4JK
	 yuC8CA/JRlsg9IALbCSFa7hTB15Q/9pWEK/UNPqQZtgUM8t9y0ZWTVYs86SR6GyxynODg
	 zEkODjWaXaRhV3kkXZa+W9eY/onTIj/ehSSuB+qMtahrJEB4j8wmaow+azbiS8JlSVQcU
	 qkBFTp0ZBx98Orr24ilEvPH7Z6kj3ifrkpRk2NI36rD+D4BO+oTHLSv/uQ6ZF2w8r6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B01091F00936;
	Wed, 16 Dec 2026 13:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427899;
	bh=ywE1NMV1+E/3fgaulThPu4okru1wNKFeyDubCEj1o+c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HS8puEwOyA7faWxCEg8RC/EVipI/R9tgJFlRHfGtUdMyIg2dV90ohBMbfz+2RiI2p
	 jrHQh716XPhHTk28EdC/Ko2tHKy5yXfPtPpQ+RKp4qmLrH9CfkFZAf3iBsRpsh8gsW
	 EUiSy5fEfEVubpP52fJxvKoYKRWLXCpfl64LvByp3leI5g2XCr7H/A22eeEVWuZ6+D
	 iKT4QV0+JbXQOZpPU/w1Czs5vQ1p1PnzzNq4YZ3jVqtm27W/9WO8w76w6D22V5CNXX
	 eDUfyvxY51tuxMasrOqw94ih6lzjuCBx3VLLFvQifDyTD1QfdtMd7xzftscagHH2vS
	 iTBfJuC+mTD6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F8875470C;
	Wed, 16 Dec 2026 13:31:38 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v4 0/3] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Date: Wed, 16 Dec 2026 14:31:25 +0100
Message-Id: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB2IQaz2KsVF4oztCMaSiSKId
 ze1y7f4/wDlKKzwLA6IvInKEjLqsoDh48KbUSgbrLFNZSuDvsZ5CckFh5QUHyNR23lyjTWQo2/
 kUfZ7+Or/1tVPPKTfBc7zAjHx1WVyAAAA
X-Change-ID: 20261210-b4-montana-dts-7fdd89bda620
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427894; l=3097;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=1RwNR1BHYEz80JYc1pLTdix1Yf18GFn/akve2CHOV4g=;
 b=U/6IQ0+MXr8ZG/KKrnRMctjD8SNb8KPc2DpaPuspiszyMF5HZ0A5wENMwuS3D41Y0pXygFzTl
 Z6KKF4Zqvw4Cl2Z+8n4sCwP9sf4TyjVS00jx1KaNXXjyzH0Kvnha5qg
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds baseline Device Tree support for the Motorola
Moto G5S (montana), based on the Qualcomm MSM8937 SoC.

The first patch documents the motorola,montana compatible in
qcom.yaml. The second patch adds a minimal board devicetree
enabling the PM8937 regulators, eMMC and microSD storage, the
USB peripheral controller, WCNSS WLAN, NFC, the Synaptics
touchscreen, the Lite-On light/proximity sensor and the volume
keys.

Panel, audio and modem support depend on drivers that are not
mainline yet and are intentionally omitted for now.

Thanks to Konrad Dybcio for the v1 review and Barnabás Czémán for the
v2 review.

Changes in v4:
- Move usb-role-switch from msm8937-motorola-montana.dts to msm8937.dtsi
  as a separate prerequisite patch (Konrad Dybcio)
- Drop redundant dr_mode = "otg" from &usb in
  msm8937-motorola-montana.dts (Konrad Dybcio)

Changes in v3:
- Link to v2: https://lore.kernel.org/r/20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me
- Add qcom,msm-id = <QCOM_ID_MSM8937 0x0>; (via dt-bindings/arm/qcom,ids.h)
  so the stock vendor bootloader and U-Boot can match the DTB without lk2nd.
- Change &usb dr_mode from "peripheral" to "otg" to match usb-role-switch,
  and add a blank line before status = "okay"; in &usb.

Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me
- Replace reg on simple-framebuffer with memory-region = <&framebuffer_mem>,
  drop the @90001000 unit address, and drop the invalid stdout-path =
  "framebuffer0" (verified simpledrm binds to chosen:framebuffer on hardware).
- Rename vph-pwr-regulator to regulator-vph-pwr.
- Document gpio-reserved-ranges = <0 4> with a comment (FPC1020 fingerprint
  sensor SPI on BLSP1).
- Sort &tlmm subnodes by ascending pin index.
- Replace linux,extcon-usb-gpio with gpio-usb-b-connector and usb-role-switch
  OF graph endpoints. Testing on MSM8937 confirmed that dropping extcon
  altogether prevents USB enumeration (ci_hdrc_msm skips
  HS_PHY_SESS_VLD_CTRL_EN without vbus_extcon or role_switch), whereas
  gpio-usb-b-connector + usb-role-switch enumerates cleanly and recovers
  across USB unplug/replug on v7.4-rc6 with CONFIG_USB_CONN_GPIO=y and no
  extcon devices present (note that CONFIG_USB_CONN_GPIO is currently not
  enabled in arm64 defconfig).

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (3):
      dt-bindings: arm: qcom: Document Motorola Moto G5S (montana)
      arm64: dts: qcom: msm8937: add usb-role-switch to usb
      arm64: dts: qcom: Add Motorola Moto G5S (montana)

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 .../boot/dts/qcom/msm8937-motorola-montana.dts     | 422 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/msm8937.dtsi              |   1 +
 4 files changed, 425 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-b4-montana-dts-7fdd89bda620

Best regards,
--  
Devon Openheim <devopenm@proton.me>


