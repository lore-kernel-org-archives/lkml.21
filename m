Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856817;
	b=AiG6JJxyVTeDIkmEmG+jBMtBn8cfLKc/3O0po65azfNCpXMkkwsTkgJnCL/dUfWqEe5f
	 Onczx0lBMtyqCFVJuj81UNgnVhn5jtFvX0BJoBm6i+cMfvaHrzWIJKtYsozRZ7Q9AgNFW
	 8wdiupdIo0CafOemu8hFGWcWO647uvYtKmkadf6vt5pCT6F6TGuElcLX1hjx/loJ/7kBq
	 kWRkxH947U2ES7xtgfI9pO4mEDqZG5h3H7oBhoEzry1ZXQybx8xDNZkZ/ma368TU0JE62
	 LFu5yE2MskwSoMemXZrF8pxETNjNpSco+d3vtP3yws8GnrOe32v1jxf2DEtV/BrDfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856817;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=JK/7loWGeS19XmzyG3J3ARnSxeOtZ36Ww84lkCU3FcM=;
	b=eOFbaLY8yBStQ3UAJ2vC7NiPU8CaOrDEHfdiVlXYOgn4QKnT5O8aeWuwWyi18CLbKEWm
	 vnZSUgtysZ4Cnr0ij/e4l4Pj9qSNIZ2DOi5oKO4DSHrD6SSeASoFh1PaJU420fGEhHPZs
	 7+9QeZkqXVyRGmmvj5UXhm8PU8kknuOR3X9bzuP27nXJmG6Czk26drmzP4M21lZD48GIF
	 +Fi6uzDpIdn/puiWPp6O5KF/ldbJHRed7RPCdY5Cg1Rgrdx7uU4kbB01EX2eb7sosC7im
	 fBxXn4D0UBGq2TpyQDqP3KlXfuGZtsLBbBLmAlwIc6WeuQhK56jOOjkLnPh+yK2RpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jnHWbVrs;
	arc=none smtp.remote-ip=156.224.83.143
Received: from mail-m83143.xmail.ntesmail.com (mail-m83143.xmail.ntesmail.com [156.224.83.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32A4606A683;
	Sat,  2 Jan 2027 02:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32A4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jnHWbVrs
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fbde16a;
	Sat, 2 Jan 2027 10:26:45 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference common PHY polarity properties
Date: Sat,  2 Jan 2027 10:26:27 +0800
Message-Id: <20270102022628.832120-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102022628.832120-1-damon.ding@rock-chips.com>
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2d4388b5303a8kunm9ac838281da4ba
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQktPSFZPTk4YQ0sZHx
	1PHUhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jnHWbVrsrtp/DE+ne3N0KIxS3qCUeG/xocGl4WLF3bCQ92EnCbWhJ9KgXnMnvfa0fH8ozQaRQIM/lS0os5ileu49OgKVkWJ6WNpXY+x86VpCgyI1hf9chlztZU0CHPll8bbdMUyJ1k6Qi0X8ydr826Eo79dJKT8eI4zh2ifT1jI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=JK/7loWGeS19XmzyG3J3ARnSxeOtZ36Ww84lkCU3FcM=;
	h=date:mime-version:subject:message-id:from;

Reference phy-common-props.yaml so boards can describe DisplayPort TX
lane polarity using the generic tx-polarity and tx-polarity-names
properties.

Use unevaluatedProperties: false so properties from the referenced
schema are accepted while unknown properties remain rejected, and
update the example accordingly.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v2:
- Replace the vendor-specific rockchip,dp-lane-polarity-inverse
  property with the generic tx-polarity/tx-polarity-names properties
  by referencing phy-common-props.yaml. (Sashiko)
- Switch additionalProperties to unevaluatedProperties so properties
  provided by the referenced schema are allowed while unknown
  properties are still rejected.
- Update the example to include phy.h and use
  tx-polarity/tx-polarity-names.
---
 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
index 89efaf005a7b..5595582b43b6 100644
--- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
@@ -10,6 +10,9 @@ maintainers:
   - Frank Wang <frank.wang@rock-chips.com>
   - Zhang Yubing <yubing.zhang@rock-chips.com>
 
+allOf:
+  - $ref: /schemas/phy/phy-common-props.yaml#
+
 properties:
   compatible:
     enum:
@@ -147,11 +150,12 @@ required:
   - reset-names
   - "#phy-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     #include <dt-bindings/clock/rockchip,rk3588-cru.h>
+    #include <dt-bindings/phy/phy.h>
     #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 
     usbdp_phy0: phy@fed80000 {
@@ -173,4 +177,6 @@ examples:
       rockchip,usb-grf = <&usb_grf>;
       rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
       rockchip,vo-grf = <&vo0_grf>;
+      tx-polarity = <PHY_POL_INVERT>;
+      tx-polarity-names = "dp";
     };
-- 
2.34.1

