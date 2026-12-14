Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291520;
	b=mxpsx1T3+J7PPiwdfKlZmxXrjA68PGMUjHu/8uk6K3ENooFFGrQOIjLyDwyT6johLdiY
	 CBUUsjx7nq9oVfYOnMb6iADO8iBZIQOFxK2ow8L4apD4nlhDYdK0Wl19vqlmUCX5KSQ6u
	 S2F98pFZMIgOuyFoCoDSa++dL1ef0Mnx5/Q/COw+c6mIinxDAOlQZXvGeLnE/p9p4wyIk
	 e+/tBMPf95jUn0aOVsmEsl1Iogrj1tWjBiE2mtc52uSv5bWQV51sj2+w0HSGSFkvm0y9A
	 tSUANBBxh+BCpZbtpeE6JA4ZkPY4GctboAT+AWFfpOzFSg5AGFcyaDLXGSPWgcFoTmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291520;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MSQjnIMSKh76O76G+B9Ovb0XrFez7hfxl5mAsv93dRc=;
	b=hDLPdO43/JpyK7KIeYeNMahcpGMIgRbPv9m1Fw3HHFbj508DeGoj5vK4NeQjIBmV/fmN
	 2xiAl8GI5WS6P8JBIcdmDgAkwKVcY+2r9jGDpMOx4viECmAmqDKfMQg4b1EGJIoUlLcc9
	 f0Zj4Xr4srWaY0m2Loq2fAXFfqHdZJySzLAD7gL7I5WAowo0hpI59VvQHdQjsO6M4WxRD
	 3HOaMSw5ICqu2e03AaPsKRzjdatR+4jrowAm9kmw9n+jR2qFfte6Gh+6eK77Yq1R9nCuu
	 sM9xBuIpVL4W64daQJf/bm7uQAznvs4jSV/qqNt4RgJT2v/sgmkHSBA/igIEMAArnEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H19lhHM1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0827606A33C;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H19lhHM1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291520;
	b=ZZGriEbkx08hHEvGLyScvBf4opzpev0f4dumg7U4w1HSbgaENTIZn7dHAdi7GdrCgxvk
	 n9mFj7FscHvouzHKxWPLl3ljglnWUBsK+yo+oipO0vE7l8K2meHh3ijl4wvc2MnMXKeWQ
	 c8Ukhut0mAzFHH5i2xNh3Xb8QwHY4tWLucFanZtKeLKPtYe1e6KRp7A58fWCBQuy1cz2e
	 Qhgu/Uw0S54D/KfPbV/IqrSYXsQTR2adj1Wki4aHhjpL1dZCvqb/Ij3wMkAF96BaJXCBH
	 OG6YiV5e4aRcz0ou89U4UYZ6O2bC6YyJryO4nfJOxDH6WbXVgVVW5glxJ/TlLXqISag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MSQjnIMSKh76O76G+B9Ovb0XrFez7hfxl5mAsv93dRc=;
	b=uXkcskCx7lMZo44qHsT5XS0FqpcolQIAVRTEoyc1ItizO1dNXEkogkiDgwCC73Sws5DN
	 n++GvcWywBqCRcf9DemCHKqNOh/QIhtHu8yvH+ezks+0G6aK8U028TWHWs7VKg70HcAtv
	 bIDeavswtIi1oa9Ft3ojz9vR8vsdOiSaOyo8kXN3qXvzMxXJVgo/bd/TgV179rBnBJtEc
	 WnW6Clrro2Poh08nTWWuhvkwwfJtvdlXivYT7daM153iZKZTsx4ZpsG+ldblw8gOnfM16
	 /1Kz/rNaQREmMlwnbr/4tqsnp4vtbu/XOKauOd+qkoCtSWSiE2lboRcE9CkP073BrQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB7371F01564;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291520;
	bh=MSQjnIMSKh76O76G+B9Ovb0XrFez7hfxl5mAsv93dRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H19lhHM1MSydqUI73nly0YGs1KemDxWBzoNgRgyPDLWM7aQExM1H1m5wC069BoYZ7
	 N/kFqSIrn7+YlLgsYXpc/2C78Q3PAUKs9PbUBe3QA9NRqhNWnRRqRgNpSs5Pm8OtCs
	 7XlBeF9Pz3ts3z/isO6WU1JYIOTAofT23/gQRE41w94lKaOmla5XozKojSYxUO10O+
	 1poYj1rP5eoB48XTl6cMRTOAN/vi8u2c5oKAHHSzlcGGJucgHawnR6w3UKhdzCpFBl
	 n+i8SPR+drtNOaS7M7dB3CPdxk1VzYs6/M7yFOVWmdepWSv2qhruUNrdpWjlNMsHeq
	 zXidQHf7DRasA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74A4353DD2;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:00 -0800
Subject: [PATCH net-next v14 01/15] dt-bindings: net: add onsemi's S2500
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
Message-Id: <20261214-s2500-mac-phy-support-v14-1-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=4417;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=yXnG3yR2eh5XiVODirTC6KeqEilami6ukk9Sv0q/oDU=;
 b=adtt5i01P9ASufnjr8MZvlP2z7d/kfs7rdp7sd98h62l4GxV1ZpQo5z8YGVZVLu+99dbiZuee
 uR169vTAJ+nCHiBmVsWzhmOFa1krQpdIWO9OeWbAOWNorgM+9vm8uKg
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add device tree binding for the onsemi S2500 IEEE 802.3cg
compliant Ethernet transceiver device.

S2500 has both Media Access Controller (MAC) and 10BASE-T1S
Ethernet PHY. MAC implements 10 Mbps half duplex Ethernet
MAC. Communication between the host and MAC-PHY is defined in
OPEN Alliance 10BASE-T1x MACPHY Serial Interface document.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - No change
changes in v13
  - No change
changes in v12
  - No change
changes in v11
  - No change
changes in v10
  - No change
changes in v9
  - No changes
changes in v8
  - Changed the interrupt type to level triggered
  - Added reset-gpios entry that was recently supported.
changes in v7
  - Added the missing review tag
  - Removed the word YAML from the commit message
changes in v6
  - Moved the signed off information to the right place.
changes in v5
  - no changes
changes in v4:
  - added spi-max-frequency as suggested by AI review
  - changed interrupt to IRQ_TYPE_EDGE_FALLING as it is
    being taken care in net (stable) branch
changes in v3
  - Removed URL link that failed verification
changes in v2
  - removed spi-max-frequency entry
  - changed the compatible string to s2500
changes in v1
  - Added the first version of YAML file for onsemi MAC-PHY
---
 .../devicetree/bindings/net/onnn,s2500.yaml        | 71 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 77 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/onnn,s2500.yaml b/Documentation/devicetree/bindings/net/onnn,s2500.yaml
new file mode 100644
index 000000000000..e1df674c0f1e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/onnn,s2500.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/onnn,s2500.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: onsemi S2500 10BASE-T1S MACPHY Ethernet Controllers
+
+maintainers:
+  - Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
+
+description:
+  The S2500 combines a Media Access Controller (MAC) and an
+  Ethernet PHY to enable 10BASE-T1S networks. The Ethernet Media Access
+  Controller (MAC) module implements a 10 Mbps half duplex Ethernet MAC,
+  compatible with the IEEE 802.3 standard and a 10BASE-T1S physical layer
+  transceiver integrated into the S2500. The communication between
+  the host and the MAC-PHY is specified in the OPEN Alliance 10BASE-T1x
+  MACPHY Serial Interface (TC6).
+
+allOf:
+  - $ref: /schemas/net/ethernet-controller.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: onnn,s2500
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      Interrupt from MAC-PHY asserted in the event of Receive Chunks
+      Available, Transmit Chunk Credits Available and Extended Status
+      Event.
+    maxItems: 1
+
+  reset-gpios:
+    description:
+      GPIO connected to the active-low RST_N pin of the MAC-PHY.
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 25000000
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - spi-max-frequency
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    spi {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      ethernet@0 {
+        compatible = "onnn,s2500";
+        reg = <0>;
+        pinctrl-names = "default";
+        pinctrl-0 = <&eth0_pins>;
+        interrupt-parent = <&gpio>;
+        interrupts = <25 IRQ_TYPE_LEVEL_LOW>;
+        spi-max-frequency = <15000000>;
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..bd1d091ab23a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21012,6 +21012,12 @@ S:	Supported
 W:	http://www.onsemi.com
 F:	drivers/net/phy/ncn*
 
+ONSEMI S2500 10BASE-T1S MACPHY ETHERNET DRIVER
+M:	Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>
+L:	netdev@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/net/onnn,s2500.yaml
+
 OP-TEE DRIVER
 M:	Jens Wiklander <jenswi@kernel.org>
 L:	op-tee@lists.trustedfirmware.org (moderated for non-subscribers)

-- 
2.43.0


