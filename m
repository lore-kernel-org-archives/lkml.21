Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798763521;
	b=XTK8wI6vkCdfRWrp8RLuyW/3IMrO/CZiaKGenGFF5a/GIFtL369VvhTIoqJ2j/WwVJ+y
	 VjWtl4pj0VipWR8Pfwp9ftkPA4SZvVJ7/0y1lj9BjXlR4ushEMFznjoTVPzv6u7RXOHfL
	 3rHQJDfQYkmQ1i9z5wTf01rW/hXU4zkQ3QXM3GfH8hqRzLGWHjGTh8bxTJFy3a+Xf3PjB
	 jUGHtdbOZxG8UxfGWPK1AsiK8Vehw21ebp5PjqgCOVFlMFTDwE9lMaY2PZa9FI7zuo/J1
	 Sf9oaBzw9SPPu3523G1Wlrqq4rNQDAsvsL9tyuYSBzwtP08jp2MwKi0LN/NBf04JlfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763521;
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
	bh=LJbHmRY9HJmO7xKy0xTrCgsL4zy35fE7jkHWw8oPDdo=;
	b=3745HbH+YFcBy6c+V8YziQAf0r8TJMCYYLVVM8WXxPjd3eDysaAmgnBpqktefIPAdB8K
	 sUJxQc4IqrbV7qf1golFkemXLElCCRBMhsB+wNse74f5om9AmDY/RV7uGNGDVkixtI+gl
	 D/7WLtb+73YiQ57w4h7c0uEOS2To3X2sgE8o+Dc01Rmjyoa94ZJ+yohxP63BICLvbM6NV
	 +uW92O7y8BsT/AFOhk3HBtrenusluR/yPa5nfNEXMajdKtoYD3wvFCNtYLLUlVZcHf+kN
	 IyUtXsuJxO+ymrKbwOdRDxb2aFEvrg/PIknZnGr8HYPZrOySMyhDWP+HosezTJ/ybcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AIxC5jUI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.35
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010035.outbound.protection.outlook.com [40.93.198.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C853606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C853606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AIxC5jUI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VGQyfzpJyIHsoj0cS0S+/LRL0ZBsl79snx34JqPLmLrWhwgSWli/ptlHRVw86dkphYrNJ6yrpehM7Rv9LueKvo9oMVrs+gUHtCGeqasePPmugdvhQIWvju64A1TLjtRjtsW1fQZygYCfgQsfnsBU1NnnJRV1lg8vDxcA6DVVRgLAMxwjcKYS1ucC5kn4uk9cYsX44pquyKjCZYksbbiSYrILXqzrJWxXeiZmIaXKsz3y2veIZnu4sMgM3maSlE4jzSmYMgGg/CdIXi2KKe+m9VvGv6kSjVsgdQTP2tTK08H2ZWO2AjXgJHxdbfcjFEiJ7dOXwWxS+vX/Kug8MQ/nxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJbHmRY9HJmO7xKy0xTrCgsL4zy35fE7jkHWw8oPDdo=;
 b=GjTRF+Ga7Ducd4DiaNIllje7BF7wHD21NCk8BuJvbOsZ/ls9ZOADSHgYdr6Hf7BwKtq032c4zz4y0Jag3ySNtFqpYcNdHAiIWWl+C5+Zo38yr7RaMfVao+LnWxmIfmRFadMHuR/inMtFTSGdMDBWbKaJwgTV2EmJaAoXeEzxV6aKAjAzs0JeA6PYB+/ZqgsZ9+Tb82DqiCCO5qFKXXc5kmvAv9H60xHAgNjpAkScndXozZbKgUciXVblb11yG7HoOs8+bYPmJgIT7G2gaDPwvFesOVfVomWi2j3iSLBY7Av5ZijNyxXPhF13n5XrpFLw++t48Qh4YxEkc2goaFGvSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJbHmRY9HJmO7xKy0xTrCgsL4zy35fE7jkHWw8oPDdo=;
 b=AIxC5jUI+frOI97drXDaC9UVICuVC1LaCjknsvTWFrjoItf8Fq/YBCa+ly20vTOvyAqIxKPfYHBW5hm6JkuaOAX2gPFyTc7uSH0h5QDaiUL7lq0oiYcCyxPBE9M4pPH+R1jkN2EfCd/ksHQ1gdrSxl4D9Pk4qLEDHHtvGSCwlgQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20) by CH2PR12MB4278.namprd12.prod.outlook.com
 (2603:10b6:610:ab::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 00:31:56 +0000
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4]) by FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4%4]) with mapi id 15.21.0779.008; Fri, 1 Jan 2027
 00:31:55 +0000
Message-ID: <a3d82939-2be2-4f47-820b-941690d6fb61@amd.com>
Date: Thu, 31 Dec 2026 16:31:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 03/11] x86/sev: Implement backup CA
To: x86@kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>,
 Tom Lendacky <thomas.lendacky@amd.com>, ardb@kernel.org
References: <cover.1798253969.git.huibo.wang@amd.com>
 <9c9c334812f97f7983b54e6c54b3b1594cb3e9b3.1798253969.git.huibo.wang@amd.com>
Content-Language: en-US
From: Melody Wang <huibo.wang@amd.com>
In-Reply-To: <9c9c334812f97f7983b54e6c54b3b1594cb3e9b3.1798253969.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::31) To FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20)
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
X-MS-TrafficTypeDiagnostic: FT1PR12MB155092:EE_|CH2PR12MB4278:EE_
X-MS-Office365-Filtering-Correlation-Id: c232600c-6d3d-43ab-f69f-08df679ea36d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|18002099003|22082099003|261022105027099003|261102123227099003|10067099003|261021135927099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	VrHJ/8z7IIjSf9Ju+a60JXn1DTqg2I/JMdpNzeYFgnEat3PjPQnL2UXUYMzcqUF/DfMgQ5hfL9XWO0goUmVV6nwQlnMAPOTgI6stgcgKDoVkqw57enens0nHH9G1SDlpsfw5NXXVwjH40Fcldqy6BJYG5H5IZfq8bYflLW04aS/9gJ6XQe4Z1Qki+6BN1OXR+NiGUqWFH/zHsudJE4r9j34s70LwAPUu1OmpyeMokv3azyKu48XFRKGlq8y2Wgh/tIV8alf946ZgkzLBbgh3yZxWn/Atpev5LpcrFSpGaX+a5M0OetvJNTa8iR48WYGcZFkNJ53RaRvBJ0R7v07Jm8rt2CcEa7CC39TasSbv44i7OUQnkvHMMpdR8p1YfMHaMPUzzs0++jD+RoWGPO5pXJdhKPLAg6YesfLr0cB/DyFnsLj+10szShdBNKRE63V3Ly2jT01gmmx3KJ+gtoi0JLkgzJEb2ftKkoWZq+/9v9JY4Oixg8EETIKeCxMxQfKm3yVu5y+/ol23pKrsF3ITv1IfeI5+Tfa5EUO7rTRwMKwsDAGg9wgVvycEjeoJRn+n1ALjzBrX2s3VGSLnX6w1OMIas6qoGEAWbQJTO6+as+ORG2g+4q2r/ILh8U4nyR74LfflWM6hud20ety3Mj3qKRDToAN19dAYoN5vZexYM0A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB155092.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(10067099003)(261021135927099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enFneXVKejFTNy8zdGczODFsOVlTWFdWcWlLWkllcXlWekN2VmFKYVVRYlhD?=
 =?utf-8?B?MU9GNWYyTmpSZnVMWGhsbjhDd1JVU3JDUjAyWEdrYWo2Y2JRT1dHQjg2dFZl?=
 =?utf-8?B?SUYwSkN1U1ZIMTgyVUhNNHFmdlBVL0s5VitLRXJxd0dCZ283bGcxcWlDUEhW?=
 =?utf-8?B?cGg1Vm5nVUsvK1dkSEdieFV6b0xOeGpwTmN4NkM0MWJ1MExiMGtMOXYva3ZT?=
 =?utf-8?B?ZnAycHJ3SWRHL2NHOTFNaGhjVm0wUG1zVjFxNVZpZnhZUU9KOWJFbFFPeDBk?=
 =?utf-8?B?R25XZ0V6SklNb1VXeldVMFB1NDZ4T3ZaSGtaTUVOaGMvS2NMOW1pcGpBMElH?=
 =?utf-8?B?VWVXcSt1TWJoS1g0TUNLQnF4cXpMVGF2c2dwUERXZk5INklWMnZhZHFqMXVj?=
 =?utf-8?B?MHRpbE9MYVJNQzBkbVJCMGhQNW4xbHNieWFZUWJVR0ltS2t0akVwMzFYRmVH?=
 =?utf-8?B?OVNpQlk4SUQ5a3IrNzl5OFlGem1nWTJ0OEV1aTdnNkloaDJhZksxTWhCdTRW?=
 =?utf-8?B?azJKRGpNSnVPQkVSdC9qd0hMOHd0OG9KRXg2Y2cyTUFhZEtUbHRTUmw2Tnkz?=
 =?utf-8?B?ZnoxMHV5NDRUVThpKzhDckZ4UlhnZ21rUld2VUZsai8yUkp1TUNqRjY5Q0VF?=
 =?utf-8?B?d0ZOLzdwMXNmUllacllrSzNqdU5BYnZzWkNKS0lBUTJvdUcyZHl2NVMzOWY4?=
 =?utf-8?B?ejljdGgycFNpSFNFRmV4VXpzVmpMQk9BQ1M5bi92aWF3ZE1YNVI3VVc3N083?=
 =?utf-8?B?cmQ5OGhPTnV2d1dNRkl3MDA5N1VYQ3NWYnN5K21pWXFrcmtBYUlSTXBqZStV?=
 =?utf-8?B?dUJJaHNrZlhLbGU0Y2ZleWtvUVRFVk1SWjJkampQUDJVbFJWRFJWWWZEeUxk?=
 =?utf-8?B?VTh6dEVsK2NQVnVCbWl6b2h6UmFQbzZLT0hpN2o3Q29Wc3FGdnFsSi96WWk4?=
 =?utf-8?B?Y0tpbWFaYVlTUUJUSTVsR0xSOXpLNnQvelpwRDBRSk9yNHZxdFZFbVJzOXI5?=
 =?utf-8?B?ZVBrV3lNeEdtcFdMMW5DT2JXSUhBMjBKZ002U0Y1aWFnNk45VVVtemFvUjI5?=
 =?utf-8?B?blEwK0ZxTklMUkp4NjdkZlFWa2xtVHFkT1pXRHNmc0VwZHZ5SjlRY09yWWlF?=
 =?utf-8?B?Y0IxcDlMOXVUMVVhTG9oWUdTRGdyRDlYVXVCbk5YbGVqSTQrVzZidkNnRnRS?=
 =?utf-8?B?RnZIUTREZzZGRXJTSVMwQm5aeG5WeW9Cc3ZaL0VzYXQzUXdnS2lxbjZxU3Bq?=
 =?utf-8?B?NWV1cHkza0FnSmJpTmZrWmFzaW5jYWVXMnJ6MmZEbjNpN0JldkhYSjRxV0xF?=
 =?utf-8?B?Y08xVWI2Ym1yL3JmQUhOYzhLT0dTYVFlbHp4ZTV6S2N2Sm9DMDQ0ZnlUeE9K?=
 =?utf-8?B?UkRqWmsrY1ZTOVJWUnNBeXhFdDZlZUU2MDgzQzY1SGpDZ1FKYXBiU3lhejJx?=
 =?utf-8?B?bEEzLzVpQ3FXNW5PZ21HdTVNYm40WUFLZmIxYk5tSFRhVHBSYldHUjNERHRv?=
 =?utf-8?B?UThnYytRdi9Sa2F4eTVuQlc0MXBhc0g2WVdtRFBJMkxMcnZxQjNjb2RrMlZU?=
 =?utf-8?B?V2U4SGFiOHdMNVhmMDc5VHgwTktYaWdGamw1RnpBVFNhenNRWTVxTFdRbGpP?=
 =?utf-8?B?dTRDY2ZYNjJTb1dBYVZid21CckxIZ0tMdDJ1MlNobDJGMVBlMERsQVExN1hZ?=
 =?utf-8?B?c0VENFB3d3dYNWRqSmhwaFNxaFIwbStQVmJsRFBSRWhPeXVNaWJhMEx6VlZG?=
 =?utf-8?B?LzJ5Rnd4RE5IYXNyUFRyWENaWnR6S1luT1BHejliUm9vZW9xTEZXQVZhenNv?=
 =?utf-8?B?SnlkMFpEWkhUdXlJaEYzOUxTUDk5aE1tejBndGhiSDFoOGd6TFpsTmFWbzNi?=
 =?utf-8?B?RS93ODlCZnRlWk43d2ZIeWNaWWNSeDJDWVAwWjFORXhsWS9JeGJrQmU0Qzc4?=
 =?utf-8?B?MGNNVVYrMDhmajZUTXY5bVdYU3NqR0NXZUFhRTgyMjIvWkZaQTF4akZNTDFO?=
 =?utf-8?B?bUpRdjU5S2VEYXhPK0hGYmhxdVk3Vi8wY1h6RXlMNzNqaGtaK0oyVHpCaElT?=
 =?utf-8?B?UDZYZXFjSWxxUEhHeFdsUlRPTFozZUluRjJTZFphelJOUkp0OEpIbmxPZkFw?=
 =?utf-8?B?Z2NCd3R5WURpY1MyOW9Hck5RVWVNNmdsVGUxNWo0WVlLMkpSNERoV3NoMWp6?=
 =?utf-8?B?dGJ2dWE3Mm9Ic1pkcE90ZEZtU0ZMT2ZLQmpEU1pCSXNVSkUzVk9Xd1hOK0Zq?=
 =?utf-8?B?UWRsNmVxTytWVUUyNFlrWHNCZVpJTFZoY0lQY0FTV1A1K0E5Mm1WbC9yVjVs?=
 =?utf-8?Q?j+2d0RRkvtV4fLWPNo?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c232600c-6d3d-43ab-f69f-08df679ea36d
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB155092.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 00:31:55.5689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1r+/k32CXFkTzHsKECDoRe2CUqVupSb+8ehjZ1nH3+tUepsacgPvHwiNvnSPM3TcdvS8rmxPIWVNb6n0sVwdEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4278

Hi,

On 12/25/26 7:33 PM, Melody Wang wrote:
>   /* #VC handler runtime per-CPU data */
> diff --git a/arch/x86/coco/sev/noinstr.c b/arch/x86/coco/sev/noinstr.c
> index fb178ee1e60a..861261d89e9f 100644
> --- a/arch/x86/coco/sev/noinstr.c
> +++ b/arch/x86/coco/sev/noinstr.c
> @@ -215,6 +215,24 @@ noinstr struct svsm_ca *__svsm_get_caa(struct caa_state *state)
>   
>   	if (unlikely(data->ca_active)) {
>   		/* CA is already in use - save its contents */
> +		if (unlikely(READ_ONCE(data->backup_ca_active))) {
> +			/*
> +			 * Backup-CA is also already in use. There is no way
> +			 * to continue here so just kill the machine.
> +			 */
> +			data->ca_active        = false;
> +			data->backup_ca_active = false;
> +
> +			instrumentation_begin();
> +			panic("CA and backup CA already in use. Giving up");
> +			instrumentation_end();
> +		}

Here Sashiko complained:

"Does clearing only ca_active and backup_ca_active before panic() leave
the GHCB flags set and trigger a recursive panic()?
do_svsm_perform_call_protocol() holds both a CA and a GHCB at the same
time, so two nested SVSM calls set all four active and backup flags:
do_svsm_perform_call_protocol()     /* ca_active, ghcb_active = true */
   <NMI>
     do_svsm_perform_call_protocol() /* backup_ca/ghcb_active = true */
       <nested SVSM call>
         __svsm_get_caa()
           ca_active = backup_ca_active = false
           panic("CA and backup CA...")
             vpanic()                /* oops_in_progress = 1 */
               pr_emerg() -> #VC -> __sev_get_ghcb()
                 panic("... GHCB and Backup GHCB...")  <-- recursive panic
Because panic_cpu is already this CPU, the nested vpanic() overwrites
the static panic buffer and raises oops_in_progress to 2, skipping
dump_stack().  If hit in native_stop_other_cpus() after stopping_cpu is
claimed, the nested call returns without stopping other CPUs.
Symmetrically, __sev_get_ghcb() clears only the GHCB flags before
panic(), leaving the CA flags set for SVSM calls during panic (such as
IPIs in commit "x86/apic: Add an SVSM APIC driver").  Both panic paths
should clear both GHCB and CA active flags before calling panic()."


> +		/* Mark backup_ca active before writing to it */
> +		WRITE_ONCE(data->backup_ca_active, true);
> +
> +		state->caa = &data->backup_ca;
> +
>   		/* Backup CAA content */
>   		*state->caa = *caa;
>   	} else {
> @@ -242,6 +260,7 @@ noinstr void __svsm_put_caa(struct caa_state *state)
>   		/* Restore CAA from backup */
>   		*caa = *state->caa;
>   
> +		WRITE_ONCE(data->backup_ca_active, false);
>   		state->caa = NULL;
>   	} else {
>   		data->ca_active = false;

And here Sashiko complained:

"Can the compiler reorder the CA struct copies across the
WRITE_ONCE(data->backup_ca_active, ...) updates without a barrier()?
WRITE_ONCE() only orders against other volatile accesses, not ordinary
copies.  If the compiler reorders *state->caa = *caa before setting
backup_ca_active, or clears backup_ca_active before *caa = *state->caa
finishes, a nested SVSM call in that window sees backup_ca_active false.
Instead of panicking, that nested call overwrites data->backup_ca
mid-save or mid-restore and silently corrupts the interrupted caller's
CA.  Adding barrier() after setting backup_ca_active and before clearing
it prevents this reordering.
Separately, the panic-path clears of ca_active and backup_ca_active, as
well as the other accesses to ca_active in __svsm_get_caa() and
__svsm_put_caa(), use plain loads and stores instead of READ_ONCE() and
WRITE_ONCE()."


Both of these are based on when a second NMI can get recognized before a 
previous NMI has been fully handled. And during that scenario, a nesting 
of SVSM calls can happen. That second part I don't see completely yet - 
it could be the LLM is halluciating.

Native x86 cannot control this but perhaps when an SVSM is involved, the
architecture could be tweaked to avoid nested NMIs from happening by, 
for example, allowing the guest to signal to the SVSM that the handling
of current NMI has been finished. Only then will the SVSM inject a new
one and otherwise hold it pending.

In any case, this is something for my TODO to figure out fully.

-- 
Thanks,
Melody

