Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942327;
	b=t1uWCPDWlXYtjpw53+loHonFD6ZoiyvyYbgeiIYb6ATe6HWfaugGxzhGhF80Q+V8YjUM
	 xF4nJfsRUwyk9GSWOhRpF2j7X5+3UUywDDC/d2FZkoMnCmGZAMsYYU86VXcBwoX3dEX6W
	 /VeTMgiurWwuKAVgV9IkwcWOFxw0ytOKXPtPW1XdGftWE2t1CKgcn4xRRo6jPn/ImzLiC
	 hlmOpEWL0SEL1BErWFz/d+7Z74I4VytJ8aYc6zhjQcw2iCFxdCF0rRMsPlSpiJW0i2Tt2
	 FP8X63i4drJ6kcE3EnbcGR7pKjlhD+EyN+neofAG4wXZaiXOYE/kpQAKsDBZV+R/o3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942327;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pdE+ZmNnjPH7kP9MC2d8nhAG1c38VIqQVvHUV+h6Kmw=;
	b=i41ueAZ+8DSvqoq3DCus5FPJir3JWDs9s5HYlPZEbKJJ8a+dfsOJBy5f/CJLSF8wZ4QP
	 HsTEL0C9aUGQxSbMAjTSpz3mf7hqFijHzH8DCDO4m2Vl6ZpTKa/t03qwYylrppiHpK4BB
	 2rfrHFtBv7MXChZvkeabv7Gg8JLbXr4wY5k6RIp3ujKuwZuqydaXKQJT78ZsGHY4JNH3a
	 Y5bdaPWPRNMV4z0d9QnhaCRYpQNkFMl0TsrcWrj5hgyIfyQuIRHkV+BEePgwSO1w4tZ1f
	 tZGSWgH2dkpufv2Q3s1uuSXLrdB2gEcinYTyMX1ij/A2RG4CcXMvaVmP5yPYCIs2S7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2117.outbound.protection.partner.outlook.cn [139.219.17.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C7C606A31A;
	Tue, 22 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=m7CoisN6hEysDkhpX5JoLW/r6LgzCC8jvMG+j0gZah4G88TJMIhRDB4tTpm76jX93AbC88wL/ryAn+wvtpp4KGey9VDODNw3jY48akN/oKtsSgSDeUncJhvzVnjcggMadTHGcM15H2BqWv1omL5KId13JOrtgeVjUTmwbjjL4rhAXYlsqZpPKu372wcXINJSzbC4eqKYtCF9j7n8sFOyOtV8Ws848HqQeay+pH277X3NmbuB/73k8kmYj3mc2w9AxS08qRrD3827Wq7qZ3NBoldI8oG1AA8fKcCRGeQjUMhX9vIiSRgvM9j2uixCr2ZKkW3HXuLzn33dQZ3MEouYYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pdE+ZmNnjPH7kP9MC2d8nhAG1c38VIqQVvHUV+h6Kmw=;
 b=c+eG4unpZn9qxfPtIzakL7XPXCOjPBkaUr60/MoogZb1vNjV52EBURVqo6bduhXWDzrUuA5EP+6NGmvonYW0L01NYoH+u9neNmwK580Fl58r65A85kK6PFeAI7/HqSKcC40pfN/7kxvPxtEUMqCAcEmQAlCAUhbrKVeZlXVqVfRV1dCK1Ron8JU8O0AHQ7+upRdQJpdHuDesEkee8TNFzzCd9qcf79/F8l+A3ej8pKwIvOnGqsK1VBzsMR5X14Z98Gy/stvlu6Ukaok6drXpr8imIlBunlOOL892SvKGLr9a6IyQJckHvrLqc/AIfvvNq4437WTy5XQ8PGO3h7cYvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0482.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 12:25:16 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 22 Dec 2026 12:25:16 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-edac@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Subject: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Date: Tue, 22 Dec 2026 20:25:06 +0800
Message-Id: <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0482:EE_
X-MS-Office365-Filtering-Correlation-Id: c6526dab-f26f-42dd-8118-08df6026a27d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|7416014|18002099003|22082099003|38350700014|10067099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	OBpa91F8qnw6PwLp3ofiIroZ6qfa3Eo0Wpz0Bgie+4GPmM/jpdlq/CvA6m3AbaCUnKWYXb0GHwv5hgrOhIxgqtZ7fGt2qDKsuvWwpz0LCNaZ7wjk4xMg/Z02HsxcBi8pbmBLUx9mblBeCoux2Nn0xmC4aASdFGH3BXKN0iv2GBX1c9+6zWyWiVmsQbYYsvic5lG3uZCByIo31mhiSbMD2tegven8WznATAd3aXPUo/hAk927oHtMet3LHtmT5nYGJHlFd5cW//S8Y7Z4Ypfmw2KRs6cDjbWUmhgzUdaQ4scr5dSR9TP07MpmRiVxL4qpzSKusUwwGKh1zS+flJYOTHcN+fpBTOcHl+EUwmE+jZw7FsBfBCJMn7Wv2I1W7ltVZmcsbsVMeTCRdiOpZ4hvHWJ41aV4aIT5v0ThvVhmfTYBVZaWhgnFYSbqj2U6NerbAJURXMGjNnO/RlrFlAm4s0n61Kmq2O/u+FxntP5HN9T01JPkqzCPMHARlJJeH8UVyc8qTCd7WP9Nx+8p/+Q4H/DFf/kPnMeqpfrvKH0+y+t3oO2no9YX5fsxVlx9h+XE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(7416014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dKYz4TuUJQ2ElVq48vf/OVWT/t/Cy0kolFm99qncN4VyLCUcoA3CokSnaDGZ?=
 =?us-ascii?Q?Xin98hvVgdux3TyoMgBlCta3Z8QibBXY/JQM/dpaMJAGkX2tLH/ONcdYuwyD?=
 =?us-ascii?Q?bV78Ib9gxARX/j7HxRzqVldS1MyGfB2MMbcIooYlLPZBSsseA18t3eqi4hWA?=
 =?us-ascii?Q?A8LwFF/G4BXXdBa2QO+hBW/9u8On6F5+/L+b+jPpGHXk8Sl8oxzj/3C6x+Kr?=
 =?us-ascii?Q?m8NVwxhE8dVfgvJviA7w8YpvAOv62K7xTdTGdYIFAiO9UI5cV4+aV7Mw0IV9?=
 =?us-ascii?Q?KTn5P3jM9ZlZHmeboWCEKca21lTNlcYocbzLps7J3SJyJpl8beKsSCIm8FMQ?=
 =?us-ascii?Q?XvvSf9wo0l/JeF9InaIb7JtJnojwutyY5RoGr+wjUyKyU+x/bSMP17A/gBnl?=
 =?us-ascii?Q?XRsCZMjo/wIYHpaxYDlttyCNS7rKJCKrof4CuhOa76MPwcsWjE5sBNjgjMRP?=
 =?us-ascii?Q?i52slWvWn3/++94b3pcvhZJo5o5+eRxaX+mg68njBJ8J9OlRcTewoS6md3X8?=
 =?us-ascii?Q?/55GETO1/JTsQjanu5uuCSV02GHZQJm4JJugexE6F20sO1s764oaAXX3I10j?=
 =?us-ascii?Q?apQqSBn3NJoBb81jzvzMz/bFVw2m/z8BQIjK/+an/un53+kPHjNCddYmjx8l?=
 =?us-ascii?Q?DljuKzghjouA8D7h7kkN3Ager6kDLCwVCp+i/aCDSea2chEHLd9PEL85R752?=
 =?us-ascii?Q?M3naHO/aebwNuaDygI0zPEqPkLHl6UT5wi1RDd2LbZz2lnvjsfbU0Ck39Goy?=
 =?us-ascii?Q?C+62Z6s0S+NL+sAstiq7RL7FjE0sca6lQqqQYTBBicj3lFIqUdJMeUKsrPCz?=
 =?us-ascii?Q?dNHBYwtfw5QChMRVRKA4IOFsBoq0gUBuNKfQn8Y/Qn2UVzqbBtNEldWHzb2k?=
 =?us-ascii?Q?jSsQv3YeVZCwBiwyD8xFTJeZAbQ+6tPh6kG1oiccWKbals/L47Hwi8IMf+82?=
 =?us-ascii?Q?/4Ko52yzIJGJKoxzSv7YcnHm/TKTcgHYQmETFaBRPvipy1Ha2xX8dFq+Pjkk?=
 =?us-ascii?Q?VB64kfMxszLS3u7lK+q5qfTIOOK/0lg5c8JdrJvedxJPlubD/3YzMRVwe7xT?=
 =?us-ascii?Q?uItQVpUqoTR/3u4cNhTxHs1/JkJtEhYTLSBNA2jv2klWRl3EPtkv2QXldB9r?=
 =?us-ascii?Q?KWkN1g+6+i5ImMzoPQbNQPNnP9dKu9hzzkVGkLoTtnw1H5isj0sACYTdqOqz?=
 =?us-ascii?Q?cM2evn3wGi46vbAUm41JLCCK90dfOLuJnjH7RDeJ0+f0BWvw6wSezB8YRuVM?=
 =?us-ascii?Q?1KQguCJG9fifPNP/uGdx2Bxe8/ZaiudZeVFUBQmAt2CGNXyKPeADZpmxO5Hf?=
 =?us-ascii?Q?Nq3yqFrDJ5VBVawsMudW3V2FMjYaUDaO7Onf1YcfSwv54B8ujMv1rYwL9s85?=
 =?us-ascii?Q?P/eTacRKYs0eh8mAWMkvyM0sfXIfpp/QrWeJNw2iIZBk2d1P2nZb+H3yGLFL?=
 =?us-ascii?Q?aZgZwgDYtveV0ofIlGOZ6ZFgkdXQXMdqM1Oz21A3yNjBmQytpB2ZseuXx0Mz?=
 =?us-ascii?Q?GpluaifoLvM0hYyhE4mO8n5oFZoeq8st8YbnQsckDWYkynH7qOnDJtoxNDfw?=
 =?us-ascii?Q?2gWB0mSZOaJjoUnlT7gLeGeuyHeV2Kn602FH0NpE9Bsm74WuH1BQIV5c0+T/?=
 =?us-ascii?Q?HkaNm6yig2c0u/gJREv8dwSPgfXuY9YbXpCIoiCyDwUOFvEyzpz7z5e1vZ9w?=
 =?us-ascii?Q?LrwoVOWUspBfwiJulARxAn+NfnUI07uoMUzWLYGF+7pFdyGp6zmz0FJWMX7i?=
 =?us-ascii?Q?acaAZk0fe2xDEQ3MD0kZFKLERTv7GgL19QJmLZz4Aa3VU1YzDbVS?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6526dab-f26f-42dd-8118-08df6026a27d
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:25:16.1972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rfJmW8qq92orfLLAQNWTlxqJZNp8aZvLJHRMmseT+Ju79odLn/lMnbFWAZHHG/lF+4zRpBn39xTWsR2M2om2Z8y6FujQ3IDkETkzoflEY+8JXinNDak4Iy8XsqNsDoqx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0482

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

Add a binding for the error banks that implement the RISC-V RAS
Error-record Register Interface (RERI). An error bank logs the errors
detected by a hardware component in its error records, and can signal
them with a high-priority and a low-priority RAS signal. Each error
source of the component is wired to one error record of the bank.

The RERI registers do not tell which error source a record belongs to.
Describe the component with the standard "label" property and the error
sources with "riscv,record-names", one name per record, so that an error
can be attributed to the hardware that reported it.

The first user is the StarFive JHB100 SoC, which collects the SRAM ECC
and datapath parity errors of its partitions in RERI error banks. Its
error banks are clocked and reset by the Peripheral-1 clock and reset
generator. They do not record errors while the clock is gated or the
reset is asserted, and asserting the reset clears the error records.

RERI does not specify how the RAS signals are wired, so only require the
interrupts for the JHB100, which wires both signals of its error banks
to interrupt controllers.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
---
Changes in v3:
- Only require interrupts and interrupt-names for the JHB100, RERI does
  not specify how the RAS signals are wired, and use edac as the node
  name in the example (Drew)

Changes in v2:
- Make it a common binding for RERI error banks: rename it to
  riscv,reri.yaml, add the "riscv,reri" fallback compatible and rename
  "starfive,record-names" to "riscv,record-names" (Drew)
- Add the clocks and resets properties, required for the JHB100
  (Sashiko)
---
 .../devicetree/bindings/edac/riscv,reri.yaml  | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml

diff --git a/Documentation/devicetree/bindings/edac/riscv,reri.yaml b/Documentation/devicetree/bindings/edac/riscv,reri.yaml
new file mode 100644
index 000000000000..3cace74a04a3
--- /dev/null
+++ b/Documentation/devicetree/bindings/edac/riscv,reri.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/edac/riscv,reri.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: RISC-V RAS Error-record Register Interface (RERI) Error Bank
+
+maintainers:
+  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+
+description: |
+  An error bank that implements the RISC-V RAS Error-record Register
+  Interface (RERI) logs the errors detected by a hardware component in its
+  error records. Each error source of the component is wired to one error
+  record of the bank. The bank can signal the errors with a high-priority and
+  a low-priority RAS signal, how the signals are wired is implementation
+  specific.
+
+  Visit https://github.com/riscv-non-isa/riscv-ras-eri for more details.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - starfive,jhb100-reri
+      - const: riscv,reri
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: High-priority RAS signal
+      - description: Low-priority RAS signal
+
+  interrupt-names:
+    items:
+      - const: hp
+      - const: lp
+
+  label:
+    description: Name of the hardware component the error bank belongs to.
+
+  riscv,record-names:
+    $ref: /schemas/types.yaml#/definitions/string-array
+    minItems: 1
+    maxItems: 63
+    description:
+      Names of the error sources that are wired to the error records, one
+      for each error record the bank implements, starting with record 0.
+
+required:
+  - compatible
+  - reg
+  - label
+  - riscv,record-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: starfive,jhb100-reri
+    then:
+      required:
+        - clocks
+        - resets
+        - interrupts
+        - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jhb100-crg.h>
+    #include <dt-bindings/reset/starfive,jhb100-crg.h>
+
+    edac@130e0000 {
+        compatible = "starfive,jhb100-reri", "riscv,reri";
+        reg = <0x130e0000 0x1000>;
+        clocks = <&per1crg JHB100_PER1CLK_MAIN_ICG_EN_RAS>;
+        resets = <&per1crg JHB100_PER1RST_MAIN_RSTN_PERIPH1_RAS>;
+        interrupts-extended = <&plic 79>, <&intc 0>;
+        interrupt-names = "hp", "lp";
+        label = "DDRSS";
+        riscv,record-names = "Port 0 Read SRAM ECC",
+                             "Port 1 Read SRAM ECC",
+                             "Port 2 Read SRAM ECC",
+                             "Port 3 Read SRAM ECC";
+    };
-- 
2.43.0

