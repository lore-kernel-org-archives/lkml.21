Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621266;
	b=xP5bc5p5C6L3LTBhgf32O6FoInntpGZ/oOPhASKI+5bLNnLlZjVz+xaF2h+ZltNCMzsV
	 dRjbOMdYCVzTigCO4aAsxnupHTu0aJD3w+W7vzxiq2GRWibqzaoOsRlRxFl7PTfobNoZw
	 QrDlkB1PzBMiofyjcSaCaxj0Z9ZX56e584BDkVzrySFMwM6QSkJPUWjeWkyOIa7neqejg
	 QNLJuep3HqFFscMFpcyFxvbRRUFZt46VRtAkavl7yPa1wgHFd02zdoeuCYfzC00WivRko
	 7iNiL5lmFq2WttVVCaiSklOdmfs/GXy6JgW0G0zWe0fEslMSnir7rfE7sTqPHPnd2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621266;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/Sts4bBh0XRQC7BNUT96Wuv3Cgwhlwv9jAaDU3qL2/0=;
	b=fbkRZv9TYE0C9NThNk/+n0LkPrVleoJ2qRhKLYC8E4IyviE2BdhSIiHb/h/6alfWpmJY
	 feRa0gI+1qrbcF4ik5SM4rP54o8w/tK7v4zbgmA+sR+2uPMe6kFHW1qTHAElEyZn3SaFi
	 /6w67V3CP5WlMGM9QGGU4fv5EzR1Vl0ekvdFZ453LOptjzFRdrdbs6Pi/E1qNoO6Wkw80
	 NzBVY+rLr02fdOAxPMOVERwJQkin2XnTW/q+iUqPBaU33dWfgLAOEjlmcdjJ9jh+fiM78
	 KtYDu9sH9423ZGxsLJYDAF258m9vJcw7bL+IHrCHkax6/SZuYluJzpgqZcTqkP3g13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZyiFzwK3;
	arc=none smtp.remote-ip=103.126.93.112
Received: from mail-m93112.xmail.ntesmail.com (mail-m93112.xmail.ntesmail.com [103.126.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55168606A682;
	Wed, 30 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55168606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZyiFzwK3
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9ff516;
	Wed, 30 Dec 2026 17:00:54 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse
Date: Wed, 30 Dec 2026 17:00:11 +0800
Message-Id: <20261230090012.347079-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230090012.347079-1-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2c62e525403a8kunmc015dac67e778
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGkpDSFYaGElCGktLTx
	lDT0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ZyiFzwK3iPgGjcELXjMaC96GwBvS+i8WihS84O6wx7Z2jOC1/PtGiZKeh6G6JJ1pNlOGxvuV4uBRk2IIta906cspgfG7NVFZajYJNXBndxC2AOiANv+DQv3X6wMljkURTZVIe0mejvNGcWAEx9Oj8VyQiBBc579fuSHaJAgvDzw=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=/Sts4bBh0XRQC7BNUT96Wuv3Cgwhlwv9jAaDU3qL2/0=;
	h=date:mime-version:subject:message-id:from;

Document the rockchip,dp-lane-polarity-inverse property, which tells the
USBDP PHY to invert the polarity of the DisplayPort TX lanes on boards
with inverted DP lane routing.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
index 89efaf005a7b..25123b9ecb16 100644
--- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
@@ -67,6 +67,11 @@ properties:
       phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy lane3. If
       DP lanes are mapped by DisplayPort Alt mode, this property is not needed.
 
+  rockchip,dp-lane-polarity-inverse:
+    type: boolean
+    description:
+      Invert the polarity of the DisplayPort TX lanes.
+
   rockchip,u2phy-grf:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-- 
2.34.1

