Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443155;
	b=YpcKGzCAt8T3exdGdaw4HqpmijNAYsxARkI1RpVU45LeO/fVJKyIprqc2jEWiFij/5tE
	 F2j2nr+f6jThCG3Kiv32RLM8TN3EqB4mkwZJ/MnWK7kYgtDqJ0wyVp+gLQkCMzA3FPtCj
	 YCPLiwCLvi6l330MR08I40wL9GBp+/ap/HveDDgMThQX7ZyBTQK3C0uinsQaNDzV2FZfI
	 9jQJNgqi3t/Y4d079MQ63mQe88iSTsfwB+WkmU85F0/x5iohsy0xlyowhUFzXaXEQlmVn
	 hujcBBjbA1PpxjMFzV4bFda3A3pIs/isyqRzYl3Gk0Jxup1HjXSqScfEJzZzKPbVCsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443155;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:X-EOPAttributedMessage:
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
	bh=qK6bWFvN2sNMH019iAczDtAMjaCiiY2+hZoCOzzpXSc=;
	b=mcWWxgaAw80CAx3yBjLaLCqKFSDkreyhzkf9m6gEqSD/V78DhnHSx+yn4sHTu46GWeTg
	 DPIqZR+3ea/6OgS6iSqLeBd5YuPCfDLsmQwdTO1jEr/L9r+LErd+474tDwoXMig93EW7D
	 7aKEOnee4NMxSiUrevy1T/zrtqrOOMzv6ctNE4sztCdSCKZCTVwP4kjw/EChRAxopgjFg
	 aksrJ7HfFFpoDR0MWfzHFow1S8ELcAMiPPB7fmlBiSy/vG7JDgnWK3zte3BI5f+NZAf9N
	 uGWx7nkCM/4QiR393zaRbXL2Y9iBZwvylZ15znoswNwKGXSEj/nbpSdW3M1dc3cSJ5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cclpTKqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.17
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012017.outbound.protection.outlook.com [40.93.195.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FF6606A31F;
	Mon, 28 Dec 2026 07:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cclpTKqL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RPb+xSxkFCEH7C97QLvXDapniI8PXKt6V1kQSibyjvphsHVISM4tNpb31UvpIARWEOyN8aN60yYdrJFVA6kmZdPbrDCIb+gK94zq9QfDuHOverB+VWD3kPu0aqCabxzXhmN1kvuYRP1NAzRpgUh0Hb0ghyrzEegzEy4jGgKHYZiPdY3CC7CU+HSfRt2CL4m66P3lKP8lFPGrTIHpApY7QC84JaGkCKAH3olLtrjwoplic++8hc3BgbTJHKEHjlewMj/Jb150RMt8x+g4CjCgXTZ3ZmSgjCuoonxMjLBScPz0lemETcTLY+9sKerVe+hUEJOBCs+9QFESaWjfW3PHmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qK6bWFvN2sNMH019iAczDtAMjaCiiY2+hZoCOzzpXSc=;
 b=EZ9gaWnuDmYPwVofnj9owyBt7BReSWE8QxHFJcArK/7/v8bdBSc7WsxjFAU9rvh/Cu4Wom9WPl+azJvOnyCO72/tJYkbhnBoHUNIC8/xb02IeTpt+9WBLflH6YBCTWG4r82brZZBVDE6TG3QyviMydM4UkrUXkoaeq4+JDXC8NF4TJsevwsqLvDvqebkKho3RUta+923+lGuMHvua1VITNLjIzK4pAXcToi9yNJ26kwE+YMyziNRdSOmvsITdxDDv+zz1mcL0RQZRA1zZRPfv1c295lRBnrms7r0035TARHrThfhxkFxyIxEf2bz6Pvydml4EMOIhjDAVIyPIqxBpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qK6bWFvN2sNMH019iAczDtAMjaCiiY2+hZoCOzzpXSc=;
 b=cclpTKqLvRp5pXZi7RAD7J5GM72ozmhNJpyxlpTTxHvvcClPGY/rV6gjuDfunufrDkppgRTCAD6DsooBNYTGu8IRSMti44N/98NGxhUIxnp8d0CeVbooYFYLki/tupltQfvbDxOkfsVgmcebJkorw8NOV5IO7v2AiyuJtRsFagE=
Received: from BN9PR03CA0628.namprd03.prod.outlook.com (2603:10b6:408:106::33)
 by DS0PR12MB7925.namprd12.prod.outlook.com (2603:10b6:8:14b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:32:30 +0000
Received: from BN3PEPF00022BDA.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::71) by BN9PR03CA0628.outlook.office365.com
 (2603:10b6:408:106::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 07:32:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BDA.mail.protection.outlook.com (10.167.248.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:32:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:32:29 -0600
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 28 Dec 2026 01:32:26 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v7 1/3] dt-bindings: edac: Add Xilinx XilSEM
Date: Mon, 28 Dec 2026 13:02:13 +0530
Message-ID: <1798443135-2867654-2-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
In-Reply-To: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
References: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDA:EE_|DS0PR12MB7925:EE_
X-MS-Office365-Filtering-Correlation-Id: db674b13-00cb-43dc-4ae8-08df64b4bb30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	XzlYsQoWkT8LJhoNodV0Mf7vFkcgTHDxIALmZhyjLunF0bw9VFXRe3YgvM+9C9aR3uTKJ+GaflH3mQ6y0jpCSeArphj6d026tAJyvsF9ux1N7MjGS6Dlqvt7CH3SC18Rw9ScM2SIbkJXnwe+TqjUQhJw9gmSRUJI5VeSRC1leCftfNudwWQj8jB7FqfYppKrZ1w5wDGPa/Q2vv1JEwtKxGcBiyUx48y9lI1qpH7D2xL8tYpFmFCMv4z96n1eKrOwCnJsruDw9BD52o+JqBOOBuoq3oS2YdUVyUqRMAtsWFsgOfeXdAVq2cprYGRmwwYLLstycwgMk5u/Uwt//tKqgVp+uUhtop2sNiIQS4VkNA1zzXTaRmhPEq2MSh6HEpPCmE66cGOJTmCVGuiKQW8YdLQebWmwIvaYgsLJGzeOo5fEo4Cyv1N4C5bAwXXPmKoTpflVMsM52YasEuXT2VMPyf7HI7DIwTnqM+sUo80ayS++p2GGpN+6g4gLs2S/Qyv28cGweOJNqrs7Sz8ufl/sGacfRIKryRAPIrvYb9LcmYzbRxN6RZYa5z/iJshkgt6UuOG84SKaN/7Xi0eUpgNa1J5doI//ytt+mCst7fxd35EpXQcQXbMIl8blJS4UtwZ5tOOWQvxSoPFoQTbbl1cyTQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g2sHbX8cH2PUJupUvOfjLiYScn0YhkbFVljz14XBAemol/GL+x/mKi5mGFjO1G06wMm/Fi/6lQnV+wXFXAcOeY/GwIgon6d6raznrlb5GEnXE5Ybra+AIZBSqHvD7WLRxOcLztkBW1zxSZAeZfEoCqpm0+zyrvqkDOIU7JfZ5AwjoPkNpa74ALSNr9vWIT/9qUhAQWVcXZt5pCqI8euc/PSas7nZhnlfx5YLskVxL0ksgoJVRFm/O7eMRYc2WwkFPmIBNh9I7xcuolAzHlldXztJ7AYn+FvO6kwWv0Avmx8VOOtFhjAeQxmE7CDplLO1mne3yz7RsCLhejCGe2z5VWEnQrVCIpH+8I6G+wHJ/VoDm3irETfvTjE/xZirxzVUu6DqR5pdgPlGb6RG/zq+s5DCf6xmfzplcXaAVhPDvdx4+cDmsdtg8D4zQ9Dqa8jl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:32:30.6917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db674b13-00cb-43dc-4ae8-08df64b4bb30
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BDA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7925

Add a devicetree binding for the Xilinx Soft Error Mitigation (XilSEM)
block on Versal and Versal NET devices.

XilSEM is part of the Platform Loader and Manager (PLM) that runs on
the Platform Management Controller (PMC). It detects, and optionally
corrects, soft errors in the Configuration RAM (CRAM) and the NoC
programming interface (NPI) registers. Errors are reported to Linux
through the firmware's event notification interface, so the node needs
no interrupt property. The only resource is the register region used to
read the CRAM and NPI scan status.

Only monolithic (single-SLR) devices are supported; multi-SLR devices
are not covered by this binding.

Use SoC specific compatibles, xlnx,versal-xilsem and
xlnx,versal-net-xilsem. The register layout is the same on both, but
the firmware event definitions differ and the driver selects them from
the compatible.

Signed-off-by: Rama devi Veggalam <rama.devi.veggalam@amd.com>
---
Changes in v6:
- Use SoC specific compatibles, xlnx,versal-xilsem and
  xlnx,versal-net-xilsem, instead of xlnx,xilsem.
- Rename the binding file to xlnx,versal-xilsem.yaml.

Changes in v5:
- Moved the XilSEM binding out of the Versal DDRMC EDAC yaml into a
  separate xilsem yaml.
- Renamed the compatible to xlnx,xilsem, shared by Versal and Versal
  NET.
- Described the CRAM and NPI coverage, and why there is no interrupt
  property.
- Described reg as the PLM RTCA region used to read the CRAM and NPI
  scan status.
- Stated that only monolithic devices are supported.

Changes in v4:
- Added a new "xlnx,versal-xilsem" compatible string to the existing
  xlnx,versal-ddrmc-edac.yaml binding, gated via allOf/if-then so
  DDRMC and XilSEM requirements (reg, reg-names, interrupts) are
  validated independently per compatible string.

Changes in v3:
- Merged XilSEM edac with Versal Edac

Changes in v2:
- Changed "xlnx,versal-xilsem-edac" to constant
- Removed "compatible: in required section
- Removed "|" in description
- Removed "items" in compatible
- Fixed indentation in examples
- Updated title and description
---
 .../bindings/edac/xlnx,versal-xilsem.yaml          | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml

diff --git a/Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml b/Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
new file mode 100644
index 0000000..91c5a66
--- /dev/null
+++ b/Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/edac/xlnx,versal-xilsem.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xilinx XilSEM EDAC
+
+maintainers:
+  - Rama devi Veggalam <rama.devi.veggalam@amd.com>
+
+description:
+  Xilinx Soft Error Mitigation (XilSEM) is part of the Platform Loader and
+  Manager (PLM) which is loaded into and runs on the Platform Management
+  Controller (PMC) of Versal and Versal NET devices. XilSEM is responsible for
+  detecting and optionally correcting soft errors in Configuration RAM (CRAM)
+  and the NoC Programming Interface (NPI) registers. Whenever an error is
+  detected, be it correctable or uncorrectable, XilSEM notifies the errors to
+  user applications via the firmware's event notification interface, so no
+  interrupt property is needed.
+
+  Only monolithic (single Super Logic Region, SLR) devices are supported.
+  Multi-SLR devices, built with Stacked Silicon Interconnect Technology
+  (SSIT), are not supported, and this node must not be used on them.
+
+properties:
+  compatible:
+    enum:
+      - xlnx,versal-xilsem
+      - xlnx,versal-net-xilsem
+
+  reg:
+    items:
+      - description:
+          XilSEM region in the PLM Run-Time Configuration Area (RTCA), which
+          the PLM firmware updates and Linux only reads, used to read the CRAM
+          and NPI scan status
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    bus {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        edac@f2014050 {
+            compatible = "xlnx,versal-xilsem";
+            reg = <0x0 0xf2014050 0x0 0xc4>;
+        };
+    };
+  - |
+    bus {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        edac@f2014050 {
+            compatible = "xlnx,versal-net-xilsem";
+            reg = <0x0 0xf2014050 0x0 0xc4>;
+        };
+    };
-- 
1.9.5

