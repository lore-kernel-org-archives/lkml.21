Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585665;
	b=zOBno2co0ZMtN0xYHVNPbRo3wIce3xk7KzeziQ1qUzKyxMuz478S5AaIvxu8pZ0t8oNn
	 qoOFwkXayKFfJYY5hZBmUKgn1wcgb+QYBbxaIE74ZkhDODEOBLznYLJBuUG+y1s02YCmG
	 u/4FEUCmEV7pJ47uDRPzy5f9UXClbn9yygPvwMRnLKMckfup8f+yBkA2JZAOaMZHk7WmV
	 bItZZ0SfoOO/zqzM38u7Rgd6j5uqHO/BV4IJCQf/mZ7GWHJDcIon1tTTydyNNNQoAvrMQ
	 sUgHXsyo7aCJQHMoBEn4LkMbYa4SLRKWSt0dtrkzmJlf/1gceRTbOsE335twXITxAIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585665;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xEwqQuC4TJQggbvmoqH20SZQ4WmsvFQLFbSNML0pcmk=;
	b=xpbG0uzz8QRDUc4wbNaE4b+M9z8MgpQTq2SflYTxkl0oZo9CXFcXwMKJVowziA4HN0ps
	 m125O0vG/k1jGQszcqb7fd0HqyrmF98gf9mMAZkagywGH1u41e8XHF9pdyLbiB/lqoaRj
	 Io85+u5Zv201bpgulTxY3ZdOCgeoNCASeBX4tVjjygt9CanxKFHsV38wJk7n7Gk0mg3UO
	 spOVIA+XYaQDPxkAlYyTcsGcIGUm8WCu6jfES02bs1vawQUY0zkWEAXI1+e7Wv6kN+050
	 jzQ5liG7bhTfu3KTtecZ+ifylCMRwXKN1HjlQYbZBtg13l99NaT2JdNHPq4WGaeW2hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0VzGs1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A692606A31F;
	Sun,  6 Dec 2026 19:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0VzGs1C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585664;
	b=mGKKO6kRiKQx3EOI6UMzbV3AgZ8jKUZgre3MPZWsAjn9uHLfcGWv5MOn+jjQgd/P/XOL
	 KmmtMRsQvhEbowST4XO7ZKLp3VDP4vGHoaDLtZL9ucFw1Tmn/g6EbpiggQzUCM1nNq8+p
	 6wpf4iVK6sWyXssKsNur5888EwTEshGtyr2Qc7rY2s4WhKhP9Dp/5RRPY90UK+IzxoGp3
	 yX5ydSTMLOLv9azh1h9qtnFQhM9ixktwdDKulCxrGD2M6JSuY03F4x+L8zG80ga57T709
	 c9nCODJYMZf5MgQEmp3ddGLpxs4aOXZ+ObSpznCR+uMfxl8mY++4RE/fEIRBnsL5BMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585664;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xEwqQuC4TJQggbvmoqH20SZQ4WmsvFQLFbSNML0pcmk=;
	b=L5gHXy6zLofthhuvKytwI5DNhOeULXGF/xa3HAq998rpBo+JeMuRvye/CPFOcEL5VA4/
	 4aadgP2vUgfTpxuzkFcYfZgzU9hsrqVBmSIUdqkhp04QtAqZ8qwqOMmEBp33m8XJh+s+r
	 jBa3jdS/xw8f+cIJhE2JabCoQsWNRtT97XyTlHeHaWOdU1CzfpKMHYuQFVRsfCrxOGRGV
	 PY6B2EWUOVvJOvSC95TMIsvTFJN22VO0HD5ZXGucDUGyQLGCzTn70vxqg16XzgivgKEjw
	 1/3amVPB/NmErvOc9K57qDDZIKOUkW0CJ8F4v9URSJP0jdsDOfwE5raqPa6wylR1l+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 641CF1F0092B;
	Sun,  6 Dec 2026 19:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585664;
	bh=xEwqQuC4TJQggbvmoqH20SZQ4WmsvFQLFbSNML0pcmk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g0VzGs1CwPWAo7UFyrZnvPqrP447u51UtnWm5DMcD3Nx5nTo+EdPjmuPhrMGLYPWT
	 MK1upXgdO1n45k//eSym8bo92cSAGNQnuHLivhYH4riCpdpZ4NBp/BIdgw9VnmQbW/
	 9GXVkwCcyepRsSvWnHST4CLmz1/hZZG+ZmNmlifGJxbhHiXMGHOk5fCl/BjH+KaukE
	 LXLVJbqpcxMay7UFAgG1rFtkOcBj6VmAjFqnyDdsuY/JLRc/jr1UhhWsA0QHPFBbSE
	 0G0lM65L1IX4vc3k6/GBtAUSOgYGviHIQF8LpietVcfOlJQDFL/7/jI2Q8QEhiRlq2
	 rHNA1/v1UwREQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC969508E2;
	Sun,  6 Dec 2026 19:34:23 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: Add initial OnePlus Pad 3 support
Date: Sun, 06 Dec 2026 20:34:17 +0100
Message-Id: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIALm4FWsC/yXNQQ6CMBBA0auQWTtJW2gVr0JYlDLIGCmkA8SEc
 HerLt/m/wOEEpPAvTgg0c7Cc8zQlwLC6OODkPtsMMo4bZRDnyZXYb8KynS7WoVzpOW1CVIaPWO
 ofdnVQ2WtLiFHlkQDv3+Dpv1btu5JYf1W4Tw/l+XqsIIAAAA=
X-Change-ID: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585663; l=1409;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=jQRoTcLpjqfOvD52dwX/VkIdrYf2eSS6SAXVGnitBs4=;
 b=2PCmUu649wLbaKIgoyqERBjbyAYcox6jaiR9KBqR35YukSI+KmPqzW30IW6sSLNKy/jZNhuGw
 5G931YTZUhpCU3zEgugqLIy20+MKavE2kpxrIHY2/PpLoAzDb1Na9US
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
WCD9395 USBSS, PMIC GLINK), Iris video codec, ADSP remoteproc, PMK8550
VADC channels, and UART7 console. Display panel, touchscreen, cameras,
wireless, and audio speakers will follow in separate series once their
driver bindings land upstream.

Validated with dt_binding_check and dtbs_check (W=1) and hardware-tested
on OnePlus Pad 3.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).

---
Lorenzo Golluscio (2):
      dt-bindings: arm: qcom: Add OnePlus Pad 3
      arm64: dts: qcom: Add OnePlus Pad 3

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   1 +
 arch/arm64/boot/dts/qcom/sm8750-oneplus-erhai.dts | 602 ++++++++++++++++++++++
 3 files changed, 604 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-arm64-dts-sm8750-oneplus-erhai-c9a3b9f45513

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


