Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598471;
	b=5HYW6yjQNKdsOiWcfk0uaZrxKseQPBU/wANrOuENVOfU8V3ZvEFmHFWo6ShDCdte2BW6
	 u7TK5uXFhTuIiywWg4ySTo3x/BHummL47oYyFpTxuJ9PxBZPCIxFYmRTPmHGj6XNBLnQN
	 YLi7Ph2wrig2OxFKETapovW31fOD1IRU5OSJQymL9AUxqiV+T9bCDUl/gUgGwZ+AzB16c
	 mj4KuC2RNfFZylljI81sq2TAAfyOJo6WFZeazNoDm//xKqt5XFE2bJdmeyMnFrBnzzQFS
	 qapBbtrfFVwTdck0XnpFFAg1s5p/Fm4Ku0+fYr9B2oS7tfU30sqhZfvTkffufpMDHZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598471;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HdnapGXKHgm1ABrBnJ0UKJQNzV5RXauFB8Mfspdk324=;
	b=oMdg3KH+60Kn484PdiGufGQ9oClzVuXY5JTpmg24fVj6KQHoZeat9E0hodeidFzsNj2+
	 LdxGT4oc8q43PCvtSDwFSPhJMQ1fyePH/gdDusiAAY7P1Rta027HzP7PsxxQEze5L02QY
	 8Wild51ZHTr4bAkHJTwXVDwpgV4r+LdgwWOSQp9opCsUibM5UiZaoeHdyt4UYhEuEPK85
	 Dl0vsgCJamx0RaEs4nYtiHBk+Zakav8k8/Qo0pUiLyH0NpjHcEsL5QBMWVXfF38OG2xtg
	 DhDLwisD23zdOdo3ByaSBWkTliHwWxckbDfIQJIaYwHlfj1S8i52afQ2DAuouBBs1AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS3SLkF9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2C3606A31F;
	Sun,  6 Dec 2026 23:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS3SLkF9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598471;
	b=hlFmreV0uPSD1abZcxTXVciS/1EHjP191C6/Ye9vQEsEfjWhm5ZIrM7uB64zS9wGagPU
	 PgdEnTuQxa7MHQ574ku3Jg7nEsYMWe5aMZHBhjzgv00tn4EidjSYk/K4huPh49vIKtea+
	 X7eu5FjdwgLe9iHCWVHCN8MyishcKg1Wj5U4xaAEP1K0/VC9eez4OumwnbhITwcIHKIbp
	 4XkNGKH7sD8LvwBWKqk8cjYrsLEN+itjN9lL3A334ZrATuLKASom6nnCcms5V7RtT3Ly/
	 Oa06RZoHiprvUYu7M+2aw/8tFz8scKs7T6GO8ledHNy7GiANi3S0pCqEl4jqCBYdIIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598471;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HdnapGXKHgm1ABrBnJ0UKJQNzV5RXauFB8Mfspdk324=;
	b=OtB+MEAHLOMAQBevrRHCYDelpL9pwZ7nZD7+/96s8UIBNjxwDxtFT/icyBODfNXJXkU2
	 1rQqsh/VIIZwwFRnGiK+OaL9TadJ00cNtxOShYglr5ZTOD3knXqy4XmHtKgBBwBlPKJS3
	 l1lC0Gp0LgD9fU4eFehXc1Rmcl0lcpXpgBWMhk1FB56OxMc2xyzOGtM0et59h+Kq4x0aH
	 +vbedBuy1MuIQUByJkulgKH/5p7AlAuMRrTItWo/1XtkAYEdiPmhjP+KLIVVXcaq6iBFN
	 JGRwR/QMldArv95BUmkZo+3n2KMMwtS9CdxoiZVseMWIUf+6MIhhAVBP63QJxIH9xIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E21591F00A07;
	Sun,  6 Dec 2026 23:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598471;
	bh=HdnapGXKHgm1ABrBnJ0UKJQNzV5RXauFB8Mfspdk324=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VS3SLkF9OJwBlhdobZNjlCQxM3QfmgjUIozBI4TnhaWIlelCyzZS4JYKgO7fi2dj8
	 nEfyiUXHeLlrD72xqGBMaSBi7lrubh9D75FuWSshKBZbP3Cjnd5CsMKqi4GUdAsQ8l
	 UiWiJOx8j6hgLYzcS9I9SsMQEgo+jdcP7/+xeJHNytyIYAVHZUeCHzhCZZQLbUsFr6
	 oE7bGgWaPC6fTQw/Qry3g8zj6+v2oFpsK4PWGa/bZL5oqOjCiTD9koc7eieJhTVCKm
	 /9ZF7rtPrJkowRUrR+SRoIe/kbC6NVRxRVEmOUEU2fj4UEFP+No57XFt1FXTbXYf1Q
	 I8cggNYi2GaKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D5115099C;
	Sun,  6 Dec 2026 23:07:49 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Add initial OnePlus Pad 3 support
Date: Mon, 07 Dec 2026 00:07:46 +0100
Message-Id: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAMLqFWsC/42OSw6CMBRFt2I69pn2lfJx5D4Mg1IK1FBK+oBoC
 HsXcAMOT3Jyz10Z2egssftlZdEujlwYdsDrhZlOD60FV+/MkGMqkKego08TqCcC8nmmOITBjv1
 MYGOnHZhCy6poEqWEZPvIGG3j3mfgWf6Y5uplzXSsHkbnaArxcz5YxOH9HVsEcFDYIMqskJirR
 +u1628meFZu2/YFmhH9bt4AAAA=
X-Change-ID: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796598468; l=1863;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=MpXlwsrvb3pDmdI2JOCmhpPok0nFNeFyBW1/gtGcZ7g=;
 b=a2tOsMGRR+otCJJ5f7wZA15yxaJ+7EG3AbGHUkIwXhG6RKoaLzy/MxY8povFN5jKo1KgXvlNc
 77B7Ry82MsYD327LQSRQeg0KOvZW34eWB+vhFhu1qGUf7AjLJrD6STx
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

Add the DT binding entry and initial board Devicetree for the OnePlus
Pad 3 (codename erhai), a tablet powered by the Qualcomm Snapdragon 8
Elite (SM8750) SoC.

This initial series covers the core platform components already
supported in mainline: PMICs and RPMh regulators, buttons, UFS storage,
USB-C (DWC3, M31 eUSB2 PHY, PMIH0108 repeater, QMP USB3/DP PHY,
WCD9395 USBSS, PMIC GLINK), ADSP remoteproc, PMK8550
VADC channels, and UART7 console. Display panel, touchscreen, cameras,
wireless, and audio speakers will follow in separate series once their
driver bindings land upstream.

Validated with dt_binding_check and dtbs_check (W=1) and hardware-tested
on OnePlus Pad 3.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).

---
Changes in v2:
- Leave &iris disabled because only the device-specific vpu35_4v.mbn firmware is hardware-tested and the generic vpu35_p4.mbn differs.
- Drop unused &qupv3_2 and &gpi_dma2 overrides.
- Rename vph-pwr-regulator node to regulator-vph-pwr to match fixed-regulator binding conventions.
- Drop unused <dt-bindings/input/gpio-keys.h> include.
- Link to v1: https://patch.msgid.link/20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com

---
Lorenzo Golluscio (2):
      dt-bindings: arm: qcom: Add OnePlus Pad 3
      arm64: dts: qcom: Add OnePlus Pad 3

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   1 +
 arch/arm64/boot/dts/qcom/sm8750-oneplus-erhai.dts | 589 ++++++++++++++++++++++
 3 files changed, 591 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


