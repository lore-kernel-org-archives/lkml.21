Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109688;
	b=zXk3jR+2dJMqt3xv6SkudBJxpM1HQ1a8miFzTNiFNjEa03xgSnkJILrhZM+Mhebv9+Ha
	 FW1gFq/NFU6cYDwvxbPs9q76XzVh5Ivprt+pqtZHcnEgEjVfACCDDJxoBTxu6H8F9xJZK
	 RfKHbkAA620arc/dMJNmJOKdyzWZE7XowWITQaXWnu9EUyexzIpoR1OF3UxBL289xG09r
	 PpiotOiQA9yeZyQYG34fw5FYokr4Gd/IRBnFeBwy2AnZEbv554hnvo6N590xaKB6iL2VM
	 D9M4c5Gv9xlYdyEOtwTD/yCUDQwzpX0bzwt75ZNaLGoH0pqJ+DPNslXEinsgWAr5c7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109688;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
	b=wyEOPEetTYD+F0coEnuDbkg4NbI/+AgEk7+ac8/6JfCATZ/9oWXkVKVJ6f4SO3KXrA/j
	 0em4znqz0rOVnXp3UdiYuBAirFvxkb7chBLS5E14r1figREE7wEjb+orJS0T4J+323/Jm
	 btgT02i41ILQBxecwbFZ/CD2vjr0Frp/7t3GVprXxUQHFQXqmFOuMsYEHEEoFVJCCqO0U
	 rcyrzc02jCq606fy9WE/8loPHj+qJPG6ruJh8dfeTdffFWKcofJxYSa04Df/VJo+qhPJr
	 W2B6nI3PIGz7L0f+odz+bRRT9f4MrXgr2/1ZjQ1hEwHhp8GuD2rRauj0UguSQJoOTMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD961606A682
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD961606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4c685c751so102391877b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:21:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109687; x=1796714487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
        b=hogHdSsn3thfmM8z6Bo/9cJrYNDnHFedv0onFynlZPTn4Q3mtM3cEa5OMLaCTZFq8t
         TklJixJEm4Wlx4R1nDoeU8c+uQqct9n1rDWme2BSqczykb/6qZBq3cYRjq7sgHAC+vop
         q4P2yhUA1WODqSm4v6kUvyf7WUaUFgAHOPdUxEOts427o7JU0iqkH1wGIMmAnHfQ5UDO
         uoOTbtLJu2SAWDxN3s8u0KLGMUgRM2m0tJY6hONDnDuWnY3MEKjdoeI7NvZcn1cQWiL/
         3TlmBY9ZJND3EBVVFzWECL3nbMujsIulWjneAacfHeTE2RK2sUKDG64FAyCRunAuiaZz
         +VEQ==
X-Forwarded-Encrypted: i=1; AL+hErFeDlr3RzTlKRYldtcwOfBzX3AmLF1x9MRKNZO+PpdceYwWqKI3ezaSo9kyYtWPngV8AOc1K+ICrMQLcWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V66i3jwv/8db7M6BKxcK2iwygWRzLJC8vculx6lskzt7xPKT8
	22RSwcidTh5ru/s5h0V+Wtvcbg61uek8oK7PZqIlr/aRE6obHf+7Q2z6
X-Gm-Gg: AZFdTZdD39QXW7NJDLyeiDrqrWe3BO0qlf8j5ir4VWO+7Chov5Liq6OZfn1b8whK7jm
	LVTwrP9MLNssSQdiWk/5lhgvcJRAyPdggFojoZQx+Yg8bSmQIIyXhQYlIy6yRGt0eeI7BS7nwOT
	JoDG4tYPkCTgMDiT8fmTZLMqp3Guf+de0i5OSAqmu6WhMX5aZIJMIA3aDa0AORGBIh0HPFxa++O
	46HuPC9e75P0HCFERfbKTk1G9Tbs9MVt4xOIyEfQszFK+pGuJPVtZepstqZc/hcewk7CMdo389s
	gJSbMfJjkvnKAHmisHOpGoTrvpFmt4OSNDrPOMzCO3z+sq171VhlMXalfYXFnU0sC4Cuxcs2Tfx
	mxdFk0VYMNm3rKgx3Vh8Zc8REbq2r+keVNhZrVedUm6k+Tm8+VvnJV4SdwYxM83aLkL+qJ1drp2
	rRdvmX3xaYQ5khLm5CQQD/Y18eesWRaRuEzrtSGcF/XCkGaZ49uLwPdLfT0ackURWCd4VFsVrIp
	q/bOibcjbCmrDwNI7tbSMBhYjzI2JvaE7YLdcgZpCD9tg6/AOr3n8thybhNXc8sj66QiFWDsD4w
	Uf4R00iCoi+ZhGwimzvhmjg98pzrXx9WBvz1BV3MZGvVgaqawMoS5Da9Bs5u2TdziyXobmmgsAr
	xjCvsnC/jJX2wAXnqqy8ECBMbqN4gj468oopPqTE8tPihESG5pTekfTZPEOWCWDkGjh+qBHITK4
	kP2qyhxi8AtFnS9cKNPU9fzjt0HnQzdzuwgUvaZMwN3440
X-Received: by 2002:a05:690c:b9a:b0:8b3:398e:7fe5 with SMTP id 00721157ae682-8b52045f900mr122789417b3.39.1796109687040;
        Mon, 30 Nov 2026 23:21:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:17 -0500
Subject: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface and its own MDIO controller. Boards put a PHY on that bus or
wire the MAC straight to a switch port, which the device tree describes
on the PCI device's node with phy-mode and a phy-handle with an mdio
node, or a fixed-link. Document the node so those properties have a
schema.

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
index 000000000000..98b56e9bb516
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
+  an RGMII interface and its own MDIO controller. A board either puts a PHY
+  on that MDIO bus or wires the MAC straight to a switch port.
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
+
+  managed: false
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
+  phy-handle: [ phy-mode, mdio ]
+  mdio: [ phy-handle ]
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
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..5573e4204746 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13424,6 +13424,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

