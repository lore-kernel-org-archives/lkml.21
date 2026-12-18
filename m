Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632211;
	b=CuOekpYhrxwFV0qrSivYoz+0wXlC0ZlETAnS2ADjhf7NCWI3ORsZUE2QPYethnZpXhKM
	 8zb77Aw+TQ8cTjJx0hgQ+DMRhzoHXDWxwVAVrGd0yyMuRF+yKucNz7AXVmV7CC+DsAIt0
	 2b0WwmFc9/OomnquNouB7Ooj+Opea5Y+6zD9ibMAVKaKGaIHGaydbELEDxstZEKWKEQY7
	 nu+ZcWzYvuGHrP6hQ1yuOahmJR7c4hIZbwiix8ZstXketaA4nNUMOps+yS0sdCMLAZ/j0
	 iwS2cOSzaF0Lo6uc01Kr1GPwJ8h6Mxsqv/DfvclNmuFP0n+p8CxVqUeAZr5osqWxmew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632211;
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
	bh=YLcv1jM7HmxAMZTuLFKT5b48vhDlsVeHHLWQ/PImobA=;
	b=zbKSJD061VkvcVJOUqLwkXn4jGL1Op5Zn+GOF4QgDKKJoJW9lFvxNfzYDDoHPMkhmoN0
	 SdVGDOZ8IUbNX0Jxt6GpFdU9ZnVS+k8Zd/vdr2ZvPwfdL8IC6bhG/shzksmApPYxvWKAn
	 VbpqC3B8P+gVvqMwn6254BxigFsHafNfT534hGugcGsIqN5nf5udxzjwdeoZK3BEEPZ56
	 04JPRKZUaJ9yoBfJRdg2efmSShvgLHQqs7I4nmObc/gA8FhXKLpOAWUbgmiA92pILqyg6
	 Th0XhPYzyTl/FmZKcCQoO5uXqQBspsnbbcECg+L4pxf2waDbi6Eu36lFYNCsADytMNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="N/fJNsom";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.70
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011070.outbound.protection.outlook.com [40.107.208.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90351606A32D;
	Fri, 18 Dec 2026 22:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90351606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N/fJNsom
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HzrboJRhVCuHmrRsxY7xJODY982a8KEv+YPQksNS/1geM7kkPoJeq6/uUBmzkgYHqlYkH7ppD71yXF1maQDCRCN0E0uNBOpYtTTEcAOInOmVtizb4Et86XcIY14lujr0YsRqZuPqu/n8H1g74AxWYB7N+NBrUsMIDpTHqDkK6mRuYVduoikPg7GkfdNQ6NetU47YMGq5P/rOXLHnF/WghBF/WXfcFoKBDsFUH/NMw0G0gxiOLto7W9qbi8W7v4Gu8+7Qe9pesmycGUt9s6soHQPWmgdIh0W0Mg3Uw5D9rk4mO0e9zlsnv98TwNXYpQDEF5dwg/1mKB9mXQDZVgK+mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YLcv1jM7HmxAMZTuLFKT5b48vhDlsVeHHLWQ/PImobA=;
 b=ku60YsWI0GmjAdQDIZFgfnZl0AUXL9prGd09pb1gDG4rBm2re5miZMnOhKJNYK38KvvB4C9D75Lg9PZ0AWU0F2Durvq/yFkw7oZ4yF1+z0cggjNlOxnZudEZDLoAB9f1LrxAGg3J+pDkd5Adq/bVowYSw6knju7D87Cf5AvH5e8ijZTADzXzsvUzRlVKCf2CMGR14yxrkjN+W1liXeQDvwFueRheQsMw2IGRGFSZTvITH5kFO4UniQA8KtRMkXC5RRBJOBjWO51ZasTVTaY64c24Q/14NYDV/SDXu8w/AfreR/VyxTzpgoerUcxPdQPM2QGC49SfYs/DAynsjt0v+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YLcv1jM7HmxAMZTuLFKT5b48vhDlsVeHHLWQ/PImobA=;
 b=N/fJNsomKgD8FMpuanxSJfKiRZaEsEUBQXuWmzg05mtZ+asobBv3XaquqwsjSD/sN+f8q0WDXrLuIn5130mxz9QLUjXo02yjN0T7S3mEbs6ZQi3/Yr3LcnAe/8iTosnF3xKvaS9ptDLTpIoW4Z9lZipkCq5F5hOPhhovdEFkuKg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SJ2PR12MB8717.namprd12.prod.outlook.com (2603:10b6:a03:53d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 22:16:43 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 22:16:43 +0000
Message-ID: <f7806eed-97a0-4889-b4bd-67259ed799db@amd.com>
Date: Fri, 18 Dec 2026 16:16:39 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 18/20] fs/resctrl: Control visibility of
 global_enable_per_cpu group files
To: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com,
 ewanhai-oc@zhaoxin.com, nikunj@amd.com,
 ricardo.neri-calderon@linux.intel.com, ashish.kalra@amd.com,
 peterz@infradead.org, thomas.lendacky@amd.com, superm1@kernel.org,
 kim.phillips@amd.com, prsampat@amd.com, prathyushi.nangia@amd.com,
 darwi@linutronix.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 eranian@google.com, peternewman@google.com
References: <cover.1797449633.git.babu.moger@amd.com>
 <b82d2e1592da52e3cbaa09427d7b545c4b36e7e7.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <b82d2e1592da52e3cbaa09427d7b545c4b36e7e7.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR11CA0170.namprd11.prod.outlook.com
 (2603:10b6:806:1bb::25) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SJ2PR12MB8717:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e7fe974-aba8-4ac1-2ec7-08df5d5498f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|366016|56012099006|11063799006|5023799004|4143699003|6133799003|261009223027099003|261102123227099003|18002099003|22082099003|260925021311599003|260925021911599003|261026121527099003|261026140227099003|261028144727099003|260925022911599003|261022105027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	W12iBfFq8d4hH6/zZ3Bn1/1KvcWxA1xo7AgDNlWBX/OElMhY097KyTUBY8FYMYLky8GHpx/Kw1/q0DpzEaIwPPiMrxKAXKjOxSbr2N4yy9pSCcw78L98jYq3DNBNOw0aVQbpI6BDB6+rHUeYkLXfrgiKkyzG2Y+UpX/8WAbhJ0J2sOk6W3kuxYPk0qC5vd7p+5U3iJiAIndnXFhmjXbBkBUGumUNQkHtKrb9vIBwws48Mck/4D2IQ1ZC2evcCtjsa65T3AX/iPjizy4k35nNR5PmlW5Tsdr9fDXCxsoROBlvUOfp1cEOd2bw5YfyukQz+ckzMhPI2tm9uzQVIOBSd13YmBEtwxIOiDWSI0jj+kiWlwp2rU/1CUaGsuY9lwKJOZenBu5SoUjtaGNgDaZA8n0PfokKUHd8vBNjH4RJrS49ibd9v/hIMMnwTANQK9Np+KIuLllbZoaWOOXrUTOAXMYvHHVU04SFLrzzn2BrycwrmObWnBhfNudoRjGVbolIq5RjRXUaQ6k1szIoz/z6Ffvi2vPwZP0AtrLyd8OfvqCu5lKoatXbRaHNq5PVtVoJM2LDm6bh1uwL9mP0ryy1GAaCBpnGxPdQGiwIn/sdH/U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(261026121527099003)(261026140227099003)(261028144727099003)(260925022911599003)(261022105027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WEhJSlI2SXZ0QUVTY2VkUCtxTWtrcEFLeDdEZEg3a0IzRFlDZmdsd1pwVjZs?=
 =?utf-8?B?ejNvYmVycS8wKytRaUdjQTB1TnNMZ054U2liUTJUSlVpc3kzUWxTOG9uNTFZ?=
 =?utf-8?B?R2NFKythRERNeDJuRHFTL2hlZkJabEdlREVBbERnWlo2cEZld0Y4K01wZFh3?=
 =?utf-8?B?MW0vUURLUEFKOWp0TzVMK1Y0U2h2V3hvUFBtUFBhYVAyTUFjOUpYMXBJVVc1?=
 =?utf-8?B?VlBxclQ5V0UyM2VmL0VvdS8vUjR2SUYzb0FRK095OVI0dGEvV0pPZXNVMTdt?=
 =?utf-8?B?R3hZanFERmo5SXVYckhNcVRtQzV3MFRYR3JiLzZGUUdZRHpZVEdpa2RIaThG?=
 =?utf-8?B?WHp5aXpqQzVSK1d5SmJzMk5Ub0liSVZaZjlrRWwvQ2pKYVUyWXkzRnJ5VkJB?=
 =?utf-8?B?QjF4RUJwTHB4Y3g4eW11Ly9tMk1oYUNVUEE4c3hpTmtDRXY3RjZkdXhUa21q?=
 =?utf-8?B?OTc1ZjUvb0h3QjIzSXI3cTltWlhBN1ozTnJQZlZvWjRxQW9tdDVua2VHMnJM?=
 =?utf-8?B?ckd2ZFhPUGplVVFibExzTFhTeTdVaEIxTVdOS0UvRmR3MFpTY0g4K0hvd3d5?=
 =?utf-8?B?WVNON2s3ZVQ5Zjl4WXZ3V3dXNVYyZDFXN1lQTjFwcTlLcFg5MzFkbDRaTno1?=
 =?utf-8?B?NVR3N3lWZWU1ZzZNOHRVOEF5L2hvL3BwR1FRMWFydGM3bmtjdWNNMU41V0Uw?=
 =?utf-8?B?b0JLWVQ2RVhaSnFKWFkyZk5zRnErb2VLUUZXaUY5TjFnRjNVMjJ4QUs1RnNC?=
 =?utf-8?B?SWVLSWx4WjlZR0ZrV3VCZmpzOGs4d1doaTlTMTRpNHJwQjVNQzB6M3ZJRzNo?=
 =?utf-8?B?MEhSUTJrNE9iRVh5aU54T1hmUldXNkhCM3BUZFpDMksyaDZrRFB5cUF6V2xx?=
 =?utf-8?B?V1NuUGpzNkFDYzRJQ1E5bHhVTHBtbjM5b2VWTUpiQmxLRkc4cWdMTHY0OEYv?=
 =?utf-8?B?U2hBVkhFQjFqSTRyVVJzb0lRdzNLVS9qWGlTZ3JkZExOTW5KN1IvYVAwbDZF?=
 =?utf-8?B?V05XZFhPZ1NkN05PZ1hGK2RIRCt2ODRtanhzWHk3UGxwTXBOWHpmdC9leE8r?=
 =?utf-8?B?YmJZb3Ezdk5mY0cvTmdEcUR6U1FWRG1iQ25Ya2c2WlFkakJrNytwU0QzVHZ1?=
 =?utf-8?B?VnpKS2kyWHpCRUNnYjdLR251by9HYUwzdGZ1bUxHdURlamI1NU4wamNqdm93?=
 =?utf-8?B?dXNOaWg0TnFQYkR2Vnkrbjh1YXJ1R0U1WktpRXhhdEhWNTAzOHlBaG9NdVNn?=
 =?utf-8?B?VFNOb0dPNmdCYmpBTmd4bytDb0htNEdLcjFLbmtzcTRMZ2dVbE9EZDA2ZTY0?=
 =?utf-8?B?M0RPSFZHa3RsanZDZHpSRHVuKy9vMGwwWGNiMXhYNkE5NWwrMmk5dHNLQUJy?=
 =?utf-8?B?NXloMDd1dURIOHRWT1NldCsvT0F5N3BqZVVUTjhkeTNpMm9rSW1QeHB3WGJk?=
 =?utf-8?B?MlozVWVCREplQ2FieHlnVWVZM0thTU5zS1dZNy9KMU00S2JaWjRoZUJ0RVdj?=
 =?utf-8?B?cGN2Sk1NdVdKRnFQVkNMZVpkZzgxYjhScy9mKzVlRTlBeXczamE5YldVYk5K?=
 =?utf-8?B?WkNEOWVnOVVQSGVRR0h0YVlpeVZnSG5wQXdNd3ZiRUVjOHJEWCszcFEvYTR0?=
 =?utf-8?B?cmh4Zk1SaFB6SStVN3ZUdVhya2xxU29NWEM0MytTY25oWDB6eTFESDF0cnI4?=
 =?utf-8?B?SVFkQW5zdFNhdjZkTC9QRWdpMHZYMjd0TE1UTm0vSFdaQWR2Ui9KK2JzTTF5?=
 =?utf-8?B?bWJJNEhKdEQrSVFHek1BRzF3SzZNeWlKNEhIbHVIVGVOZ1AyeGE0S2FnUGkr?=
 =?utf-8?B?SHNMSU9ETG9KQi9nblRyNE9WeG9wVE1pNVRPWndnY05BbEhNaVZvWGJBQ1Jj?=
 =?utf-8?B?K1Uza0lBdmQ0UEVtdlNOd3BlTmVPZi8zMHN0SXZvWHAxckFNVGxHQ3NKVE5h?=
 =?utf-8?B?SmpzKzUzWCtpanRaREg2RHVrVU1nM1NTcWtBNkYwNE90MjRPemVDaENENEVB?=
 =?utf-8?B?M3U5L2V6aDJOZWZVZEM3Mm8xYVhDaGdDWUlienJOamx0M29MSkRqMms0WnNM?=
 =?utf-8?B?QjVuV2wxUzZ1N0NnVlYwendYb29vbGk5SUU5clpUOHpPS2NEVXBERTdpdzVr?=
 =?utf-8?B?SUh6a3VmZ2NTSEw4VjdXdFI5Q2pabGNhc1RvUHdieU5CRnBuK1JkN3JmNUlu?=
 =?utf-8?B?b1Fjczc2VFk0U0N5VHZsNGdPM0o5MW1LSGl2bTRMSUM5d0grT1gwaExDWVJu?=
 =?utf-8?B?R1pnVmRkV2hNR050SWxuWE9jd3JncldKOWxYWlQ4VHFQWUVLcWxlaitQanYy?=
 =?utf-8?Q?LYe4HKnHOtaY31wVA7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e7fe974-aba8-4ac1-2ec7-08df5d5498f4
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:16:43.6487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9685JwT/4gJ5JwY5Xz7IG4aHmwiQVVLbdu4Nb8ZIbWVcBZL0xpSWaJkHu52qhzR2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8717



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The kmode_cpus and kmode_cpus_list files are specific to the
> global_enable_per_cpu kernel mode. User space uses them to enable and
> disable the mode per-CPU. A resource group can be assigned to the
> global_enable_per_cpu kernel mode only after it is created, via a separate
> resctrl file, so the files are created in a hidden state when an rdtgroup
> is created.
> 
> Introduce rdtgroup_kmode_global_files_show() to control the visibility of
> these files for individual resource groups. Show the files only for the
> group backing the active global_enable_per_cpu kernel mode and hide them
> for all other groups.
> 
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rename the helper to rdtgroup_kmode_global_files_show() to match
>      its struct rdtgroup parameter and fix the function comment.
>      Add context to the changelog on why the files are specific to the
>      global_enable_per_cpu kernel mode and why they are created hidden.
>      Use "global_enable_per_cpu" instead of "global per-CPU" in the
>      subject and changelog.
> 
> v7: Updated the prototype rdtgroup_kmode_global_files_show().
>      Moved the patch after both rdtgroup_kmode_global_activate() and
>      rdtgroup_kmode_global_deactivate() is Introduced, so the change is
>      symmetrical.
>      Updated the changelog.
> 
> v6: Helper named for the global per-CPU files instead of unhiding every
>      hidden file on the group.
>      https://lore.kernel.org/lkml/34aa4824-810b-4c81-8188-f2f37e1dc277@intel.com/
> ---
>   fs/resctrl/rdtgroup.c | 20 ++++++++++++++++++++
>   1 file changed, 20 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index e2c9b38f9bb3..b1918bf6beec 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1169,6 +1169,24 @@ static int resctrl_kernel_mode_show(struct kernfs_open_file *of,
>   	return 0;
>   }
>   
> +/* Show or hide kmode_cpus and kmode_cpus_list on @rdtgrp. */
> +static void rdtgroup_kmode_global_files_show(struct rdtgroup *rdtgrp, bool show)
> +{
> +	struct kernfs_node *kn_file;
> +
> +	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus");
> +	if (kn_file) {
> +		kernfs_show(kn_file, show);
> +		kernfs_put(kn_file);
> +	}
> +
> +	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus_list");
> +	if (kn_file) {
> +		kernfs_show(kn_file, show);
> +		kernfs_put(kn_file);
> +	}
> +}
> +
>   /*
>    * resctrl_kmode_global_online_cpu() - Enable kernel mode on @cpu
>    * @cpu: CPU that has just been brought online
> @@ -1227,6 +1245,7 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
>   
>   	resctrl_reset_kmode_global(cpu_online_mask);
>   	cpumask_clear(&resctrl_kmode.cpu_mask);
> +	rdtgroup_kmode_global_files_show(rdtgrp, false);
>   
>   	resctrl_kmode.active = RESCTRL_INHERIT_USER;
>   	resctrl_kmode.rdtgrp = &rdtgroup_default;
> @@ -1255,6 +1274,7 @@ static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
>   
>   	cpumask_copy(&resctrl_kmode.cpu_mask, cpu_online_mask);
>   	resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask, rdtgrp, true);
> +	rdtgroup_kmode_global_files_show(rdtgrp, true);
>   }
>   
>   static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)

Sashiko reported:

https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=18

commit bc0dc0c33db1969ee6c8b178f67f3b5acc5ef9bf
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Control visibility of global_enable_per_cpu group files

This commit adds rdtgroup_kmode_global_files_show() to unhide the
kmode_cpus and kmode_cpus_list files when a resource group is activated
for global_enable_per_cpu kernel mode, and hide them again when that
mode is deactivated.

 > diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
 > index e2c9b38f9bb3a..b1918bf6beecc 100644
 > --- a/fs/resctrl/rdtgroup.c
 > +++ b/fs/resctrl/rdtgroup.c
 > @@ -1169,6 +1169,24 @@ static int resctrl_kernel_mode_show(struct 
kernfs_open_file *of,
 >  	return 0;
 >  }
 >
 > +/* Show or hide kmode_cpus and kmode_cpus_list on @rdtgrp. */
 > +static void rdtgroup_kmode_global_files_show(struct rdtgroup 
*rdtgrp, bool show)
 > +{
 > +	struct kernfs_node *kn_file;
 > +
 > +	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus");
 > +	if (kn_file) {
 > +		kernfs_show(kn_file, show);
 > +		kernfs_put(kn_file);
 > +	}
 > +
 > +	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus_list");
 > +	if (kn_file) {
 > +		kernfs_show(kn_file, show);
 > +		kernfs_put(kn_file);
 > +	}
 > +}
 > +
 >  /*
 >   * resctrl_kmode_global_online_cpu() - Enable kernel mode on @cpu
 >   * @cpu: CPU that has just been brought online

Can hiding and re-showing kmode_cpus or kmode_cpus_list with 
kernfs_show() race with kernfs_unbreak_active_protection() in 
rdtgroup_kn_put()?

rdtgroup_kmode_cpus_show() calls rdtgroup_kn_lock_live(), which drops
kn->active via kernfs_break_active_protection() before taking
rdtgroup_mutex.  rdtgroup_kn_unlock() -> rdtgroup_kn_put() then restores
kn->active after dropping rdtgroup_mutex.

Because active protection is broken, kernfs_show(kn, false) can 
deactivate the node and drain immediately.  A subsequent kernfs_show(kn, 
true) on the same group can then observe kn->active == 
KN_DEACTIVATED_BIAS + 1:

CPU0 (read kmode_cpus)            CPU1 (write info/kernel_mode)
kernfs_seq_start()
   kernfs_get_active_of()
rdtgroup_kmode_cpus_show()
   rdtgroup_kn_lock_live()
     kernfs_break_active_protection()
                                   rdtgroup_kmode_global_deactivate()
                                     kernfs_show(kn, false)
                                       kn->active = KN_DEACTIVATED_BIAS
                                       kernfs_drain()  /* returns */
   rdtgroup_kn_unlock()
     mutex_unlock(&rdtgroup_mutex)
     kernfs_unbreak_active_protection()
       atomic_inc(&kn->active)  /* KN_DEACTIVATED_BIAS + 1 */
                                   rdtgroup_kmode_global_activate()
                                     kernfs_show(kn, true)
                                       kernfs_activate_one()
                                         <-- WARN_ON_ONCE
kernfs_seq_stop()
   kernfs_put_active_of()

This triggers WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS)
in fs/kernfs/dir.c:kernfs_activate_one().
==================================================================

It looks like the hide/show approach may introduce some complications. I 
am not sure how best to resolve them.

Is this issue significant enough to address?

An alternative is to dynamically create and remove kmode_cpus and 
kmode_cpus_list in the backing group when global_enable_per_cpu is 
enabled or disabled, instead of pre-creating hidden files and toggling 
their visibility.

Any other alternative?

==================================================================

 > @@ -1227,6 +1245,7 @@ static void 
rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
 >
 >  	resctrl_reset_kmode_global(cpu_online_mask);
 >  	cpumask_clear(&resctrl_kmode.cpu_mask);
 > +	rdtgroup_kmode_global_files_show(rdtgrp, false);
 >
 >  	resctrl_kmode.active = RESCTRL_INHERIT_USER;
 >  	resctrl_kmode.rdtgrp = &rdtgroup_default;

Does removing a pseudo-locksetup or pseudo-locked group while it backs
global_enable_per_cpu leave resctrl_kmode.rdtgrp dangling?

resctrl_kmode_global_validate() only checks rdtgrp->mode !=
RDT_MODE_SHAREABLE when !ctrl_inherit, so writing
global_enable_per_cpu:ctrl=inherit;mon=assign;group=G/ to info/kernel_mode
accepts a group in RDT_MODE_PSEUDO_LOCKSETUP or RDT_MODE_PSEUDO_LOCKED.

When G is removed with rmdir, rdtgroup_rmdir() calls rdtgroup_ctrl_remove()
directly for those modes, bypassing rdtgroup_rmdir_ctrl() and its
rdtgroup_kmode_global_deactivate() call.

Once G and G->kn are freed, a subsequent write to info/kernel_mode or
unmount passes the freed resctrl_kmode.rdtgrp here and dereferences
rdtgrp->kn in rdtgroup_kmode_global_files_show(), and reading
info/kernel_mode hits the same use-after-free in resctrl_kmode_group_path().

In addition, rdtgroup_locksetup_enter() frees rdtgrp->mon.rmid via
free_rmid(), so mon=assign programs a freed RMID into hardware.

Rejecting pseudo-locksetup and pseudo-locked groups in
resctrl_kmode_global_validate() regardless of ctrl_inherit would avoid 
both problems.

======================================================================

Again, rejecting the RDT_MODE_PSEUDO_LOCKSETUP and 
RDT_MODE_PSEUDO_LOCKED group unconditionally (before the ctrl_inherit 
check), should resolve this issue (Patch 16).

Thanks
Babu
