Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653816;
	b=C3iQ947DixKOVxhXxZvwnGzRdwb+YEHYbqi33QeX0MH+Yk84FyT/UN0hY00Jm++KMSA0
	 ARxji5GZsVrPlcmeanXjEi5y9LuyyJDTeyr9CY7or29LMEeEQxNswelZrGpBf3zxn8Lu0
	 Mn21BpwLGiPAabSb+bstfxVx9WG2+nMMZq+4YuocZZetmVNHXHpdyGFYuL+Jj0CQ638rV
	 tQwvBLFAmLUSUs3oFSf8s+2s7a1sEcRsQjrKjt+J9TeU3carhUVbjc6RKiINUZ01/v/r1
	 3T+Oiaq/AbB1yrbcV/wL1l8bYutwSl2Sk1zKB+O7Kd3KcbjcfChYnipQ22j9LFnEscQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=sw7tmPB+Mgm72m4zu3R+/MBOcbWH69crfHBau1gY6lc=;
	b=jtVLUp2Qn1LcotFxjtmDqKKYk97DJGiKwwSufgTURFbdUmwH7fWFp4kEHYqn9zb/AEpi
	 mf+6bDxhfGMrfSHyn+WJEcKRCf3ZzmGyXHbXsgJJkYcZ7SDfjDw7Spwsx+lPvbRPI7Xp6
	 K1qrOzrtBFSfRSvdaLzIngj+oB6G5id/B0tuK7nMbBJ7zU6lT4+xeVj+7VSMGfuL606KV
	 xg1CXa0qguS4PMWhFbyf+VuZJQkodoxl2Sy0qOeEASKPu1GGuVeER76FdrSJiRu0nbvcC
	 mcNuQzyuvCUjySnpE59XYs/FSTfdPQMIeHVNEGT/HzP4m70wIqzrGdhC0OPUgMYPZ6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uUTokVaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B69A606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B69A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uUTokVaH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WzOW5uxUcru8+D+oWKKG+fQHMGJPKpn5oVnfOUF8whmsgkmcFoi4edxWvJlrfGEhdSbDNHa8wjOXigMb3ddC27x/visDbA/PH4kJ114nQV8x1kzMj+wbF6gcAUigH1zoZJfrkYcU5o9ufsWaLof4JCLDLdHFNb7ESab/t7WSoSNuBBHhbzkJyOTnH9Y5K1jy38F7jdsg2TsqwZgpUxHffnmojxGIJrlNf1mkTBRxWroKEx6PQ7u6P1GMiig0V6mpXDIe/xMOuvnWouSNWutlvGQDBoTOM6/9Ot2i5gdNKR/bVV9xL6G2dvVAbv+EIuxCllogUHrvn7LzOvXVCu1svw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sw7tmPB+Mgm72m4zu3R+/MBOcbWH69crfHBau1gY6lc=;
 b=ifrwu8zsTh+SXGVdWfZ2Q44MvRtg6rRnToCjjC6fNHcSzfXyAyr+mUXTiXI+HDzETtOf1aRzSLb5Th16Ajxq7Wp1zMb7f1E7gZ115ZMzZO/TwltLg/jV/mNbkFQ5Wghfir+a24Zz85aayfPr1rTb59+cRI0fGrLq6lajK2OJ3B9yfM4DoqW2/1Z4wTZKo1n7I36v9XD63FE2P5WS26QYXDVIWFZrBibnSLCzw8VbdQ6en+FRNshCLwkhrbdUs9OXOCq5rUSp0ABDULIw+6e/+ss8jUrLCZOKGdm7HVnCiOUxuhhmJuihMToqgqTdR503ZOTES2ZXh0I92I2my0YlSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sw7tmPB+Mgm72m4zu3R+/MBOcbWH69crfHBau1gY6lc=;
 b=uUTokVaHIZIZLp0Qsg4J0w/FbsYywWmkguBfdDP9LWDsQxt17zSgsSp4TIDIKM+/mpNOGCxxLwgiwGFISfgfdK8sE0PBwsYwP+53Vi60ab43ODsAzDWQi2+gw6WJ1JY/PNq/i0fj4VQ0V2DmTW4ijizaSBLepWVrWlh48zrb+vc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 PH7PR12MB7841.namprd12.prod.outlook.com (2603:10b6:510:273::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:30:03 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:30:01 +0000
Message-ID: <793bc3f7-3176-4978-a4d2-06e445b273d0@amd.com>
Date: Mon, 7 Dec 2026 08:29:58 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/amd_node: Do not check the value after a failed SMN
 read
Content-Language: en-US
To: Shankar S <sankara1626@gmail.com>, Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>,
 linux-kernel@vger.kernel.org
References: <20261207114753.1203617-1-sankara1626@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261207114753.1203617-1-sankara1626@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0P221CA0019.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11c::8) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|PH7PR12MB7841:EE_
X-MS-Office365-Filtering-Correlation-Id: acd46275-c2d8-4a9f-f89a-08df546e9385
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	L6W1qos9VOGWlynqlnIuyMWyEXHkbpQHuwsbIi+UaXUylP49ESgBX7Lj35FP5EW4dlFsoxe/F8qyAFXlaqJctP44USyRlWq+Ka2lUI4UJMP/SztF2a5wob7XHj5Zg4XeUVOesD5pg/0ZNdYRxAqWVaVd+OzcmPU7X7V0ljpR4nC1As2sTC7Cjzx4Cfw12pjZILetWIod01d2bRSgiSj5MQ5Qd33rlCMP3Favv8ZsWe6sOWNOhx/O7FN7yBr7lN2md755UUw97tR7D6nhP3Tr08vVkjSTigYltXkjw68x0A+WHCzmuU2GcXiAArEHbv7RfBoQs66rFnErajAOWLOGanlXWArJ1qpeaZdL8LG3Mk8TSF1kxbQD7zEreiJTaiw4teV+bvuV6Ri1g8AHQ2gFa1GlKHYgu7zb6wXE0x3t9Z8+p5jFeIoe4JqRMxOJVgSYMzByYFJSUIcCErRuKvXkbghNm/5uUdRF4B0YtPLMGKg0wXCOJzPuYVo3SHTnmcwu6XZyB2Kxl5HiT28153gHcgnFNHpg5t91NnKGSU+igh51hNpz/sz3Nv8LMCp8TTXs7vd5zltdC0uyuIIcTXvOaIeuwoxQGT51laCnYOZXqf+b4i2HbYKrF5aVWLn1wEKvcd1es8oXIXA660VTZZvusZAKEkvzK80cFi/g0xr1kmI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFBWQm1kMmxudmp1R1ZjLzhHN1l6aFZzd0o2MXNwQ3pQOHB3eVdWRzFiczhK?=
 =?utf-8?B?cFRpSWVPb0w3WU11RmZzcmVGekswbkZWMXl3L1U3OWtkck9XbDd5RWJrQ1JD?=
 =?utf-8?B?Nk13N3pjWXVVNk1YZ1kwYm9kVjRWZEluS3JQS1FPTTQ1cEIyMEZmSG5raGhw?=
 =?utf-8?B?SUhlNThsVndTL256SlkwRU1hWFRjRVA2VHp4SXBPM3k0RjFVc21LSEV5dDQx?=
 =?utf-8?B?NFhMQXRJc3ltNTFjTFVObWI2bGxaOVJJYk4rcEpOcTVnZzVld2RWZzExdzNN?=
 =?utf-8?B?YUkweDRBZkgvTkdFWitCS05zcnF3UmZBUzFwMlM0TTNXRmZldVN6S1N4QWg5?=
 =?utf-8?B?TlFFSkIxQUZPZ24ySjhxY3hIOENnVTlIbWNCZTVDb3liTjdZNmFuamt0QmJ6?=
 =?utf-8?B?K2Yzd1pUa2g1WlhlVmVqaThIWWF5bi8zVFJZKzQ0THpocEErWTdUSEw4d3hs?=
 =?utf-8?B?WkxiR1RPRXdOVUxUZWczRkt0NjZSdGpwZnloZmlkQlRMUnZkS1RpWGpoYjlz?=
 =?utf-8?B?U2xiZVdIbVY0RTNIa1IrVVVoai9aSFFXZFZXL2U4QnA5d0xJT2pYdnlDVFJC?=
 =?utf-8?B?SW9YOXhvNjlWNU8rV3BXTjdrbFVXVml3azlhemdqZE9NKy9mYTdCckw1eVVV?=
 =?utf-8?B?d25WSkQ0U2s0RmpoMnM4VzV1cnNyeUVhR0EwU1AreVEvVFFPRWhieStSWk5y?=
 =?utf-8?B?UlVoSlBZMHNJZTI1U0crbnNPSjdZNklKMFNCMWxOTkNjK2Z3ZzRDL1BPcGY3?=
 =?utf-8?B?TWJ6cG9QM1p6UXV2R0YwcXlnaWw2TGp5emR5Z0VWZGpWRUtEZmJmSHR5QlpD?=
 =?utf-8?B?MUdyMmdoVDRsQUtXTlpxWjBYSHVtNTJ6WUs4aGVEaERJbHBoeGM4VlJQcHh5?=
 =?utf-8?B?ZnV2R0Ziem1ERjZLR3ozakRYdjB3K0dTd1RHOXovN21pSDRIa3c2MmpING45?=
 =?utf-8?B?YkJOZ1BwYmMrQk90cEEzWnpPTU8vdEk1ZVgxOW01aERqamkzWFFSRVFEOHcr?=
 =?utf-8?B?UUkyRkVzdXlaOWU1VkhoRHNHK29UTCt5NWRHM2ZNUlRac0FUNk8vZjYwOGEz?=
 =?utf-8?B?WVRCWWtxZXBuWDVXM3FaYTBoL2E2OE9xY0tVTCt5MFVkZHg4MkJGTHQ4OWlG?=
 =?utf-8?B?OEh3TVljY05uQzRpYnJ3T2RGWS9XbTBVanpWaUlERndhelV5M1ZVRjBicHFK?=
 =?utf-8?B?VjJRdlJSV2tXWThlSGwxUWtXNGdvTnBIL0RCaURkQ3ZOTDltUzQ1WWp5WkJT?=
 =?utf-8?B?QTliZnhDUDNTNUk3LzNESWZLalZqSlN6YVBjSXRsWndRb3dHdzJEV25EZ0pt?=
 =?utf-8?B?Q0ZJRktsRk5DWkR6RWdTTW16d0tobWNQcmVJcmVQZ0ZNZ2wrV3VNZlorQ2ww?=
 =?utf-8?B?ZWpabVU5MFQzWDYxQWl2VmhqL2k0c2swVUhwODJNZG9CcU9LNWQwZml0M241?=
 =?utf-8?B?ZEUrNE9OZmhQZlJQUjNDUXFnTVlUS3NCQkZSSnFiZmdpV2ZBclhQc1YwL003?=
 =?utf-8?B?d1ZpcjRUTnVzdFhXWmtHYmhGMHBZYWVoTkFEcXhPczd3MmVrU014MWRueGtr?=
 =?utf-8?B?cFkvRmgwS3dhUFRFaHlveEU3MjE4S3U5anV2SFlVakQyL1dlVjhHVE9SNDVy?=
 =?utf-8?B?dzY4YzM0KzVZMnFUWTRTbDhhMzlOZC9EcVRjenhneFFRTWJYdGU4WDNaQi9j?=
 =?utf-8?B?cVA5bXl4Yk5XTVdNcnd1ZjYrOXRtWHBUbi9oNXM4Snl1cWt6QVFGdjRBZEdC?=
 =?utf-8?B?NG1CYVRQaXE1aEN3bk5GZ092SDVYTUIvU0tiOTcyaWwvZFVUV0ZKd2FVbnNw?=
 =?utf-8?B?UStkekcwc1kzb1ZnWWdaVTF5RXVNa05RQ203NVg3ajI5SCs0N0RvMUpMcG1Z?=
 =?utf-8?B?RHVKcTZ0ODRYS090bDY3MDkySXpzK2JyMitxRFpYeG0zdHYzT0RGbkFIeFpS?=
 =?utf-8?B?SlYxM3BqdXFESUw0MGR0U05JeUNsQzltT2xDc3A5Z0U0Q3E1aHBjaURzL0VM?=
 =?utf-8?B?TnBrQjkwQWdWQXc1dENFOFUycjJ6czNvbkx4YXZ1UVR5bkJ5d1ozSEprdmFM?=
 =?utf-8?B?V1g0ZUxFNGFVWVFhQ0oycHJUT3NtcUdLTHVPRTVrejM3ME14bWFQNG9yS05l?=
 =?utf-8?B?Z2c3Rm9mVi83MDdhQnd2TkQ1TWdTU2ZjblR4NmVQbGFPcTlxb3RGcUlqQUh6?=
 =?utf-8?B?Nm1VWkFNOVBoQ0lzTVlFaXRDa0toZ0ppa0VnUU5kWnJKWXVoWU80TVZwNHBS?=
 =?utf-8?B?N3dSc3F0LzFvQ2Rla3Q0NW1OOWsrZXVQbitQQzVlbTdFUUluMFdnWGk1K3RD?=
 =?utf-8?Q?4mAuyYt0mkE7nPMMKl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acd46275-c2d8-4a9f-f89a-08df546e9385
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:30:01.0129
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bs8w9skKb3S5ru4usMCAcJnX1vTfivPZ1Ckm9NGohZCUmTMg1ix/qqS0hKNcmJyVjrAbTJCDwVbO/5r4IQ0tuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7841



On 12/7/26 05:47, Shankar S wrote:
> amd_smn_read() tests PCI_POSSIBLE_ERROR(*value) unconditionally after
> __amd_smn_rw(). If __amd_smn_rw() failed before reading the register
> (invalid node, SMN not initialized, or a failed index write), *value was
> never written, so the check looks at whatever the caller left in it.
> 
> For a caller with an uninitialized variable, such as smn_value_show(),
> this reads uninitialized memory and, if the stale contents look like a
> PCI error response, replaces the original error code with -ENODEV.
> 
> Only check the value when the access succeeded, and return a zeroed value
> on any error.
> 
> In-tree callers check the return value before using the result, so no
> functional change is expected.

Why would there be an expectation caller can use the pointer data if an 
error was returned?

> 
> Signed-off-by: Shankar S <sankara1626@gmail.com>
> ---
>   arch/x86/kernel/amd_node.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
> index b7926ba361..feb86c03e3 100644
> --- a/arch/x86/kernel/amd_node.c
> +++ b/arch/x86/kernel/amd_node.c
> @@ -120,10 +120,11 @@ int __must_check amd_smn_read(u16 node, u32 address, u32 *value)
>   {
>   	int err = __amd_smn_rw(SMN_INDEX_OFFSET, SMN_DATA_OFFSET, node, address, value, false);
>   
> -	if (PCI_POSSIBLE_ERROR(*value)) {
> +	if (!err && PCI_POSSIBLE_ERROR(*value))
>   		err = -ENODEV;
> +
> +	if (err)
>   		*value = 0;
> -	}
>   
>   	return err;
>   }

