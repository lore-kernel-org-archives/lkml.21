Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588679;
	b=zLQI4yQWsM8fhSwrtCCAjoOkK/cfyVruzp4nVyC4xbThA+hc/ozCFOOmbQDuxSOOs9A1
	 a0VM4ofcXmGWRRZ2jbO8173snGbRBCVQYxUXv/jcE6wzrJV83LC1cfc/yX1LIB5vOb+Ih
	 jmqG6KN07xv+XNHnUNGV7HvSH6X8KBDl8iORWTDOiQTNOylxc3Aom9hR+H5AMKfb0vUwL
	 phCWk5SckNpKyBpr8TJK/JtGM0b8TzmzZzg33+Ix0Y0XswxVvdBAxlUJ8DpIgPRKw77s3
	 HxwSNa6ucy8q2TLxuOC7JTyVnLrNRWEA4tCp/clceb8IuTkTqB6YQWDMbmTKYuYp/+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588679;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RmLoncuXImnglfQe7/C07iMIf4DXd52rCBfuONlmw70=;
	b=3C1unDRzJpG/+WMZFOyr/9/iWho3uEbPdvvaP65hXSUBRrptK6v7LhrJLvAHN7o5z/yF
	 o8Nrgnkmutn+NiY2N11vbZ5ziR+eaXtWWHfYVsSDBVCNngTlCwQSbQY2IcxTkZOcQJq0k
	 2s7IiCcfgiDEUK23Wrg+H5NKKFmNtgEuSPQ31x9yufSWcQA7fuW1uayTDUoWsfHyD34Z+
	 N08uTc1bfXY60ZBef/RNdSB2HQca2LAA192Bcun8O1xMrMXhLruvPiZM70KdjRZ45AzId
	 h9OXkDUdnYm3jls6eBsI8NIl8VgLFGz3goCHaUA6z59UD+9HT/KN6iaZZgwKW/kEwkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAxzJlU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0080D606A31F;
	Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAxzJlU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588678;
	b=cAu36gowIK0XO5bghd/2zNeWTTkztUh2R8Y2tnAyovq54aEsW5yi247W9byYmw1dDYHy
	 +tTzZazUWe10/VlZvnX9x4PGPChM2LjWnyIvZWnrsTUpJIF3BXTiINN4fN0krEF3l4QMI
	 bnm5/1uKDVBf0j8dmaMYSTTtsUeTwJHsFxjXZDtXueltXqKJ75KhEpZJr5SPEhjt82dvN
	 4ks09LpT4LGw5xaT/RUEcv50whIxa4ueKjU6qWgAipVuXBzhDSTtmFjThJsKxatME9MiI
	 ta2pB+jkHTFr3EmHWkrrvfxEBS2KwAtYKUvTTY0yOEMfw8jJkEgSZSIEjV9hNQ1UuGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588678;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RmLoncuXImnglfQe7/C07iMIf4DXd52rCBfuONlmw70=;
	b=zgf3yvTBuTVOa+EMMQZXP08J0+4lJtmjs4VRhKGkgWm3eOYjDDu4kfNvFel/g0sQyqvZ
	 Dn4sGje8ZHzANn/8+/aiqRZEZsjjoh5utDOK4ZKdA+40u4FqcTeH3KiJ0/8i2JN7sSnYa
	 d3uOpML76ydi0KlGi8BgM0nfHJKFqUWvOMD4ZRRsuKUUh+rWaE8aYa1ixFxeRQGoOu8KL
	 gDM5Pswjh6gOVcNpUiATNomcmpR03KQ4uB6cJwLeAJh4CAsovxYv5mLwr0hfE7Y+tqUxg
	 qM5rPHMBXxdwpoDIiObdGSy5xtyZOxmUxf8SW5MwXRaJYUSD0IHqAaMagtnl2pH/97w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0A141F0092B;
	Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588678;
	bh=RmLoncuXImnglfQe7/C07iMIf4DXd52rCBfuONlmw70=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YlAxzJlUcITi23Uq48iXVsthptew4NV85EMjFiu/bHEJMSLrzG52xVWvKkKP7mKJ4
	 ABhIFaR7fMZ8QhtUWJ1/1tXO28Yh2iG22KF9+FDVdALzVZjAcljcR11/z5MNJEbEAk
	 3Ex4YyYm7HDL/zjVGxPUBURm8U7wp3hwi8GNp6/zrBJZz0sogB/sA0sVicez4kRUCT
	 qYROBHBsHDC9hB+LZqlWn4aeyNB78aQ378oo8tO9H5auCzBfYtdLJyCi9uOeH0AM2M
	 nZEbYnhAAWkEBPPIq+btIOfhgBK5/bFNuXGm/qwGfnJ0aH+mysz5YWVtBUBjUvULUD
	 PdW5vQOKwbbPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DFD05090C;
	Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Subject: [PATCH v4 0/3] arm64: dts: qcom: add the Xiaomi Mi Pad 5 Pro 5G
Date: Sun, 06 Dec 2026 21:24:12 +0100
Message-Id: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTW7DIBBA4augWXuq4cdk8Kr3iLrABhqk2kTQO
 Kki371KNlnU6vYtvneHFmuODQZxhxrX3HJZYBCmEzCd/PIZMQcYBChSlg6asM2sesJb9mXOGJf
 L7DHygZOaiI3U0Ak415jy7akePzoBp9y+S/15Tlb5qP97q0TCGGzgNDpnLb8Hf83hWssYv96mM
 sNDXdVLYjL7kkJCFwIZtknKvt+X9EtyxPuSRkKSjic9Jtcb/1fatu0XH/d+GlABAAA=
X-Change-ID: 20260730-sm8250-xiaomi-enuma-e878f2c08413
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3229; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=xYYrSKuI+vtY8/kLjSNugtgyGywT624oaArTOg1UAFg=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSLHmlZzRyjsSvy87GcEkPmcP/4h6cSvKIV9G2X5eSxK
 +odqv3YUcrCIMbFICumyKKXFrTHKvjl93cvfofDzGFlAhnCwMUpABOxC2BkuDz9f8PMismO9y+2
 mv7qsHrqE/ko7KrKzj7ZpKm8H7/zZTL8T/p++dCRByrGb+wPpwZ6nFuzvn1u9LlGx3VtYl+tH+T
 +4gIA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com

The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
Mi Pad 5 Pro (elish). The two boards share a design, so this describes
enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
differ: the board ID the bootloader matches on, the panel compatible and
the WiFi board data variant.

Unlike elish, enuma shipped with a single display variant, so there is
one device tree rather than a per-panel pair. The vendor device trees
key the touch configuration to a display maker, and enuma declares a
single entry against elish's three:

  https://github.com/MiCode/kernel_devicetree/blob/elish-r-oss/qcom/enuma-sm8250.dtsi#L309
  https://github.com/MiCode/kernel_devicetree/blob/elish-r-oss/qcom/elish-sm8250.dtsi#L294

The panel itself is the same part elish uses: both trees pull in the
same dsi-panel-k81-42-02-0a-video.dtsi, so the new
xiaomi,enuma-csot-nt36523 compatible falls back to
xiaomi,elish-csot-nt36523, leaving room to handle any difference that
turns up later without requiring a device tree change.

The WiFi board data is already upstream in ath11k-firmware as
bus=pci,qmi-chip-id=0,qmi-board-id=255,variant=Xiaomi_Pad_5Pro_5G
(QCA6390 hw2.0 board-2.bin, commit 235d09a5e111).

Tested on the device: the panel and WiFi come up and perform as expected
under postmarketOS.

The fingerprint sensor, PCIe2/modem and touchscreen this board also
provides are left out here; they depend on bindings that are not
upstream yet and will follow separately.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
Changes in v4:
- Rebased onto the current qcom/for-next to resolve conflicts with the
  elish panel-variant binding; no functional changes.
- Picked up Dmitry's Reviewed-by on the device tree patch.
- Link to v3: https://lore.kernel.org/r/20260908-sm8250-xiaomi-enuma-v3-0-0198c3bf954a@dawidwrobel.com

Changes in v3:
- Picked up Konrad's Reviewed-by, given on the v1 patch.
- Follow convention and separate status = "okay" with a newline (Konrad
  Dybcio)
- Keep the copyright date range current (Konrad Dybcio)
- Link to v2: https://lore.kernel.org/r/20260804-sm8250-xiaomi-enuma-v2-0-9dd0486f1155@dawidwrobel.com

Changes in v2:
- Dropped the "label the WiFi node" patch, folded into device tree patch
  (Krzysztof Kozlowski)
- Link to v1: https://lore.kernel.org/r/20260730-sm8250-xiaomi-enuma-v1-0-ed6d8fb99668@dawidwrobel.com

---
Dawid Wróbel (3):
      dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5 Pro 5G
      arm64: dts: qcom: sm8250: add device tree for the Xiaomi Mi Pad 5 Pro 5G

 Documentation/devicetree/bindings/arm/qcom.yaml    |  5 ++++
 .../bindings/display/panel/novatek,nt36523.yaml    |  4 ++++
 arch/arm64/boot/dts/qcom/Makefile                  |  1 +
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  2 +-
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts   | 27 ++++++++++++++++++++++
 5 files changed, 38 insertions(+), 1 deletion(-)
---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20260730-sm8250-xiaomi-enuma-e878f2c08413

Best regards,
-- 
Dawid Wróbel <me@dawidwrobel.com>


