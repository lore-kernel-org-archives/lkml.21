Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053331;
	b=l+vrskZqCh6B19XLeH9OUZ29SyvrhhVm05Xyvup+epf0fyr/A0xaia1zJ+N4Db+YUqhX
	 XZZ+W0l/w71ai4nJELO3ImQjhx9hIO+O9KZVAOLfo4itV9pV4ycTspDJ044HW6CJ3rV4d
	 rYT0tfZKnlg32kdiIrdkYLOdGMSUIsl4PpR5HBsAhsa+Nm7J9FGcwymA/wBSPwWHQpv9p
	 +zFGyWleGK7/jUVzPCUVoPGrDORXkAIdi40TL4QMeMvqwyC1qkw3i1/lfV6hq2n0m6PFH
	 IMNv8hHtJiuuh5HpkP1jN7KkgSttQLdTZYExoE+PtfyEuluDiL2ZcziKNKviRse1aMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053331;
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
	bh=Oahllsgr/KLLb525/rvFjWPUS53G4c7rHyIoSZSPvPo=;
	b=lfG2uRZ466A4ppZWsMT4KMrYw7stKRupplJauEir0TxzQMu1BMmd5wYBSvJ6nhCB8nc4
	 eu8lT0Aav4hDZov0eY4ja8zvcxKpu8+LY08fn97t3IZUAFGJB2x3Y9URha1Qd1YQ2TlID
	 ONObxbItoamflyag3ToSCQtL2kuRO9x0w3OMy06KyS+VL4nruuq2ZqdCY3AbhyVy3+Tdt
	 85bHxDGivxLOZ5uncuKXe1EpyMRrih66oVOKFZRV6Lq34UP3F6UXDr21FC4s0d8qixGW1
	 Orhf8csaoRF8lEyvarS9vL958ZFN7xI8hy6sjY8vZrGEN80dls9fqtGPGFchsddQ3yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dJmkOnYB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.6
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013006.outbound.protection.outlook.com [40.107.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFF9606A31A;
	Wed, 23 Dec 2026 19:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FFF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dJmkOnYB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qNwGgL9T7NgbwknB0aEvT9AzE0g2H1PvwByDbojTgVo5ySbSg5kkB8TC65O6AZ5/rOkefmTc8abpLn4wt7TjPUUuLBdrmDiTbXfcu8oNxm7AMzzTWDB3Gvl6PAdKI45Wo3itMhwYglgz0cWGBLuexiVjVH19ulApvxIcGiE6YRI8f9tnRjrvEpnCSeSsV2+REwvI9m8jR/GlInAhKEQkWegxVZcLyacylGrhlwk6hNG5Q+6GTzUEm1vhdvov1avMjwJivzaJeYROWv3GMYYd+Mx0u8LAe4T+ZcQjql/4KPSvYlsLU/duADbg6TeQC0ExYiBgezjCVfG80kFGTKPM/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oahllsgr/KLLb525/rvFjWPUS53G4c7rHyIoSZSPvPo=;
 b=uItvHarXluTyG5LUMfEGJfikHI921B7YzulsZVeqcal9rrXuoq9NpJS9zd6RGoR6i6U50sHQ4g5iGYeQ4ARzOqZZiK4Koy6fpLLHuY6XapqoUUFC6GhVSyt99RfgM4Nao342N4ruAxlp+eOtY+8h2lmqGhZR4mpS0NS79jmsj8JT3nm00YidrS0vjM6chsS9tsCIhzF50oRKiRTryV/pDc1L5OnM0i3jaWTKy5K8XuO3bvztP2pda3hGxGgdyK/VWML5Rzw659DP9U5pF5PalT+MXsRPac0/PyHnV+cSzoQCDOFxkksKp6EqSQzmA52YFnjAuq8iD8VkpV4eeRYwaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oahllsgr/KLLb525/rvFjWPUS53G4c7rHyIoSZSPvPo=;
 b=dJmkOnYBkKx5mN0HC53M6ZJ9bpaGd4bDFoIbvcGLnXSNbxqXZmtPKBVu9rbStp0sgd1dkM/Fyn0uhBGiSWnstdC0fLH4BOgu6ah+7Kp9+CW1vwUqCYFDDzfX5LDDGglQU7obW8e1Sciod9jYSj5NRCpPZGJMMTpI9/WRJMrAIkA=
Received: from LV3P221CA0043.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c9::21)
 by IA1PR12MB8405.namprd12.prod.outlook.com (2603:10b6:208:3d8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 19:15:24 +0000
Received: from BN6PEPF00000070.namprd03.prod.outlook.com
 (2603:10b6:408:2c9:cafe::15) by LV3P221CA0043.outlook.office365.com
 (2603:10b6:408:2c9::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 19:15:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN6PEPF00000070.mail.protection.outlook.com (10.167.248.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 19:15:23 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 13:15:11 -0600
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 23 Dec 2026 13:15:07 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v6 1/3] dt-bindings: edac: Add Xilinx XilSEM
Date: Thu, 24 Dec 2026 00:44:32 +0530
Message-ID: <1798053274-1419621-2-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
In-Reply-To: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
References: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN6PEPF00000070:EE_|IA1PR12MB8405:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e0cef2e-1dbe-415f-ba92-08df612917df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|23010399003|36860700016|1800799024|56012099006|11063799006|6133799003|3023799007|261009223027099003|13003099007|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Oy12uTerBWF88jAf+sIrE+TsR928/oHFp48+Oev83EHQeImgGsg94pwexKtPL2seQcW8I/u8iV4fJBH286W8vY2yTaHIQXyGFlVZ0PEQDTK/UKMwVtkUSePBnxaRBdGl3f+WTz9ze64ojZL3iz9wEvnN/JBL0X1pMwR0w3HZWOFFk14Mnku4WEEdLyv8+bpyg0wocA4840swFkezl1HlGubQ30FPZsQOJcY1QJ8IHTaXol1YqsUlfx711ADsZkoe5iJcFzg3yLLOZRZNuBqzxt0nTNqZP/NZ8oYJzhNz52J+Xz3X8+ad7PsuR4dET3kad06JMdcY7S13nIlblIRouFsPAU8QUxuZmAYY1b6lF1Dr3dHv6/NB0kuW8EVKsTwSKHkQUXQCxlWu1EkTAFvTRLG2QzC7XhjjvvlQdJ3uAjaS2le0ob6yvh1ljitPM+D3Oy1uKMinuuMbg3FYvIc79gbgR6G1DGBquhfBlDkxn/Yh+XUweGlJOQoLRsrjXJMareNsQIfXnrWzg14wqxPUckRdhBUbWqIHljLR3nW+BGwtOXsQviyKW7jwIc2QdVingijJxDiTgwUfBbeOKWn5S+60OpEtl5X7MS9yV6/x3XDMX5qmBlCjSj6CdSWo6iBo3+CF7FkdioVYTl8GVNVKBg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(261009223027099003)(13003099007)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XOXL4xKsgYwfeDh7EXcFSlgcSTqyYpAdwVu06pou0rcaZZo66fq/ZmlGO2ToRfv3EVZPHXk2x1gyjGvXlMrLlqWPMakQtlVKGp+LkjlDrJnmt3xecUndoYtlBjMcVKrf9Fyow+2+NjbJ8IwTZmPdoD39Rs8g2OKqEQeC4bUt4/PLMIKzpZc9hZLasQK/aNdeh6FBx1chuGgxqgZp5u3xYL4TatA12Yg4+D3digOHK5Z53wRdugrIHCZAQRt6lUeTnVuA3v6RbeyMEqabMRd9RGTowupaE7EcDSNqM+ncsGjrgLN+kYvRTGZudARTXvfaW9xfSMfTzne8rM7OSW+YNJHLgyKCcXQNTpNC6jNgaL9G2yeF5kG+0xmgC0vcuYj86mXPWmm5rOdpzI+r1NMJB3+/qLHETQw+V9MtwePaas37V9KNm2JnJFnyT8C0OQbG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 19:15:23.1547
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e0cef2e-1dbe-415f-ba92-08df612917df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000070.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8405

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
 .../bindings/edac/xlnx,versal-xilsem.yaml     | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml

diff --git a/Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml b/Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
new file mode 100644
index 000000000000..91c5a66443dc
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
2.43.7

