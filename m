Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104910;
	b=cor3vwonHnkjLj5NRFYKbm0Dk6RSmLw+iU7tJ5V7o1CVEWMO42uE632KPhhHa0YHkbK5
	 Gpiw5/i0zkDnHwptQhdBW+921+ZUx9GJ43PyKl90uF5wZvEYbGu6n5sV4ymDPILs5cAEr
	 7e2Hrc7WfjAH0Jf4VCcHeHrixdnl5w0AJFa9ugjP8ZyokIz5Z3a5vBZdVQCfShuhsp5Dk
	 L7eT0EKNTE+jLwtCQ/oaKwGsBkwstoYPJ3cXM8p8ZgpbRQKeU5wDxRkGT281KO73rbtUp
	 ulqiYm4Tq1iM8DF/qguI/zDqB45crrz4Ma+TjRmwDkgayRHsx9vXOljhAQffeUz3Kxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104910;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I4JIFxvT4bnW/x2nO2sye1Y14wkG1TFJs9A/MOz8jUc=;
	b=0lEWsn8OxjV8hngDoNtw30uSs1A/o2x74GsDJZofnyKE0zpkZrbWNpQLl6KKLLXpEgL5
	 RWgXOBe2GGkOzQdXc0AM7aPn+zOcV+5MnN19HqcQg6eYpOt1ZAvVZEtShibTlMiGYAZ0u
	 d8514/uDBe/WkCTuoNnbeaU0y9sfBPE5pGMdm0u788Cmr7kIODi7iFlAuLXN9H10Od5gb
	 sqHRNMVPuIsyR+5LAYVurPYy1kcPeyq2ydyauDt/up3xWuhefTf9ghp2krIKpehRfUjbf
	 3c7GFZfVIisWHlyQ2+QXGRtUuaSSaM7i0IZSOY6RwabZTk6pgVR5BiO9Qz8tBaM6N2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOwA0VkW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29B606A31A;
	Thu, 24 Dec 2026 09:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOwA0VkW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798104910;
	b=ppJwW4teQs3S8vytmOspCapyLfG1WjM2drjMPQPlCusNhG9wgEOortOYsfcJ4DuRxiHF
	 fHtsm+6txzoMgjKYpPBMhB6OsALOj9iokhPG+XYOjdzLzo2mbYI92cU85h4M716XN6iG7
	 9Jeahun+fHhiQl3fUy3nTk+IsTX5+nbxhrZRBinBGLOzft182+MxPMXWCP0DVS4Eb31UY
	 Zy4n5PC4JXg6qqYJSC9Mbt/C+luovVObfMrs9Yf7AH8KW+PsUDDX87AuCzFIFDJFQcIPE
	 GwqNjgxMaM0GRBJvwlcr/63HmKJ4vv4FHwt4WV0rt7vEbaGFAZ8SpjGAputu8lhcyDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104910;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I4JIFxvT4bnW/x2nO2sye1Y14wkG1TFJs9A/MOz8jUc=;
	b=A0womO1zvoAS5kEkK96JAcPWliLrIkOu+SkTiRRYb/JeMlhppO1ScvfSWglRGHO5+lEr
	 Fydal9xQt0mcGCsAZt9B8HoQRH7whY4jQJgydqI01y6nICKQy4GJ92hg1rXiG14D4Ksy9
	 KNdxIfFNemwA1GU1+L3TgEE94tWZ3QOwa6hBrLl1zxpjvFF0NPdj7cVyOnK04PbRxz2Md
	 4YbBHhWuhsgG6VzkxCDADGpAY13jTqX6mKnhvNDsRktQR1ttRoqmR2t14dKYNmDon+iLQ
	 mF+Vf0YGTfq+mda9IoAFCXs1bvg0uHZ0TEj5fDutPERvoNI3HP0ci/TIK+PA0zdm0SA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 681111F000D9;
	Thu, 24 Dec 2026 09:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104910;
	bh=I4JIFxvT4bnW/x2nO2sye1Y14wkG1TFJs9A/MOz8jUc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QOwA0VkWo4wU8C5JOqA7JjtRlmgtaVOzoxanF0EMKBj5gZas1A4u1kcMrC0gGZFnw
	 VrN2j/6W/LN3MOGj9TB4j7zjGh6n0q3lt6P06Nar9njB9LdRxC0OBXGzmTsLTRFzaN
	 3gfOXAIS4TOwvxej3KvEDDaKFKuJe2b3dzv09JhGrg2r6g6xuovuXeIxrCuAFE+18V
	 QI57xTT+RaOFTwslJ3NbkUYUXqPkFVuf6X7xmunBDhDoy+EAjTaXlBj0gOJWJ1Xrgu
	 XjUg+CetgQdcC8e0oqamM1bTDf8a3xxRuMAWkh3xet6VXO0iH4QaPxYLuZEW5YxwDD
	 TgEhCEaCsJqJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B104B57475;
	Thu, 24 Dec 2026 09:35:08 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Subject: [PATCH v4 0/2] Add Altera timeout bridge driver
Date: Thu, 24 Dec 2026 09:35:00 +0000
Message-Id: <20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com>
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
X-B4-Tracking: v=1; b=H4sIAETnLGsC/33NQQ6CMBCF4auQrq3ptEDBlfcwLkqZSmOgpECjI
 dzdwkaNxOX/kvlmJgN6iwM5JTPxGOxgXRcjPSREN6q7IbV1bMIZz4ExQQ2qcfJIR9uim0Zqeyp
 VKXLBauRlSeJh79HYx4ZerrEbO4zOP7cfAdb1LxeAMloUQmoBUGcSzpWf7uiP2rVk9QL/MDjsG
 jwaiglZISvKDIofQ7wN4GzXEKthjNZ5miqT4ZexLMsL8ZAooD0BAAA=
X-Change-ID: 20261003-feature-timeout-ip-7a93630de299
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104908; l=1997;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=WcDses56xxWkb99hNP8ZF1m13/dizsRznUpKJw66jTs=;
 b=OKk+J1sLHGyDxqOtB6BUbxre85n1ZSPnXqhrS3DQVbcxVOsGRRNBMPHdv7Kt8nTRbyDeaLtu6
 pqsgOuorXBwDVT3WyAmzF09e92LD+ujixz5ALHg1Ih8VuBhrzH+9I8G
X-Developer-Key: i=V.Yurkov.EXT@bruker.com; a=ed25519;
 pk=snJmgYVOKlp7aQtK9tWnEI7QTYxpPpJJvxdVsnxA7Fk=
X-Endpoint-Received: by B4 Relay for V.Yurkov.EXT@bruker.com/20260318 with
 auth_id=686
X-Original-From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Reply-To: V.Yurkov.EXT@bruker.com

This series adds support for the Altera's AXI Timeout Bridge IP. 

The timeout bridge connects an Axi bus to the HPS and provides a
downstream address space for devices implemented in the FPGA. The
bridge also exposes status information and generates an interrupt when
a timeout occurs.

The driver registers the timeout bridge as a bus and allows child
devices behind the bridge to be described as the child nodes in the
device tree.

The latest bridge documentation (as of November 2026):
https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip

Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
---
Changes in v4:
- Adjust compatible string to the Quartus version
- Use a new devm_kzalloc_obj.
- Link to v3: https://lore.kernel.org/r/20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com

Changes in v3:
- Addressed sashiko findings.
- Link to v2: https://lore.kernel.org/r/20261021-feature-timeout-ip-v2-0-a037be089518@bruker.com

Changes in v2:
- Address review notes
- Simplify error handling
- Provide better description for DT Schema
- Link to v1: https://lore.kernel.org/r/20261003-feature-timeout-ip-v1-0-8837c311d571@bruker.com

---
Vyacheslav Yurkov (2):
      dt-bindings: bus: Add Altera AXI Timeout Bridge
      bus: Add Altera AXI Timeout Bridge driver

 .../ABI/testing/sysfs-driver-altera-timeout-bridge |  21 +++
 .../bindings/bus/altr,axi-timeout-bridge-22.2.yaml |  86 ++++++++++
 MAINTAINERS                                        |   7 +
 drivers/bus/Kconfig                                |  13 ++
 drivers/bus/Makefile                               |   1 +
 drivers/bus/altera-timeout-bridge.c                | 184 +++++++++++++++++++++
 6 files changed, 312 insertions(+)
---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261003-feature-timeout-ip-7a93630de299

Best regards,
-- 
Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>


