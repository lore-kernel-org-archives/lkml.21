Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737598;
	b=p0n/F9uVl1lMQulNYkYXFiV+hPJfpk15d9PEd0q6MPmu4Hw1qQ335DVDkQHnSujNd0Pu
	 TX1gUMCMjNfSDn/Vo7IJqKxj7rhz739eXVIcCYaB0HoYyF72l8znGWHC5KSAWr5K5vUrK
	 gI8LDjXUy3N0y37NeGPnSw8N2j2VEP8TwzDJqbCFeoAbUTzD7turLmViLovtyXJXrQi8W
	 3iuwYwHlp5ghPwtY0BNG75zU8ViohwPlSg2tgpPLgH7HspGYpW4YZFx+SYIJeIVrgrI3W
	 80z/CSJqnj1ZpuKGwigmYS9xWIydI9m1epkzRoJ0r6x/NUxev+j7yugmst4cwKnXdCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737598;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=VR7S/FBznn8ae333VlKD6VXeqBDwJurN762NVRTOtdY=;
	b=yykBpTOzrVFDxgQojc1wuyHVEq2WQYBC+y8H6MdSwNECP/8hZvBIMwaajdFIoEqaAdHU
	 bcGUH0rwWWovxrxIa3RK4qGUVsDfVPgLyFomoZyEFKWB093HdwuIOwuhP651ozqk78epJ
	 shyZUr3V2xAC78jDcwmO+B4h8as/WmOXKZq9nfsm8Z1+otyNJYyrfj6VU7vei+7kQFFBx
	 +JNMAozAkUd3mFjdF0CIn1jKGeE0gf0tJHjrD3q5iJYzlH1vuLF0p2kNZytbokfEnJXcw
	 XvW+CUaE2VYzdI9Vqs/Oo/iUB7k4xqHPGra+iBel6UlBwIJy2IDJiv3Q8f4UP/JKvCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lEcPIgkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.68
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010068.outbound.protection.outlook.com [52.101.61.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A90A606A31F;
	Thu, 31 Dec 2026 17:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A90A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lEcPIgkJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s9pTWmbEtXRtJEwJuZecFrpHv8FMhQRZJYp3rnaKhC0ak+UzRI2le4ur+eAtmweDN9ycDF07hSRkWo7d3g40EdwLZsowK1kcAw+eDjzL1MjDGQzi+rtqOPsx9AQEqaVTJCdWK95cXel1guwlC/HBfOvdBhZibxyT4wQ8DVQxHegRisMaft0xgXVl7+zDKcg1+B+5JMezZV8RR+Qj/68u7Iu65yinTgFOAYUgM3BtIlw5pC6wiqqhYVsCroPALCTVxybHtipnl4YZGjpzFA5xr5MvpTaxTW7K+wpIxu5NR5FSMFohwOz3XQQb+Sg7cAZhJZQqwUJtFLYbvJZBbzOEdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VR7S/FBznn8ae333VlKD6VXeqBDwJurN762NVRTOtdY=;
 b=TFLSM6jKIA9NMOvdc58So76Jn4VKDNsmCuWU62g4UNTj8kGbQNatIh3VdMYF+Ag9AEyb/bJ1/35HKUfwELt9jnfVde4Dv9NSGvw7UzWJTo2kvXtgnKRtUJeyBGz/olG7HWLfPSCdUayR8ApV9d/hnrThyMwCgkg2oV1gR2ClwzaYR7gm/TMYCAskdJZZizHi0+ydgBaqYjb7mW9sD5g4dkGF/WJblq4zmdHw8a9bGBYgIHV33GhY0HmdzD3mZvGGAp9VU23c2pZeex5BokwBY2m/yihOricXS6qtHaCfyQ+/rsqDWy453HlOXHhvKeVemszbr5Ev1tuKwut2E1cMvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VR7S/FBznn8ae333VlKD6VXeqBDwJurN762NVRTOtdY=;
 b=lEcPIgkJUkH1X9+yKjZBNHHs3SELBfOvyvJvpUoOVdUvILu5t/1L1HuOuDD9EbjDi9woWAXejoEanzZVj2WIysCYyHcEqJR3BDlzsfBIWbLn/sZOkfhTFVmO6PtAn8IW0TSJkGDZnmV3+UbCEaVSNUpDzN7DEk2elQwdMMO1K4I/+y3sU3KrERcoQ0AhYm2jwAJo6BoVSMPQ03tK0M42nSlwMHN1oqEZpjY7Fy1ulOXdgKnGk2PurP9tCxvGaixa9DJWzXtu5BlHsp27ec5ppYradqbK2t3FxMKhftxRoITw+ViSXNaVCqyX1O2L5OYd1VlQV7itrLTVrwS6/dATRA==
Received: from CY5P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ed::12)
 by IA4PR12MB929686.namprd12.prod.outlook.com (2603:10b6:207:110::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 17:19:54 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:930:ed:cafe::9) by CY5P220CA0001.outlook.office365.com
 (2603:10b6:930:ed::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Thu,
 31 Dec 2026 17:19:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 17:19:53 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 31 Dec
 2026 09:19:36 -0800
Received: from vdi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 31 Dec
 2026 09:19:34 -0800
From: Chris Babroski <cbabroski@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <cbabroski@nvidia.com>, <davem@davemloft.net>,
	<davthompson@nvidia.com>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>
Subject: Re: [PATCH net-next v1 1/2] mlxbf_gige: protect against MAC disable during TX
Date: Thu, 31 Dec 2026 12:19:23 -0500
Message-ID: <20261231171923.590005-1-cbabroski@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179555306048.3135.18299984453276873378@kernel.org>
References: <179555306048.3135.18299984453276873378@kernel.org>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|IA4PR12MB929686:EE_
X-MS-Office365-Filtering-Correlation-Id: 763dc676-63ed-4819-d950-08df676248bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	gZSyQdrfZIK9VPFl8Vg5LvIPI0QT7jRg4Tdu8ydRQLN7POGsGHUL0XE/Z7PeJsYG9c7ojShpcTVH91OKrv4Rg9wrHet0+q1zRAUohEhJH9gv34sX1RMGuRIpd2Sk3Y4GxGn60BBKBKXeS2whNqRYiIdiZ/eU7CIeQhFDkoijh5wYUgzCYhCaWx/jQy+Yo9hIsCa7dg8Hvs8ECIkds2g2YKDK+lW6j7AP71BweWcsMIV0KBGy8lB38tBc1n4lXEFqGKwG4R23LhSpug/dE+6VHuCESVZBlUqKE8nemlwPztqKVK5Jg/jBovHEO2fqy7gvuUJoGaS7tng5iN20uM/I+Acd4PcrVZjooTIPL2jQZaKgdfrw9PAn71DOUBbAkUmQVqiVkArEtOKLkAS39lxRsuznUOE+Wglc/fyTKo0jXCxBHako+wGs9UK4Ne9gTm+xxpCrnq3umsa1bdnVoLGYCoUlYuKXzETGJS8HOsyxoWCN13g2NEQcK4dYhj04zn3gPMavNhAoXHGoVcBOjcob6vMZgln+N2U+LzvODT5e2NTgo4kd3b+2AWrH8kAVF0+qewVupxbxuD2au8fwNmqPuyTAgCNzh++3V2RDqEeDtv8L6rZrB9GahT4HcNekq1C3Wxbi+Kp8X6IpSEMsc+ZOLWpLk6nec2DDfA++eM1aXIJpcXNVrIGlLmktBQz2/cEXnzTnxMUzF8oI/nWA3jBLVA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8N3waO39D7AasS9GBrsVjXymwFgZQ87Q7e1ZWVyT/jo4STJZdoUtNpUpUHqZZerzHyTvZJ/+Lse/eaXMbU3UOQOWnko738wI0X4VbQMGcdz5/zRkOZWFkorQWjHVBcbT1f8PWPEAA2ezLn7HufEdA6F1faG02UOZVZe9nMBZGS3LU96Va8is14IF8dZo/E7NwjcvnKMf/htUTw7I+A95bBG2xpYHvwtbb6PaGG995u9uSZIh44vC1X/WRd1q4KRDcammJoY08aCmKrPBLuPnx+3n1SJi28THU7XuQIJ/zP4bXXvrSfmJu2QNbwEhwS6y7P69ehgzy7CxVGF07aXvxrI7DQk0ownY2jZDTEOcL9rRX7xe0ggZogkfb27m4KyC+MgMC7IQl8YiOhZS3vq1JlsTWYC7CpKdcSCn4bobex1DhxH65caI8uWH5UJ6vId0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 17:19:53.3929
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 763dc676-63ed-4819-d950-08df676248bf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB929686

> [Severity: Low]
> This fixes a NULL pointer dereference in NAPI context, so should it carry
> a Fixes: tag? The unbounded loop and the unconditional
> priv->tx_skb[tx_wqe_index]->len dereference both come from:
> 
> Fixes: f92e1869d74e ("Add Mellanox BlueField Gigabit Ethernet driver")

Yes, will add with v2.

> > @@ -143,7 +144,8 @@ bool mlxbf_gige_handle_tx_complete(struct mlxbf_gige *priv)
> >  	 * to be supported, that is TX consumer index wrapped from 0xFFFF
> >  	 * to 0 while TX completion index is still < 0xFFFF.
> >  	 */
> > -	for (; priv->prev_tx_ci != tx_ci; priv->prev_tx_ci++) {
> > +	for (entry = 0; priv->prev_tx_ci != tx_ci && entry < priv->tx_q_entries;
> > +	     priv->prev_tx_ci++, entry++) {
> 
> [Severity: Medium]
> When the indices are out of sync, can this loop run past tx_pi into slots
> that mlxbf_gige_start_xmit() owns?

[...]

> Would bounding the walk by tx_pi - prev_tx_ci, sampled under priv->lock,
> keep it out of producer-owned slots?

Yes, it looks like this is a real issue and this suggested fix would
work as a simpler solution. Will update with v2. It should also help
resolve other related AI comments for this patch.

Chris

pw-bot: cr
