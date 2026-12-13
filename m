Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177948;
	b=41xr6yfDAm5vmafItYvVr9GuQ7eGl8OD7J9uclrVHYDuIL+rikEMJfPhQ8inxPGpNhtC
	 wH3RfZ7f7hyQN3C8XV86qufBbNocmMCKSJLjiwzf1Igf1f6DDnGwwwj4x+Lg14rS6rxQM
	 l0fczcqZUC7UPhT+WFiaSyKzBiJcOjtpUxtRwhLIZbcziLPestyKGfARKAnoATOZvSSH5
	 w+Pqj5Ki6K5SlYndj24MKC729gLmKyRRdK0Q7/zWqUBlkZCdosqm0iw4vS/5WAS0F4gPe
	 n81+eKIHO3NrqtBldtdff/3jignCRIJmyOfNjUg8OupUgigUw48otreDelAvRPqqdow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177948;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
	b=DGRjMwPPUQlSqpxPLttU+QlCrRaohdR0L70KtPfzx6Q19s3JpuYpbHn2drpWK8yltfO2
	 h+xK7jGCESz6OJ4DV/uZwsmlWGQfqEb2VKq5u2q4Ff4e3Z/wv7uO/iUGURkx8wXep0tzP
	 MmugV2aai0hBMMWmBTZOMtS7q3IZRGPr1nHa3RrG6A8F4AONFpA/WquE2IKvfIfr0FAl3
	 mus9OrUmXNiQCrMKNHYR9+El82WehGfTSZbXq6pAAwUd/GcNq+euh/TWKKE+CiVZ6kLYd
	 YY/uIG5QLyqTSAw7OjWD8lVUH9dAhH0Pkh/WGIMkdIomJ6dDAUssBFg9af5LY+We4wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EFcWiDjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010005.outbound.protection.outlook.com [52.101.85.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFC0606A336;
	Sun, 13 Dec 2026 16:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFC0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EFcWiDjM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bi1Otkg1QhuzdFYm2+NQqy475DNu4rwIRpWfz5+F1qsBtgO5w6/g6pKijy/DE0JprO0TIt79LoiLMvgEIsFFuyoF2RJkj7YNHBQl4bjcuXv1eoLLvH/tqMXs4eKAoboRnL3WWr/JUcdoMKMZ960xOarjRPclbkCXlUZaFnKgP6ZBea1qphVRGU3s1hprgBiJ6Au+zslMU5NYjjOuQDgR9NRbK6Y+JwwHAulbSipvvMrmLVrXsG+GqA3F/CaWQqernMLCAF0s0oGwWHuba2LFNtYn4WMvPgWO4o9Qr/hNlLXUv7/ocsdmawmjAotTDuWdn6gHDeR7oyWUOoEXfe7twQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=AoKD+2JIvSfafKGeOp5ztxRWGzP+rXs82mDGyAGvIY76RPExmnRQLc4fWptlRLzP++GEse+SaLaWtlFa8tVysUNfsHaCNZmP2WacDnkP70SbzE30V9MXgAWZha3pZEQuxcpRXi8SkwAAgrx8TJCk2bloMD+wWm8m8EWuuwAzs1rF2oTv8+K6DEp/MsCbYkMyg2SQ4YAefx1Wqp/nrQLY77iW4bm44m7mKzvQ7mhwZOyghY3FiQ9Pi0jCIoOOAzymOK2/WI3ljAYViww1B9T6+61VOfK6NFfWLnKvpZuDjOhuQwtpyDMyJG3EES0qv7C+PNhACOXmS3jLlxDBP8lP8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=EFcWiDjMnoruFHX2xqtVNG/9zJal+hqnRvvCMF7+uaHYjnC3bCeK0YbmK36dJb+2c4cULfvpSS9Lwb1iTyAra4S6eFKXhggb3CmGDuGmeAfNefwE4058TRdmp8hNv9ky9lyBY0Bq3xoEvV8vXndnJEV6p+V5ZQkx+Z62h9lltMqHUvjWjdpEK5OnIDQB1H0RHHRYp/Voji8giFCuiTFLNGrLV6pGvWEFnaGomVm9dwzvNRlp+dJu/QTuU213AM53rJgbusJ66jlOGjPtoBlZGS/JHfL8vEp5A5abaqXbO6JhfyAoPR1/xUaxWz9ch7cehPWbAENd2Q0P4/6gm7khkw==
Received: from DM6P244CA0015.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::24) by
 SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Sun, 13 Dec
 2026 16:05:41 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::8a) by DM6P244CA0015.outlook.office365.com
 (2603:10b6:5:174::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.4 via Frontend Transport; Sun, 13
 Dec 2026 16:05:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 16:05:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:27 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:25 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 01:05:04 +0900
Message-ID: <20261213160505.441064-2-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160505.441064-1-jackyhuang@nvidia.com>
References: <20261213160505.441064-1-jackyhuang@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: 5966c60f-3f8c-488b-5705-08df5932ef42
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|22082099003|18002099003|10067099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 F3g/LDjpklwNJKThJfwuafKz8KEq1AjO9vxddTEQqdBqiqeftK5L0LOi+9hUyDH3H8AO/3CnzUX/oUxu2Oz2nteleF94ThfyNWVCpO8I/B9MaktabsJvD2Mg/D3+fRV6IobI5dUie3JkhWfnm/M9TZpJ6yIOM/drIGwx0pQ8MG02dkcOxZTd7gLNFZxkGdfdNpUJCUt1ZNpnFtyhpyswxN08U8tPiX0KjEGoqeh6pEDBe5cYx/BqS7xNA2pdwQrZmyw5C24PHQidjDxHwLtS3adBrKAwB9O9sdxjSficgpxfJJ3GiYR9Sui/ke3og4qkCVb3yFhUQpXu1NQ1Vo2k7mdO5NPOvi5L7V18N3Q/SliwFy0TUQgdWe0NRujWi2Yw8y5I9C2wG6rFSA7dh2uLfPA8Mt59jXzB4+y93jhbk1I4XfqNs6LB/pXeiSEbNSvufssCC5wo/kk7aqGUYlCVYKd0uStuadqJJHHBmCW606W79b1D6LAU9Vq6PLa1YpqYL+XmFWJBa/i4/k/Bx2Eppb8pWRo2Ht9oGSWQJ6VwicaAB6GZ0uJiOFJ+bysyLCHiVmSJiehwkgoHoEUWZqfTiFDxvyMljJvubYdUsGzYesqn8jyFFRdJwKD3X3O5sij8zl2AOoJkTjqzzTvInrwHFAJ1aJmCvZSelTQ/PQ1vZefJr8V+33aVIYl9QaLSCeHaO2CYcTp70x5eFmnnMEXwCw==
X-Forefront-Antispam-Report:
 CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 78sTh0AZAYkx7JAH1BmkIHoDaOgoECQ4ORkGyS3Ld4cDh/5V+tevmbJPczynV/2WejQ9sGubwsrDDxdiqrvRfkXJvkvths3XuQtlF2qHpPOJOPEkn1PCoyzWrVhZDe0RQk/wPCCBUEuh3r6bkKgPnPZ1MkhPyoUUnwIoFpChuYJfcp1pwbkdw7cfc5QUzhY93Kqxd+oG6c+wJLygAjoekqDbA+RwJ9Hm8LpbmzvUUOJ/mYnf4wwMOXztFiVsMK887A6+V+mEj+SDYNS+BiK/ikkrwxOSjAED7fqvQwBMRww29k1p0mggwsiLMEjR9F2E7hYUkAslZEZZPVrU5JstfkrAczbUKIub8U5xUIq6vGBCxrs+Afa5BHd4ZoRno0gICVi//st+xFCAglXGlISOhf8fyCcPOdV0RK9HvxQwLm2dBW4Z6hG8CIXRVCURRubc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 16:05:40.5814
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5966c60f-3f8c-488b-5705-08df5932ef42
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784

Add NVIDIA's VR-NVL BMC board compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jacky Huang <jackyhuang@nvidia.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420e..ed0d5fd5053de 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -120,6 +120,7 @@ properties:
               - nvidia,gb200nvl-bmc
               - nvidia,msx4-bmc
               - nvidia,vr-c2-bmc
+              - nvidia,vr-nvl-bmc
               - qcom,dc-scm-v1-bmc
               - quanta,s6q-bmc
               - ufispace,ncplite-bmc
-- 
2.43.0

