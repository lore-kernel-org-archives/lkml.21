Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022052;
	b=ziWjAa+pGkInxgmZgGkyYSMG5j/TY1owyMpxvp9dLcb7SbUzzagn5BXyB4nPvHglNUpn
	 muJCs8G6XeYRW15xG8ZaUjVCnqckQ7dOErQNI3WuLJs9oXblK4z+fOhbsaM3T4awOIqli
	 Nt1oEi8AKlD/WVzeVz6Y9QFs/B5y2CL7QQe1kz0ZPc58p3wHAc33hAUz/cQjcauzpCaY0
	 12Bw44acKbjbEghqTtHy/vjDfSV2LDRRVRWJT7pZk7ukAh+lGbAep2OS+xj/Nu21lgLaf
	 3S0AU7xp4JabnKoPYTj99PjCC8rjleKCm9EvZEIxULwnAHBxLEsrbqM9vOE3qWKVzQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022052;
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
	bh=t5U2fWCXh1d9lTojfSJQAZXZwsxGgDk2I/SJgtF+r5o=;
	b=wB592qirCq4JcTwQjRU3cI0GHFmn5Iaa/Rm9uw9McI6mt/ThuFBt6C95f8XQCKG5RJuY
	 338ZgvlFQCOXMVwqBVO7NYBXoBkRfLQmHCycDBn9V7+qFj/2binaiH7r/Ce85EzmUN3eo
	 9urYR9ccNQ4SaPYevfL5GfWE9dYj11NYAITcGnVdsVYRIa9QrQcATv/lhR6FGBoz3ufLG
	 DV3+ENHqWPq13QAdn45Frqgkx6+lvxoGRTDu5xnYd86Sy+EJ130Us4r8cXBSlxd3A8ewx
	 9E5PhkYHVlSK/v6kLEBnBPdKg2HxYdOYrMfXxrk/dp2pCkxE/4TP06bVhVhG3SXcdLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FqNMLAYx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012007.outbound.protection.outlook.com [52.101.66.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1063C606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1063C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FqNMLAYx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qyfod0UH0kNjdjrIcaRZti1/jdQbiAG2JxNfqbIOORURR+ifCdLRrhx26qyKJywfks2mKGe6qZw+FvBTxLBVRZLdLBE/cIRAsaSjtf+vgG9ZQiA1y3cvrDeQLERXk4CAe5O7Gifyq4RfEN/0ojU2G28kA7yEwZ59O82pQF+tFiMseqvJO89iKLlTI+l4a7EmHWGvU5CRG+/JK4YkRPF3dUmovNL2Tld90i//WhZwJd4hasQpbIJye7Nh6E+X4aO0GBDsbwYTL4lWEY6FNmnOM8lI/DGhdjZYoG7Bq8y4dFo1r/eaCMrxYZZ0MnypusknmGQfaS7kN9wQtr+CqqgPpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t5U2fWCXh1d9lTojfSJQAZXZwsxGgDk2I/SJgtF+r5o=;
 b=dWX5VQ1eKWsUSUD+MPvOIqtUYzQcscoiRq9QFcVGaauIwppk7hBUcwuSvklwsfgY5R/u/hxFagtcrfK6fPwPQeTVtNjo4JyoKovysCSP4AkOyexSCT1IP9armE0wxoSNQk484gjB1aImuYUVsaBd1kqesPoHLDCGDpj6KYxpu+LOF7VugHmhQ7IioWHN8Tbx1FyApAAaXCJ86Aj5w+dbHF+hRRL2/rhY6nWelYDK2lcWzTwadxHPmLDQFkMsMyTr4SLI7ta7Rs6gZYikiXgKS21Vwa7bs8WyXRGjVzuRxN2mdkdr6vg8zDgG7tG69DOFPKbGBb6Zp1jgPWH1FjJFjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=qq.com smtp.mailfrom=foss.st.com; dmarc=fail
 (p=none sp=none pct=100) action=none header.from=foss.st.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t5U2fWCXh1d9lTojfSJQAZXZwsxGgDk2I/SJgtF+r5o=;
 b=FqNMLAYxKQ2QcTH5clxegSHJ52U5to1qGf2JVI2vL9YCCkRu5Sy5mZEBAEvNpiXnSSvLaL/qPaUdeU2Kg2GmG2swLNepoWkGgd3LLI8ZWp289QB98Nk5vsKbtqmr4LNJTSDgYzNVAXq1LHFVQ5o8WhasCImqxlrPZ6o8BwAC9yriRelF0DROL3yfmt5irlNvo/WM9WXDeJhiHxx9Lkwagzpd8zJVpAMLTakq/Yn+oZx5leP2EtKVahuIRFI3m5+ZpBCGJqRpA1CqUbUMgiHeXQQ7AL427g0oGaLye9iqQrqbGZWrZcWkldhVeiGSrmnN0l57LM3nX8smU712zUZncg==
Received: from VIZP296CA0008.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:2a1::8)
 by DU0PR10MB6273.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3ec::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 07:00:46 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:800:2a1:cafe::1c) by VIZP296CA0008.outlook.office365.com
 (2603:10a6:800:2a1::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:00:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:00:44 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:01:49 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:00:43 +0100
Message-ID: <e7790eb1-d7e6-4556-8087-cc6aa9f6608f@foss.st.com>
Date: Mon, 30 Nov 2026 08:00:36 +0100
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
Subject: Re: [PATCH] memory: stm32-omm: fail probe if runtime PM setup fails
To: Jiawen Liu <1298662399@qq.com>, Krzysztof Kozlowski <krzk@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>
CC: <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|DU0PR10MB6273:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ea649b2-4557-415a-f4da-08df4eafa7c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	bgkGpngoow6ZUn80WHXeFroCYhL8lprfcr0j+uNrVIhDAZT2/OYk3eqo0s/tMQxvBWln4R6Mik5zPqQXT+Hb0r6QRm8VLN1Bf21Ln1FgPlQ5JCSJm769X5l//87NVY/rA7kLYyhxUhh5NWpLq9MI6Qc2hcEtziZSlkjhFgdJQ+6V54xQJFbPZAEIj5QnqGtG3dMqlVwEt4YprloL2pKnc6w/B4m/IURl4856lWTSmVJreAUEqnWTaZnfo6IncDSKustK4gFRc/yGRQC2osgulK7pNlGMBzkWbcxj6XCa+d0l4Tx4KbouHYo+ZI/+FTuzLpWm2KgCd2Pb95D4k3gw7DXmTLJGewULVvLMNJqCFvqkQe+92a8yMXgDboiP0hkGa4mnHQKMS1rULhAgoh9Ql/1TCjK/JusFAGqG4t7QX6ll3TPxYDhItfvtF0THzmMr6DYvXwFIYULrQKV2s+8+8cH/JzQe9D3hAZAEBZ2eNVIA/vuPnWJXZL9Bh5HR5unowG8GVCFUAbyyyIUFhmeF0L5f39boRec5OrK/GpXRrNmJnoLWQrW25tAQl9RCoD18bODitcz+g6uTnJrLeBbR+k3ZZBExFHRA1Jban2be6khOSoe1F9eJb6MdpwIHg2NcjZ7cksmwmyCrX7mpuGJFCcCkt0+iJUtM08TD1TBOa/XpGtiPVJlV1VDiM/pJeKnmyCvJlmBCfYirEKDDVnzC6A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tsO5SpSYHi37IDz4BOgeLrkOZbBhreuIbK8r8qBs3t6a5Xg0TqPa7QEedUnt54MUNyi4pHml4AlDGQa0nuNRT2wKoIZhu45wU7qpgFdJd4sq+DPwQMybLyxQi+CjowSjf3IxANyuoKgucE+tFDXAx0K7I/MQmCDMQxK/NQPY9e0jTgtSYd78IBC34xz1/AAPkY8vSXzihxfEGbNUpFuV+pa7NxUpyUgAgDMI2yro3cUxpsd95FujBbeAF1ytJZzEyTn2a7fmBgm+5091IQ96164CNT9FuQKO/O8P6tgtRxZFpuBbv4kqKcU9GNnrZpeZ2gwskoQOwV7+ZJyQvzA7SflHRsBpTsb6gKsAoNaj4emKwADwJu/WRfETMIgqioZ+CgY0naDLb9hR4Kl58mu3MtYhYfZPg2jDayZjUvcFgzFnv8pk3MTHWk/ohtJfn0BS
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:00:44.9370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ea649b2-4557-415a-f4da-08df4eafa7c2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6273



On 11/29/26 14:44, Jiawen Liu wrote:
> stm32_omm_probe() ignored a failure from devm_pm_runtime_enable(). The
> helper rolls runtime PM back when action registration fails, but probe
> could continue and later require runtime resume while runtime PM was
> disabled.
> 
> Propagate the setup error before configuring the OMM or populating its
> children.
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/memory/stm32_omm.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index e5d646e0a13cf..2d0c8fe7625be 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -337,7 +337,9 @@ static int stm32_omm_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, omm);
>  
> -	devm_pm_runtime_enable(dev);
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
>  
>  	/* check if OMM's resource access is granted */
>  	ret = stm32_omm_check_access(dev->of_node);

Hi Jiawen

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
