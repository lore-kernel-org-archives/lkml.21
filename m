Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311308;
	b=i3tMdwvH+IGKopAdqj3HODrJefmKu/SnQMGk1AvPn0rg1ph6GZU98aPWFcqnZIieFXoE
	 CyhAecQ5TBD71b7UrSOVZv13sRD8GicuCmee9KefOfdcJER61cRvLsRSB4M+XfCpMly3h
	 sQBXIDmxb7AeAUhSAVFW4TIsoh39cVzo04urJ7b9hrOEcZcGVePZBJ0kMv3e1WALDfL9Z
	 ReA7K9536JAMne8SyGlxikZG3HxhEoyWDEe/Tbg8/3DlBCk9AU7xGsx8MVZTXNVKIVT96
	 9t36g6Ks1kLOHmgx5s5bjvN2wFDq2XNHb245m7UKu2lqJGfuRDnDJWOLl9MqPWcnkDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311308;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=ePSMZdhDb0onf/QO7CCsAp+jcqiTazSTs45hBiOn9mc=;
	b=wktODGEDgHlREScPCF+Y5Rxw0Gljus7qdorFQD3aIWlEp47MMTLwbqzdwJEVlOem3hgz
	 NfPFORbs8haJR5mYIwai+PO5RCYIOBFvOzaP4E5nAys1vNq5I9IsNSExxHu4vdzMipevO
	 KGjQPKvMO3oE8j/sBZ3LmfZ4yzdP+2P5xviaOP5ZaB5PQgN6V/DctjeVO6QdEfepLi0Az
	 XQ5CRWH48beRItfRIby/50bBDp41Ee2XOj2YHPQyPhKUPI0IRlQLLu1T8JoU2egAe/CQA
	 foRtrEV+sdziNqYG9an3vGKh6TiDXqn/9QmJap8/BkJl02DbYthWAPwi2KVzR1/9nXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RI7KfRXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.57
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013057.outbound.protection.outlook.com [52.101.83.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B22606A335;
	Thu,  3 Dec 2026 15:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RI7KfRXS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NDr3THxBMlwr63iGbyEcLtTMxGI5s2K/6afUAvXMtj5f3fz+W/d2AFstgvZ2Yb0Dns086JVx0l5cyZdgaaegAsXewMdXsODzcROr8AN0KoUUaVieNHlaq/17wm8hRQ01Tcgwx4gOzJdnilZ/HNT/ZLRCDLqEWk/hu0+SINmxH0wgjKrNxp4e2JWdeTKnGolGAngauWq3wMCdJOZVnfVVRim8PCXLuhelJFzT37Vcxw86Mz2W2aNC47IflW8laPWH6OhZ49/OaF4IGbcLN8P0KLUJL27BR3qz4XLPcCwR5/3TuNS+Wlr0H97BMSPBeD7jhimkP3qcRcwtpyRmafiFTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ePSMZdhDb0onf/QO7CCsAp+jcqiTazSTs45hBiOn9mc=;
 b=RGupQ966kgzrteoTV5WFvFXn/t3gesKn5nFo4udROzPW6Iu5TljTTsrCZQtO2giA9OToCOdw2azPXbaSOprzdTdCChunA39xq7JwTuf+r99lOg8CNzLmdTj+g/oBpYcIfRszFV9cvsmlZJ+v20BNq418McedxXAKxC3kP9eZrGrD7nAStK3ngNC+oNzPj9GOUtDrUGO6dltTQP9HCx5xqvyoe8BTutQd83PGh9DXQhuGQa39NUKpDf5GTnBkKiFJOVQvSs43tLuCEeFu60Bq4RB1tFhtfSN65y0FCO3dbixW9jG+NPrlh0JzB9hOBcnIKw4ES4MHJgg7EnEGqhbKrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ePSMZdhDb0onf/QO7CCsAp+jcqiTazSTs45hBiOn9mc=;
 b=RI7KfRXS1TCz+5kTZ8k/Yjw8NZUbae9coNPDcUGvcIUT+xV6t8QjtPG/Dr8IeexaGAJXJzTP2otkK88f8fH9rgE9GTMXmO0Vw0MKpLnStckYldMPQGZmYhZM9Pp+nLOBxzrChZyX7y3jxqPI960wlfvuXnN3dg5TgsQ8QIrcvi5IFhYQBI2VLGxattfRyDbHTjG3RHYlY7duWmTDhU0GR6M+Dxag9SlK2EGkz2FBork/9IXOKNIuBr5gRUbBuOSm2Ca268tXQv99zGRpRDa2B56MqBh8ZGgZyobP8R+36PSH0UZVYFWAMD0cjOk9BT9FGfIe826XX8841uiTENtN7w==
Received: from MR1P264CA0081.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:3f::8) by
 DB9PR10MB5978.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:39d::20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.5; Thu, 3 Dec 2026 15:21:36 +0000
Received: from MAD0EPF000008B7.eurprd04.prod.outlook.com
 (2603:10a6:501:3f:cafe::66) by MR1P264CA0081.outlook.office365.com
 (2603:10a6:501:3f::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 15:21:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008B7.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 15:21:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:22:40 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:21:33 +0100
Message-ID: <cfd4288d-9a80-4473-a526-2b8e5b0688ba@foss.st.com>
Date: Thu, 3 Dec 2026 16:21:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: st: add mmc aliases on stm32mp257f-ev1
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-kernel@vger.kernel.org>
CC: <michael@amarulasolutions.com>, <linux-amarula@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20261115163432.2601947-1-dario.binacchi@amarulasolutions.com>
 <20261115163432.2601947-2-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261115163432.2601947-2-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B7:EE_|DB9PR10MB5978:EE_
X-MS-Office365-Filtering-Correlation-Id: 16091879-8fcf-4e70-9dd4-08df51511e79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|7416014|82310400026|10067099003|56012099006|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	lg+6WSiK4bz/HeLYeDeKmjarVf1XicAhqkcN5vOLfdQhFqFK9Fuad3zSZRvldm4CnppMmnCFZBUs0maCW7E08ugf8mpT7te/SYaPmZGC1zYdJm3sU4k0gJHEJWtjBwaO3KkBz3fiadj0th/zYz/NPmzaDzG2f+cJCLWRfMcvBrld4+GM+ZXJxi8j3MRvWX3VsWKoQFlWPF6YKFg5RnifMnfpSdFHdmfB95KHoolJLINFZKYjxWvGxlMqOYifF517ckhyWxoYEBA/sES8DMNfD+IRVAfunMFHFMc5FIledMl+OXju86PJTVPrSOga+t2/rjA3XPBXqEXWJUtf44D/JyjhkyUvPS8L2dqdG6veyWe3lNWYKsO3bFq5PnJz/4HjAaDDE6/sb0MF/VNpkSAhzEon29f5YdWQzgyXrcDdXonFgJZduCA74A/5aPkX4XATDMf9sxwmd1Q2AY4bhR2V8CAjH6DSnMtU5pDjnMYCzuVwTPAZG2W4IDaivbmy5xp1vAVPu677nAGFeXkDcJ7VjDSFvHgcGWfwFiPl8lMxsJUxqxdzJTsWE9xMJ6onlKZhXKU+AKT1YqMDw6tOvchE0XV+hU+OUdPMW7XVRATEiFmls/sv0oQGAK3dhghw9PBxHXCkq4vy8vSl0xtSEcKaky159aEQAHwFI3LIYWjS3VXTgwEsCICAUCChb8XlCDvasNOhz1+Pw0WTLPKF2/NCWA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(7416014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kmV7q3d5jZOaBhYBXFYX1cpcNLwrt1nsOjMNtKWHHnfpzUliRk2uudvykNQCldzMB8oogeII5Hfc1ywP1kJgAoGGTQ1beiDXSX16jGmfwzJxX6RutoaJYqmyiwpk0m0TIyg4L+zALRuu3KqeX0wk/PjHFUWuseQWcMEDIilf+A0GCWLAYICph5fkhAwOYfalGHF7vAOoCq0K2zkAwol2nld3wRdlGSu8JoXoVGtrTA4U9MQY6NjAZ2bDDgrzMNPvMdiTSf1yMnMHKWgrjgaZ89FMIZVi/XIWdyL7CKDPzcOrNtSQVCyNyf9W8EMaTDVbC/ikQczs6QmJLiYXYkSX995R9hDC00tn/C0eTGYeM/CiNpss6KRe8k+WDFpGwnZj34vIoupXCw2/yBcud2YjyHO0btE6vux9YDPaTu6oQrQ88UccpShcOyKZ0KaUqn0J
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:21:35.4285
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16091879-8fcf-4e70-9dd4-08df51511e79
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B7.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5978

Hi

On 11/15/26 17:34, Dario Binacchi wrote:
> Add aliases for the mmc nodes, so that the SD card and eMMC host
> controllers get enumerated in a consistent order on the
> STM32MP257F-EV1.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
>   arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> index 9c38c4fe0c1f..69e3ff4cecd4 100644
> --- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> @@ -22,6 +22,8 @@ / {
>   	aliases {
>   		ethernet0 = &ethernet2;
>   		ethernet1 = &ethernet1;
> +		mmc0 = &sdmmc1;
> +		mmc1 = &sdmmc2;
>   		serial0 = &usart2;
>   		serial1 = &usart6;
>   	};
> ---
> base-commit: 23c62304dde29abe92013d85910d03a77dada35d
> branch: stm32mp257f-ev1-emmc-aliases
> 

Applied on stm32-next.

regards
Alex
