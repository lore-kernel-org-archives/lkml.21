Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131780;
	b=ekju5gzBEHcHZ5aXpSsnmqv0V9aIfRcDs60f5ozNiVXeT0GgwpqBBrnXvb/yvFcWkx8x
	 Elb1bhZt/8aViEAz5nzKRSCCY8BtfEsO7EEygB2u8ukIa6Hyhkzw83xiP6sR/GWJFGOXG
	 hf4WarP6jMoaL8Wi5hRnYLtpMj1mrHYUOlMNR8MEY9ovwJpET0gZVtiQOdYV4OdFoWZHK
	 40h33eR9KiD09Z4wvhhjsYaFdjErxLeQa5Zdzab5XZVXk/8hj8/boUcj1CzEUOBAJuBiu
	 o7WR+HfchlTY6Y9QLgJEnNEO1elHvG+RcGf5g6ncj6QGHOUw02nUhwinlLfbsGB2+LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131780;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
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
	bh=QO4lybTkq/9BXUfkEhAqX6WX39Qx/MbTTKFYpbcelPI=;
	b=KXp2xFzJ+8Cy2O0NvcoCU9V/mjAWFen9L948gkTpPEHWTRVpR3BjAQtwIFIKobzxmq2W
	 zQ8gPPeJHixorDmf/KhWziHCZ8j1dZWKdZLgCX5SujRyMLnsqldOYbhuwKBVsT6m50x9R
	 WYGFAf/pgfHyZgLiLvSZr+NyACRQxxdIt4F8kNrXfK1LNbqTvjjPG5vsXxSnM2vH28aR8
	 +dz1BePSCshQ1VWA4s4yam+i9QRi0JSV1Zprj4RRBi45FLwe08NqahdQGQ7WRgA0dfPdx
	 +0t7iro7kry/XlDOrJScWvdGc9DER3RWX3O3nNrLitJkiUGttfkNoQHyD6aSMVFGdnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kQmP7ekX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55955606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55955606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kQmP7ekX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m8/zileeVDKLi5g2jvRkbYTDYQldHU4gdGYBS78rlrxV/gJjDqxdYw1LrkzuLoSKOYOx4wdB4qkW3NMTmlAxeXAa895LOeRuTVocGc73QvxBFJLs1xH5Vp3aHSThKJPNO6cPAef8OdCrV51GIWRtyTRXwlbNFqQe0CFBA2B8Fk/QjWtxIgwou7MWJ7sUFNJnu4Z1qDc0jc607Sr6DAtFJGeulKBmioJ9H370QTgMV3o844uegLqZfRjMyEdZ6W64+bnmDx4nvCzBMsbQnFXow8FHmqRu4+OhhEW7+1mLpFqCBmpzLIkQf0ULvTqYRUYafPxN9g1aXOHgDUcpFtBRkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QO4lybTkq/9BXUfkEhAqX6WX39Qx/MbTTKFYpbcelPI=;
 b=jIN0PEzwH5h6nNLszIa5Ei2WNzU4X1WL8XVagFmEpLDhvH/5Tg+FU0onxlMN7qmq/edrGzleaX9d7m1yITevEtRAK0NgCxwnj+ga8Vis4QJQFbfWqgz2MnCKvFcWea0lUh+GKD9s89VWTpB5wrWRXkTK6/nNkq/cw+4qRLv0LYYXdkw7AqDRFYY3bGygwMp3bOps+geX7dDw7Ukm6bwZO9+bqMlJcbyECk6Y7k83JpKuU+FlwbbK/C51xufc9Gc8bKCPxWVyO/TaEEleG+M//KzoQu2sPOrEJdnN8CusB/BoiZXZbfNupZjxpA4arucMmXX1y8Ct8ZWOfa9Kvr8vrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QO4lybTkq/9BXUfkEhAqX6WX39Qx/MbTTKFYpbcelPI=;
 b=kQmP7ekXV8XyzkIQhfqLLB9tl0FoOLJN5Af6i/Wi7GiOEuSF6labiP6q3mOKNBjrCsXm7VhaoJxpCH5IMWibzfj8Nu43KUAX/ljMvL9y8oENOsZU1h+bhOSP7QtrFMKdJVAUGOuHJ2teig74SFOxGwqEgxV9t4R4rUxlQ1XX8LM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 (2603:10b6:207:12a::5) by CH2PR12MB4327.namprd12.prod.outlook.com
 (2603:10b6:610:7d::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:29:36 +0000
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f]) by IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:29:36 +0000
Message-ID: <dd84e55c-72ae-4d52-b12f-8e6843898a80@amd.com>
Date: Tue, 1 Dec 2026 14:29:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/xilinx: Fix potential stale domain on
 initialization failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: radu@rendec.net, maz@kernel.org, Zubair.Kakakhel@imgtec.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF00000161.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::86e) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB996427:EE_|CH2PR12MB4327:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b9ede22-59ba-4d31-0286-08df4faf244b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|6133799003|22082099003|18002099003|56012099006|11063799006|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	b2xnqqu5HtyBgpdCcdHVfzu/Mk5S+/ceu2Nizt0I68JuLDvY/gUhuACm+CKnamPrzRNQenN6klZnSM2rW6U1HY32VYL/O4mQHDO61PaMeVIzFaMVb9TRzt/bZOK8k+/R5LVeF6MYqYjG17RrL/txrVzZX5IRglPt4rNr9gHRc2vbTDisbbUogXPe6GMXMRKxXnTxn5elMObhtSedyQChl4l+SmtBTqqGiVZN70GIKUgpoM8sJhsCNOzvZAGiOPiJjh5EMFFKY68VyiWjgihxbk1+QymeUbOJnAGvIQKfqKJKPABryd2cA8aBMtXryvBcGQXp1cH/DGxNBIHDHQ8A1VXPYLHdfDdmrpNA8OaHMIfzgSf6xtUTMw6I99c6gZ/5jofpKNFxmMg90Et04a8etSuuGSivLRv4gbJqVClvEM4j/Ke2h5GyZyfFQDO16Q6djKHmcms9776UcHP4d9KB/pjPk/9L1r/hYV3DyN612qm5Y5pXFkvI4kDN7/7y9+XeuhfMfIN1HY51H6ompyP70HhIWjithv3j5SXTTyGYq0iZPtpLoROa+MtjCCV8Lwp+Qn2AGjFCX2KV4SeHl9jn9OTyLmrddmOQ0b9noG8dv2FtZusXyEo7oLL+Cos50v/o+dwmkG9r3kb4wYwyIRKY1eCkTlHMsvpqu5IFm0Tbvl0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB996427.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(6133799003)(22082099003)(18002099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?end2V0lRK25jS0J0M1kxUW9VdEN2cG1JNzI1cDNleHRsOWo1TWtTRXUxd2JE?=
 =?utf-8?B?MDVpbWhFSTJ6ZmxxUjF6TDhTNklZZEpTcnd2Q3hJdnVwSTQyTGtreFhVRWJa?=
 =?utf-8?B?cCt6dWhYMHJUemY0MkFoSzRLRm9DRUtlTlIyMzgwQm9sbEZqRE9maE9wVSsw?=
 =?utf-8?B?ay9VL1pvUFlPa1pVWEQxeE9YdXo0UlVaWHBlK0phU1c1ZnN6OS9kOU9rVGVM?=
 =?utf-8?B?VUNUaFRtQTdkUy9MelNIN2IzaVN4UlBXUnJWMmJjRHptVWlKancwbkpDOVVK?=
 =?utf-8?B?d1hKR0xVVzRSSnZCSStsd2hPckhhSGVlSmh6VFl0U0dWYlN4SW56YVg2Zlg3?=
 =?utf-8?B?QkUyaUdwdWUwS2VOQzZ6YWxPd3d5MDY3R3R0dXlhRUZNZEJlZGg0QytzRlo5?=
 =?utf-8?B?K01yekZ3RG5Vakl3d0JhdXdMdVlMbUJrWUFXMW1UaHNEQXVWbGpqZ1Q4UWNZ?=
 =?utf-8?B?dURtVTlOMEFDa2tsQ0lHUHNJejFlbjl5dEZIQkxCaTI1V1doTjgzZDhzNGVw?=
 =?utf-8?B?Zmt0djhyMGZzcHNnUVpNVmV2SFpjcGR1MVVKTGJJZlFYT3Yxc0E1RlJERUJw?=
 =?utf-8?B?WlZ0ZGZQZ0s0U0xsSTlMNlZUSEZZemxTUFhHbVZZWFA5RTltck1wdVN5ZGpC?=
 =?utf-8?B?alorN0oxc0tVRENmeXJrTHVPTXpueExkZEwxNEh1aWN2aTFSNmp4b3A2cFhw?=
 =?utf-8?B?YjV0SEYrdEYyQjNZUmY2QzhDeVFMTmFXRFZabkdJTWxZU2YwYjVaMzFzVmIy?=
 =?utf-8?B?cFhTVE1oT0o1Qm9uRXhsQWUycG9xcDdPZ0ZieXRocHZoOGhqYmtFYlArdnJN?=
 =?utf-8?B?L3FLb0NoMU5ubmFCcE9vaCt5WkdaTDZTNkUyRGhQekF3aW5Lcy9wTTRPcFpt?=
 =?utf-8?B?OXc4TkJwSEQ2Tzg3THZpb0dSTDE2STJ1aFIyZk50dEFCNVJDOFB5WlRTejR4?=
 =?utf-8?B?eFhmd3RvSWdCOExJT1g1UUxER3ZBM2tLMHdXUStyN2JWYjIxbVh6dFBkUjIy?=
 =?utf-8?B?Z3ljVkNnaW9vdzNKSzRSclVRQUd6WVgzVVR1L1YySldUaFE4Y0lBcEVxNWMv?=
 =?utf-8?B?NVQ2T2JzNFkrWFl1c0JzOWkwTFZ1Q3RLcTE4eC9WU0FTNEcxRkNxaHp5SmdL?=
 =?utf-8?B?SHYzangvUlBMbk00czZ5ZVN2S1dqeGZSamlDanUvYlJMQ0JNMHFwQlh6ZGdp?=
 =?utf-8?B?YzBFZ3ltRUtSSjJsYVk3SS9MQmthL2IyTkErSlZtRnpSRDJnbWowOUI3K0Mx?=
 =?utf-8?B?ZzN2WkRBaXFDbm4zZVA2ekZrWExlOWxHMVFIamN0Nm55WXVyZGt0ZEFGVmlF?=
 =?utf-8?B?a3RDd2JaZnN4alptQjJDTXBpWnlOOUcyRUtVWXlLUEZyeXlPOUU0SVJwYmJ1?=
 =?utf-8?B?TFdTNXk1Q3dkZ0JzSkVSOXZTZ1VueGlvK1RzWVlZSkJxejdMQVZydU5PaEcz?=
 =?utf-8?B?c2U5aDV2b0tCU3dMNHVhM1U1UFdEc05pcWJwdXZSZlA4U1N2ZDE2dXBJTzlC?=
 =?utf-8?B?OGlrYTVUaEhnby9zQnFPWGVUNEVLcTcweVF0Z3dJY3NNdE1wWndhWlFUUDRp?=
 =?utf-8?B?YWd3bUduZ3ZqOVZ2bnFUZDd5MTNWVjYyVVhBU1dRbnRKc2xqbXUxWVRLZTB4?=
 =?utf-8?B?RnJEQ0owaVgwdWp1ZlZRRGFORnBQMlp5MXdwamhMajIrdXdyVE9haUVDbmJH?=
 =?utf-8?B?RElmZUhHcHd3ZWlzK0xlTURpSzRnSlNBS3VsaEF1dHBQdmNzVXB4OU1PWFRI?=
 =?utf-8?B?cnNVcmIyY1hYcnlJMzREUE5DcC84YjZmU05GRlpRaUZBN3lOUjQyMmFXRjU3?=
 =?utf-8?B?a0l2VnhNQVVhU2djSlg5T2pkK0YwTWhvVWlndXh3VHRSb1M3UXQvQkM3bm5Q?=
 =?utf-8?B?bWV0NjVKZ2lERm1qZFlyUFRtTXFhNnZJV3JYOWtLRldtclpaUjVQeUZTUHFH?=
 =?utf-8?B?U0lvUkdkN3ZXNUdJOWFzSk04T2huOHEwSW1jYllRRW1DbzhwVyszOVU1clEy?=
 =?utf-8?B?RmRpQjlXM29IWVVBa1NYY1Fxb05KZ2gzTks4TWh2MGYzYUhCazA4SFFMTWhx?=
 =?utf-8?B?bkZOTVlrZzNwb3FhQUEveVpzdzhhMm5oT2VNb3RtbFZ2eVM4VWxibEtqQjNs?=
 =?utf-8?B?Y3VUMmpOSnd3NDhxZmZISFd2ZHN2cmgraU5Ic1IzbnJJZzZJK3E1SS9jYzBm?=
 =?utf-8?B?dlBnbGwzY1htTXgyVWFMVlhXNG9zOWFBUVFNMlhOT254UnpDYkhwQTlGZFc2?=
 =?utf-8?B?RkhwNGdyd2s4TnlMWUorNFZ0N1liR3hMZU95SXVvRG1rWGo1emI3eGNGTHpq?=
 =?utf-8?Q?wmrifONePaHwqgkydP?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b9ede22-59ba-4d31-0286-08df4faf244b
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:29:36.6148
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DJ1Q4Yg177rwd4EYHzYCebJw6tT9MMBzRGZ8Qzug/SXVG/h69abQXjKWP3MDjlVQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4327



On 12/1/26 13:30, Guangshuo Li wrote:
> If mapping the parent interrupt fails, initialization frees the
> controller but leaves its IRQ domain registered with the freed
> controller as host data.
> 
> Remove the unused domain before releasing the controller.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 9689c99e4950 ("irqchip/xilinx: Add support for parent intc")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/irqchip/irq-xilinx-intc.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-intc.c
> index bba6f6dc405e..6f37383122c4 100644
> --- a/drivers/irqchip/irq-xilinx-intc.c
> +++ b/drivers/irqchip/irq-xilinx-intc.c
> @@ -229,7 +229,7 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
>   		} else {
>   			pr_err("irq-xilinx: interrupts property not in DT\n");
>   			ret = -EINVAL;
> -			goto error;
> +			goto remove_domain;
>   		}
>   	} else {
>   		primary_intc = irqc;
> @@ -239,6 +239,8 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
>   
>   	return 0;
>   
> +remove_domain:
> +	irq_domain_remove(irqc->root_domain);
>   error:
>   	iounmap(irqc->base);
>   	kfree(irqc);
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


Yes the issue is there. We also found it some weeks ago but didn't send it out.

Reviewed-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal
