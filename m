Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465170;
	b=1ZhfulFf+lEo3RE9/1i0UMOJTrixrCTk6H+DYdwnbIi8pL9lYXFPJYEB1GxK7mYMOjO4
	 +PdTXWyfpCg34DdIJIM+XungznGy/MiwqCau6MnNS2QZA/Oxt/o7tJVrk496kt4G1fSJk
	 gbAGPf7K62/kaBkVOWL/nwOHh8f8VQKHd1HWZvAPLXc4RVwKQmYMSVarLK69b1VSG/kDC
	 d4Fv+JAvFKRHTUJ9TO52xOlL6vFZzIVOBYGpYSCxYL0vKyItCN+jqu4aEhYhmH0fzg4Wr
	 yRiuxDYm+tE+k63rFxXk/r3ByyB/xcW+5VyDXS/Z/cM/B0RuHZi5DCZ2F+gjIcCN2Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465170;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BsTCav90Ub6E+iK8UCUQpODir6R4nSS5JbwtpZUHu+w=;
	b=WRWOxShhchohHu2Hs8kWySF77D8wIukRC5KRw1FBOvUwKWsPYyfMfCAe2HOMWUiUzZ/t
	 9PeC9r0RdzKO7GCO7HTTW7rCi9EQfc89l0D5fH+68ZrP5BvQaha7xOd7FjqERtgFGvm9m
	 S6kg7RrvaZklb2HmsF7NL6/KVFcAGffwXvAPdJxYmCHIDIJQWJpUMpgnWAynV8BeAt2x9
	 r9zngkMYvMQmPQLvaZhoJDXKhdtz3Xcz8/9vBOUHVs44z9ILfZMtQI7z0mI/w8Mp/9+IB
	 0BkOG4Pb/ceJe5lMzEufM6xJqEnoQ0mF/feZANnpHfooHKeHcjeeEzU9qAgQQxwYx0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5lTV3Ua;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F2E606A336;
	Wed, 16 Dec 2026 23:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5lTV3Ua
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797465169;
	b=2Erl2iOFeTGkKH5DIWMdB8CxWy4mo+zDNjzq6BjWwb+0ZPivFHOTtjgadzaq6fNdMhr3
	 3rC+uPOSGIaeKPhlKdk/N3Apj4/TA7RVe1I9PCmHJrL6e4bXgm95tVXYq6jAhv4sA5+pd
	 PwLIzqTcRd4lRAMwZbpvX6G/8irQ269dvDszdIkN37AHnPotFds2wvqu2QRkbtC8bdAee
	 XJPapMny4xnmVY3xEPB+rGk5TElQrsH2OY4VlQmcCwXcNzexIeKavmrVs92d+AR8pjrl3
	 Dc7HHnabMx765wbUsbtSQLZPAk7lyYS8n4YEP+Fg5BluvEd61/5WYFK3WayZNqU6iag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797465169;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BsTCav90Ub6E+iK8UCUQpODir6R4nSS5JbwtpZUHu+w=;
	b=0X4zd/ZBsxx0Ta77E9t9+sfTjbfTjmDes2/Z8Id+ejeTJ2LpQVUbdm7iPfJ2GLBudJHd
	 70XeyWlCkdR+ZkOCjARQXci597GNCV7U/LgSqWTP4C1QbbUqlGKAfZC024+YHyBuNHpZt
	 fNx9iNuLGu6AHz9erzDM1cX+siY/yavEgTS4Y1/2k6w5UwJAuu8W0iK47gXCfgveRoYmC
	 rAZauZcUjmk+hj9q1yP7b+C5w51jFIlhEXnd9B6tAgHr4qFzy8wrTVVm2dxyki/dOO6x0
	 68EpdCKYk4YvBxMUb4iEPnCNBc5zqhzVNXSdt4BtiGCyziJ1aNhEWuZ+I+BfXcrFkdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A251B1F0156B;
	Wed, 16 Dec 2026 23:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465169;
	bh=BsTCav90Ub6E+iK8UCUQpODir6R4nSS5JbwtpZUHu+w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=d5lTV3Ua3eCc+V1RRod3tNjYa9iusZXAU0U1O1GnJl81QgWWdigwJEfbST35HHXCI
	 8U1OqAkmATIeUaqY3HHeR5Ll0m4FdwirSFH8RfD/oPPM3WlTmT1CYnGOSrmUMMszK5
	 yLMUWKxycMEOi9QvupMKxcVrLO7rzUruafg76D5yKBkhh3L6VV1HD4w07kqnTwhGIn
	 qK3cz9O5te//X5k+1qO/e0q9xItw/4AVooie68QZnOSPKdNhK5krvGYpo0RACxKfEQ
	 1+bCtklqPX2zUAjdiS7b4q2YwaCkBcswyW2CKIkKFoTAI6q608qIxPE6v2VH0ACHg7
	 gCPSeSRIcthow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1BEA54990;
	Wed, 16 Dec 2026 23:52:47 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add initial OnePlus Pad 3 support
Date: Thu, 17 Dec 2026 00:52:47 +0100
Message-Id: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAE8kI2sC/42Oyw6CMBBFf8V07Zh2Snm48j+MiwID1AAlLTQaw
 r8LuGGny5PcnHNn5skZ8ux6mpmjYLyx/QryfGJFo/uawJQrM+QYC+QxaNfFEZSjB9+lieJgexr
 ayQO5RhsoMi3zrIqUEpKtksFRZV574P74sp/yJxXjZt0WjfGjde/9QRDb7u9YEMBBYYUok0xiq
 m51p017KWzHtljAoy75qcNVRxlXhKkWqUqOumVZPqApDbgtAQAA
X-Change-ID: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797465167; l=2309;
 i=gollusciolorenzo@gmail.com; h=from:subject:message-id;
 bh=sB6X4AmqUXnjqmLgMpqTAk1p7LgRVirLeNihyn0FHz4=;
 b=3NseBdugLN1T2zyd6VWHtmr8kOPpLj79FqP9oo6hbxGvs8wyIJ6QJd+LksJc0q9JW/O11yHSi
 vHBxAcwzCBUAj4xhY+KDyM3kOGeB8fVrEXj7L4bWpeUDABFfS9LO6Vv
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
WCD9395 USBSS, PMIC GLINK), ADSP remoteproc, PMK8550 VADC channels, and
UART7 console. Display panel, touchscreen, cameras, wireless, and audio
speakers will follow in separate series once their driver bindings land
upstream.

Validated with dt_binding_check and dtbs_check (W=1) and hardware-tested
on OnePlus Pad 3.

AI assistance was used during the initial audit and patch prep; all
changes and hardware tests were reviewed and verified manually.

Changes in v3:
- Document the firmware-reserved NFC eSE GPIOs (Konrad Dybcio). The
  stock devcfg image maps the eSE SPI device to QUP1 SE1 (GPIOs 36-39)
  and identifies GPIO 74 as nfc_secure_io.
- Collect Krzysztof's Acked-by on patch 1.
- Rebase onto next-20261216.
- Link to v2: https://patch.msgid.link/20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com

Changes in v2:
- Leave &iris disabled because only the device-specific vpu35_4v.mbn
  firmware is hardware-tested and the generic vpu35_p4.mbn differs.
- Drop unused &qupv3_2 and &gpi_dma2 overrides.
- Rename vph-pwr-regulator node to regulator-vph-pwr to match
  fixed-regulator binding conventions.
- Drop unused <dt-bindings/input/gpio-keys.h> include.
- Link to v1: https://patch.msgid.link/20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Lorenzo Golluscio (2):
      dt-bindings: arm: qcom: Add OnePlus Pad 3
      arm64: dts: qcom: Add OnePlus Pad 3

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   1 +
 arch/arm64/boot/dts/qcom/sm8750-oneplus-erhai.dts | 590 ++++++++++++++++++++++
 3 files changed, 592 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


