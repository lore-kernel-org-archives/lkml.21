Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689411;
	b=0N90m6zJj/SeGBzt5tur2NMGUTZG+UerykH35lySTfoDy8RLpl2klpkibJg8sSuXK+v8
	 NwarLI/45LA2KiZCWrGLtntBCg/WATPH+Xd4Ow9GXHKsmM1nhk3yUIAHcJ9kNyB3CZLVh
	 Imm7ha3uk4dZCaYznfyEIifOjciHsuR2PzAjkpnQ6YCaSXIndYKDd4hivzjVpRdiIP97O
	 PoFQO4dA6PQ94d+1L+1V0ZP0SMdXJxXar+QAC7efDlf213kGHESkHD6PD6OYnGhRdsgxc
	 Xej2OXiwIvPH7guLiFK8FeSYk8h4VRJ4II9rBft6d+X3BhOxTtD2pZ1DouqzHjTSrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689411;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
	b=CWog0y2gt1T3khKmIwqcynqCyH21pNkzZJ1/cBPjS+/pyinhzrOEVUq3UDJ89l0YMhWX
	 4f6SFwRma62X3P1EkYYWgblep2q4f/qgpzicSnxkdnQmAY+a4Qzu267zbBZQujq0JDHId
	 yRzR5yYKtwqfkPUDuXMbwBww5E/UYORoOMpk/7ZKxeX/NoAml5ne1WV6COPSLAV199En8
	 /y9FlPZXePsQsyisXh4gGkWqttEUe1kcsdv/5q+gX+rDMHUQ9S1K3JdRAui5UMCWCQwwr
	 JymsmWnb562yQS/B/w5Z6chAx4BnEPPJGyxqW/sJXuohcTf8jrwlfCZ8bXPCFwDIYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978F8606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978F8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f269e335eso482096185a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:23:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689410; x=1797294210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
        b=jC9/fHjPlk7oB2kTWCFj8CFo32AekEdBw7Ee/kRFsiwD8+SUIKsksNNXWc0A8YckJr
         S6Zg8fZWWGJBy9h6fxSZwAg5Wnx0pOqUS6778oWTtP3KM/XrM0RICL2xqX4iGcNzcb3k
         +EFjcSNF7cDe9EdZ/pLf/nw0jsVWtncTMSf1mPU8sHDezbpF0StJs2wCb6NM0w30Emmn
         OyOtmJjwrn+b6aQrUlGpkGpq25jeExvtP1oOj9AqAEDuSDExPoFEt8blc9LuKbDI5jGg
         mu2SFXxfPrqUakh39IBiUAKMFJMmfuyxqkSzYnMQ6ULd4U5tnNFvcTWHOXZ/biSJd44v
         68jw==
X-Forwarded-Encrypted: i=1; AL+hErEvYdSjZxhEcVrtzph3cCa5rk/zyrVjzZj8B2POgHqeo2cX9XXMtf6jkXByvf+Fh1wR7TVPY4WLW5dTfG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4UrXN/QLiffzceO1Ay6NO5BXdXb3LEGiIrsf1pDXogu6ahqf7
	uGCjhFgvyNj8K6m6ACk3pB7m1Qh2Bfb+9HIAZ8PY2MY3NGG1+IB0us0T
X-Gm-Gg: AZFdTZeVwu4toS+DvGN6L6d5LZ+UeHCQGdtygvKYE4QyWodWVBxQa4JmBVVWxN4An2S
	J6cIcOjvXQlSKfGmOKvZTqqjKCJXqpadGWgfabjcSTkRRb+YjXNrwtDhXEHEZE0i04It4HKxSNJ
	ZL91Fuph8IkJ49i2FK9nagS5fxVahOzCBooYT5pW0Q2pMEF+7p5OLwwudQQZ3JsA/mLuYKQX6Rl
	VrLxHLOKtXbMkxTuHPR0Mpo9PRa/oAqFOLtlp4miospM+dJLDVU8TTjCdwcLAOPO/4uD0ia5Iqt
	cappMNJxK2rSZ5cls6aCHKDCcIiNWOnf4eyglkzFc8eqmA7DPtvWI6jAnCJCjNvfBiPVcAHWn6I
	WxnvVU4X3EMJu9kLPl/E95a1ok3mmt6bJblkzovfKuieNVNgMRs7dlG+tkhtbZkygCvL5yLzs+d
	S54mT8RcumlDd6At1PhBzWJe4u+it9ss27ZG2wq1Q8s7u3HhRL8oTnlDtweGB1uHEVgqEas07Ab
	P4HDh4SlZZ2QlVLKxbUIbhTpSxiM7ma/8PrwoLLcttGXO/kSRRWraTHlgx+mtpb+Tt/LrmzoBHw
	UgqXh/+LxH4kOqA7dAClcvGWaKhvURyanINiB1zyIpGwjQvsqZYAavmjpnB+ia5jw0bh6LQfABV
	kByCWZH3Sab0fD7XMZ4Gb8P+I7IaUEkLqMt3CZ77teB2xcReStk2Lmkmj6+M2Tkglp2rzVubIY3
	SdyxBpIYH/wWQmfSd7OI/dAomkTItdcIlzpPPrG3c2WDdB
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1742888585a.1.1796689410490;
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:20 -0500
Subject: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
Boards put a PHY on that bus or wire the MAC straight to a switch port,
which the device tree describes on the PCI device's node with phy-mode
and a phy-handle or a fixed-link. An mdio child node describes the MAC's
MDIO bus. Document the node so those properties have a schema.

The existing falconfalls CE4100 tree lists the full PCI bus binding set
in compatible ("pci8086,2e6e.2", "pci8086,2e6e", "pciclass020000",
"pciclass0200"); only the vendor/device form is documented here, and its
IOAPIC interrupts do not fit the INTx pin pci-device.yaml allows either.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..d7a7a4d0f8d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/intel,ce4100-gbe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel CE4100 family Gigabit Ethernet MAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Gigabit Ethernet MAC built into the Intel CE4100 family of media SoCs
+  (CE4100, CE4200, CE5300), a PCI function on the SoC's internal bus. It has
+  an RGMII interface, which can also run as RMII, and its own MDIO
+  controller. A board either puts a PHY on that MDIO bus or wires the MAC
+  straight to a switch port.
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: pci8086,2e6e
+
+  reg:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+      - rmii
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  fixed-link: [ phy-mode ]
+  phy-handle: [ phy-mode ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            phy-mode = "rgmii-id";
+            phy-handle = <&phy1>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                phy1: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            /* MAC to MAC: the switch port adds the RGMII delays */
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..4bb2bfb1cf30 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13425,6 +13425,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

