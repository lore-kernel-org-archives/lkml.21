Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798478977;
	b=MewHreIodIdnunxwvRGyEKWRvueV+d7sg2Ziqf2pQ2GWyERKnH7wnTkPB411Z2QOu06q
	 iakMDGEYLe7a8ZhFr36Wwx62fhwBMQFmn+jr4PuOEQ9ovSE2TJh035JjB8bOp/Fx8wShL
	 AwhHLtMoaTP/dHzpL5wnHWHSv9yv/lIk2UzCEa0wLtKWYH/NH7+5v4l6Sv2sP+w+8TIBI
	 B979SEJyAWO7hAAB8ithBJiVOjsrYMM47sOTJb+5zFVjJWPUUAVwR9JOdmCiNzjPCRBb9
	 kNo+9lbLhohXO2m3nfO7Use6mB6wLEH2sWPflFrOKLL4J8J6EI0a0VRRuCnyWttSV0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478977;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NiSCRnKXERc4VkRu2HGWG2t4+6p90bhFOoTz9x/Mn48=;
	b=sUJkQhaezleh97ZUBEy2HwBQRUhJ5uikQnmUX/T0k5OH6NuLfY7DuugbFl9kQlFRA3aW
	 GUTk2QvAj9aOdkqj4B9nhRvFzY5OHj2TXJgtPzcNSXt3V2Nodj1e9FK8Th1dtc2qaSWpq
	 AOFC2GbbJJ13bW9Fvkui+k0TbelliRvpBt2PNv2wSsUKum1srzN6doD7PxiFk5SolT0ZM
	 Nc8rapSm8nwO2ZMi034SJajKWvwDx3hVVjChcQSyCECRMrqTzEIxIBZkQ/Td2WZ+cp1Wd
	 DiP2wSkK/7g8f92P+mu18TIP3rnvnvIqSHJUNHB3ul9ojRYqw4Vrzgy9kh1VzqYCIQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSGPPLm3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F7F606A683;
	Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSGPPLm3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478977;
	b=d9yfdkQoJGcsmvqOIFyVfy3LAlEtGDpATnBhunN/y7cN02Pac8MUPY5HnVf0v0f9fjMR
	 A6xp5Zc2G3lEo93Pso8X6WIADngHZp2e4kqFWOSDHvKQV8zPrgFOcxT3v9Qfk0fmascwf
	 kMnxOd5aw6zeeFLLu4SvyLWlasb1E7RRVXllWzjcTpgBW5S9LRRiQLPZMKtcbMHydSM9m
	 UDIV0WVd0h+ZoOQ4IAmEYj9srDuV/aM4u8M8vd+0NZnc9uIj8t3RinAawYCWthQKnljh6
	 CGXmuM7iJ3IOwinkJIWQftWsPY9m/Hfgst9H+0Wz2ownhkbVsQJZBKy1F0xGbJ0YB9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NiSCRnKXERc4VkRu2HGWG2t4+6p90bhFOoTz9x/Mn48=;
	b=Xk1tulIMmB6HMQFQK+qK7vJCUjtlfpodD4qjbzCOzP+veGiv61D/q34bk0So9VtfOKao
	 SFpy7GscMMlXpsfmtCwHdfQZd+Z460C7bKr4Ifsop8s9sDSwnlLvlQuGt1K9l7/8C/p6r
	 N+hwkH4XJ25tt+TD7rRDTb1uEy3fBgqVlY1DqNKWOPR56tSAxOQ+AEG0Vjp9WV3QAO8W6
	 TBkadTiPN9U6ar/1s/J9Q88pFqAOqQEcvO5+JePdsdEpLSdcopRfIqir9OF4vvFFr6yYm
	 +egYfQ787rEmTh/McrEZMRD8/khMEj+ytQIsqKhVlSQtED+wbMNxR1KBAush0FIxvUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 863651F000DB;
	Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478977;
	bh=NiSCRnKXERc4VkRu2HGWG2t4+6p90bhFOoTz9x/Mn48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BSGPPLm3vPKpIprSQKPRFck7wurSaGI2LUDCt8ICFFRpPeloPSEULl5aXcJfbUvLo
	 hHRAHTpMrcYAjhzBgBXs5cbon6unzRkYvREZnSZTigGuer/wOoVKuxYkiQLZD2l+MY
	 17OYX/CS98pi8QapEHCk/w1p/ycWrO063w7DAkBBpsH2XkxvxZ/aI8yVAG5nUEPejg
	 47+nzE9vZMfNVZPPJRaHoslm7nDGig1XX3R0mIStxd5iXl2y0nFjAZwgWTot0RGf9z
	 fkefPNkGzhFpP463g0Jr9RYzw1Fy2XoOQXxS7PAV+ADEn6mP6TufnEFPsWcarPjPpb
	 +xASBcagj5pgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11D4C5841A;
	Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:39 +0100
Subject: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and G12A
 HDMI TX PHY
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
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2730;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=x6S+I3RKSDKAUQgyWZrDEx1N3ZwHPMh0WfhWDcYGhWw=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnPLwTAah0IjN3hN2T18cv79bONP669uatr52iUMzL
 q8U+VrUUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAExk8kuG/6kck6od/pjV3dmm
 KNHIW127uG7XQfYdNosL9jBmRIuHJTMyTMpT5FX+lcIeW/Rgs8X1+wHlz+9JZ/rdMNFjbvdb9DS
 GEQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
found on the GXBB, GXL and G12A SoCs, using the following compatible
strings:

  - amlogic,meson-gxbb-hdmi-tx-phy
  - amlogic,meson-gxl-hdmi-tx-phy
  - amlogic,meson-g12a-hdmi-tx-phy

The PHY is a child of the HHI system controller.

Since the binding is no longer specific to the Meson8 family, rename it
to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.

Also remove the "clocks" property and drop it from the examples as it is
managed by the VPU.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 ...-hdmi-tx-phy.yaml => amlogic,meson-hdmi-tx-phy.yaml} | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
similarity index 79%
rename from Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml
rename to Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
index 6f9fd1c953f0..0c9c5d810905 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
@@ -1,10 +1,10 @@
 # SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/phy/amlogic,meson8-hdmi-tx-phy.yaml#
+$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Amlogic Meson8, Meson8b and Meson8m2 HDMI TX PHY
+title: Amlogic Meson HDMI TX PHY
 
 maintainers:
   - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
@@ -29,16 +29,15 @@ properties:
               - amlogic,meson8b-hdmi-tx-phy
               - amlogic,meson8m2-hdmi-tx-phy
           - const: amlogic,meson8-hdmi-tx-phy
-      - const: amlogic,meson8-hdmi-tx-phy
+      - enum:
+          - amlogic,meson-gxbb-hdmi-tx-phy
+          - amlogic,meson-gxl-hdmi-tx-phy
+          - amlogic,meson-g12a-hdmi-tx-phy
+          - amlogic,meson8-hdmi-tx-phy
 
   reg:
     maxItems: 1
 
-  clocks:
-    minItems: 1
-    description:
-      HDMI TMDS clock
-
   "#phy-cells":
     const: 0
 
@@ -53,13 +52,11 @@ examples:
     hdmi-phy@3a0 {
       compatible = "amlogic,meson8-hdmi-tx-phy";
       reg = <0x3a0 0xc>;
-      clocks = <&tmds_clock>;
       #phy-cells = <0>;
     };
   - |
     hdmi-phy@3a0 {
       compatible = "amlogic,meson8b-hdmi-tx-phy", "amlogic,meson8-hdmi-tx-phy";
       reg = <0x3a0 0xc>;
-      clocks = <&tmds_clock>;
       #phy-cells = <0>;
     };

-- 
2.56.1


