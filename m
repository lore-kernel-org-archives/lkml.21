Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467824;
	b=EqIvUS8cJ3Gf88Es570ab8WS0TVWjLtjw+93AX2gZsdnbO8KzOjWQNn+Bm3412sP0/Jo
	 cSxiHYqyHt/bcY05LKZ9njmx1VL5JnVIT2XxwBw//j66xtr9iSnZCZd02Z7iUt0H8YSmy
	 MJ6c1EPQ86QkKj7L8nQ6p5E8MWPABZMs9wFiNbm7Vy7cYjANtHidgj229mGHBmw6Zflzv
	 n3JpcMis5uxIApEkB8/aInLIshYkmTqG2ZNr5Z5IoSjBKoa4wMTmyVZhEFba1F8Z8//QG
	 uanwI+ElBWM9mJQN+l7DkXAg+AzFax5midbsOguS3mTq1DwBpdSPJRnoEoO2J/uEEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467824;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Scanned-By;
	bh=sGKifR3Yu+dH5GICSM110Rot0b0MYW2FYWz5ZbOemTo=;
	b=MVYZIuIAixyCqmkFj2e7JJHFxAoN8QbxftoG3SmkyMZQOk/Zu6aIMqY6xrSSFZsYiJWj
	 PtoZ2QgCUuAgkJmGLi74g+YEcTBAIf34NfGNrAjen+aSbBSJgPPdhdXsXXp+5sGVJo+0R
	 jFtuG8aRBIJ3R6shr5fW8FPy13AIBWjOJrQA7YSrVtURUVPjDzTEVhN2nuPaU/jwDryTu
	 qTXCSOobBl8Klgm9zJqBkvDbAUIaL/l6kTr/gTsfk260e+lLk1LXp1AQzzQO9mNYxUqGZ
	 LSYi+roXZY2PBqwX/k71UpkvWdr4xKTZhku+TGVHyWz0EcrQRxW85b4n/fj0q8oJ26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GtojHaHy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26895606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26895606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GtojHaHy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467823;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sGKifR3Yu+dH5GICSM110Rot0b0MYW2FYWz5ZbOemTo=;
	b=GtojHaHygGlzsv/+jndclWRJ3uk5oMgqbsqjmUNCqpAmBpEAH3jH267w4tWCwaqiYVhtKO
	OSHcAeFJ05UpsGgLSWa3n/C6tkLZWeuwCzxX+xcXw4Ul+21qakx+lMKbZSQzbO8Zn7+uO4
	apu4pj27/LzubpeTZhLeOvxHPbsOsSY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-333-5Jkxk0gwNNiKgDQ6r9lioA-1; Mon,
 28 Dec 2026 14:23:39 +0000
X-MC-Unique: 5Jkxk0gwNNiKgDQ6r9lioA-1
X-Mimecast-MFC-AGG-ID: 5Jkxk0gwNNiKgDQ6r9lioA_1798467816
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 73D8A195608D;
	Mon, 28 Dec 2026 14:23:35 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1B5AC195608B;
	Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:12 +0100
Subject: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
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
Message-Id: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A, the dual-role
port, separate from the PCIe/USB3 combo-matrix PHYs that serve ports B,
C and D.

The PHY has two identical register copies. A Type-C orientation mux in
the APMU selects which copy drives the SuperSpeed lanes, either
autonomously from the DIR pin of the CC controller or by software
through the Type-C switch class.

Document the two register regions, the APMU and APB SPARE syscon
phandles, and the orientation-switch property with its graph, after the
pattern of the qcom QMP USB3 PHY bindings.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 .../bindings/phy/spacemit,k3-usb3-phy.yaml         | 117 +++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml
new file mode 100644
index 000000000000..13fe7c95bf70
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml
@@ -0,0 +1,117 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/spacemit,k3-usb3-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 USB3 Port A PHY
+
+maintainers:
+  - Iker Pedrosa <ipedrosa@redhat.com>
+
+description:
+  The SpacemiT K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A
+  (the dual-role port), separate from the PCIe/USB3 combo-matrix PHYs
+  that serve ports B, C and D (spacemit,k3-combo-phy).
+
+  The PHY has two identical register copies. A Type-C orientation mux
+  in the APMU selects which copy drives the SuperSpeed lanes, either
+  autonomously from the DIR pin of the CC controller or by software
+  through the Type-C switch class.
+
+properties:
+  compatible:
+    const: spacemit,k3-usb3-phy
+
+  reg:
+    items:
+      - description: first PHY register copy
+      - description: second PHY register copy, identical to the first,
+          used for reversed cable orientation
+
+  "#phy-cells":
+    const: 0
+
+  spacemit,apb-spare:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the APB SPARE system controller interface, used for
+      PHY calibration.
+
+  spacemit,apmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the APMU system controller, used to control the
+      Type-C orientation mux.
+
+  orientation-switch:
+    type: boolean
+    description:
+      Flag the PHY as handler of USB Type-C orientation switching for
+      a Type-C connector described by a graph. When set, the driver
+      registers with the Type-C switch class.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    maxItems: 1
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Output endpoint to the USB Type-C connector
+
+  pinctrl-0: true
+
+  pinctrl-names: true
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+  - spacemit,apb-spare
+  - spacemit,apmu
+
+allOf:
+  - if:
+      required: [orientation-switch]
+    then:
+      required:
+        - ports
+
+additionalProperties: false
+
+examples:
+  # Orientation handled in hardware: the DIR pin of the CC controller
+  # selects the PHY copy.
+  - |
+    phy@cad30000 {
+      compatible = "spacemit,k3-usb3-phy";
+      reg = <0xcad30000 0x200>, <0xcad40000 0x200>;
+      spacemit,apmu = <&apmu>;
+      spacemit,apb-spare = <&apb_spare>;
+      pinctrl-names = "default";
+      pinctrl-0 = <&usb_drd_dir_cfg>;
+      #phy-cells = <0>;
+    };
+
+  # Orientation handled in software through the Type-C switch class.
+  - |
+    phy@cad30000 {
+      compatible = "spacemit,k3-usb3-phy";
+      reg = <0xcad30000 0x200>, <0xcad40000 0x200>;
+      spacemit,apmu = <&apmu>;
+      spacemit,apb-spare = <&apb_spare>;
+      orientation-switch;
+      #phy-cells = <0>;
+
+      ports {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        port@0 {
+          reg = <0>;
+          endpoint {
+            remote-endpoint = <&typec_connector>;
+          };
+        };
+      };
+    };

-- 
2.56.1

