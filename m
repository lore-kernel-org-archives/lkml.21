Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099984;
	b=tP91G9cag7S3OEQ8Jp9e7WApdmjzRVun3xPVNBssBUCYcgM3VQWrPnsm6OsroaRR4hpK
	 qzvd1kTHcqo9fcL3Y48bphZf7bicM90xxZsjDPV7MCrQltxsnDcBYR4ttB26tLumVnrQc
	 Tf3SFg/be8bfeWgIvlId1/kpFnezXNU83a6E34NaNfg6AmhHpQ1ZEm+6E3VNJ9D2PUtrB
	 jFaxgEG8yYa/wcKSf3gnMRmG3TR5N9JYCF+lb5uJDuV+HNfmIsNhgU35FwGtWcDoXR4RI
	 R57qChfTxD2G23UIAYNL5JGPTYV3I9RemIPbXF0jGHou4s+9WAO0yIg3GDX91XNMcvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=k6aVM7ubP+FZEA269nwLXgM6JiG4zElE5w8pBOy3T60=;
	b=U/TLFZKU7phS+TagWpf3n6g/BGq3A3Pt8RgyoRCsyU8MsJDOnsr9xk1vKN8wZ7ldUHsj
	 rZDlZcERi7DqZzCZu8pIjrJtTNNfmaCWeyjDoRvOEPC3cXEcSsOjHeF9+ar1/T2cJ+mrw
	 /yM8cbUBPu91gTC4X8fe1XjRIid7Uqu5bT+46ieJQRcI4xucvmdDcjmv1BkXiGT7O/uOu
	 67yE1vW/21Lxg21T6j+nbF4IaQ8maFJ5VtSL9T6B0ygfBXSyJbFVV1Vcxd5zhigGHdfpT
	 f1K3i0Aut/u7KYE/yoiREfaIODrY7kWV7n0Sx62IihXKA5Kl/GiWrWF6J0xESf4nsOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RJT6jllE;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A29606A698;
	Sat, 12 Dec 2026 18:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A29606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RJT6jllE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=SwF3VHoRiI4Zsf33YHjX0UHR9rjLn/pkIELQ2nyar2c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RJT6jllEk5NRueCMikOp7wqWoshutUdwEwgrhiCQzbvKEh2Iy81wJkCtzSKqqQHJG
	 btiFED6XWDiir4bKLTUp2tAuWP8+r6pYKkvRjduolB8dFdsDioTFqVBjmj7+iWPyiX
	 e+uCoUxZvVhF6EziYKbaSt9w8b0YFDFSg+XpEj2F3VqCJCFCrrRf+nP1OgIDdMQN5R
	 kGYRH/7DrxEYQj2xdo5QPkQHibnIH08nmPVBT1bCIq9kWAYLS5L6Lf5lqFfsfnLyvB
	 yz82eP4m78u8wk9RVdjcrYd0qelxjsRE57VTJF/C5wCcoqOZ8SUQ9YHeJjxql8G5R2
	 nQU5+LjX+8eYA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3C80D17E3CA7;
	Sat, 12 Dec 2026 19:26:10 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 3D82548006A; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:08 +0100
Subject: [PATCH v13 21/23] dt-bindings: display: rockchip: dw-dp: Fix sound
 DAI cells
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-21-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3153;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=SwF3VHoRiI4Zsf33YHjX0UHR9rjLn/pkIELQ2nyar2c=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcD6TFu19U+FeiYS9Nv4cUbauXcnXZmvq
 ojEdbnsGzXZxIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaEH8QAJZP6UdoOrBDr7y6ePlR9fwhBaftwF4Wv1gL0QntmdOk2IWvkSmvoB2T9sChXjJMLlq
 vaulf8EjD/1fkQF2c6UkYnG6M15kcK8/QyyGsT2q8MVpqU1nKORwmLqZqn49VuJ8XaB+MLEtek2
 rrHUlHtmrbB5+TcZugCOfD6m+8XfITIlNEt3IQIWSTho36zYSn19olTaVJOAklLmRn+tX5HZds8
 D78tixiy+IiGvXQK5rchmqzclu216BZ6nmrbOGKk67OU5UPWHnFjAuVILmtW2jbYL9nBnRFYrZU
 mpEQ87oxsv+O/0RY/5kLmsw7cQf5/W6vf4osraLmtrvEBgOWVp0Lr7ALpbj/CCBmd8hXGX2oQQo
 bOQ6106T8rvGI7r/jcz8z9DKJ1nBCXOcetuqDKptSRm3qXvZlUp9fU15M1adoPi7sYpiFBcAxXv
 M51+0eCrKLCmabF4aLz9U9f5m1gY2eAwCpAiytY+CfnGvdn8j793ou3lp4JWk27pMwPu+U6knPr
 5uBETLRh4EWClJdNQLcp0NWVtCDheMf5nKq9JDHu3Xr925KR447qtO30SggtFAve8gZvKDaBwSr
 xkgv9U27TEshro4Vog379lH8tMFVuFaz66Zj/1eIueI+K82DEgOTOb06zdWpWKVTG5xFT4Xteq8
 3aGHUECO4t4ML+ThUSlUzyw==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

The RK3588 and RK3576 DesignWare DisplayPort controllers both have two
possible DAI interfaces: I2S and S/PDIF. Thus an argument is needed to
to select the right interface.

In addition to that the RK3576 DisplayPort controller is configured
with Multi Stream Transport (MST) enabled for up to 3 displays and
thus has a total of 6 DAI interfaces (I2S and S/PDIF for each possible
stream). Meanwhile the RK3588 does not support MST and thus has only 2
DAI interfaces.

The binding update from this patch has only been tested with the simple
single stream transport (SST) setup as the Linux driver does not yet
support MST. Once MST support is added, the plan is to simply add more
numbers to the argument, so that it looks like this for RK3576:

0 = I2S on stream 0,
1 = S/PDIF on stream 0
2 = I2S on stream 1,
3 = S/PDIF on stream 1
4 = I2S on stream 2,
5 = S/PDIF on stream 2

As the arguments are not part of the binding itself the audio side
is also ready for MST after this change.

Switching '#sound-dai-cells' from 0 to 1 without keeping compatibility
is an ABI break. The rationale for going that way is, that there is not
a single known driver implementation for the current binding. It's also
unclear how the current binding would be used (only support I2S or
S/PDIF for stream 0?). The mainline rk3588 DTS include sets it to 0, but
does not have any soundcard using the DAI. This will be fixed up
separately. The RK3576 does not set it at all.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../devicetree/bindings/display/rockchip/rockchip,dw-dp.yaml     | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip,dw-dp.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip,dw-dp.yaml
index 2b0d9e23e943..c4f8959dd65d 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip,dw-dp.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip,dw-dp.yaml
@@ -25,7 +25,7 @@ description: |
   * Supports up to 8/10 bits per color component
   * Supports RBG, YCbCr4:4:4, YCbCr4:2:2, YCbCr4:2:0
   * Pixel clock up to 594MHz
-  * I2S, SPDIF audio interface
+  * I2S, S/PDIF audio interface
 
 properties:
   compatible:
@@ -46,7 +46,7 @@ properties:
       - description: DisplayPort AUX clock
       - description: HDCP clock
       - description: I2S interface clock
-      - description: SPDIF interfce clock
+      - description: S/PDIF interfce clock
 
   clock-names:
     minItems: 3
@@ -83,7 +83,8 @@ properties:
     maxItems: 1
 
   "#sound-dai-cells":
-    const: 0
+    const: 1
+    description: 0 for I2S, 1 for S/PDIF
 
 required:
   - compatible
@@ -144,7 +145,7 @@ examples:
         resets = <&cru SRST_DP0>;
         phys = <&usbdp_phy0 PHY_TYPE_DP>;
         power-domains = <&power RK3588_PD_VO0>;
-        #sound-dai-cells = <0>;
+        #sound-dai-cells = <1>;
 
         ports {
           #address-cells = <1>;

-- 
2.53.0

