Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796481424;
	b=d09m8fnHFBMIQQJkKW+imHkixftweFPiDvTvuhu1Z67Q/aIqjaqoK5STcqN5sjfPjdAz
	 1A4Tregh6Q/fzziQb2qmz8PmpA1xB6uXJuKbJ3jynGqbzVwoU3bSmLcJAyjjbszBwYOiA
	 9TSRupsGjW7nsfanpc8bMea+7Nwblcs90ZUzwMWCndDg9d5e1RIh7G9ZYh14TK6QuxP5z
	 AXflO/rwSIak91kywusgDpHIccMavyeB5wnIshMOKRoG2zk76/p8u6jw8GZQKpa6rRib2
	 T2MFBJDIcWbGS/mccVibgoWwGVPvQkbmNE34zUXvDAlQopemVoF9EmKeJMnPt/vygEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pbEXJqcc/3JLNU4FoN/sdurb7BBEifZpqQY9G4YAKJQ=;
	b=5TQPG7M92+kHpZFsAg+KSqkvgfevvKE/54s9P8M8sgThjZg5RMKKGTUZVS8p2+qTZPqm
	 f2Zosbid/ML/ubUi3J1/lgXdjdC0ilmVONj+9jHNjrcKha4hgIbajh/ImQDyw56g+d5Uo
	 4orMDh2NAup9TxYEc3cxwhsDQLguUvt954yBwTIj/HOFTtetIqZXhPTTUU659C5wKZkxw
	 A5yWKliteJODOOEDpjQnv8qab2Nk6xK6dW5F8C8l4MKZsv3j+1PtdqmZIQKPEOfSIAVRV
	 14LdcV5KiQJCPt4aVbUYm+oh/cX8ceTT6sMncU2yH9Vbxf5ICS1GSX8azVflgXHCyxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W79MBp2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF9606A322;
	Sat,  5 Dec 2026 14:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W79MBp2W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796481424;
	b=ZLVYjcYLN2JjuekUru4Ms4lls+jLhmccyT4WBjBEPOgpt2Y5YM7d9BkoBI7ZR2L+Kf8d
	 FihwmXKcZmByT9RQVevX0Ff23ed3jZKFyYTFvadGyWsCZGLBPEga+WCCzhAWIkdHdNtpp
	 rqKEQYECa7AJ6zhlcOUDFNoSUWeMBnmbj+8NN0mGkB/1GbtYzihF73vnrN6DK6UQfiRiC
	 40pvT25KP2UQq32t8KdQJOsRL8ihmGRJmRWWsHOu1ZxgMBe6FhNEMoUF7c1Z4uzS1op+p
	 7xYmmUCi1DX68eltsDWiLbbmQXqvGVF9lKN/VMNx4wmVuKyf9ZBBkm+8+BCA76bqAPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796481424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pbEXJqcc/3JLNU4FoN/sdurb7BBEifZpqQY9G4YAKJQ=;
	b=u5M7gEtaXNdGrFq5JhmN+0UdvglskV6ni8lbGpgrLMvJqkoPVa5pjSWLGnCR+eI7ltQJ
	 k6dD3zz6rsdBcHUvOkgaUfJTaamwc47ObsNM+w0UWLuVtsWiwMDgs9pu0YiytDOdg43iD
	 LYlYVB+IoxZrhdolMG6+icim3VDy+lNhc/DfcEx6rbtoOHphHtC7hUsTpvfSdlzqi4hK2
	 nssvzxYu92J4TBlsfy20AwIN5sicXM2Ghm0LYW0p9mPtrctlOZ7Ah2RHMvr6qAo5hN0qz
	 kKvyRKwgjuWdJqZdxyi0LE1q7NdCDB39F2DinKX+j5fdb5R1JfCP996lqUiMUb9y7og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 734EB1F00A07;
	Sat,  5 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796481424;
	bh=pbEXJqcc/3JLNU4FoN/sdurb7BBEifZpqQY9G4YAKJQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W79MBp2W6QDv9Vm9NfbDa3yAeZVEHl4Ii7/spG1NEp/8AIhxEq8w24R6iuYqtVirX
	 MAczIzsAKqDLNOD0WEiA3fC9zBnViTm+E5DiPDv4nEVtkeOZMv+RPmqE5XmptU5JQr
	 7pP8ku1QyXyqiKrn3q78TUT2lV3HIDaRIsplkiQK3YV0Luq79c2uAhEfuxCGFV5G5F
	 jm+Zcxgxy4wfeFme8j/q145Mg1CRTueGaH+zzrU+qdHYq5owHNQreFQGZ42I29NTUT
	 Pde15qBHRilZgiS46+9WySog9AJlB4dGINMAw8PkyS2ifYpkwesZbDFzGFi4UY+wh8
	 W/YCLS1T0eIzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1C0650367;
	Sat,  5 Dec 2026 14:37:02 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:37:00 +0300
Subject: [PATCH net-next v6 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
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
Message-Id: <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
In-Reply-To: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481420; l=1973;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=QLrm78Z0PVUT/vIxSsks5Z1O3GI9iOuX/g+cjSnnEJY=;
 b=FAUt7B4ubsqIqK7tdHY94Thk6b5FfIUS38GOrJsgHTODXIb0mVSj2XRJw8/hi+4LMRl+ijA8S
 KyXNikRfNHVBKwJLX0Ipb0IuaNZYzYUxlfUADePcaRltSw00LWokp/2
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the Clause 22 controller, its MDC prescaler and the devices
on its management bus. The driver preserves firmware-assigned MDC,
so exclude the common clock-frequency property.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/179644615714.3146.7992850630581806957@kernel.org/
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000..a20d10a5c
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/cortina,cs7542-mdio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 MDIO controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  Clause 22 MDIO controller with a programmable 16-bit MDC prescaler.
+  Firmware configures the prescaler before the operating system starts.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-mdio
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: APB input clock
+
+  clock-frequency: false
+
+  suppress-preamble: false
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#address-cells"
+  - "#size-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mdio@f00700a0 {
+        compatible = "cortina,cs7542-mdio";
+        reg = <0xf00700a0 0x14>;
+        clocks = <&apb_clk>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ethernet-phy@0 {
+            reg = <0>;
+        };
+    };

-- 
2.53.0


