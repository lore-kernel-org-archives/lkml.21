Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272404;
	b=pYT602QOX8iEj/wD0P5kFes+oNhnJcdOSrOE+zOOK9karbymyRj4P1MPX4RmmfQaSAz7
	 zHqWcQO3hqTyj6Y0C9DyUueHCt+7OyzAG8wZD/hNNw5AiToIratx5KH+/KbQsTuOUd2PD
	 VYwp4RZNq9mzkHt1JdeCChRpRDxhVfN3c0KlSYaaduLHrI0tYIPGGSsGqRsX0WyHDFqpE
	 D6Ev1K9jJgFQvN0FiCks84cUHGz+Fhc0oynoM1QTAhVdOWMqx2XwWVJTT6HXvJPg4MCr4
	 mVv/M43O0hJ9o2PZ8ejRb7it5jOE/+imM4hykhKYLkpY9Du8b4xMQ+c5sUYlgDbRkaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272404;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=XFlPv2mWs76tEefINrtQwX5+05zUmAsNwmW5smJC2aM=;
	b=gFyN7w63zJbaVyr89GXK7ZvH4JhMur+3zMyLWM+6//sLkOn2TXG4N6twel0A4XNiFw2q
	 tPLzBA7FZ8Mqdrgd0stnq9qRZutnyi7hlmivEfYlZhJwJmYcVNa0iM7maEIB7SKsP5R8K
	 8LvjNkkZ3cu5bltgZjSEOptX/T+nxuxiYrXjqM+C7yjHi8z0PAowHbA6LenIKD1YrAzfh
	 rC+I2f8dOC++g8hrNsAXTz0gFdxmUl9LJePX9CUG1SzqzZsOllbW/gjfEwOxMVzwKpJyw
	 /o7sTvyrFxz6HF/+OqNmv2pPjvwbWwDInXG53TQzZjF/EANtaVK2Wa0tQYHETtX3BLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jCrhcfnz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.4
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012004.outbound.protection.outlook.com [52.101.43.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A694606A31D;
	Mon, 14 Dec 2026 18:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jCrhcfnz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q18G8IbslWO7Hq4WQgGHN8nzVHwbk47tgb7K3he3mn3LLvP6n8fnj6Z9b4jOlJ6mNYD0oZ7KPfdyW9yoAj76SryIKELJr2sB+AfURpx69l1b4eUkT8CvqxCxv0s9oJZh/bkWfyqXXEbe07TamUG5uFZSJ7bIjeB3nO+RVR3bjS1H7Y/ytSQv8fhCALQ6OJHfoMJgWchHUgyUjI7muyusdzMGzO1irCJCDYAtppXyxW3YRtqt+6VH2k1ZmDc8+u4CqILy1C3huWwZE42hxizk5l5bcFPeDqfyTOH+J4f8VdyHDaHmdiuU0yYkge14cl/I+ss9XWBU8QSKiqb7BxmAWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XFlPv2mWs76tEefINrtQwX5+05zUmAsNwmW5smJC2aM=;
 b=An9D1IcfMO1KdS7exWaldu98OeHrPr8Ipl2yZKJoriuQHi5565WxPCZk7KL2T4NZ07OnNIf3+sJ6kjSpseZLfy0MElkmXfeVpi6K1h0MckGBhYFNdZ8VIoQstSdA9xbaaCMCslgt0Efc9nrMwwRzEFZyEWF5sxa4JTDoyF6IMNitCdcKMnwXfU3xPxLLS0xbnlJzDlSZ8c4BVsiyJMZBCfIXMrH4W7sDQOGJ4MkldPnG67fRLh2cb9vazCXezZCpRunrLA3mB04mvuR0IAtlldVNetL8c8ih6jWDmbUueFTX52sDYfqGBUne2RqceJUk1a12rn7eMeg2CiCBy/5EeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XFlPv2mWs76tEefINrtQwX5+05zUmAsNwmW5smJC2aM=;
 b=jCrhcfnzqyqQdXPFnl0kPMtWs6/K/V0JZyRJ3h0d7rlOUl+2RbrDRqmWoihBHUlu+kLDS138OQDsd5hCrb/aNFv61qfjmiFWTjWCdQCm5wGJPAi98YV8W6zaJL90sYq2aRYcvDjLet9YJ3VYUxDbU5abS/adS2zGUqg7O/Oi7C0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21) by DS7PR12MB6069.namprd12.prod.outlook.com
 (2603:10b6:8:9f::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:19:57 +0000
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1]) by IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 18:19:57 +0000
Message-ID: <b2f258fa-11d0-4e20-a04b-789f1282d10b@amd.com>
Date: Mon, 14 Dec 2026 10:19:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 4/5] ionic: fix ethtool coalesce updates racing a
 reset
To: netdev-bot+sashiko@kernel.org
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, eric.joyner@amd.com, abhijit.gangurde@amd.com,
 allen.hubbe@amd.com, nikhil.rao@amd.com
References: <20261204-b4-pr60-v2-4-9e0b5408a68e@amd.com>
 <179651196781.3148.9629649457918353005@kernel.org>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <179651196781.3148.9629649457918353005@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0175.namprd05.prod.outlook.com
 (2603:10b6:a03:339::30) To IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB292992:EE_|DS7PR12MB6069:EE_
X-MS-Office365-Filtering-Correlation-Id: 91101549-ce91-4027-8200-08df5a0edb98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261022115727099003|261021130227099003|261022113327099003|261022105027099003|261021135927099003|261026140227099003|261021133027099003|261026135527099003|261021121427099003|261026121527099003|261026130827099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|5023799004|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	bjCUjvo7SQ4CliQPHxqau1Cbr+5ywJKoxc57ffmBgdLfIPlJfx+qDxKM+/ZQVeVGEKVAZRaJtn+nxrr0qgtip5/KhbfFiPUANaXzhnM5odGo19mqcP/HYLaNExdLAhqSMKNzqutpuHSipNdEzaknkSNaerWVcB/mLdlzqnPvrsgqlUbP4EYlKL+OW15EqxU3liD/rPKhVgOT8gMPTni166sIfrPVqT8ln10pPhQ2C+mGWxwJN+jgT/x2pJKWrN629WHoS/io0AyeAFsvfL55o7mfQgofkIP3A2bpfEirUm8nGU6r88RTtRgraPTQH4FMwqxpk0kiYEyQaVlJRoNiLn6g8MUM5ENJwhGLV3msClUZJFsKJySeu0sKuSjVPbeOxcOYY5dIIFlVV7bJi4rpKJBiZll54wtabaKDUjGd+OmfG9fmMSeWBZbdnqXVYxJISdTjnW6CFblW0T4AgIxXGs+aKFvb3guIToIYxnLgwEpALOh7Zl1Z+NiThOVdA5fILR2J7m/CNDJRf5Wr3I+t77CUylafDnAk9rr0WmkdeyKX/pVNctrZ8t1kv7vcJNQxmDzFfkNgXG6uRzugpu8WwmSA/qkGo6qURbHnW6k299AzN1TnXrKNfhynIUKib0TIV+zgTSk7zCQJdXPc+kkXeGT1OLZFaPFHKNk9Y4Wksyo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB292992.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261022115727099003)(261021130227099003)(261022113327099003)(261022105027099003)(261021135927099003)(261026140227099003)(261021133027099003)(261026135527099003)(261021121427099003)(261026121527099003)(261026130827099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(5023799004)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QTMrV1F1dWhleW92b2xzNFQ0Q1Q5bVVTRFptY3F2MG1OTWtrNm5VN2pjSlJ2?=
 =?utf-8?B?dUZQSEU3MnB0OXJ3NXFndkVzVUFwMWNPMmFPWnIrWG1xWjBVRHRqOS8zcU1F?=
 =?utf-8?B?aXdtZFBRVEdXV1dRc0hzc2I1Vk9xYUZRdDJabGt3bU4wdzNlWmZZamg0UG1h?=
 =?utf-8?B?cGYwY1NUem5PejlxYUxlZ2Z0SC9oYXNMRHpUOE05QVVNVUtLWkE0RXNSeFV5?=
 =?utf-8?B?TmJvNEtHSE8xcmpPS1g4ajJaWU9UdEFBOFZkbmpCdnVmYkI5S1FocEJLdkJ1?=
 =?utf-8?B?NlhFdnh6bncyd3hHN0t1eUl0NXR3cFhTM0d0UTliVktORVNmNXZIWllmMEdl?=
 =?utf-8?B?TG1OZnczdlVTcmhuWFlBU25pK2NXRmlOMER3VDYrUXZjZ3h6TTM3WjV0aTc3?=
 =?utf-8?B?VjRkQ0lqRkZyN3NhaUtDUzNkNzUyaEt2RFQ5L0E0bk5kd21MVWFFSEEzd2E2?=
 =?utf-8?B?T1BVamVmRWtYeElTZmJvQ0QyOS9jVGxXemJOay9NRG5TKytBSUFJMitjVmhI?=
 =?utf-8?B?RHAxUFQyZG1Rakt0YmJnL0xQaFo3bUpFWEpqbEhhK2F1bWYwODZQRzdZM3ho?=
 =?utf-8?B?UEFzN3JBOGdscnVuVUZkVElhWkdlSVkzR3pMN05RVDQ5anVadVhjZm0wT0Fs?=
 =?utf-8?B?VDhYVTlHNlQzZWdmSmVNcG1kdmZjaEZJVUdENWNYZUZtN3dIYnE5Q3VNeGlq?=
 =?utf-8?B?dnRUaG8xZFI3RWQvWGZsMnJKeUQ2RUhZT0EwdW9mdmMvaGlNdmNnTmFDaWpL?=
 =?utf-8?B?elIwaXQxOTNLWHRuaEFNRDFmZVV2N1hvanNaVG84NFJES3AwekkyTWtSTjYw?=
 =?utf-8?B?U0hCWmFIbVBaajZVQ0hKaVo4aGlraEJoMUQ4ZjdGV3M1REttYVNYQ0l2SE9B?=
 =?utf-8?B?UFJtWklvRnBlUmV5WU5oRDZTVm9uUEIzbThnc1lmZ1h3Q0xaSUx5YnJQak0y?=
 =?utf-8?B?WnpLR3ZBYjNoclY2UnZRRFVKcXVWRGVWUnVUOWlHd015ZnRMNXlBY0h5bXU0?=
 =?utf-8?B?WTlUY2pOZ1VLelNCZHVla2FKWGFnZjl5MEVpeVBjd2wxTjdqU2thaUZ2M0Fj?=
 =?utf-8?B?cVFzZFJxeEhSNXdRNS81Y2dvSllGL1ZUdlBKSzQvdW00ZUhYWjl4bmZrZkNn?=
 =?utf-8?B?WHRraWE1RkQzM2tLbHhuL0dReWVNTEtvbFR5eTNTS25sN0hpaFVPS2hpSmlM?=
 =?utf-8?B?S1c4M1orQ1pIVUNqbDZ6ZjhVNERkMWRRbklpdGU5YWVEQWpqU3JrSjNBQTM0?=
 =?utf-8?B?S09HRmNnNnRyZWdxU3l6MEUwcGR6N1dQMUFlMThrcEtrQlByaUUzUzB3d3RU?=
 =?utf-8?B?WmV1L2lNbFZMdFNOQ2xweUU5ZHVidDVDY0Q4WmNCYXFMSzdCNmNJN2k1OUVC?=
 =?utf-8?B?RVMzS1BuQTNQdlpHZEFaRnB1c2djSzJSMTlFU3I2U3NuekZsRFEwY0pyblo0?=
 =?utf-8?B?bU56QWRDTjZScERud1dPYnRDSnJmVCs2NEF6MHFuK3RUNFd6aHZza1RJZm81?=
 =?utf-8?B?a0gvSmFhVXNBalNxVVduMUU0Tk81S05KNk5hMVppZmd1NW8wZVJwMjNwbVNP?=
 =?utf-8?B?WEZCZDMyQ0IzcXl1MHMvZEF2TjVOL2dKN2MydmNwYmV6SmVURDFranZqSVNj?=
 =?utf-8?B?bUM5bVl6b25pTWFMYlZ2NFBubHlKaENOb3ZPaC9WK05qa2ZyZSszdlBwSlFn?=
 =?utf-8?B?dHp4cENqTmp5dG0wMkRwNklJckVFaENobU0xVlhmWFpFdHd4K083QWpNVDRR?=
 =?utf-8?B?Z0JReWpyMStObVg5djRmM3d4Q2U3SksvTm9tOFhzY2NPVjZCbnh5OEVFZ3Zs?=
 =?utf-8?B?aG1RcGt5YmdFS3lwbHJlbGlTYzlrMmdnTXRTZWJoaWRxeWs0c3BXV1duM1Y3?=
 =?utf-8?B?SUtYQ2k2OUNQOW9NWUh3QW9VZkQrVWxUV1ViazgwSXJwYVl2dlBOZk5oUkwr?=
 =?utf-8?B?cDNIcngxZ3YwWkpYNllDK3hPV2RFNTNoT3EyRkF0WlpBRW9IV0NnYTdLbXFt?=
 =?utf-8?B?Y0JpelJ4Ty9BanVGOGMxQTV3ajVudENRZ2tkaUxkUnRKZG9td01rZ2tKcVU3?=
 =?utf-8?B?WG5aWDdHbThMY2VYb0xpVFZoUTJEc3lFWGRyL1JrS0ZkdDJIajFuNURKQmpK?=
 =?utf-8?B?VzlhdVRUalF4enVjUFhXSVFjSDdmNmtHQ2VrTkRVVVhHT3E2REk4UFFydG1u?=
 =?utf-8?B?cUljbzg0ZFdCOWNnNDVVS0NQeGdNVERLWWFwdU5COHBodWQ1aTVZYU9kVWdr?=
 =?utf-8?B?a0hoSjVvM3VtQlBkZjRnWklLWnVqYzdLTlF6emFkdkVjL25mdTZvbldwenN5?=
 =?utf-8?B?OU9MOS8rditxc0xhVTRBa0FKTHhlaW4xemMzS0FvcENDTldhQzZaZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91101549-ce91-4027-8200-08df5a0edb98
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB292992.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:19:57.1753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6mNCKy1nBFvi2ZZUJi6Amf5pFNN5mYgB8Hxcavaffdej0euJsjT8JfSzkSceS8oabRG47W9qVnjbl9FRXrto9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6069



On 12/5/2026 3:06 PM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can rx_coal and tx_coal still be computed from a half-rewritten ident
> during a reset? ionic_set_coalesce() reads the ident values and does
> the conversions before it takes the lock:
> 
>          ident = &lif->ionic->ident;
>          if (ident->dev.intr_coal_div == 0) {
>          ...
>          rx_coal = ionic_coal_usec_to_hw(lif->ionic, coalesce->rx_coalesce_usecs);
>          if (!rx_coal && coalesce->rx_coalesce_usecs)
>                  rx_coal = 1;
> 
> During PCI reset recovery, ionic_reset_done()->ionic_setup_one()->
> ionic_identify() rewrites ident. It holds neither rtnl nor queue_lock:
> 
> ionic_identify() {
>          memset(ident, 0, sizeof(*ident));
>          ...
>          err = ionic_dev_cmd_wait(ionic, DEVCMD_TIMEOUT);
>          if (!err) {
>                  sz = min(sizeof(ident->dev), sizeof(idev->dev_cmd_regs->data));
>                  memcpy_fromio(&ident->dev, &idev->dev_cmd_regs->data, sz);
>          }
>          ...
> }
> 
> The firmware-up path does the same through ionic_lif_handle_fw_up()->
> ionic_identify(). ionic_reset_prepare() doesn't call
> netif_device_detach(), so ethtool -C can run during this window.
> Nothing in ionic_set_coalesce() checks IONIC_LIF_F_FW_RESET.
> 
> If ethtool -C reads the zeroed divisor, it returns a spurious -EIO.
> 
> It can also pass the divisor check just before the memset, or read mult
> and div at different points in the rewrite. In both cases
> ionic_coal_usec_to_hw() returns 0:
> 
>          if (!div || !mult)
>                  return 0;
> 
> Any non-zero request is then forced to 1. Under the new lock, that 1 is
> stored in lif->rx_coalesce_hw and lif->tx_coalesce_hw. Then
> ionic_restart_lif()->ionic_txrx_alloc() programs it into every new
> queue.
> 
> The commit message says the restart "can pick up a half-written update"
> and that taking queue_lock for the whole update fixes this. Is that
> fully covered while the inputs are still read outside the lock, from
> state the reset rewrites?
> 
> Would it help to move the conversion under queue_lock and return -EBUSY
> while IONIC_LIF_F_FW_RESET is set, as ionic_set_channels() already
> does?

Agreed, v3 takes queue_lock before reading the identity and fails the 
update with -EBUSY while FW_RESET is set.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch.
> ionic_get_stats() in the same file looks like it has the same
> check-then-use race against the reset paths:

I'll fix it separately since it is not a BAR access.

Thanks,
Nikhil


