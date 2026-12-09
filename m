Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796839603;
	b=m1iN0GxgY1FvsLF2p12fDMAbLiJB2VrHWhPj+ejgA9KDWhQiLL/htnBfbniCKKZOQie8
	 /TTH3chJ3esVeifPGq6UyI0GEKsQ2gW72kkfYi2ke1Dxxo8Xh20Ss7rTCzVlcT1t+A0Z7
	 CruXVDY4rMgGiWozbx3e9P6OU4ysp0mh/ckNOFX1exmPY/jCSAgWAuuWZFW5T74Zsa2o4
	 pNdKMd/bVhrjsg39hkEHkYZioguiR/dS0nYn/qR8d5U9JPAoe5VFCsvDC4kSUqvQd2hqL
	 SJWGxHKJO785Y1E9LL3TYR7A8KB24a5nn1u5KSF3P8E932P5HCKc0bANJE082LfSlYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839603;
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
	bh=gw/fhVBazoPpAERLBBs4PqRiO1PlnmOBXoVsZyoxUMU=;
	b=pzHziyMRIi4LB+ncE4w1beK5GR+69OZTxP5qiKZN/yvns0cpB7y+whWmBPbL2xLdbYPK
	 JX8wPOcP8pRHD0iTh8BGuOTqyD/bwRhimlcnZRHDMKT1Eo/bUUTcW2GW+rjgPwLFKr01f
	 sekp8PLE51TTSXwyWG6TlU20uQMHD7c41kCsvGjWVod4ZWoC0ZOCqovSZHCtKxTN6ED5e
	 HxV14lJxZMLjZ9NEx37pmhzCi/CTraXuofZJijMBP+YpE2mXszDb1SFC4oGBxsHarrEk+
	 nj4ux7HSh8RRlEFwpPmutHqCFyMB2Z+A9JrQ+59M0EA57DU8/fitBeSjds+oNosBaPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uQ1kiZFF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013055.outbound.protection.outlook.com [40.93.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0991606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0991606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uQ1kiZFF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iEdg4FdmZ4UsFT8SnJMbUdEM+dvx5bOCVUmLISRBCDrZtERKjuOn+CAZF5PcVQPp9B7wG1MKo9i5Q19RGnzfOzcODFa1KkAeYZUebg7FPtIuxoK3LL2AUTOqPh10nelTtSxYD/4P2oGNeHcRiLIP8kvQtEFrMrFXUJJ7EX5FzzPG6hf4Z/dJac+4tqwtS3uziAqWEJTk47ySTald7i/XOuL4L4D8QaME1fu2utiVSZE06CxcS5hBevLNMXAzl5RhvjiT7yyU1PbOeOuDc5zAo8CrvNmP4jsUNosYR2tq6h1WFP6QL4R+Yz5gdSPcewntqpeFRPIMoVKBcAUb/B4rTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gw/fhVBazoPpAERLBBs4PqRiO1PlnmOBXoVsZyoxUMU=;
 b=vo0JHuS6VJU3WtyS8/R2A75aszD7clt+fw9+BGCTs3mf7OeIDauJzZs0UujPA1XH2hJ01LX3ahWDMQ9cK9kZuQLVnENIyQB12MY2JKQoKJk8HYafGzitX3nxHcaKwHL64BrAx5yhA8efp8tRC3V6zv2A76YgnEGqyYhZd8OowiwRQoVSD4rDwLmaYH+4ES3SfLUnW4WRhLxvA1Qik6iGA/qrwTMzj955lUx4V7yxYO98q6bynNzanP9ZGC7pVh1iNK0NoKqshp8j05+yAgmpB+nUB93a5jH7YcvgNTtuicC7XY1m5q8rnaP+zYsmCcLUpUH/OmXTJdk2qu5rDuUKNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gw/fhVBazoPpAERLBBs4PqRiO1PlnmOBXoVsZyoxUMU=;
 b=uQ1kiZFF3/QtgE8f6s9GZQeN7tnWO51hGI8+KkPASVaS3ze9LtU1bwzgBMC9+W+pQOmvp6bBk9j6c+P6EFyheRbkGNxC+6EcP0IDZPmzEyfbIxLr2Hhizcr/XKCZD8JDz/tAHi7PqapYodnUK3GNZJzcCIwaQD35P7hgR1OmxmA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by IA0PPFACF832414.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bdf) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 18:06:22 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 18:06:19 +0000
Message-ID: <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
Date: Wed, 9 Dec 2026 12:06:17 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Reinette Chatre <reinette.chatre@intel.com>,
 Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>,
 James Morse <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>,
 Drew Fustini <fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7PR03CA0095.namprd03.prod.outlook.com
 (2603:10b6:5:3b7::10) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|IA0PPFACF832414:EE_
X-MS-Office365-Filtering-Correlation-Id: 64c36945-77e0-4037-92af-08df561f2021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|261026121527099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|10067099003|22082099003|18002099003|11063799006|56012099006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	LEMZyGM1D2s9EWe67u0LCcTvQzVyKQDCsYEa/5JBPWmLo9vrgoG7+/G4TjkEz/FDF7UM16G0uKnPpOoYj0VpuKvcg8dsvseET9fOZCzlW2AkSWaxO7vLgAiNZAQv8gmMRQwe4gi1z0vf8CrIq9yl5zO4mfaYZI8W9Q85RKgzYm3sQiqe7c+9S7mTiDU4W7GyS40dpEypT+mks3vuzJxEDM9PSzgl+HIHXem/EFaC627X/TFr/3/OyFVpM5CZGrquOaRcdO5wFHEuE7AUmexdfNSnHde3sf/W4z17I26SlFNaSL/6rs4aweyAtFd2wWniH/0xUzjAt5G79NKBgHrGlT1qMxIeDuv1eeJmEajVS6ywYTq0llLsNa3J8II8T9BZKzHVopwZP2jRNYRJ7PLl6ITFQmkkRTbIYCL9P3u/2ekjrUAOEPr8K5nttJCuicAlcibP6jdwyLbCnRqIGU2/EvCMDfkqLXIBrdijFx3vhJMxLmQk8qhAHi2b/lzkk7E+m4WtWUUzx2/M+bEELOvwV8leMQFyXc1QFz/u2Q5zVJ47b/ySCdIFuHiOWdK9r217UHY2HuwaguzPajeO4C2MEQ57vuoHjdO711bV8Q+DrAKgc8Q6wP2XqqCHxschCnIx
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(261026121527099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003)(22082099003)(18002099003)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGlHSGNzTSs4L0REK2NUeXdZcUdhK3YrL09MT25lTVduajIzbSt4N0JibDRa?=
 =?utf-8?B?Yjg3YURaWUwrVFk0UnVZK2tqWGZuWXdQektkaWRtdHNLUFZDTzFPRmYwZDU2?=
 =?utf-8?B?Sm5JNXY2TTBsMEJKL1BDcFEzc1dnSXJCL0ljVTRWdERxNWYvcjNJSEFzdFFW?=
 =?utf-8?B?ZkwwY3hFZ1NPNmdkVXZCOTNJZWZ2T2JiMXdQTzBULzk2TG1zaTNXaG03THRM?=
 =?utf-8?B?WStIRTlTUW53bGVwS1RxLytFY0hsUDBYVW1KOEIvUUVYY1o0Y25hZTFiVU1k?=
 =?utf-8?B?dXRJTWlqcFltVHF4Wk9GdndmMExxTkg0OGpRa2R6SzJscVp4bm42QmdKQjNx?=
 =?utf-8?B?cDd2K1d1ZFdJdzR0Zy90OExHbUczYTNmSWNrUEgrL3lwMzFlMDdzWEFiUDFz?=
 =?utf-8?B?RVNWS3pBR1liaDJlbmhxU09oM28ycVVsK0RXZ0F5eVRTTDRHZTF1L3RadzdW?=
 =?utf-8?B?eW1wOFFuMXpmWkgxTW9la1ZYZGtCMFdteFViRGpiL09HSndWa0k5cERNbTlR?=
 =?utf-8?B?S2FadlFlZkwzWE1CRzBqUEduUTJKSXlMeTI4WHJEeHRRRVJHYkdDT3dnczhB?=
 =?utf-8?B?aHpaYjh6WGtOdTVkQTVwR29yalNoWk5GQVhydmt6bnJUOWxZZkUzd2c2eU0y?=
 =?utf-8?B?azJFVHd1enRMeFFvT0hRU3lpNU1kQ1UyaVdsWkg2RmVGdi9RalFScUhYNWxj?=
 =?utf-8?B?a29iaFRYYVdPRjhweW1QVlYxaGozUEwwbHk5d1pqbDVtdzFFN0NaL1lWY2FV?=
 =?utf-8?B?WXViQ1h6eUxnRnZqRnhJTXdwVGhkR3AwOEZ1WDRuRm1Cb1NGVHRkbzVIN3Zo?=
 =?utf-8?B?dDYvOXNja3gxK1J6Ni85anlXcnBQc2o1ZjUwVy9PdG42TWc0VFIwMXl5emIr?=
 =?utf-8?B?Ylhic0pMVVZvOWV0UzJEaGxERFVGWUtjRVdQQlgvaVBQd2t6K1BVWkVDQ21s?=
 =?utf-8?B?clY4ZFl6MHFySGpkUVZKU09YV3VuQ2RaTUoyOGZoUUtOWS85S09zTTlrMWk5?=
 =?utf-8?B?Tm1WRklmNDJiWFAyL3I3L3pDS2o3MmJQYVd0LzZNVjd0STlOK3dDNHh3TkR0?=
 =?utf-8?B?cERrK2JuUmUreHlrVUVobFZpSWVadTV0VDJ6NW8vVTdKYlRrZnhvOWNSSkJY?=
 =?utf-8?B?S3JGS2QzaG9TM3lFTGtZNktyYmxKRWtpajNPRXJlWFdBVTVrem5Ud0g3Y1JJ?=
 =?utf-8?B?K1pxWW11ZUlhK2hPaDhid1FQS1FCQ1Q4bnZSSHRGbmcveWprWUlzSjE4VG5r?=
 =?utf-8?B?b2pHaWZBZGlBd1M2K3oza1JkOWR0dGJtWWRQc1V1YzQyTU9WcHpRbThZcWFj?=
 =?utf-8?B?emlLVXFBbUR6NFV0YXhhZVZTdzdMcDZ1L0I1a1hCVVJabDZCWVlEL3dDV01V?=
 =?utf-8?B?QS8vTkRGSkxwV2l1TU05ZllkcmRnSkc5OUtja2RQZktTMm1VNTNtODJmU0Nv?=
 =?utf-8?B?MDMwMHY4Y2ZrYjljclNyWERzZk9mMGIxTDR6UDZrVnJPWUVEQktselY3UWFQ?=
 =?utf-8?B?cmlpSGZmS2NhVEJjeXBadzZCbmhVajFIdGtEQittRzh0Z3NVS1MxU25JRG9Y?=
 =?utf-8?B?VHRjN0d0UmQ2Zy91MHVzbklwMlZaTXdxYkxmb0tvZWtHRUJUeFZGNWdKekFC?=
 =?utf-8?B?MnBTcXp2d1ArTTA1L3hxbEY5b3YwK0R4RGN2VkNCdWlnVkdDWVNMMVVoeWZS?=
 =?utf-8?B?VldNMnFPTVp1K1U3YURpbXdKVExGaXQ0dTlnTVdNU3FCbVFxOUxhdmNtekRV?=
 =?utf-8?B?MmJsOFRQcnZQWjBZemkzMXptVGNydDl0ZEFvUlRhWUJ3L1MvNG5xSnArZkxn?=
 =?utf-8?B?NUJ3b3FRYjJtUk44SGZGTEVpdzE3WHRtcTIxYnVRa254WjF2U1E0Vlo5ZjJ2?=
 =?utf-8?B?dnFjTWZPbVBWZEUrbzd4dGxWTjZuYXYzMnRqWFF6ZGdwdE16dkM3VGNqNUJJ?=
 =?utf-8?B?dHB4dTJhdVBONGtWUk54b0VXSCtzb201UXp6bzF1YWI0SUYrN2Q4bXhCQXdp?=
 =?utf-8?B?MURYT0FLVnZ1bmd0SGxjT2gyRklaSHZETmswY01FZHd4eFpROFY0TTYxejVQ?=
 =?utf-8?B?VS9CRUtNQTZyQ014M3dvdTJTMFRjMFJLaGJxd2F5UWhKSmk0SlJVY1Z4aDBN?=
 =?utf-8?B?K1gvWHN3c2RyTm5ZNWdIUlpYd2lOSW5uTzlEekk2SjJiczMxcVMwNWVMT1du?=
 =?utf-8?B?cFRmcnY2eWJ6dW9hT1pqcXhCR1FFcTZMZlpVVUdscGc5RVJlUHZyVENCSGdj?=
 =?utf-8?B?UmtuZHVreFlqQlpJMjlDVkZoNGhLZ1hza0NZeUhjTks5RkR3SkJETWJFbHhE?=
 =?utf-8?Q?FjaIYfcJao46gv0Ytv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64c36945-77e0-4037-92af-08df561f2021
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:06:19.4124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zwneQwwB6uYw/lp/wuXJ81xcXqCHGonqy9nycN0aSXZbIYZR59C+mdQjrCbgxU3q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFACF832414

Hi Reinette,

On 12/7/26 21:47, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/2/26 9:14 AM, Babu Moger wrote:
>> On 12/2/26 09:31, Babu Moger wrote:
>>> On 11/19/26 23:04, Reinette Chatre wrote:
>>>
>>> I compiled your code on my machine. The system booted successfully, and I was able to see the new control parameters and their values.
> 
> Thank you very much for trying it out.
> 
>>>
>>> Here is the output.
>>> .
>>> ./L3
>>> ./L3/bit_usage: 0=SSSSSSSSSSSSSSSS;1=SSSSSSSSSSSSSSSS;2=SSSSSSSSSSSSSSSS;3=SSSSSSSSSSSSSSSS
>>> ./L3/cbm_mask: ffff
>>> ./L3/control_mode: [legacy]
>>> ./L3/io_alloc: disabled
>>> cat: ./L3/io_alloc_cbm: Invalid argument
>>> ./L3/io_alloc_cbm:
>>> ./L3/min_cbm_bits: 0
>>> ./L3/num_closids: 16
>>> ./L3/schemata
>>> ./L3/schemata/L3
>>> ./L3/schemata/L3/max: 0=ffff;1=ffff;2=ffff;3=ffff
>>> ./L3/schemata/L3/min: 0
>>> ./L3/schemata/L3/scope: L3
>>> ./L3/schemata/L3/type: bitmap sparse
>>> ./L3/shareable_bits: 0
>>> ./L3/sparse_masks: 1
>>> .
>>>
>>> ./last_cmd_status: ok
>>> ./MB
>>> ./MB/bandwidth_gran: 1
>>> ./MB/control_mode: [legacy]
>>> ./MB/delay_linear: 0
>>> ./MB/min_bandwidth: 0
>>> ./MB/num_closids: 16
>>> ./MB/schemata
>>> ./MB/schemata/MB
>>> ./MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
>>> ./MB/schemata/MB/min: 0
>>> ./MB/schemata/MB/resolution: 8
>>> ./MB/schemata/MB/scale: 1
>>> ./MB/schemata/MB/scope: L3
>>> ./MB/schemata/MB/tolerance: 0
>>> ./MB/schemata/MB/type: scalar
>>> ./MB/schemata/MB/unit: GBps
>>>
>>> ./SMBA
>>> ./SMBA/bandwidth_gran: 1
>>> ./SMBA/control_mode: [legacy]
>>> ./SMBA/delay_linear: 0
>>> ./SMBA/min_bandwidth: 0
>>> ./SMBA/num_closids: 16
>>> ./SMBA/schemata
>>> ./SMBA/schemata/SMBA
>>> ./SMBA/schemata/SMBA/max: 0=8192;1=8192;2=8192;3=8192
>>> ./SMBA/schemata/SMBA/min: 0
>>> ./SMBA/schemata/SMBA/resolution: 8
>>> ./SMBA/schemata/SMBA/scale: 1
>>> ./SMBA/schemata/SMBA/scope: L3
>>> ./SMBA/schemata/SMBA/tolerance: 0
>>> ./SMBA/schemata/SMBA/type: scalar
>>> ./SMBA/schemata/SMBA/unit: GBps
>>>
>>> 14 directories, 49 files
>>>
>>> I noticed that only the max values are exposed on a per-domain basis: but min is displayed only once.
>>>
>>> ./SMBA/schemata/SMBA
>>> ./SMBA/schemata/SMBA/max: 0=8192;1=8192;2=8192;3=8192
>>> ./SMBA/schemata/SMBA/min: 0
>>>
>>> Is that intentional?
> 
> I assumed that the min value reflects what the architecture supports as opposed to
> what the actual instances on the system supports, and that all instances will support
> the same architecture.
> 
> Even so, displaying min per domain is a straight forward addition.
> 
>>>
>>> Also, I was expecting the x86 msr_update implementation to be converted into a generic handler, as we discussed earlier:
>>>
>>> https://lore.kernel.org/lkml/6e440b7f-66db-4c4e-a6ac-2cb418739bad@amd.com/
>>>
>>> Do you have any plans to address that in this series?
> 
> oh - that feedback did not land as intended. I intended my feedback to be a suggestion
> how to solve the problem you presented, not an offer to do that for you.
> 
> You and Chenyu may want to compare notes here since based on one of his
> fixups sent in response to RFC v2 he clearly is planning changes in this area
> (notice the "hw_update" instead of "msr_update" in support of the MMIO requirements)
> 
> 	https://lore.kernel.org/lkml/aoSCMZs-gwu2LTdc@three-body/

Yes. I see that.

https://lore.kernel.org/lkml/698e1e2d342df6e726cd5b5952923cecbd94c805.1785680802.git.yu.c.chen@intel.com/

It appears to rename the handler and follow the rdt_ctrl_update() flow.

My case is a bit different, as I need to modify the entire flow.

https://lore.kernel.org/lkml/a2a06bd290e68f902be9e7cc3ad35f0a2211b950.1776980182.git.babu.moger@amd.com/

> 
>>>
>>> I haven't ported my GLBE code on top of this series yet. I'll let you know if I encounter any issues, but from what I've seen so far, the porting effort looks fairly straightforward looking at the sample code.
>>
>> I ported the patches on to of your series.
>>
>> One question about the naming:
>>
>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>> <resource>_<resource_scope><control_scope>_<control name>,
>> <control_scope> is dropped when resource_scope == control_scope.
>>
>> For GLBE, the naming would be something like:
>>
>> MB_L3NODE_GLOBAL if the control scope is NODE
>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>
>> Is that the expected naming convention?
>>
> 
> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
> ... what does the third "global" scope signify?

"GLOBAL" is the control name here, just like "MIN" or "MAX".

I chose  "GLOBAL" because the feature is called Global Bandwidth 
Enforcement (GLBE).


> 
> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
> highlighted on slide 5 of
> https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf
> 
> I understood from your message
> 
> 	https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/
> 
> that you agreed to this?


Yes, that's right. I may have missed something while porting GLBE on top 
of your series.

I've added GLBE support at the NODE scope only. I haven't added SYSTEM 
scope support yet. That can be done later.

Here is the code.

diff --git a/arch/x86/include/asm/msr-index.h 
b/arch/x86/include/asm/msr-index.h
index c0914829a925..d9cdcea62abe 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -1309,6 +1309,7 @@
  #define MSR_IA32_L3_QOS_ABMC_CFG       0xc00003fd
  #define MSR_IA32_L3_QOS_EXT_CFG                0xc00003ff
  #define MSR_IA32_EVT_CFG_BASE          0xc0000400
+#define MSR_IA32_GMBA_BW_BASE          0xc0000600

  /* AMD-V MSRs */
  #define MSR_VM_CR                       0xc0010114
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 71f4a515126d..90307783b2dc 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -404,6 +404,7 @@ struct resctrl_mon {
   * @RESCTRL_CTRL_NAME_MAX:     "MAX"
   * @RESCTRL_CTRL_NAME_REGION0_MIN:     "REGION0_MIN"
   * @RESCTRL_CTRL_NAME_REGION0_MAX:     "REGION0_MAX"
+ * @RESCTRL_CTRL_NAME_GLOBAL:  "GLOBAL"
   */
  enum resctrl_ctrl_name {
         RESCTRL_CTRL_NAME_DEF,
@@ -411,7 +412,8 @@ enum resctrl_ctrl_name {
         RESCTRL_CTRL_NAME_MAX,
         RESCTRL_CTRL_NAME_REGION0_MIN,
         RESCTRL_CTRL_NAME_REGION0_MAX,
-       RESCTRL_CTRL_NAME_LAST = RESCTRL_CTRL_NAME_REGION0_MAX
+       RESCTRL_CTRL_NAME_GLOBAL,
+       RESCTRL_CTRL_NAME_LAST = RESCTRL_CTRL_NAME_GLOBAL
  };


+static __init void __rdt_get_gmba_ctrl_amd(struct rdt_resource *r)
+{
+       struct rdt_hw_resource *hw_res = resctrl_to_arch_res(r);
+       struct resctrl_hw_ctrl *hw_ctrl;
+       u32 eax, ebx, ecx, edx;
+
+       cpuid_count(0x80000020, 7, &eax, &ebx, &ecx, &edx);
+
+       hw_ctrl = kzalloc_obj(*hw_ctrl);
+       if (!hw_ctrl)
+               return;
+
+       if (BITS_PER_TYPE(hw_ctrl->r_ctrl.scalar.max) <= eax) {
+               pr_warn("Unable to support GMBA hardware's maximum 
bandwidth\n");
+               kfree(hw_ctrl);
+               return;
+       }
+
+       hw_ctrl->r_ctrl.scope = RESCTRL_NPS_NODE;
+       hw_ctrl->r_ctrl.type = RESCTRL_CTRL_SCALAR;
+       hw_ctrl->r_ctrl.name = RESCTRL_CTRL_NAME_GLOBAL;
+       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.domains);
+       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.emulated_by);
+
+       hw_ctrl->r_ctrl.scalar.max = BIT(eax);
+       hw_ctrl->r_ctrl.scalar.reset_val = BIT(eax);
+       hw_ctrl->r_ctrl.scalar.min = 0;
+       hw_ctrl->r_ctrl.scalar.gran = 1;
+       hw_ctrl->r_ctrl.scalar.resolution = 8;
+       hw_ctrl->r_ctrl.scalar.tolerance = 0;
+       hw_ctrl->r_ctrl.scalar.scale = 1;
+       hw_ctrl->r_ctrl.scalar.unit = RESCTRL_CTRL_UNIT_GBPS;
+
+       hw_ctrl->msr_base = MSR_IA32_GMBA_BW_BASE;
+       hw_ctrl->msr_update = mba_wrmsr_amd;
+
+       /*
+        * The CLOSIDs are shared with the other controls of the resource.
+        * Never use more than the hardware supports for any of them.
+        */
+       hw_res->num_closid = min(hw_res->num_closid, edx + 1);
+
+       /* Keep the legacy MB control first in the schemata file. */
+       list_add_tail(&hw_ctrl->r_ctrl.entry, &r->controls);
+}
+
  static void rdt_get_cache_alloc_cfg(int idx, struct rdt_resource *r)
  {
         struct rdt_hw_resource *hw_res = resctrl_to_arch_res(r);
@@ -1205,8 +1263,16 @@ static __init bool get_mem_config(void)
         if (boot_cpu_data.x86_vendor == X86_VENDOR_INTEL)
                 return __get_mem_config_intel(&hw_res->r_resctrl);
         else if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD ||
-                boot_cpu_data.x86_vendor == X86_VENDOR_HYGON)
-               return __rdt_get_mem_config_amd(&hw_res->r_resctrl);
+                boot_cpu_data.x86_vendor == X86_VENDOR_HYGON) {
+               if (!__rdt_get_mem_config_amd(&hw_res->r_resctrl))
+                       return false;
+
+               if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
+                   rdt_cpu_has(X86_FEATURE_GMBA))
+                       __rdt_get_gmba_ctrl_amd(&hw_res->r_resctrl);
+
+               return true;
+       }

         return false;
  }
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 63afdd34bf33..c149b7abec58 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -93,6 +93,7 @@ static const char * const resctrl_ctrl_name[] = {
         [RESCTRL_CTRL_NAME_MAX]         = "MAX",
         [RESCTRL_CTRL_NAME_REGION0_MIN]         = "REGION0_MIN",
         [RESCTRL_CTRL_NAME_REGION0_MAX]         = "REGION0_MAX",
+       [RESCTRL_CTRL_NAME_GLOBAL]              = "GLOBAL",
  };

  static const char *resctrl_ctrl_name_str(enum resctrl_ctrl_name name)


Did I missed something here?

Thanks
Babu

