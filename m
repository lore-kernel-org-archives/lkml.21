Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184428;
	b=N2sW+oskFGma1MdTg1UbT/dT5Rpvr/8tnLZr0UetEHSLOgibHKnUN9ujiJdn9fOKzKbs
	 kMqSdRoxpaRJzCQK6mNcIMQidqByNtFwGjwOUZ0Vj3mYBjCom/xxQ8wd7m10pQ4Tn2Zil
	 MabIwpgD1Ktmg3yaVJYEmd3KXKp8tA8R1+gVN979gC6MkgtsQYpT7cD0hXrpeFAcztDsC
	 fx9OoqM/XbEt7cQMQaec4ee01+j23ZfogMfavt+b33dyzCQLEoFrIt5jo3VAjHP2WVpnU
	 TIGRQhbmOcZIkMim+lYrwu8v+qy7gV427B6sXfNqVkV2Ep7mg83HGyuoZz2rdl6x9Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184428;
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
	b=BhrD3zyeO1/gkUVU4kEb/cXgUWGG6t9XkNacDAldcWO+xzhiXDa0Litl4JxsrKGgHlLC
	 jOPk7Xga7E/WAF1zHQAdfvTRwlPNp+jtzevEY6XnWj2ER3eFanqe+O/rfHH7F8DKBnkHC
	 tE+gdY2WXYtKI942mM5amM32F90gJ5UE0Mo1itSDBz+3j6C3oTZ6lJma3s33YguqBHqk5
	 4n+VRoYsrOHpwU2eAHiNDD9p010uwCCDbDbggEd4H274Krp929/saFMnUeG1lQowH5tyM
	 RuU3jMm7YvaIXzkCe9zkc2++YoS8sMhAPhxjStoDoGV2p9EsOXZVM0m5BRTmi2ZvfWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BV9gyCSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C738606A329;
	Sun, 13 Dec 2026 17:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C738606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BV9gyCSD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u5NM7fJKTNGf/Fx0rgeSTIxFktwuwKXj2TXwtywVozqLq6mWiDRsYlWS2Peb8F1INnvZCPJ+BacgUFw2ptuOZHPFAr+oOURhkqA3Q1qCRQBB/Zpb5lr5jH6CBNxj4rZJxytJFsy7dChtN3w+ckwF4HADHR4X7KilpbDS/pdmb2UnjbfSsNN3m7yDNfClcVlSiGVcyb9U7IFXHZjQSOusqL6NRvj8gWBS82mLf2PlkIAaMWcSasmq0tI/wKPBDry3lHJrvLDj+cYJyDZMXHLnfjp9Vax53ywu5N97/oB25Fr2tyACFrYQvg0XE2C9VUxBrmbX6puhRc66kDgsqh85Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=uzq0NAr2cNA6EVXHQWEg6keRvxWarMf1JCM4+DbmLHcaKsIpNS0Ben+6gj2sz9i0w7L+UidT+3ANnjpBHhr4DOgzTKDrBlPriApyp6s4kKW1xEMMbfaFQYSHf2YBiR/g02WjYB/oaV9R8t1vyTIYMfMKorFR7WmK8wEHRHeTCdnKfC2Hm6Q8V8XQ+xrjtDfxn0piqKhxLLt2w7uv/3fcPE8LRyCIFgUiOzbmR5+p0s/FWHers4F+d3Q+uoRH53uMGSTEMi+azOdWC7/fbDsi/R5ww40e5rlnfhRdmAKTs0T8zWvcYzJs82OFS1Lu8K5f+EVso3tVgraW33XSLnfcAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=BV9gyCSD5KwaXv+d6v5HPVRBefzJ/e58QJjrEfq4M4h9HZkPxnfz2LfXOdxrIpHok8q2t0wzjHDdQMDsCG2uDQGQCznGIO6Bl0C8UW0syjyUGJsKJISMllhe2aMmoey0HnWBa/dvTvIx14xsTJkaCR/mwn3z2H5ZpNU0jNeVZj05QHKGJb1LqKikXIiWzzDdH51IpcBrwlhinVqt1B4wLSBE7MWCn6YMatSifilzZi0h7rCzHdcwdlqPYswtyttXrB6FeDLXEDRXgH3XbCiEojV9tBaoVhei+BOnYBoTgk2jadlIPzdUVnEpxAVl6L7SZvN+iUoueQXIUaRKlSINKQ==
Received: from BN9PR03CA0946.namprd03.prod.outlook.com (2603:10b6:408:108::21)
 by BN7PPFD3499E3E3.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6e3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 17:53:23 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:408:108:cafe::7d) by BN9PR03CA0946.outlook.office365.com
 (2603:10b6:408:108::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 17:53:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 17:53:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:09 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:07 -0800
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
Subject: [PATCH v6 1/2] dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 02:52:23 +0900
Message-ID: <20261213175224.479259-2-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213175224.479259-1-jackyhuang@nvidia.com>
References: <20261213175224.479259-1-jackyhuang@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|BN7PPFD3499E3E3:EE_
X-MS-Office365-Filtering-Correlation-Id: 8731233a-f312-431d-d47c-08df5941faba
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 0WkvVWA9up1JjOF6wpRk2D+htRcLiu6e9vmTohQ00rrcvlFOckton96axCfyrqG1X3oitwTyAdq6JSE3AYip/b5tOiyztrpWH84uRFw1UZirbdCbN/uYp265gt3JYXeB7mayHPfYfYYbYP+8lSJQEMWoBPovrtGJnPcidM3yU/Ioi/U5bOyOXrwl5MSeUxwgesdYqwufUPJuuud3SfWnxXSQ6Y5Dv4R5nWXhCZugODBhkxc9btjguwTHq7yg2OWG9oXWcrwjAuzc5YpgERdzv3iGiOgO0u27UyOPcfWCfo65MxPB7IDNyTTSswBxdZqTF0grHFoB1OnQ1z/2hO3ZuUT3DU1olb6EAzOa8ct9IY0vm3U6ekOnPBu9QFInsDLttzw/oTyfyl2xGMsocN4F3swLQJNJvqsy9Y3hjoBJfqT8Z1mfNhf2qkCry+Dw1DMiIw/hO//DWysHLfzp2kdZ906JU/Vs/0Q0bY6mJ7zv1aCNRxvSqsYIYMAicXsZrjld1FSfr7ynUBb/OwY81Os5eepP3vecsxK0BRRE85gVLwgohtG4F6O1I+Yj7upMF9JsL6fy1MWktB4TAVzHDcxAiRnESx4cF1gOJgW9XK0YKCAw2bYMgYZFXB4OxwleOwDM9VsvJv5m+HEDlnZ2rbmjzaxjnlyqbz98V2dI3A5AwRjUax/WTmZcAVn4lO+M3TW4uedOEnsLJLOjXpvxTRFF7A==
X-Forefront-Antispam-Report:
 CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 iOfHrSHB7Z4cgpkyxq+GnQUfYtoQZNiDMN0oZih86zaePg9dfpl5V4/Azr0ZmnahI5HnpQ7qTiSqvuKHuW0vl2sdxt6sm5hK649xpGyNr75ZlegPx9JRv/IlITjhNBTQFTs0jJOa83vloQvFynFdmUzqjv3/1k/cPHtK9IqqmfchTQkBO8nPsMAzK5fJnCH1KSK+PWcp0jHduE/8qIZXaYSi8uLJ0izjtHvQwulg8yZ+oHWaVlApzrDhDmH9CxxyrCm3KVDYtGbFIBP/7qtB2OiFVEzraQxM/kKzHBFIiOc7K87dQysV9GNL/AvSnu6ZERqXLagq6HfEZlm8Asj59kkhOWowHDWD/8XBYrGGD2dv/UZdhmsHLtQtSg6V7TZsZhmG63M/HuZ8NDiF0WHQ7aigjvgv6MW0xKs6QQKMlG8DzTiH/b3ewegYYsDV0pO/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:53:22.2477
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8731233a-f312-431d-d47c-08df5941faba
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFD3499E3E3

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

