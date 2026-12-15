Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343030;
	b=ZW4z6GRAbz98TnwAK3A/KDd3nOUa46cggEAj7v4ZPGIk5RS17tX6osJZiFnFzt+Qc37H
	 jLIc0Jj+4IdtOVm1/j9kBJj17HUA1SK8SuTk4ATTLuPbPB0DS0t6apO2x67M6D4EWQIOL
	 LCJA+q5dKTKiuXQShvdpqYNfunEsSWS9DVnKQCToTBDm40h7+5wxqHagIjXmnruVTHBk6
	 rS3p/LBfosMy3NtdBOHSayErLo/ICYEFDjBYvK1baRQkshhJmja0GSGOUaeCsj0jsSyu9
	 zUI3+lZ9rPkOVMu9F77xPQxHhd6oMnb6bDkVBMeOj2R6sKz3pbgcwN6bTpCG+A5ft9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
	b=H9csjR0MzcrhDFUUdxG4DRdb3i46MDWteVQMokDN8oSZHNtuHb82F0+9qYJ3uwlmli/7
	 dqZ20AVA11oWf+zR9r+lJA/6FkIFl4cvk2/KHSUi9GiJ8q5VmXDwxCfqEBgPyl8UioMF0
	 KQTJUjzoVQUoygjzuqMdOXQj2fQ7+H1QcSIklYCVrwwbnuxeXiYqIxkkJGAkfHHBmerWA
	 UaURvY5WfcBsWn1kVEc6TwPCB4L8eofOXwDW8wij5/xxHJuRiTM2B0jU/8GUYdUdtDx1H
	 RGMcwjTy3LSh4atgwxHgj54ArEQgHpinx7992gEpXk3ihDSbpnwDwruDcqHhiBQG3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=A5dB6QAV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50F3606A6B6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50F3606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=A5dB6QAV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so5240435e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343028; x=1797947828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
        b=A5dB6QAVW/g7ihXrTohTl8EcBGvUFcH4k4xROxWR6WexNfoDR0UgMJR//ZYd5409XC
         oe5OrwuJol5EovmNspu85G1rOXQyBBlQJwle8oGdYkt5GBHtlXqs7oj7RxzUjoDXjhpV
         l26ElPIgOycMk2HzB09O4ML+iNQ+2kV/YaaspiER23heZkvik8SSpKQEX2ZzyPIO0nAP
         bknbf5fNrgsUWlsLrBCPSVC9UiGSIU47EBnxLBGyU/hB72iSN45IWaaouPCqGdyqlLu9
         Yquh0ZBjRBoPuIx3f7yBXz66DZ2cnCj+ZoaXpEVAqQO3MiH/jnhq+/wNEkpsn2WO1PRp
         DkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343028; x=1797947828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
        b=AQg+/axvQeorf2VdCl1AD7i+m6BYaPzXDbaFqNG4ajcL9eB342US5km8UBGxFb9RwJ
         Xexdkk6wYICLpbUM2Zkz/hKmsphOEU905xYow02R4vmNOlk3zszArHJbGsueWvQYLq7z
         /jiWzGszJMzejpTE6/+WqlZZrzifczOfDE4RBl9zhdDc89ItMrcZWOXqdsFFXdUII0fK
         KvPamLLscwZv+W6DnuCUtYBuvVoCRqzEnyWmYGI/8KnVRJ2KwFCiiELlMLm23bjxsan6
         kOqgcano9wWUB5YrtTjaE3yxG4U8n/SVfuKK7Lpn01Q2rhQVRlAnUqw6p0iBR424Xeab
         95Ug==
X-Forwarded-Encrypted: i=1; AL+hErE6+FMsCuqdhLb8TyDwLHfQ6PJAEZDUkgW1Kk8Qq2eeqG1DaNDR7AoQxvgwbc265XCVwnRuvwFWNe0FdJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbwIePDTuTf3OuUELcRHmBfsuaU+2h0nowF5d2f8qfTVFN1J3a
	Dip3ITpRL10nzP6D7ZuyY1VONd78FvG/lIWa3RB3iczyIrRHMyMVhgIguZhKzYZaEA==
X-Gm-Gg: AZFdTZc7tdlKU6ajkT/wkWEZUC/CpLVcXuTYB8wtsFcSyNpO7jSZ143sLrb+NzxwWqI
	FGBwk30Ih0jsB9dHBGRsA6qyjEnkBOye+98uyEqQ7cpn6Ul+GMMO6qbcWfFIFr4h8G32FSKqAxj
	XsqXMU5EDGKPbGOyx6iIth8hPDsNt3KIZnxyCYU/GMjR1sqHJLqF9N8BM6Bfv5AYONNT3aynxyi
	k6vmSaKy/AkfS4sM14behOgg32+w755JmkDEr8ScJzDzaRZ9hzIxTsb79isCWf1x3nx+yqJEXFu
	mgu/ld6yr6IqGmxx0uyIO8po3jjAUMMwZkJCK6DV3aZwfrKMalqfEerU2KpePsdRm23sg/TNwqn
	NR5ZuTJCangCpDad+JzoGKRj4crL4vFYA1v4hKEZb9IsIIy42qJKtQvb27CtdQWNGTZOuA6sb5h
	NaCRmZyvmmtZBVsH3QlOlJ+2V2cy3qsMW3YlGb9yL+2v34/EKlyVDpcSzF1quqy0tB3Sjo62jRA
	CeBI2GzIJA/ZS+D3LZcGwd7rzM4yiLS+AJHl8cSRwfv/2RyWY6k1smV4EKlWZ6FYFeSBhjNOiz3
	uACgmR1b92cpNYyN5SPNRj2FhTWv55OJpDbg1C7OccMtTqZClEcdVLBk1g==
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id 5b1f17b1804b1-4bd828c240cmr114457435e9.29.1797343027578;
        Tue, 15 Dec 2026 05:57:07 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:07 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:06 +0100
Subject: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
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
Message-Id: <20261215-umac-v3-3-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4900;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=94lScVArpDdWUETzoCNO0WAYxwDGJce7YR8z60owwPs=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcRGjTzA2oQMi9GOt7OYMGxbPKFtvcct8WSz
 G82sJXJl0KJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHEQAKCRBimpLMgN6T
 y5xMD/9XC8WxryTOH1iAyfE/7T7BvXpAyFr4DLpIXYK+xBYLhx7DQgf6qgSKqb2S5PU0WlnKskp
 f/ehBN9PkdubOrYKztMC/h7A8k9g7hWfpVJqV0OUqw+iA9wlqxMkRjAp0It7KCK5xXDU5VGx4Q5
 ThwTaopu+Dy4g6WnP9wVQtzBcMNYoDLE0xCp2NOBmymJesgDLwAILA4t09wYVDfDFUr4IEQ24Sb
 YfyEGvd6bODufXJXc+rFdD7sFK1FVFGei7xetLMsV+d/HmcBsDBK3nQXcDXKUcCoQNcQjOie/8t
 qpk+kuGxaoCpF04eCUkBdO2295jAK77L5wTWSB8M/ILYTSyhkkXjEq4BqKiWTN6IHol77wRM1F1
 TfY+kR2zXc9Mfh+QfFzBA4wwxX0IHboSK5bJ6K2MRbbQz2//rkq/t4e/VMLi78aL5xt/jxxGJaW
 sGESr3tCFgbxg1YOX8HLrQAMwxfk9S1COBzI02qiC6AK2jkfDfopcsq9mamZhEEsVT0ehGnT0yC
 vGd5qfo32cfuPPbwZQWjnAmZrZwE96MCapsfTF7mq9541ouUdUbX13pRFSBo2ddjnZqZCdfxhZb
 Iom0wp62gbOpmFWDPcu22QJOo6YsR/uyO5Ip/5fzHlcykkOZ5JOI4r4mHVLZFFJSs1q4AXnVWRh
 FjR+ThRGj791okw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

Add device tree bindings for the HPE GXP UMAC Ethernet controller and
its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
Gen10 and Gen11 servers.

The GXP includes two UMAC Ethernet controllers:
- One connected to an external PHY for dedicated BMC management
- One using NC-SI for sideband communication with the host NIC

The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
accessed through a Clause 22 register on a UMAC MDIO bus.

The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's reset.

Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 +++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
new file mode 100644
index 000000000000..9cde099faaea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP UMAC Ethernet Controller
+
+maintainers:
+  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+
+description:
+  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
+  network connectivity. One is typically connected to an external
+  Marvell PHY for dedicated management and the other uses NCSI
+  for sideband communication with the host NIC.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+  - if:
+      required:
+        - use-ncsi
+    then:
+      properties:
+        phy-mode: false
+        phy-handle: false
+        pcs-handle: false
+    else:
+      required:
+        - phy-mode
+        - phy-handle
+        - pcs-handle
+
+properties:
+  compatible:
+    const: hpe,gxp-umac
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+    description:
+      Reset line of the UMAC block. The line also includes UMAC's MDIO controller.
+
+  phy-handle:
+    description: Reference to the external PHY
+
+  phy-mode:
+    const: sgmii
+
+  phy-connection-type: false
+
+  fixed-link: false
+
+  managed: false
+
+  pcs-handle:
+    maxItems: 1
+    description: Phandle to the internal SGMII PCS
+
+  use-ncsi:
+    type: boolean
+    description:
+      Whether the device should use NCSI. Only one of the MACs can
+      support NCSI, and it requires a physical connection on the
+      board to be present. This property being set implies that the
+      physical connection is present and should be used.
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      clock-frequency: false
+      suppress-preamble: false
+
+    patternProperties:
+      '^ethernet-pcs@[0-9a-f]+$':
+        type: object
+        description:
+          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PHY,
+          accessed through a Clause 22 register set.
+
+        properties:
+          compatible:
+            const: hpe,gxp-umac-pcs
+
+          reg:
+            maxItems: 1
+
+        required:
+          - compatible
+          - reg
+
+        additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - resets
+  - mdio
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@c0004000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0004000 0x100>;
+        interrupts = <10>;
+        resets = <&gxp_rst 2>;
+        nvmem-cells = <&mac0>;
+        nvmem-cell-names = "mac-address";
+        phy-handle = <&ext_phy0>;
+        pcs-handle = <&int_pcs0>;
+        phy-mode = "sgmii";
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            ext_phy0: ethernet-phy@0 {
+                reg = <0>;
+            };
+        };
+    };
+
+    ethernet@c0005000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0005000 0x100>;
+        interrupts = <11>;
+        resets = <&gxp_rst 7>;
+        nvmem-cells = <&mac1>;
+        nvmem-cell-names = "mac-address";
+        use-ncsi;
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            int_pcs0: ethernet-pcs@0 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <0>;
+            };
+
+            ethernet-pcs@1 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <1>;
+            };
+        };
+    };

-- 
2.56.0

