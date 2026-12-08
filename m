Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739223;
	b=G7ShYk1+x9Hi8cM35u1gt5kGtjhcE+zjT5Cl52vLn7NLBSgfBCuIyCKEZQIgSs+Z98pq
	 +vUE1aG4G/lpuebxXWn4H2Iyj79KrvN1bsksAHCXsNfjRy1uhQ8VaLvPi13s5pyIKvVl4
	 b+MrxfYLl2yc1VZeUmeCX9WuTkppdvafWQwT1xwvcdzOWBWArvwWzrgDHEfJexkMFJwNi
	 +L3Y64PpJtlRPYOWj1ghuEAAjyK8Xe8gm/cnZYK25oCLaO8m9EHjnjDo1R9SnS22Iqu5l
	 xbhuO+EOtNIib2jw+g4zVqgQa0Zcj0q7iHndrxebDHIuD+Y0WVwg/m1dj5/f1w5VwsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739223;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=;
	b=cLDLV9r4e25tIS7oOMLahb5xihmrSGFdJLakSf26/9ls7raA23diMioiQJkyT6qER/yR
	 7Ynq3J4N3hYJAgsCtDswDHrSvHXSicYB478j3qfRpYDq/OI41bGupBRg6yzsrLaYub7bu
	 XMiYG9+UobPX9Ezpg58BrWan3iGmd5A3nZP1dHN+O8cYpaGpzaMr+xMdY3c9KZtkxutTG
	 XwkmMPlI8qGt0QxggKnALFK4suL/YliMiwTd0nZNSDyYMm/mokRjLSjBzy3IngH/YOBjZ
	 w8MNMDvvIuL/OSpHryTrn9/iYKa5qjXPD56bVLqOEC/D4FHWO7+iV9oAW93k23cGz2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eaHItu9k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.45
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012045.outbound.protection.outlook.com [52.101.66.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A6C606A6A1;
	Tue,  8 Dec 2026 14:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A6C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eaHItu9k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DZ+i0ljmdG6S1cfGucrbr66zVsaiGAy8n/hfD5QVh+k6z0Gme3dwJ9qbtnsZCtdVhx+7vKT9v4ita1XQi5WTdluqYKRj0m8/A1xH84ZPGc1AXusFK45qQhYFEsbAN2MQj+BiRtob2803OB35e/kfPQdoSupvzuulySf2OszQfKV7k4uRXphZ7wg0R6v4yWEfI30zjFZET49NGSemjzdYfL5NS8SxOqPMK3d0RrXkZlo29e6kiX7CZ/xHJaB9Jno01LZSw3T5xHq4h406mgjd/q1/Z7QqYXy2TTpWTAr3FKd5y52WaEE76M4qmI6ER8PHU7rpus/10zggN5dVOQBKDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=;
 b=qYZWQVvWSrsFxnipwWi4H1idOgNS5Mc9ZI96gY+I6HSH+c2n9ypmyef5TwW8HT7fj69oP+bG14FhTshsBt6amXffj8hEDcuKQDGiJfDagmzVLi55agCVXE9qIkkCDnJ6c8mfPsjJ1KVf3wmvXkrwRA1Qb+UraAXJO6CkEesQiTWBruu3Au6kk97hubKoo9mxtVvJlKd6enh+ordP9dfbZEbvlcABWElnG5m60CVWUNdGZyDdVi6LxczlwD/OphPNfhk0dJnGWry/843Jsjd8IFGdL/eRirByIHipg7CPKpbviHHfMXa0va5JCw/VK0/6h1cv2C6XhoKG2Uxik07otg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=;
 b=eaHItu9kiKLoAqCbwM799u9f8jOqn3mdKftDOnJPwJzaKliAWdX/VohcSavJSkNZIvn/5PQXh6blTZ37wOrEcd8N7X5yA2xt+Iuh9qLzL4L2sIurQ6gAF8RSooMw7inTCSdSjXuwNCqFQ6ICtWrJXb/oYiyN16PAIxqu852AZfDWsDqU28J9jBkZ0sDP82leHkD/THIoX4IGelQ3O4frbc/zDLHauWIYPyA6TzBwhlKcY+tB+gms/e6XSWeKPcPMZNcEz3nfnl0GtsChgmSZhzWrdMph055Fg6gf9F4wxpjVxyKG4bqUzEbrCQ9H0LHc/Mkc4CFW6DaT9b3a5ZLxpg==
Received: from PAZP264CA0192.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::31)
 by GV2PR10MB6957.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:d6::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:29 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::3e) by PAZP264CA0192.outlook.office365.com
 (2603:10a6:102:236::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:51 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:28 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:20 +0100
Subject: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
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
Message-ID: <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|GV2PR10MB6957:EE_
X-MS-Office365-Filtering-Correlation-Id: 4349f950-95d1-4b38-8b3b-08df55356ec8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|1800799024|376014|82310400026|23010399003|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	xlZYArMBeR6h37F/jtjTgvY66zk2BkTgDxd3tNgzlu8p7/4IXLDsZ7pSZY10K4ypq3ccY7kaB3Hm8Ou631rs6D8p4w5NcX6wIRwHmRVitSbbxJLa78dEm3i5hnkhcOY0obwtkQWhyqsq6ARUJqTHTy9SKcK15yf/MdkzUglrXGVt7hKuWeAxn0BSLV9/eo9bhrZ1KHzFrn5zGUqaGRyivXkdvYM/aBrC+ei9frwzGcwzEsHO0nd46D7+sj6hg9EaJfVR31VgI6bJpXZ5ArAPCQ10QdeCgcJibGAeESn9ft+q2+xQvSMR0/XkcBS+LOyuOCaW3D0nGsEn5se9ZdKwBdaMXytG2xtuC9jr5nhfLoAEfnSaWgJIUBLS3IIYo/uHOMT4KrEAch8kZUrjMpWFU4OqvBvHz7tHslTwGMQkOmBdAMK1iFoUEYQqvUzLI9aUjH0jbwOkdWl51XXkZiEPpvvLEo+POgtYl6Ta1KyuB0U9EETSWzia+LnhzUkuVpnWHXs5jy33w1LiFca4Pp9z8RKvvphfMQ726DDJP05BNPfU2sGOumm60amIkdMWK/gmIYC22BpfWJSajLq7hOpB5v99tofLX1iU/o/pJQgHIjb0tQLyKqDbbDDRu5Z+eT0C1Djltw3UDqaL0W95rE2eATYnUjfXyJaMo1zehhaiJVbEKYga7lk9w9Qt64DMdw6EiyfofGncPnT6mBM124se/Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(1800799024)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zNlIEGvnNN27rmrBqGfBzsk+DI4cRcuvyqiJPMCxE7uDtypW35/Mud3/wJkG28NRZqUt3qrPr3VcNdb3RLXDOckfaT1DtGPuBP1mKtJHoG7l7wq1uJA3olTwuf5qPDnwzK/JJWFinH94Buu1EBSyfs9SlxM5FyLfjJfrwSvy55OgQh4JiATJy6jz1syxE5ICSYF4qYSOD9DkTZhD+XfdnEGjvhcixkClF9A8ESbwsrCPfDdzlM22WbHNTRJu5aXo647D8uMT18vfjOZ4Ybp72gdOx1RvsmW2L4vcXJlfMNwPPmjCMuKfIm/i8b/byh8nvPPdHywlHZjlM5GwMdoNEQZNlCdsyGSVi4H7/xInG1AA9dd0FMnTIb3PzYyriLLeLbDK1tMIL+5bREWwyDdvDWfMVGIqznW3sKtUqt7Q8dPwcxc6EHR5Kq3spqxRtwRO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:28.9721
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4349f950-95d1-4b38-8b3b-08df55356ec8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6957

The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
exposes its backup registers through an nvram child node described by
nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
"#address-cells", "#size-cells", "ranges" and an "nvram@..." child.

st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
these properties for the TAMP variant, so wiring the nvram provider into
the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:

  tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
  any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'

Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
the TAMP node, without making them required since the nvram child is
optional. The other syscon variants stay strict: "ranges" and the nvram
child are only allowed on TAMP, and the addressing properties only on
TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
"#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
while the other STM32MP SoCs use one.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
index a559f8b03b84..b1fed82540f8 100644
--- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
+++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
@@ -43,13 +43,19 @@ properties:
     const: 1
 
   "#size-cells":
-    const: 1
+    enum: [1, 2]
+
+  ranges: true
 
 patternProperties:
   "^phy@2[48]00$":
     type: object
     $ref: /schemas/phy/st,stm32-usb2phy.yaml
 
+  "^nvram@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
+
 required:
   - compatible
   - reg
@@ -76,6 +82,9 @@ allOf:
               - st,stm32mp23-syscfg
               - st,stm32mp25-syscfg
     then:
+      properties:
+        "#size-cells":
+          const: 1
       required:
         - "#address-cells"
         - "#clock-cells"
@@ -84,11 +93,33 @@ allOf:
         - phy@2800
     else:
       properties:
-        '#address-cells': false
         '#clock-cells': false
-        '#size-cells': false
         phy@2400: false
         phy@2800: false
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: st,stm32-tamp
+    then:
+      properties:
+        ranges: false
+      patternProperties:
+        "^nvram@[0-9a-f]+$": false
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - st,stm32-tamp
+                - st,stm32mp23-syscfg
+                - st,stm32mp25-syscfg
+    then:
+      properties:
+        "#address-cells": false
+        "#size-cells": false
 
 additionalProperties: false
 

-- 
2.43.0

