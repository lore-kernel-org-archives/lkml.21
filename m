Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957292;
	b=CtkKCSrhmVUKkWtknkovDL1ntFNfk50I+vWqvzVqf7PYq6svQy2K4PIdo5119Gj+FzhP
	 UHs5ekob5eeJqYskh2wN0E3BC1Ak170qvUdmV/I7SZLgFZPbfAP1+T4B1mlKh5UkHGwcB
	 YZ4N3nPEnRDAxvdfd8uDilxzzkmTg8f5Zwu9oRUPq+LkTCl/sjleUtxpu5/ZbG9Yijgni
	 cV9pNW4MigFO0C8v5FL5Y7NzU95Rln3jt834t9tDnLvVq3+ajqvjW9RWlSmmsjl/ayOiB
	 eHIww9Y5Ie9QXA+5wlBPOFZxz85a0bV9WApqv3v5t3tTCo7s9oa5TGB8ODm/M750E0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=aIk9wXO20RIMyVyFhrvxgC1yHIoLBa2ISEvveOLeqGA=;
	b=sH1MV0gWpELyXpJS8xlIYT3hBOpPhWy+RrtZevwybeb2VSHDvhkD7DYpzgoRxdYtlrWY
	 rQBYbmLIQJvqB94p88B7c67trLqkBd3lmdwbUOW+1y2yf48AIn3PsjNSp8++i0lv7xT8t
	 K1wEjPR0PyEhSqu8e2Q7MtyNFzmM3LswvQls42/VD5/0BmvpyINXPirWksZCj9fXhQP63
	 tkyqix+Mf7IXbq9VptwmyBRO+VYTK/hNUN1LryuvtWPo40nakevXmBYePf1olxgSB/CPy
	 qSx4hM0s3cxK55+t/KJVtzACsyqKqNc3HDlBC/hvENSGu3NTEhVEWhEyFGE26hq1Vfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SiIaMbXg;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657DB606A329;
	Fri, 11 Dec 2026 02:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SiIaMbXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957301; x=1828493301;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tdTc8FYZPFUeNWEJoRUkionW4Tseo+GA0lMHbU4iZlM=;
  b=SiIaMbXgivaiy90JcyMQ5yx0D8YbZEX9wrTvlySYW2vXZOmTOpI8EreT
   nc8A7V2Mh39100qV+0lLfyGTHqxDBcJcyGKINN/xQcHIVXHje2a/P8yAU
   CXucAoI1yg/VBUDrKca754adqisQWYCEFYVXL4VYxBUij+a3e3g3noG3p
   iauRKGOUjj+w+Ch2grWNkx34WRq9sSLP9t2pt0CRkKHqeO09U8wht2eXl
   fq8h+cYjVwtO1qkKrDwP7tQR7F4xxn5OpQjCTHO9cc/d2WUck6i5PnOq0
   7QIeI0WStJkZcal+JGXcHsx4RM++Po1N4NzAK9yj5+5SnfhjeaPAwsag4
   w==;
X-CSE-ConnectionGUID: OB3y6F/PRrquZepqvUDxwA==
X-CSE-MsgGUID: SNGsypRfQjiHOEA7Vx1Qxg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299174557"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:15 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:05 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:04 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net-next 01/11] dt-bindings: net: dsa: add Microchip KSZ IBA transport
Date: Thu, 10 Dec 2026 18:49:18 -0800
Message-ID: <20261211024928.12686-2-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211024928.12686-1-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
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
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

Describe a KSZ9897 managed through Microchip in-band access frames on
its DSA CPU-port Ethernet conduit.  Require a single CPU-port phandle and
document the optional management destination address and security
constraints.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 .../bindings/net/dsa/microchip,ksz-iba.yaml   | 100 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 101 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml

diff --git a/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
new file mode 100644
index 000000000000..88f90f72d757
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/dsa/microchip,ksz-iba.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip KSZ9897 Ethernet switch accessed using IBA
+
+maintainers:
+  - Woojung Huh <Woojung.Huh@microchip.com>
+
+description:
+  The Microchip KSZ9897 supports an in-band access (IBA) protocol carried by
+  Ethernet frames. The switch is a platform-described DSA device. Its CPU
+  port's standard ethernet phandle identifies the conduit net device. The
+  switch must describe exactly one CPU port and that port must contain the
+  ethernet phandle. The controller and switch must have a fixed,
+  non-hot-pluggable connection dedicated to IBA. Board straps or boot firmware
+  must select that DSA CPU port as the switch's hardware IBA ingress port. The
+  driver verifies the selection and rejects registration on a mismatch. IBA
+  does not authenticate commands or replies, so the selected CPU-port link
+  must not be exposed to untrusted peers.
+
+allOf:
+  - $ref: dsa.yaml#/$defs/ethernet-ports
+
+properties:
+  compatible:
+    enum:
+      - microchip,ksz9897-iba
+      - microchip,ksz9896-iba
+      - microchip,ksz9567-iba
+      - microchip,ksz8567-iba
+      - microchip,ksz9477-iba
+      - microchip,ksz9563-iba
+      - microchip,ksz8563-iba
+
+  microchip,iba-destination-mac-address:
+    $ref: /schemas/types.yaml#/definitions/uint8-array
+    minItems: 6
+    maxItems: 6
+    description:
+      Valid unicast destination address used for IBA request frames. The
+      all-zero address and multicast addresses are invalid. If omitted, the
+      Microchip IBA default address 00:10:a1:ff:ff:ff is used.
+
+  mdio:
+    $ref: /schemas/net/mdio.yaml#
+
+required:
+  - compatible
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    usb_eth: usb-ethernet {
+        compatible = "usb424,7801";
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+
+    };
+
+    ethernet-switch {
+        compatible = "microchip,ksz9897-iba";
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            ethernet-phy@0 {
+                reg = <0>;
+            };
+        };
+
+        ethernet-ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+                label = "sw0p1";
+            };
+
+            port@6 {
+                reg = <6>;
+                ethernet = <&usb_eth>;
+                phy-mode = "rgmii";
+
+                fixed-link {
+                    speed = <1000>;
+                    full-duplex;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..bb9e7de15b2a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18261,6 +18261,7 @@ M:	Woojung Huh <woojung.huh@microchip.com>
 M:	UNGLinuxDriver@microchip.com
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
 F:	Documentation/devicetree/bindings/net/dsa/microchip,ksz.yaml
 F:	Documentation/devicetree/bindings/net/dsa/microchip,lan937x.yaml
 F:	drivers/net/dsa/microchip/*
-- 
2.34.1

