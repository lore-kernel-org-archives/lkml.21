Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331071;
	b=DvbSZsE+lJq2YlSU044f0bf+U4WuZtT2WtZr18Ze/dRfaoWTy+QUDszbr6uDcMpIsfGb
	 mQB+/fY1D99nv6Ymxc/VKMITSKTlte1tHJY37biCqMG49QqecBphW6cr3bE7vLIKgujRg
	 rnpUAUu7RE6LQ1BESiljRSPmhuUHjm3wtojlLLTeKSk41nbdjiVkX5B+xH1x0b6YaBJuM
	 yPeOr/hSsBalbk8HR2A/s3sN6NnLj80C5Ad8andU9rTJaM0MwKRyTj8tEsgBAn+yZISrc
	 /Chdfn3a0nIJYnSqIm6Xtlzge6XOQSP69uWeIqoDPkVZ6SPGAd3hjRfmo/PD//c7SIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331071;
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
	bh=WDXPGBneiUySwexczdiuA322i4+4HfBqSnl6PIn+Nb0=;
	b=xUwGTWiZNuQwzHi2mOOLRW5Et184ZrbjFAKUd7kY7ELgXZWna+kQpKerjeTjihXPEvET
	 ojK6EMAHa7NdXvvstJNzfcsdcv6k6tdTugGhEf59XvMSPvZQajGOJvHP16zrPsyjyVCig
	 o0GOqJe1t+2guA9v/240MhNnSFVFViHjTJxUU4vn8DFpFmld8IPLBdBOf7k6tFAAu6wIn
	 JvOKzK0btfw2mLscOQWdg2myPr0VFtolZO7xk2cr9zilnDc7XJw+k9Y/pAPrIx5V30el+
	 Yw75n4MpZPoCvfSxN27fu+W6zK1CrZMEFS23fpqp25qEWF0JBfJRyEcZCMkDBkOeelg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NBEvbkOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.17
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011017.outbound.protection.outlook.com [52.101.52.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8459C606A6B8;
	Thu,  3 Dec 2026 20:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8459C606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NBEvbkOs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cgbKnZgApClmZwDMOQha9vfCb7dDnTY3o2fiRXTKVStbQhlJ1jntXvoIuRA5KI7hpra8MUfyJujyeWa+KVhRiVmJ6ijna0G7MC0Mij4+S+yuBZwP58gTrbRKXyaPwzCCMSr3CvRa0N9S/WNnGK8itlO7F5VQ2+LXDRcM6OqF8DTRLJ9P0el3U4gBNjlZC7lLetPHPNN93NW/3s/ioSSJbgrZ/IYeNJR4INLf4acNlSdTQBPRR2lFO0B3qno6xduDoyqisMCoKhcNBV8BQ7F1hJTEyLSeaITotMt0RcRsve5iWK5fGck+RKcbcIik9vUdck54RGWYUZiYTb5EU7YMdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WDXPGBneiUySwexczdiuA322i4+4HfBqSnl6PIn+Nb0=;
 b=sE/DzjkBLzvgMpRtq1fozkmf0ogXqoKRh0NFy28Fp3bYXzrs6020PI96Gns2Ell7y7jTakkxEYwz56DHniBqv56iIDtGBgec/aDxdfZHjUK0xRA/jDWNrb8RPwQch7PmPIfFTbuoVVt+VJTUj06GWf52Scqs0595A/V1DSiXr0Yng9HLzF7O+WrlbAq2sM0W6BEoeraY9G8ktQd3DYJTb7oBLiHxa3VpRU/qNQp6rBY4G08zdTnSmXI0GHuvWMAsOcyYHx09sIrDNPuyvI01Bqm64ejz8H3YEByKyrSPseLjQ7zMd6RhWMtM4ubvZ9HnkZJPvCCT2lRbUZs/jO8McA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WDXPGBneiUySwexczdiuA322i4+4HfBqSnl6PIn+Nb0=;
 b=NBEvbkOsyQAn+jOPpqskzgRtHbFWgjavrFdx5zTsnN7U7pb2+qVtKQ0dJuGAIgzVTOGqzpRCHIVqv0sYNUyCjyylU7spNaBZipHnJ3c0T/nzGWtzFZL6SjLksP4gO8gEKE65vWubjYfkAJMpBK3GhNwL+IKZ8Bsvfhgp2hlaPF0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CY5PR12MB6249.namprd12.prod.outlook.com (2603:10b6:930:23::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:51:06 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:51:05 +0000
Message-ID: <8b4025f1-2256-40cd-b053-d8870ef45f29@amd.com>
Date: Thu, 3 Dec 2026 14:51:01 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 05/19] arm,x86,fs/resctrl: Introduce arch hook to
 program global per-CPU kernel mode
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <f8cde88cf957622d50fc6c17c8b4c1c3cff50af5.1794437052.git.babu.moger@amd.com>
 <c8d2af9b-59f5-4ffd-9c8a-5afae394fed7@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <c8d2af9b-59f5-4ffd-9c8a-5afae394fed7@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0284.namprd03.prod.outlook.com
 (2603:10b6:610:e6::19) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CY5PR12MB6249:EE_
X-MS-Office365-Filtering-Correlation-Id: 91001b9a-f578-46f8-f380-08df517f265f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|22082099003|18002099003|260925021311599003|56012099006|261026121527099003|260925022911599003|260925021911599003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	VL6ZXZagn3VIQrWvuJ5BXgZZa309+5bYa7MBgY3uJxcV16P3lJJvZG1ygHObErysmLFVaPht7fK28kwZBv5PE+2vpJE4MSyXHQoMgA90AgwOI42hKBSJrpHBrS2rC0pxUcld0u8esq4qAc0rdMu00lYKaF5djOLst1gLi/AeP2dg88da6VimaMx0q7bzSLPD062YKbo53lN7ZD5FW+NdPphmH+G19vh7MsCRg3GD9lXXZCPe8st4GV7haou+q7rBfn/XtYohVwp5N/pjL7OGoE57xmkUejs+L184EelzfLQ99h5L8619mgF8LYUt+vWZFDhyt4bOggaCqXgtYTghX1AyreLaZPQwaiCD9dOVyfL++vNT+gJAd+l+BKgUG6Oy/vWpTVklaM6ZpXaToEihVtC2LySZn4hlNYZe0aP3+7VNCCkoJ8vxYVKoyb4GJULHFZJSS+foPDyATEujmguVG6Y91rmfUqEMg/jciQ/kPngVhyeqHZSbRAyUCxmJOMQCDOMmLZZx5pyUsQ6nfNmQ2aGkVhOgNgkppRoucQKzfywTStFQdhPc9NQ2zRgRAP4ExmFCELejGeGEiJvfC+eh9aRzwapFgXDs7Xn+SsQd+UzAwaBq6eH1CC4OKLzGWsi0hcPNvWCGYj/oZnAWqWJJkglHVuhbGhqH8bd1qrp9AZs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(22082099003)(18002099003)(260925021311599003)(56012099006)(261026121527099003)(260925022911599003)(260925021911599003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUR6ZTlvUE1EOFhTcTVNMFdtUDNNTC82dHV6U3ZrZTdCYjlZMThjNlpueVZC?=
 =?utf-8?B?UXBtLzg5eVNuM0NZQjQ4Qy9mcGlUQ1VIWFZib3hMNmoyMXdCOXhsMzl6bWJQ?=
 =?utf-8?B?N0VaMHlXVEF2U21JZmEybkxMN1h3YTF5enhEZkhrM3ZJSDBtenJBVjI5KzZN?=
 =?utf-8?B?ZC9WU1ZGYWUxWE8zMTRMM2hwc2IwV2QxaTcwQ295dVB5RVRrbGV4KzZQZnJi?=
 =?utf-8?B?L3lrWTN0YzNkTjhEUWxjTDlDZzBLY3FTOGVWckhmd1ZFMlpiT0NVREdiVFpX?=
 =?utf-8?B?cEpPT1duQkF2UmtRVVBadjNOSUV0RTZOMlkvN3Z6OXJoVjRBaWZsSnhCWHAy?=
 =?utf-8?B?RFBPMEgrcFVxLzF0eXRpYnZ4dUFIamhzclJzaEFnNHdqVzNwK05EMWcvMU1Q?=
 =?utf-8?B?VU5ZdjZmU2pTVHdxandjUVlYb3M4ZUhKSENDeS9ON3R6R3BrZDd4ZVJocEJa?=
 =?utf-8?B?d3lGNUJuNXorM29DWVQ5QnIwRm5vUGFhYzF3TEVZTjlGWllpY1d6UEdreC9t?=
 =?utf-8?B?b1JxZVR6bHZtYmhFSk9jV1lrK1M1b2wxMjBJbDNsTUwyVlhYOFUvRTVMTk0y?=
 =?utf-8?B?c21ybHBTUDFTdHVOVDV5MGUvaExFbmhjT3E1YkxjTm8rUjlsZkRVanU0OW0z?=
 =?utf-8?B?NkQ3K3V1bmpmSmd0cUh2dnB0TC9xZFZSZTg0Z2YyajVLM3dld1VVaFhTcFlB?=
 =?utf-8?B?MUgyczdITUN3RmNJNFBkTVhTQVlxWDRyNDMvUDJ6b2g3QW04TERxcGRxM0tC?=
 =?utf-8?B?N3JzNnA3YTBHbmcra3pkbTc5NzhMZk9oSFlsanZGb1NrOTVhbGZrNCtPR1ps?=
 =?utf-8?B?TmRjSDdqQVB3bkxpZ09iaUxNODV5bENQTEpWNEpuc2tVaWNIb2w0WEdMay93?=
 =?utf-8?B?TUxCaS80dUM4eGFaSWJmNXd6ZVllL3R6MkpNK0lWVW9sc0pjR1pRc0c3ekZo?=
 =?utf-8?B?WnBiUlVsNGlyS1lydDRGdTQ3NHNNeGthQkt5NGJiTEEzWG9mVGplcDl2Qkc1?=
 =?utf-8?B?SWxiTnA1Rkd6bkMxM25sTGwwMWdtZ0JhMkhEZjJpZUVvbUNBNExEa3cyMGRt?=
 =?utf-8?B?NXhkTU16TG5vWEtObk9rd3c5TlNWUVFSZEJ2SkFneUhHZ2hOVWJYdkpTM1M1?=
 =?utf-8?B?Wis5eC9XZnphSUJPejUwblZlVnBUVlNRMjZteXZaSXI4ZnIzSVhWUWYwVUpi?=
 =?utf-8?B?cUh2dTEzZlVlV2lWUkhSWlk2VUQzNmRwT2s2NzBzVStmRHdWRmg3ZFhOSU9j?=
 =?utf-8?B?cWVrbSsveWFJYUtuKzgyODVxQ3p5YTYrVEU2NG5SKzV6cmVBcUFId3hyQnNr?=
 =?utf-8?B?TkFBcitLWkZHZW5JTHRsRUZ5blhHZVBadVpXOE5Hd2JaL2c3L2RaN28yeHNI?=
 =?utf-8?B?QTdBUjVNUTdLUTE5ZG1mcWlVNWNkMCs1WEVaTFA1Y1lTZENvaENBakVEN09r?=
 =?utf-8?B?NFZ6R1Z6SkM5emdjQ2lDK1VCakZqc1ZIWERKV3BwY0lnNVJsR3pEMTZMYWJ3?=
 =?utf-8?B?Zmx1NmtDZWZMSzFrRXdqSTA0WVd5aUUxeUU5VkFwaW05bEJtNU03TGdEbWpC?=
 =?utf-8?B?Tmh4dDJxWjZHNmUrdDhXMmdtSHpWVmhDUnlMVGNTYVY4bEFyRU90dFJPOHF3?=
 =?utf-8?B?d3ZoUVZJMjI1ZW9ma3o2YWxJMU8rbDQyMmJhWjJYSitjNXRHaSt6NCtzQ3di?=
 =?utf-8?B?NlNtc2UrTmVNTXpNd3ZVajBpdWplbk9jNUFSeGh3cXorQnFvUFhWNWQwK0Zn?=
 =?utf-8?B?MnUxU3NkeDFZVDdyZXRMeHkvbm5HdkZUcUtrNm5xNm1qZUZwVG1NWDh6eTNq?=
 =?utf-8?B?cTl1UDA5TmlBaitwQnpZYmVUOE4xYkRoVnRscC9xQmpNUHZza1NwN09MR0Qx?=
 =?utf-8?B?M0FPY3FyWUUyZGgzemNMT0xweUVDdldlbU9Cdkdib3FrZU03YU0yaU96T3BU?=
 =?utf-8?B?MjBqSGpmeTFVNURXNUV5NStnMDhjZ2wyR1dYa0h2OE1YU0d6eXdYYkYrbDND?=
 =?utf-8?B?Zzl0K1BxMUxCSlh1ZG5tSnBqeTJVMjdaMHVSOWljbU1SKzhlcnY5Vno2VFo0?=
 =?utf-8?B?Z2tvSU5uY3gvSmEwQnQvUm5hdmtmeCtUNzFuTTkvVnEzN1R2cjJaOEErOGZO?=
 =?utf-8?B?ZUp0L1piWENTWGxFazVJM1N4Y0MvbUw1VC8vbXFIRW90OVRWRTRSd0I5NDJs?=
 =?utf-8?B?NjczS1M5UUduVXdYcFBsUWJFc1Q0dmJ3R1dwZWJPc0xpLzQvYmJvTTg4US9q?=
 =?utf-8?B?cDZDeWVHNjR1RzY5WHdKL0l4UElyNHhTZldwMTBQaktBbmNFeXprOFF4R29E?=
 =?utf-8?Q?fsnKah2MAyhjdYJObr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91001b9a-f578-46f8-f380-08df517f265f
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:51:05.8418
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eAlsjw8pR+TEQl9u+seuL597TxTblybJ8tv72eFe7wKuYilTEjwjUENZtOAalJRk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6249

Hi Reinette,

On 12/1/26 22:48, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:43 PM, Babu Moger wrote:
>> RESCTRL_GLOBAL_ENABLE_PER_CPU enables a CPU to use a different CLOSID
> 
> "RESCTRL_GLOBAL_ENABLE_PER_CPU" -> "RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode"?

Sure.

> 
>> and/or RMID association when executing in kernel mode than those used in
> 
> Please drop "association".
> 

Sure.

>> user mode. On x86, this mode corresponds to PLZA (Privilege Level Zero
>> Association).
>>
>> PLZA is programmed per-CPU through MSR_IA32_PQR_PLZA_ASSOC, which contains
>> the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
>> enables PLZA on the CPU. All fields except the PLZA enable bit must be
>> programmed identically on every CPU in a domain.
> 
> Above just duplicates part of patch #3 changelog?
> 

Removed it.

>>
>> The mode is enabled independently on each CPU, so the filesystem must
>> program hardware when the mode is activated, when CPUs are added or
>> removed, and when it is deactivated. CLOSID and RMID can be programmed
>> independently, so the architecture callback provides separate enable
>> options for each.
>>
>> Add resctrl_arch_configure_kmode_global() with an x86 PLZA implementation
>> and an empty MPAM stub for ARM systems that do not support this mode.
> 
> There seems to be an ordering issue above, above paragraph introduces the
> arch helper but the paragraph before it already refers to what it provides.
> 
> How about something like:
>    The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work on the
>    CPUs where it is enabled with the CLOSID and/or RMID of a single resource
>    group. Whether kernel work uses the group's CLOSID, its RMID, or both is
>    selected separately.
> 
>    resctrl fs decides when the mode is activated and deactivated, and on which
>    CPUs it is enabled, but programming the hardware is architecture specific.
> 
>    Add resctrl_arch_configure_kmode_global() for resctrl fs to request enabling
>    or disabling the mode on a set of CPUs with the CLOSID and RMID of the
>    backing resource group, and whether each of them is used. Implement it on
>    x86 by programming PLZA on each of the CPUs. Provide an empty stub for
>    MPAM, which does not support this mode.
> 

Sure. Looks good.

>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> ...
> 
>> ---
>>   arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 38 +++++++++++++++++++++++
>>   drivers/resctrl/mpam_resctrl.c            |  7 +++++
>>   include/linux/resctrl.h                   | 28 +++++++++++++++++
>>   3 files changed, 73 insertions(+)
>>
>> diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
>> index 62044489b052..79b6fdcbc553 100644
>> --- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
>> +++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
>> @@ -137,3 +137,41 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable)
>>   
>>   	return 0;
>>   }
>> +
>> +static void resctrl_kmode_set_one_amd(void *arg)
>> +{
>> +	union msr_pqr_plza_assoc *plza = arg;
>> +
>> +	wrmsrq(MSR_IA32_PQR_PLZA_ASSOC, plza->full);
>> +}
>> +
>> +/*
>> + * resctrl_arch_configure_kmode_global - Program Privilege Level Zero
>> + *					 Association (PLZA).
>> + * @cpu_mask:	CPUs whose MSR_IA32_PQR_PLZA_ASSOC should be updated.
>> + * @closid:	CLOSID programmed into MSR_IA32_PQR_PLZA_ASSOC. Always
>> + *		written; required even when @assign_ctrl is false.
>> + * @assign_ctrl: Whether PLZA should program the kernel mode CLOSID.
>> + * @rmid:	RMID programmed into MSR_IA32_PQR_PLZA_ASSOC. Always
>> + *		written; required even when @assign_mon is false.
>> + * @assign_mon:	Whether PLZA should program the kernel mode RMID.
>> + * @enable:	Whether PLZA should program the kernel mode.
> 
> arch should always do programming whether @enable is true or false, no?

Yes. Changed it to:


> 
>> + *
>> + * Program PLZA on @cpu_mask for %RESCTRL_GLOBAL_ENABLE_PER_CPU. See
>> + * union msr_pqr_plza_assoc for the hardware field meanings.
>> + */
>> +void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
>> +					 u32 closid, bool assign_ctrl,
>> +					 u32 rmid, bool assign_mon,
>> +					 bool enable)
>> +{
>> +	union msr_pqr_plza_assoc plza = { 0 };
>> +
>> +	plza.split.rmid = rmid;
>> +	plza.split.rmid_en = assign_mon;
>> +	plza.split.closid = closid;
>> +	plza.split.closid_en = assign_ctrl;
>> +	plza.split.plza_en = enable;
>> +
>> +	on_each_cpu_mask(cpu_mask, resctrl_kmode_set_one_amd, &plza, 1);
>> +}
>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>> index 5468367776e2..548bfb336be5 100644
>> --- a/drivers/resctrl/mpam_resctrl.c
>> +++ b/drivers/resctrl/mpam_resctrl.c
>> @@ -139,6 +139,13 @@ bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r)
>>   	return false;
>>   }
>>   
>> +void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
>> +					 u32 closid, bool assign_ctrl,
>> +					 u32 rmid, bool assign_mon,
>> +					 bool enable)
>> +{
>> +}
>> +
>>   void resctrl_arch_pre_mount(void)
>>   {
>>   }
>> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
>> index 6f3e57ec4aa3..e43415ae6e0e 100644
>> --- a/include/linux/resctrl.h
>> +++ b/include/linux/resctrl.h
>> @@ -741,6 +741,34 @@ enum resctrl_kernel_mode {
>>   
>>   #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
>>   
>> +/**
>> + * resctrl_arch_configure_kmode_global() - Program RESCTRL_GLOBAL_ENABLE_PER_CPU
>> + *
>> + * @cpu_mask:	Online CPUs on which to update the CLOSID and/or RMID.
> 
> This configures many more, should it be " ... on which to configure %RESCTRL_GLOBAL_ENABLE_PER_CPU."?

Sure.

> 
>> + * @closid:	CLOSID of the resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU
>> + *		mode. Always provided, even when @assign_ctrl is false.
>> + * @assign_ctrl: true to update the @closid for kernel mode; false to inherit the
>> + *		CLOSID from the user task.
>> + * @rmid:	RMID of the resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU
>> + *		mode. Always provided, even when @assign_mon is false.
>> + * @assign_mon:	true to update the @rmid for kernel mode; false to inherit the
>> + *		RMID from the user task.
>> + * @enable:	true to enable %RESCTRL_GLOBAL_ENABLE_PER_CPU on CPUs in @cpu_mask;
>> + *		false to disable @RESCTRL_GLOBAL_ENABLE_PER_CPU and reset the
> 
> @RESCTRL_GLOBAL_ENABLE_PER_CPU -> %RESCTRL_GLOBAL_ENABLE_PER_CPU ?

Sure.

> 
>> + *		kernel mode to %RESCTRL_INHERIT_USER.
>> + *
>> + * The callback programs %RESCTRL_GLOBAL_ENABLE_PER_CPU. A configuration starts
>> + * when %RESCTRL_GLOBAL_ENABLE_PER_CPU is activated and ends when the mode is
>> + * deactivated or userspace changes the backing resource group, @assign_ctrl, or
>> + * @assign_mon. Each call for a given configuration uses the same @closid,
>> + * @assign_ctrl, @rmid, and @assign_mon; only @cpu_mask and @enable differ.
>> + * Before a configuration ends, it is disabled on every CPU where it is enabled.
> 
> Above establishes the contract between resctrl filesystem and architecture. Please
> keep this in mind as the CPU hotplug discussion (patch #13) evolves since that may
> result in a change of this contract.

Yes, got it. I thinking the hotplug discussion is more x86-specific. We 
may need to revisit it later based on how the issue is ultimately resolved.

Thanks
Babu
