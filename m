Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316417;
	b=NpUPlpGZZSMOOlc41ayhn3K5VTFciL+QQTLSjwApiYl9I//pElwi55JmpbGnCzuVugLj
	 l0is/6lMN6bvUPfN8RkQGehgjptJE8TyTpGGwnE4jUiwC8yq9vlFVOAlapUgJsUZDZI65
	 UGinlYD3fMopYvtezRqBKhk0Gts8/svd/4vz/XCXSLeyriAU8FgmUvAOJnu4Yfckb/tMS
	 +/ekmH4Mk4v53/H5C4UH4TMDuGJULqXXRKTCYjWuOggeaYo/81KV4G88hEDz74BEBHnRD
	 kpijraewsVCRymS7B8cJ5HhZrAWnR97Lvd9l/4USLGa67zIYgvFJfr+vWNe3ICvE4Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316417;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nT7kd6Z/kPAWKylHbGx4lPe3zUkcjK9+REmk8WX16RQ=;
	b=a4OV6K5j2367FQb7rupaRZrNNnYj08QBeazM+GMLUABYAg0sbI4qr3bzIx52xMjYw3nV
	 gkOl/YjrGa9Usqjq0rSAujNR5+ucHL4TKvbES/q4g4KDUDZ8hRFD8fKUsehLYEp3C/0SE
	 SV5y29Y5t3zkLFaUv2lkushm3JlxCfXsLM0cykX+gX3E3EXxeHCVPOrroHCFD/lAjHqeJ
	 NP88QTIH/Ew3G7tFNyf7PSYRJnjvTXl3+Mu88ahBjf5K0iwSgCwe4n1OZuF2aWAdophME
	 V/cYGXDvojbEvM8zc3BiDtUOz8px2phy1oCXQVv+FTdyqGlyvNubTZH0+75QQokx1EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fIghR5Nq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012044.outbound.protection.outlook.com [40.107.200.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36AD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fIghR5Nq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ECbYIMfSdawQ9D9QJUxLwuYXhEtOggB56KTGtmB6EiJyx98fZX5WRpl3g6BDbOqWkdTrMHO/vpUqvX8EiM+S6nTKnJVk/5B72KxOpXsjrbVGMjgfdRG2IwF79HH5PPETW3ELz9ywzBoFTrz5mNvLJUM7ycsjmPuXMgBRhC2SoXj95dTEhSvNABt3Mwkvy0gFH6ldjeUaJ3IPFOL6gvsPzX1q5xuq37ChLyFEbUzTLWQWb2PXBF6gn4M4dQhUgzl731EaL4Wcfgz5kMTLx/FoQoH3G13ELnKx1qSPqyL0xdbdeOtX8vkwcCz903NWp5cdBRjOPQEnRymV9jdEF5eSEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nT7kd6Z/kPAWKylHbGx4lPe3zUkcjK9+REmk8WX16RQ=;
 b=hwDH33VkKNk6y1he7foPHI2KCTAGxLDcVR5cipQgpn3AWrqWrk3oiZgw99tAridggfmBYhiHZ7BfExeVLjBXr+mUlN42zzBdVEhIjhC1UzXSyokQS7oJdQHY+MuykuCjEn0eAqkgoggcgkE6rk1Wbf/yK0HLd3PfqwqExeyxHU9KtwPqW6cYH0ymWT80IlVK/bl1fvWiFLfnB1aQFGO+7zb95lGh00qMG/ChebZ/Sl1kgEGsVZG04K5oq8ZGvW2wsO+5dWPLnflt08+aEQDDl/qUB5OQ3MErZuA5Uk2WgIT7+quvljJClzNyXzQtDXLo4wdT/t31wVMtgAzlIcMKlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nT7kd6Z/kPAWKylHbGx4lPe3zUkcjK9+REmk8WX16RQ=;
 b=fIghR5NqXmth1dbMMpKPFF0XWPh37/yxvD2x4bNt2VFdPjPqvWKHzjj3hwEmJqzj+88lFxTlpcwrn4UTPkOzRhODtiOp+9wfPGr6blrsYgpZ4w5FDzuGPJyqMSvwB14pM5e8a9jmRKY36tQAvp/yK3NG2GsTy/CRPtvUdlD+aMs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by DS7PR12MB6238.namprd12.prod.outlook.com (2603:10b6:8:96::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 06:33:32 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 06:33:31 +0000
Message-ID: <0b2d6e05-bd9b-43be-b9ce-eea8bee33a41@amd.com>
Date: Tue, 15 Dec 2026 12:03:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] i3c: master: amd: Add IBI and hot-join support
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0226.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::11) To SJ0PR12MB6942.namprd12.prod.outlook.com
 (2603:10b6:a03:449::13)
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|DS7PR12MB6238:EE_
X-MS-Office365-Filtering-Correlation-Id: 7bae0bb1-93bd-4772-c41a-08df5a755664
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|11063799006|5023799004|6133799003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|3023799007|22082099003|18002099003|56012099006|261009223027099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	b9K7HQbjYGwx9B5lJS8Py19vBt1+ABQIpfxgnd6qSDFK1XdXuAHpeO62S+v5xghi5UC1ob0SnvtFue73uEgCDaostOTfmHbMpIkiqRhT2BLvTrm2cTG1qaotH6HUq+8tnY05XGK7mWhxhYfDLj2HtErnFKOPaHWSEKaITk1Y9bIA7kjYA9rYpP2YRv+WO5RMdgH5fgIcTdCFuRRh1Ov9A1ic43qzPvH0ruQnC0XaPZL1A2W+Tuw2A7vPt6uweoN/ruKEaPo1Ink5VFQez9DPFCCWPTiV2LC+txTmIZ2Nw4YQjvPcU4k36RW9G+PbwkpYq0DIN08LIcY6sw20s1iBDIPmaxmfe7cIkzkdrnWO6e9UIJ97xbIyoGcqv3dY8wE+A3vCKwS+FhZt0XGpMnI6TnUoc8Qh1rFDZg3X2k86ZrYhYJaBB/8PqUaroyr2MOxsxRdyesUrSz/0fuFLi5eXFiJtRcjhIZ32X7f71r8IRUwJPXDJv3u2HOZxNqPKimhPUPwkRs2GHNO8btcFpGJep6sXaQPru/o1E8hth6q8SrpyFlU0SJEIKVf67QfTSfdLeyru/vfjo0LIwn+QBsaI/GXMwpsj9jCcyd1VLT2tm/o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(5023799004)(6133799003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(3023799007)(22082099003)(18002099003)(56012099006)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SzkrSkNVMDgxUTRvL0tCQlNrUHViK0pNeVRRWGxWVzVpZW1jaE81THZqSThU?=
 =?utf-8?B?MTg2cnVWaTIrRXRjcDJ5UmJUam5SK0lWa1NQOWlDK3hIWGFmYTllcGpFZlYx?=
 =?utf-8?B?Q3Q1NDlTbVhuZFpvV1VKVlJESmZzaTNYdnVmMTVlZXNVdkhWSEVuRDBwNm9V?=
 =?utf-8?B?TGFGTnhVakljV0tFdENNb1p3YkVCZlRCbGtid0RMZEc3WE5YU0FJdUM4WnFi?=
 =?utf-8?B?bGdmRm5uMUtza3ZiL1RWNXpKZGRXWlhNMmZRbVZsa09xZ05KaGhBZEVvZWpI?=
 =?utf-8?B?V21VY2tzWnJETmZLSUFJcW0xcGtNS3ZuZVRJSVA2dWV3d2VDcW5QOUtUOXZG?=
 =?utf-8?B?eVQvWTFneVBiU0NGVzZoVzBNUWVzQmorSEJTRDlDQWJSMlhBTXMyb29ZTGNy?=
 =?utf-8?B?K1g5QnBjZWFwZ2hrTWVadi9paGlzbEZ2YWxuZWVWb25haUtXZVN4VlJpY0xI?=
 =?utf-8?B?UExDMEhaRTdZbmJ2NnhLQUhCWHgzYi9YSmRSWGxOaml0b0RZM3dyS0Fkblp1?=
 =?utf-8?B?dk5peGhXRHp5RW03dkh6K1pPNFhjeUQybkhURCs3MG5wZFhkRHpYMGdUMDV5?=
 =?utf-8?B?VDhMSEM1VCthUEw0MURSeTl6WVpKNCtYOWwwTTNIRFpJQlRuR1k5WnU3ZWsz?=
 =?utf-8?B?WDE3eTNmN2E1QzlVaE1uelJ3V0tNU0FhVzlUSzdIdHZqNnNleXBlRVdrelFX?=
 =?utf-8?B?cnNNRlJmNENMakpTYnM5WG04ajVVYjBGZUl6eWMySHVwK1g1TEFzc2RRT3Jx?=
 =?utf-8?B?V3JaNHJhRTF4VUxqbEYwNzdDQWpsMVVxR0N3RCtsVmZIejB2SnlJM25xVk1r?=
 =?utf-8?B?NTdFeWtxbjArMFBGc2ExeVVQOG1LWUFYenVpNy9keHR2OWZoV1ZuaHRFd05j?=
 =?utf-8?B?QjRxdERZa2dIRGJrZFZaZnRXYXBNQVVpamlpV0NYWVNVWlJUeDc3WlR1eUtK?=
 =?utf-8?B?MU9KMVc0cWlQQXZxWlU0d2wxVWFoanRpZlBkMmFJN29RQ0lDK0ZjRnZsZmNq?=
 =?utf-8?B?eEhUWFRLWnJha0g5QVdMZnJvQzBFZjBXdHV2Q0lmODJCRGpnSFVUb1NaYW4z?=
 =?utf-8?B?cFA3RE5iUW5ZUjhnTExiVTJnTGhWbkxWZjlBNmhzSTJoWlBSRGFtUHZOaStv?=
 =?utf-8?B?VlpGR21MU2dMaFgyQWk5eG1MYUVoQ1hjQ3VMUjBYKzE5dzJzcXlTNlYvTnAy?=
 =?utf-8?B?T2daZXFwUWw0cDV1NHRmR0Y5YWVFekRQY3I3eW9YU3hPY2o4NVV4dkwvempY?=
 =?utf-8?B?VmtnZ1dFWFcvRjhMekxHRUVpaUk5ajEyclExNDNJbHZWRWE1S3VCaGI3V2xM?=
 =?utf-8?B?TmhHR3p4WmY3a1Q5T0EvaTZ0anc0K0Nkd0hiU01mZFdYUWJLTWJQVkR0cm9j?=
 =?utf-8?B?UG41ZEw2c2Y0Z1JiVXBJNHV4Zzh5UWhMMTRsMFVpWGxIUGV6WVVKeDZQWnVq?=
 =?utf-8?B?aXVhV0w4a2ZmaGVmSC8vaXJkN1o0aFhpcmxEbmZtL2g5TVg3blBjL3VtRE9m?=
 =?utf-8?B?aFlNTUdZakJ5S3pYUlVxVDdhNVM4RHdWRVc3MU13bzVSN0FkaHQ5L0JLTW9j?=
 =?utf-8?B?dTVZK29qaXpsZVhkTmRCQWJLTElnajBuVTRDZGdqYjJ6S0I3amZxYkxLRXJq?=
 =?utf-8?B?MmFTSzRLUmlLL3MwSTBjaTBiRmRqRnhNUjd4TWlVcG9IRnE3Z3I0ZU9vd3d1?=
 =?utf-8?B?d296bERTT0lvbEJJZTdQekwxUEo5SUJEK2ljZVhjMVkvRUM3bytrenNiVWlQ?=
 =?utf-8?B?aHo2dTVIc3E1RXBPT1dOdG83elZGTnI4YXFsMmV1c0U3VGl3SjN0ZFF4b0pS?=
 =?utf-8?B?Z3BmTW84MzhXRnpZTnVXWlAzWWwvYWdxMEtRWHZlZG5WWmw0NW93anJ6eWVa?=
 =?utf-8?B?K2wydXBmeGp1d01TeVVUT2VOVy9FcHh4YTF0K3Jlb29JREc4SjMxdnd2dFN6?=
 =?utf-8?B?VmdiNzN5TTljS2dQZkVYOUM5TU9xdDFqRHZ4d0JkZU5XZUQrckJQY0trRkxC?=
 =?utf-8?B?RmRyTnF6VHVweGFjM01YL3dsYm80QU42MTdtajVxL0FFdHZ3R3c2THRvd1Vq?=
 =?utf-8?B?d3BWTDlGSjhLZ1hnZE8wTlJCZWsxbUdtK1ljR1lxYnJTZmhoTSt6NUM3azZp?=
 =?utf-8?B?T1ZlRWNHUjNUZUl2SHUrVnAvNFFSTllkRjh5eTFQeWg2UTdMRHNwUWNnT0lX?=
 =?utf-8?B?aWpvQ3M3QUpvMUNTRHhNdnoxWm1pbjFDK1ZnR3I3SGM0YzhLblFoaWhldk50?=
 =?utf-8?B?TmREUEFWbkRjQjVRSit2aVUvNlFSbTh4eXlmTXM2c3dHZEJNWHVaUGZrbTU5?=
 =?utf-8?B?M25yc09jNUFRVVNvaXRya0RDNjVqOU95OS85Z1MwYkFydVptbmg5QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bae0bb1-93bd-4772-c41a-08df5a755664
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:33:31.9008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2PuoHgJUHFVeR4K4eM0zhRPsTg5+8iji00m1NQcOFZ0uV/SwRwmBVJ4NYanFSyp20HJAas0M9EjUIynW4Jtflg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6238

Hi Frank,

I am addressing sashiko review comments [1] [2] on this series, let me 
know any comments from your side. I will combine the fixes and share 
next version.

[1]: 
https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=1
[2]: 
https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=2

Thanks,
Shubham

On 12/6/2026 9:42 PM, Shubham Patil wrote:
> This series adds In-Band Interrupt (IBI) and Hot-Join support to the
> AMD AXI I3C master controller.
> 
> The controller interrupt remains optional. IBI and Hot-Join callbacks
> are registered only when an IRQ is available, preserving polling
> operation for existing configurations without interrupts.
> 
> Patch 1 adds IBI reception, per-device slot management and recovery.
> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
> Hot-Join acknowledgment is disabled by default and can be enabled
> through the I3C core's sysfs interface.
> 
> Changes in v5:
> - Drop the capability-property binding patch; keep interrupts optional.
> - Register IBI and Hot-Join callbacks only when an IRQ is available.
> - Handle IBI completion on the falling edge and recover from errors.
> - Fix IBI enable accounting, early-termination handling and FIFO draining.
> 
> Link to v4:
> https://lore.kernel.org/all/20260909071340.3649271-1-shubhamsanjay.patil@amd.com/
> 
> Changes in v4:
> - Patch 1: Restore v2 DT. Keep xlnx,in-band-interrupt-capable and
>    xlnx,hot-join-capable in the AMD binding; do not move them into
>    i3c.yaml.
> - Added Acked-by: Conor Dooley tag.
> - Patch 2: Probe "xlnx,in-band-interrupt-capable" again.
> - Patch 3: Probe "xlnx,hot-join-capable" again.
> 
> Link to v3:
> https://lore.kernel.org/all/20260908094257.3196120-1-shubhamsanjay.patil@amd.com/
> 
> Changes in v3:
> - Patch 1: Move in-band-interrupt-capable and hot-join-capable into
>    i3c.yaml and drop the xlnx, prefix. Keep the HJ-depends-on-IBI and
>    IBI-requires-interrupts constraints in the AMD binding.
> - Patch 2: In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
>    popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
>    address. Call i3c_dev_set_master_data() before publishing the IBI.
> - Patch 3: Probe the generic hot-join-capable property.
> 
> Link to v2:
> https://lore.kernel.org/all/20260824044835.2924141-1-shubhamsanjay.patil@amd.com/
> 
> Changes in v2:
> - Patch 1: Renamed the properties to "xlnx,in-band-interrupt-capable"
>    and "xlnx,hot-join-capable" and expanded their descriptions; expressed
>    the interrupt requirement with dependencies: instead of an
>    allOf/if-then clause.
> - Patch 2: Do not lose an IBI raced with a transfer - the IBI ACK is now
>    held off for the duration of a transfer so the target retries, and one
>    accepted just before that is delivered through the normal IBI path
>    instead of being drained, which could also consume the transfer's read
>    data. disable_ibi() returns early on DISEC failure instead of
>    disarming and desyncing ibi.enabled_count from the core. Added
>    synchronize_irq() before disable_ibi() returns and before free_ibi()
>    frees the pool. Reworded commit message accordingly.
> - Patch 3: Use the core's i3c_master_queue_hotjoin() instead of a
>    private work item, and only queue when the design is hot-join capable;
>    the core owns the work and cancels it on unregister. Reworded commit
>    message accordingly.
> 
> Link to v1:
> https://lore.kernel.org/all/20260814115155.3974988-1-shubhamsanjay.patil@amd.com/
> 
> Shubham Patil (2):
>    i3c: master: amd: Add support for in-band interrupts
>    i3c: master: amd: Add hot-join support
> 
>   drivers/i3c/master/amd-i3c-master.c | 640 +++++++++++++++++++++++++++-
>   1 file changed, 620 insertions(+), 20 deletions(-)
> 
> 
> base-commit: 1b9e6e5a451a0d3b74b6cad85920b77bcf32e221

