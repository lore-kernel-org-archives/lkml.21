Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796609739;
	b=Myr7dRXEwU1mBdiXjk23jl4a3Qlgjtj6tczaQ0mnWU9R+uHFBasYi7HPj6YVGRVpMMzj
	 TMzoA/B0bi0Sc55fPE2OINouXy80QrxTrqUyEnpvwOwELdflw34KXcnlNQUn9WTqPDJI5
	 7wp8UVZmJLnNd0zRRWrRFO2PFo7yCukCbtOMXWKvIeIzEO5k2cBBVNhl45jCWkRMCMz1Y
	 N5rbiQUtypSMDSZW8eiqh09Inavyt9y76jyMU9eebrzgyjDsEV7lbCV/ROY6tANxE8ivn
	 A8pabHctFx4QzTjCHJ434MGN0Fti6BvfC6DRWc+OEzNBzqbo/RY/UTyYUZfKSA/4bfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609739;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jhGr6H9n+buNZgRYtUyFgdIWmDJEEOOzMwFDdRLXrmA=;
	b=QJOAjg5XatWge4SxV0caVGL+eJqSmTm9RJ/8pq8Z51EE8li/5Cqb7qZMqb2b9kXNH2fd
	 HPiUR3CWWiGJV3vK04mvE4+s4aY+EiKRRGwvzeOD6yVHZ1FYzcF1DqeA0sqhkG70Z445/
	 KBbqdfWTKEq2ZxdFpLjo2vr/w7B2+UpXl+GCe+3bQ0aAMPcALrbOfQaeM0dAsIC011AY/
	 qXKbgJcCkrvS7Q9YP1YIW3G4vkU1E2KWt1qu+PzvpUM5gBwEKsaTjTtmv6M9oX0HdzO0B
	 GiHEixUp+T+k5O1B3d8yz9SIcW7RdoEhAW0KrOCgg62kx4zEL8IwZSYIOeATUsqFg2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.93
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022093.outbound.protection.outlook.com [52.101.126.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9A6606A321;
	Mon,  7 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9A6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T9wjBptjO++senXJxW8GTqNzI/Ar483rpEgsZBdy8goQ5b+BdamBN64ENPQjbpTlUtRQAuYSKrfblSY/fxEYRGdHX/fp3w8vIW2a7wzS55nKudBs/dn6u1tIRpI6UMWXPMtCu5B3xTu2jgix4tuD/XHpGoNyWbHiu9TefuHACw/AhK7KSZztmD5FNkcQCiP5u3/R0DU+L/pkBX+liR46vnpQkZSivyRqRTmjlGHQhAFWyRFf1AsObyzLD0wikbEMV4d8QpcbI6xH+r6pxFaBrSjrduKDtWsH79HiNL1iHmsUPV6D+gOSv21ojeikgnRX99nIL9VTdXNYU+l49z374w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jhGr6H9n+buNZgRYtUyFgdIWmDJEEOOzMwFDdRLXrmA=;
 b=COj8q77e4GQWioFLczD0yyWfVNF6VjGNYneGa7zdCUiqwRNI/7ITsKwhaiNeF6ACTchwWlKimS3samariDMMosizgb6AC6/grIkgVzJ16xUSQ4TqrbnskVOHtugxqPVNeiVeXQRWbNXnJ0Q0EX/NDiVuIikHv4NS8rjpZfkgZint2if0DDYWVB+ApLYlGsHN3yLk3TKpAbYmsS//vjEW6bCnoYgQFi8lKA6VuL2ZT8Rb0Fky99zlrINAME6oqvpSUY6sC+nqXy6hrGJvJJKzPFYhZZy2HDgN21QmWQ2Lexb3CxSHt898n77Bs0wOSZgbs5iwg+k2EiLf8thDnO7EuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=cixtech.com;
 dkim=none (message not signed); arc=none (0)
Received: from OS0PR01CA0032.jpnprd01.prod.outlook.com (2603:1096:604:25::19)
 by TYZPR06MB6699.apcprd06.prod.outlook.com (2603:1096:400:45b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 02:15:34 +0000
Received: from OSA0EPF000000C6.apcprd02.prod.outlook.com
 (2603:1096:604:25:cafe::5a) by OS0PR01CA0032.outlook.office365.com
 (2603:1096:604:25::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 02:15:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000C6.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 02:15:34 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 46F0540920E2;
	Mon,  7 Dec 2026 10:15:33 +0800 (CST)
From: Gary Yang <gary.yang@cixtech.com>
To: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	fugang.duan@cixtech.com
Cc: Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gary Yang <gary.yang@cixtech.com>
Subject: [PATCH v10 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Date: Mon,  7 Dec 2026 10:15:31 +0800
Message-ID: <20261207021533.1117005-2-gary.yang@cixtech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207021533.1117005-1-gary.yang@cixtech.com>
References: <20261207021533.1117005-1-gary.yang@cixtech.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000C6:EE_|TYZPR06MB6699:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a3419cb6-6428-480f-8215-08df5407f9f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|82310400026|23010399003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Mp67aGyi2cahGMDcm5hr3EdMg1ize+dIOb9CK45wo8kT5pvsDH2xLhIkuF4cUNtdlC/xfDnLXwMAqmiWaeIkWyk5BAfcrbruzmSuDJpkVZfO9uJgOoDetNBSiDsB3i9TyOZ94O28whCVyL/5YNrAPEs1aOylok7tYJbRLUvGpEMLXDwLhtV+2Z7iEpvMuc8LabFI4qntK4clGth9ez7b6cOjfWfSJk+3jeAmfTnKgmtBnuMUqzkPYZCDxG4mrl+9Y+0UXasbMO/7hmkNsFneU71v1G419Giux/i5LDbLII7hFzhtXUKfcMz+nx42z+cm1SIhtgbEKs6Rh2Vue+JzsleZXyYajppjrlfx59XcOkWEfFtaOlW10Meh+MpRtpVvXvRL/uuKoyYmMfu/3mXUgKHDj4rYmmHZUBopbyk6uMgQw7D6DYm/1yNDP+yrmuXCp8x56So8lLYO0C1ksV1CtbZ+U3mhKfIzU1tpo0NBYVcXPVbdNU+Se+lFw1i8CUxMztTlsUX0aEN2eaIqJbNQm0/KABH62InSXtkFERkEFEkc8d9TkGDmdh+uV6tnxfgrx9EUiUNmNZUZYBGhFIuCdP8Sqm0VMTyepU62shQR1ZCGhAUj56QaOP4PFBIElaLiFgauFFWS6H5MDMRQ2JJH1Q==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9tFlCz3BuIT68lQwmksSleXRFf2ZZpNez8zAvnl5YOQVwDcTbO7Tta/YqTCNLAsy7lAzM+NqTD0YhijJAdPM6owHcCg0HruI/kieCMOveh4jX4Sqri/sduy0b1l3rPUaFRCeD9haT15IAv6EwBJU7ZrcQ5qB0AZ1qn/aVrQoFvVvv+T+ZBIYh2NbKwJHJ6AXLtXAR4OCvsff0KEnPEpYfyPBoZDjlZQKcFJ4G4UeUSUzPgUODkYUYr7/rU6aJ4FV31udxP1BG4YahxsSIdhmPXXb/Y33Ao7UyZo0DLfCWgRYJq7lM4OLf//6ABPYXo5aHCTzHfLFzqrB9lU9Cs8bGRT1Yu4f1NwRWg7AXO3UfvGnTTYc+8Cfwd8qGNhMnu29DhcFnxeRAaLM6/vdiVWU5iy08Y5oky5oYbzAOv3WpN2nitetzj4wRo+FYKBvtw9l
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:15:34.2143
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3419cb6-6428-480f-8215-08df5407f9f1
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000C6.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6699

Document the USB/DP combo PHY of the CIX Sky1 SoC. One PHY instance
provides one SuperSpeedPlus USB lane and up to four DisplayPort lanes of
a USB Type-C port; consumers select the part they need with a PHY type
cell, using PHY_TYPE_USB3 or PHY_TYPE_DP.

The PHY performs Type-C plug orientation switching and USB/DP lane
muxing in hardware and is therefore described with the properties of
the common USB switch binding. The plug orientation is switched through
the S5 system controller, identified by the "cix,s5-syscon" phandle
followed by the PHY instance index.

Reviewed-by: Fugang Duan <fugang.duan@cixtech.com>
Signed-off-by: Gary Yang <gary.yang@cixtech.com>

---
Changes in v9:
- Separate the port descriptions with blank lines, as requested in the
  v8 review.

Changes in v8:
- Rename the system controller property to cix,s5-syscon, after the S5
  system controller it points to. The previous name read as if the PHY
  node referenced a syscon of its own.
- Drop the redundant type of the orientation-switch and mode-switch
  properties, which the common USB switch binding already defines.
---
 .../bindings/phy/cix,sky1-usbdp-phy.yaml      | 150 ++++++++++++++++++
 1 file changed, 150 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
new file mode 100644
index 000000000000..20027e923b4e
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
@@ -0,0 +1,150 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/cix,sky1-usbdp-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: CIX Sky1 USB/DP Combo PHY
+
+maintainers:
+  - Gary Yang <gary.yang@cixtech.com>
+
+description:
+  The CIX Sky1 USB/DP combo PHY provides one SuperSpeedPlus USB lane and
+  up to four DisplayPort lanes for a USB Type-C port. Which of the two
+  functions is in use depends on the Type-C alt mode and on the plug
+  orientation.
+
+allOf:
+  - $ref: /schemas/usb/usb-switch.yaml#
+
+properties:
+  compatible:
+    const: cix,sky1-usbdp-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    description: |
+      Cell allows setting the type of the PHY. Possible values are:
+      - PHY_TYPE_USB3
+      - PHY_TYPE_DP
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: PHY APB clock.
+
+  resets:
+    items:
+      - description: PHY core reset
+      - description: PHY APB preset
+
+  reset-names:
+    items:
+      - const: core
+      - const: apb
+
+  orientation-switch:
+    description:
+      The PHY handles Type-C plug orientation switching.
+
+  mode-switch:
+    description:
+      The PHY handles multiplexing of the USB and DisplayPort lanes.
+
+  cix,s5-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the S5 system controller
+          - description: PHY instance index within the system controller
+    description:
+      Phandle to the S5 system controller, which holds the Type-C plug
+      orientation control register, followed by the PHY instance index.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      "#address-cells":
+        const: 1
+
+      "#size-cells":
+        const: 0
+
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Output endpoint of the PHY for USB, or for DisplayPort when
+          configured into 4-lane mode, which should point to the
+          SuperSpeed port of a USB Type-C connector.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Incoming endpoint from the USB controller.
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Incoming endpoint from the DisplayPort controller.
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+  - clocks
+  - resets
+  - reset-names
+  - cix,s5-syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/cix,sky1.h>
+    #include <dt-bindings/reset/cix,sky1-s5-system-control.h>
+
+    phy@9030000 {
+        compatible = "cix,sky1-usbdp-phy";
+        reg = <0x09030000 0x40000>;
+        #phy-cells = <1>;
+        clocks = <&scmi_clk CLK_TREE_USB3C_DRD_PHY3_GATE>;
+        resets = <&s5_syscon SKY1_USB_DP_PHY0_RST_N>,
+                 <&s5_syscon SKY1_USB_DP_PHY0_PRST_N>;
+        reset-names = "core", "apb";
+        orientation-switch;
+        mode-switch;
+        cix,s5-syscon = <&s5_syscon 0>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&usb_c_connector>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    remote-endpoint = <&usb3_controller>;
+                };
+            };
+
+            port@2 {
+                reg = <2>;
+
+                endpoint {
+                    remote-endpoint = <&dp_controller>;
+                };
+            };
+        };
+    };
-- 
2.50.1

