Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119849;
	b=CgWxucBV5hJWs3Gv35iOcJsP+/0RvCt/GwCl9Se+BZFK9Tzresg69EzdpUpMTcFoawxy
	 yGdpyvAuGD+JSA5mW4T8jIcBjGKRReqLEoMMICsJ+efv5lDkCnv6jGnykvICrKICXRjeU
	 hijcUpSWkut3BBAj9HWTwD7ZPzci1X2fcdkGYk8/UQcmBbFrbOfeWMiWnIawgw2n8J661
	 zYJvSI5xVImZ7kikVV1zI7HNsRmdxo75P2mwUwVZX7ICxJiHt0A2kBdNtGkj6qY4sVQye
	 rybbMv6q09sr/fU7GFAYD/yznt8MolhCNz5pengJxzQOyj8OSa6YsQ97uS+gBDJUZ0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119849;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dnSHQhcW3sVCB4bU99tySicJetGRJ8sgq6w1toBsaAg=;
	b=VwmEAju2FT9zG5FRnYicWdi0tUVz2zEY1N2XgKxTUzX9KJ2V7sFo+Btr/XqsctZmEsHt
	 hweIJT5eace5BGVDdDc/j4WVDcaLp2GFgGK41p5ExInHo3CpZjhFTXcPd+sMEmkxLvq1p
	 VBJklEjFvw03NSuParxdC8UG6AIs1X4vNFheTybL/A8inzQf4tpmfxy8WYcESeyM8llIL
	 JrEAySdm6RjpMlIrtsn+CzhkQfrTuW5s2R+YFnwy7Zfx27ZheFkR4ZRwmsoHoy86tbkly
	 W1Cydzge+WNfdNNtFI9W5IDA8JmV7f6szLcQRb72p28cXHg6Uyi5cuFjjxlsFDxMP9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ebs8Ejoh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012008.outbound.protection.outlook.com [40.107.209.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F2E606A333;
	Tue,  1 Dec 2026 10:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F2E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ebs8Ejoh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QtpcIKOFR/0cGJXDMFvJtNBVvBY5D3SWpMX7x1U+fFqKCT0HRD0FhThFdS3lmUWekCC6DiNsN94FsoWmuf7NJbrWgxPfpMKY6+CUPIGxwCwAff3cSWWYtpiZlYE6qWfZ9SyTA26YY1p4vTzLU0/o9JWeFXtMF4Ms9vVuOyDiW/GQCrjYcogmLsDjFvfNOZNuWld+C9EkQmFccyWT9XAPXCfxE8vWE7Bymh96IPmsBGJD+lETZtP3b1MuuXp4/YC5HylNsZrSm8Wr9Xr29JNakLiXmS8QX32nxSrNqG0dWU40mWYEm9UPW9SmcNPfioBJQ3JYwy7Q8n+A6g9vL9awsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dnSHQhcW3sVCB4bU99tySicJetGRJ8sgq6w1toBsaAg=;
 b=q9F4JkfX8fiS4DIlmwl6iOIPiUVEtmLEEGg+bkhx6BRf8oDnuCvdnhoDfVeKxXQe5Of6yz377a1AKRqvfyHW4DQ7orncRtXEgNA1aDACl5Mmly9IBjAYwV8VTjhtD8OHjtiiPobMwOPcMKVUkGNEgynSxneX0pdaqcAmk9yLRs1OYqPoAEzVsdYacL9jr0Iz0BTvuP/HOhiEetsPfUhW3oh8VFp19TpU5ci8aqBbQthcE6RbJguLeL2DRieaki1uwT7xDSxEpVenp4/iepSIdu9nxrXN7Zp71t1wvPzx7IVXJ/eh5PS8WMrCDMHZf9d8Ztd9PCgdYTPOqX3RV5uzeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dnSHQhcW3sVCB4bU99tySicJetGRJ8sgq6w1toBsaAg=;
 b=ebs8EjohRDj7XZ4lMRpqy2e4CZ8yJvDnq6liwodwT5/OphpxO6fwpheX+qItd/VgF6g6iP8QyYJwXZObscz0dMhWpnegBGAx7uP6Rq+VC/Vf7h5tyFvFpZFCmIEfAul98WQBazOPZMW0Yq3ocirhn7p7AA1eU+oOMo050nV08rs=
Received: from BN9PR03CA0495.namprd03.prod.outlook.com (2603:10b6:408:130::20)
 by SJ2PR12MB9138.namprd12.prod.outlook.com (2603:10b6:a03:565::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:10:43 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::5e) by BN9PR03CA0495.outlook.office365.com
 (2603:10b6:408:130::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 10:10:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:10:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:42 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:41 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 04:10:38 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<michal.simek@amd.com>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<Aravind.Thokala@amd.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>
Subject: [PATCH 2/2] dt-bindings: xilinx: Remove description for hwicap IP
Date: Tue, 1 Dec 2026 15:40:02 +0530
Message-ID: <20261201101002.336643-3-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|SJ2PR12MB9138:EE_
X-MS-Office365-Filtering-Correlation-Id: a4c15c39-39c5-48a0-1dd3-08df4f935b70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|6133799003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	gBXgNfQZ4Eekh4Q6WVnGJ8DYK/HEzXVTdxCcW9ofZn+EJueNNAFWmGezq9rBe070yTxWAY1sd/KHwfp0SAo3A0dDGatbYKtcateIdxFZ2yf9T7dzGujL1xkH26E5BfWQZMf7bokKBsyTXhuiulKEyvB1ZTJrI/UlaoRlwh72d/DKjZMf8gD47NIXRGQaiinWd+zMP78V4hXWCbeblXW9YEWmmbZUuu4x59niGwP3ir7jP7ffGRvB9Eo+KrCppzVVVk0Qec9Bbd7YMmVkjR3rI9SFH2p2HNQfnAuVz+JCy57cY4gfBfBcvDsVbIlHOgqakudwEyr3Nl0EKRKBMg1/adpSquDyt3DUA+m8Y1wJLUqd74vff8s4XAv6gc7/plf1Tka/uS4vS1ApIjQKmbUc/UaB8kcUNfFAN+tqB/s5lEruISFyhzUqELcxGNG/MF0k/WGmtHEpJsGlE+VFSs1JYE1nNlxkFpMXfqbSn1F13e00evKMo48XkR81Waj66J1QEeUREKqgCNF0fBCNjBfrqgrYtuEIdlvVwvGScnNQJ78dx+DoQ+HKiz5ANzi5278iJushIq0d5t1nkB+rl7ZklONc5dW6xRTaK01f6ZE5d4R/yiY6rhjP8J+HiNl1lgs3lW+CaOUJ0wbbkWxYtb2AfXtc0A2n1RNXfiuUATDkCMQBhYiiQmSwiLQJlmQ5xp4yxWQJsYCqzWGKSCaWZCWrfg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nsLn7AFas2ssHC373xNsLyeHmD5LOcYw6H/7TmzyjcuosVh4juHBf4OVFj2MNKU4jQpxcpc/iYxs5dB1EsBDLKz5M0vGOAlpRS+xuJ+GWrYK6NJTC/zZsdxjuCKb0mQY284J7o7VPz+VK8ULf3EkSbvSXlOJKRAKn9Od4FMNeVXbhkjsGdHkWPwb8/fXEFoVXiVzFR0Jy+2jheBd6c1KLMFSlDsxLtxaax3/UrYd6md9VN4sm3iQ2wJv4EtxSabT+uxPZvVFU6sQVv1FJugF0Ny16DQfHo5MoTWARx3oFEneeadZv+PZ+b8is1ucDczh68Z3Rp/hV4SE7U9kXKqjiCDfsRwl7W4I12MOntVqa0RD9fwV/+r5FSzvYr3c/QR7cjoRqSnIf+5uYPJavbqBzrDOZi+CscH8zbWdyfzOttLhAk267rNtkLNgEsHpORrz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:10:42.2370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c15c39-39c5-48a0-1dd3-08df4f935b70
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9138

The Xilinx hwicap IP relies on Xilinx Platform Studio and the ISE Design
Suite, both of which were discontinued years ago.

Driver support for the controller is removed by the preceding patch. Keep
the bindings in sync by removing the corresponding Xilinx hwicap
description.

Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
 Documentation/devicetree/bindings/xilinx.txt | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/xilinx.txt

diff --git a/Documentation/devicetree/bindings/xilinx.txt b/Documentation/devicetree/bindings/xilinx.txt
deleted file mode 100644
index 5bfc851183a3..000000000000
--- a/Documentation/devicetree/bindings/xilinx.txt
+++ /dev/null
@@ -1,18 +0,0 @@
-   Bindings for specific devices:
-
-      v) Xilinx hwicap
-
-		Xilinx hwicap devices provide access to the configuration logic
-		of the FPGA through the Internal Configuration Access Port
-		(ICAP).  The ICAP enables partial reconfiguration of the FPGA,
-		readback of the configuration information, and some control over
-		'warm boots' of the FPGA fabric.
-
-		Required properties:
-		- xlnx,family : The family of the FPGA, necessary since the
-                      capabilities of the underlying ICAP hardware
-                      differ between different families.  May be
-                      'virtex2p', 'virtex4', or 'virtex5'.
-		- compatible : should contain "xlnx,xps-hwicap-1.00.a" or
-				"xlnx,opb-hwicap-1.00.b".
-
-- 
2.44.4

