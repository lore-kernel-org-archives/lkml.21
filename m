Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104355;
	b=AQSPapkO6cPgr81MxldAEeboGNyjzBUZbCrCPgaYa30k0N0wk412UdmAaryazAMx6SOl
	 osAIBg2EQpxy8XLx/i07Zbj21S+aN3K9JGDdsy0HWJWCA/YiNxUMYHVM/T9CvJ4Qy/+HY
	 dW4iy9y3iWsGdfAb+n9CKivZ5fdF6Q7pJ+WulI2O53OcOOsjsuFQSCOVXxBA29Rs6vyDr
	 xdv6Kd60DR0cN5fbo+OXR6yb4Em2s8RDFNxmEqFjpQyMH7/NHpZl4f55l1n3dxgzMzH+2
	 iGxAa3QbZnqKRFetanFKrS2EL7e0f9lub0v4bXdaktqxzWzJT/y6KjNx0nd5QSKZcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
	b=h9h1wzJ1nI5/cQJ0ehz/wUHmi4aGJoI1xSezNFlwQiWMoRcC+BqkJGnAQlG8YQNnmmZ+
	 BnsMp094CDAQYOuXTJAymTYlXJqPJBH9I9jI7A86xJIuAvK34CZMgbbexkjjtJKHb9gkK
	 1hiWf9YCeSPZu9wbAu5rCklJoYeTiIBPP6ZSh50kNuaPrbhefcCgYWnwWvTOmN9z6808/
	 7Ed0Lboh4RyLBlFk9+0KsFHj6RODLP+cxeGQTRaNU35Aj9ec+H77g1/KmCNpNTNaYbiCN
	 rmJqQz+jBoj2STrJy17hUqe4iu0qxVVZMmsVgVwgfImSNScVXzJE1XCsAaHOvVKEW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f9/R8r0V";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283B606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C283B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9/R8r0V
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so355866a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104354; x=1798709154; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=f9/R8r0VjHSVYD+LdVgYBlmqWtpElOJpVMh/C0nRH8VvZJtEh+lksUXAFyis/MZMuG
         Z8m9H644USXyLYltAe+XZnV4QzEZF5h8HEox3NKI9lLpHu9HYm3opfMg/n4qHUmj+6u0
         fpckq32Z9q0r2PF8iCqe9U3kXbo9XrzLsynIdMbZJTtBnbWkEzEb2a9s4its7sWo69gK
         QEUjTCuOsmuxGRMk1qn04cnKiwebxjOzTEUdJQZGaafBOIRLIO4ONVIOpZ0ceTfSEnlt
         eWgXrcrAtkGCvoQXavKuiZC5558gY42RT+FRpAaKVlzkD7Nzyo9AzAoFDqPnIF1uNvQb
         4Beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104354; x=1798709154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=OIzTGMvTILhC159stdNSySmkE4cyNnRyIVE0Er1Oq+Bjunr1xAI0ymgKmvsjBWQCZ/
         7hO2wAJDJiVY5I6z0udhuTJ4vZmaVNpJR7bQGLl44Efe/GfZHwM/hmv8hhbk5LuIdbUO
         J7j7+paKYlGQH3x7LmAf48IKmvXgKn8yGOonSulIrV3Wu2zSEOlsHkbNpnf0EXtqWOlo
         p+3atompKDCWYgM8fHluVwh2mbgaQcSpQWgbthLqPTLwSwM/dGKRYccuWrxqm6aEADip
         GB92DvIP7eEoSE52DrOM9mVfP5Qa6146Hmzhd6dn2aJbtt9iBEc7vzRORzsBLV7EjK8W
         TKBA==
X-Forwarded-Encrypted: i=1; AL+hErEi6zX9DY5Pi1NClQ08CU8GDorHxDuBilh860PcIPJksL7ls46/9UzTDnw33O2KcNnPt23KIB9Q+1ABdvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG06P6RE0RgzQ10j9nrh1/4P7IYWTDGgvCTMJ4TLjDvi7j4Rr0a
	zh96pDOMax+wZPiAbnsL6q2Pqjb+zQtSsIpxQsu8K31/pFJFJb8Qu+I0
X-Gm-Gg: AZFdTZcZnX7vwep49pVblHHE+pMnJNGKtj1Jwx3ojdwZ+DTpVVDnoleyEDokizFWIGX
	ZCeA6BYJYKmDz3bWVJ6VZGNhPDOiiXXEX3FIqmnR79m0vWh2G+bY8tQO/Yw/tpWDNytNNz88uib
	7AQrvGy+BnIerhgG6EbAPqxq8CwtpH5HDYSvLG12l9o0YGims66PF3R9UviCiw6e/V/uzNzBJ6E
	JvjpVsw2wcfe6+6+cJ+h/Ye+bY22T/gGKskNb3t/kwSQ1m78GzBKkvveSZhp7S5plNUBW/xGxw9
	wWRbs+D7n0P6m3T63r9wMfsK9ujdlb7aDCxvahyTg5hjxZUkLWDoEwYgMJ3z0VCgqj5xcadhqX6
	tWkJmPTSYQRoDftEK9VGTxA3eolbrT/N/kgiKCzW7D4irkaITdRyNHOp9F/MWwWyh2uPSo7yYv3
	nDTIociH49Qjqx17469BBoZMKCcWan/PUBGyNbLCd8J/6yxO7/AJ5GbmLsTwfKHnMHys8M655SL
	oWFxi91gse97nRyRfzHNxRVazQaZyfp7H/Hy++6G3IIJNNXbmcP32AVNsNY7k95Y42j9Fy4I4ip
	OAo+obaBg9SLbXK49smYsk6QNMqj0EQ82Y3OLGRQWfREP4lsayQYo8v2yiyvnyeO4Uc+pI0yxWX
	ablNV08wgTYPeY2VAkpVOh7AiTBBjVxByaLRbQ8aJ2sUP3Uk0vX+x6C9nh9N97Mk=
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr11133666a91.6.1798104353638;
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:07 +0800
Subject: [PATCH v10 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
 Select TX or RX, add phy-type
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
Message-Id: <20261224-dcphy-rx-v1-v10-2-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=8Mi4P9JJXLUJAEgR7ZTdWEcAR6kbykg8D2v58g98cbo=;
 b=8eJIqyq8LCBxdukxyxFovwmLSjBdmkbfxkv3cmYxpNwz+XAmkPm2Mh3Se/KQbT2oAI5r7TvHR
 9/Yx1CfElLzAdj4fW7tvDoQxpCXeqaudmN1epQA3Fl+2P9VHpbxfyzc
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2, and the DSI host and the CSI-2 host
can use the transmitter and the receiver at the same time. The single
cell of this binding selects the mode and refers to the transmitter, so
the receiver cannot be described.

Change the cell to select the transmitter or the receiver. The
transmitter and the receiver cannot operate in different modes [1], so
the optional phy-type property of the PHY node sets the mode for the
whole block, D-PHY by default:

	/* the MIPI DSI host, driving the transmitter */
	phys = <&mipidcphy0 PHY_DIRECTION_TX>;

	/* the MIPI CSI-2 host, driving the receiver */
	phys = <&mipidcphy0 PHY_DIRECTION_RX>;

For C-PHY the consumers stay the same and the PHY node gets:

	phy-type = <PHY_TYPE_CPHY>;

Existing DTs on a newer kernel: PHY_TYPE_DPHY and PHY_TYPE_CPHY remain
valid as deprecated values. They select the transmitter and imply
phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY> respectively, so nothing
changes for them.

New DTs on an older kernel: an ABI break. The older kernel ignores
phy-type and takes any cell value as the mode of the block. A DSI node
with PHY_DIRECTION_TX therefore gets no display, and a CSI-2 node with
PHY_DIRECTION_RX gets no camera.

[1] RK3588 TRM: section 22.1 (overview): "The TX and RX only support
    operate in the same PHY mode."

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
index c8ff5ba22a86..1ea21ab203ba 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
@@ -22,11 +22,23 @@ properties:
   "#phy-cells":
     const: 1
     description: |
-      Argument is mode to operate in. Supported modes are:
-        - PHY_TYPE_DPHY
-        - PHY_TYPE_CPHY
+      Argument defines whether receiver or transmitter PHY is used.
+        - PHY_DIRECTION_TX
+        - PHY_DIRECTION_RX
+
+      PHY_TYPE_DPHY and PHY_TYPE_CPHY are deprecated. They select the
+      transmitter and imply phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY>
+      respectively. Use PHY_DIRECTION_TX and phy-type instead.
+
       See include/dt-bindings/phy/phy.h for constants.
 
+  phy-type:
+    description: D-PHY (default) or C-PHY mode
+    enum:
+      - 10 # PHY_TYPE_DPHY
+      - 11 # PHY_TYPE_CPHY
+    default: 10
+
   clocks:
     maxItems: 2
 

-- 
2.56.1

