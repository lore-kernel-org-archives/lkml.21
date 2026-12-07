Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656437;
	b=O0q1n0QljvJNfp7UTpWm4410Y1ZKVP7LoiOkEHF8gh5uF6NswjiDM65GYiNCAYr2Fpam
	 qTdEHnVp8N7BQZ9vORDZv1xEsZo2/oA3d79U1VnXT3wpD69jb0KXR8fvBXaw0flLgescc
	 MFaIOn92kJrT9ghbpzCrYXFQSGNEYvDT7cL+s6VLjCbf0kLG9G+pyI1jVE6ya4Y3gF0vo
	 oecnFb7S3IQ6vGXxjrNmozN5DoJsSBh+wGoa/IK3eZB5Qei7lE67hG0BdV/1oplonMTJY
	 StTvw3t3/mF+Z3jMWM5+487Axofhgqg0vHsqH281T9vHy91hLk4OMKpcofLe0+4pMcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656437;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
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
	bh=dafJTOIaRo2thMs0tqBqGJhh5kbw5AMrR2pgtu5qvGY=;
	b=AqLp8dsKXxy07Il9JXMtNtT3x77AoIeQBHacZd5Y4ALCmXs0P2G6lwSlv3C0zR485I56
	 W3m9bxMrMpsOjWMTJiyvVml5JkqvZ3cZ2WM64lFeJp2DA1qHbNChO1+IBKSnUK2Lj1nA/
	 VrRw+YahRy7eYCM3+wMgj/ty9i9vBcxDQyfFzUuEqKwME1GmDN6S+S1DlymWpiqDeSB2r
	 +9KJcbH6npyyu/5HbvkUug/0h7KAClqTZ+0+TiRYLCxPj6OLlfGps3oMKimS7qerg740i
	 Wvuid2bH7MqYiMY5xXp+bVQPemXbdGpXbURSOzUAyCZdZKVs9RMbbLGXvgKXvRUmHwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AvSblHz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013056.outbound.protection.outlook.com [40.107.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189EE606A69B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189EE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AvSblHz3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GfknKQKpZY/obRVTRLxHMyDW/LxEjqJIH9Qij2SZDhgsGPkLWC6wWu8duLwhATrrjm7LqIKqixNQevEXFdmEAaQ2/kCB+j6+dY75xkm+jB10zjXFGkBHfbGJGn/XprOA6scSUWkf/7F9iaEu7BJH471XpnWXvUdp+hkVvoEPe8IwqO9+l3gymI2BDKgV1rroNHyrRMtQVnZmLK64SFoaP52BzDq9XOZJTLT4BkmJe7ymDjEzmRFo7NPGmN0rXs2nVHI8hP5RcCjbZLx9ZQGCjH7oM+4I6VZ67ZmoepHqCY+rwr1RHmwTFdWo6SKYGcrS5YPGMJk5qYLPrNyOEBPp7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dafJTOIaRo2thMs0tqBqGJhh5kbw5AMrR2pgtu5qvGY=;
 b=nYFwvM0uj6XL9q1One9HYqDp40fIEcba4wBk1aOuQvbjKDiOJE7mLWC+8RomdXxmBQZSjHNnuCso31ohGRz9alvi8YRiCSVE0KzxAJZhQkIOsFbjgYFQNgTJnZHCJk/cao+ff7wlHoOi7TBiVYdPNfy3j2zF1BD8xLoCb+5wdowiC6+JL/KyyGJQxO9Of3ZRwstOoQd1WSOZwlTqEeSIgeSJCWRvy+xmHzr4Bai+/N9uApfocirAskQqtDoZNS3DHwzSKc8HBZ+jPngdy9dN4uwo8sxOKFi29EEXiWMSQqHeL6bI/LoBril3mlP2kZSe4LHe4neDHx6z/RBjgljs2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dafJTOIaRo2thMs0tqBqGJhh5kbw5AMrR2pgtu5qvGY=;
 b=AvSblHz3lGkkn3tCdsSC1kVoNRlyfCocEau8+sWIAsKMdnfz5T+MXhOKRX/eetI2fgqOAQBylzE5fNHeaEoDbCwN3G3lj7kS6T1tF/tlhwWtuKskV1RJkAI90l8LTVJMkTBPMfff+9l7OSmkvXRy/2VvklemsOJBD4Idh2MgyUQE9DL9+qPeEGlvhvRUdG704aLb68/gw04+vcJuzvOeTpcRsFjBUlr3uW3yJSpOWu3OEKqswFu2Bm2pvx6/AM1Hx4fMmoruJxrMzj4y3t/29Svs/YqdYd0wKCBf4zBOpLjkpWCyWJrrukCQDfg750j8CPZcKnL9GuQec9qPx3aOaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB7367.namprd12.prod.outlook.com (2603:10b6:806:2b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:13:27 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:13:26 +0000
From: Zi Yan <ziy@nvidia.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Valentin Schneider <vschneid@redhat.com>, Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
Date: Mon, 07 Dec 2026 10:13:22 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
In-Reply-To: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: BLAP220CA0030.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:32c::35) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB7367:EE_
X-MS-Office365-Filtering-Correlation-Id: 05c9bd96-3ad0-4456-4f0a-08df5474a476
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	5tefGT8b7jUAaot2IXz+siV8H24EYyGDuGEL4ak+I4EFUHY0wvOHvNyKqgMvTiUetFgWRh5SR50tA+odfH3kT19ubbGK7y3dChTocOUXaQ0GN4YBCMAyA4NIpcInX3fxWRxOAOYYvZMPvZgMqf8+DnZuyX38v3tACpbd5xpacx+sxoioIgn9Bo7SGwSfLwwsM0NeXaj0GzJLOhreXuPOkdUHJZLSswIbDjWc87AO4XM2vRuTD0Xso5oKJvsOftwaPUSXNR4pXSfoBk0Jx+yDvvVJIRXkpMcIv6TvO7MtbUnAnzAys0Gp4J5qtle9QOac6XV0TmMu0jmKeueu75o5K9MjZx13X3pp8pJ4A7iFjM7JEKplVSc1vD7Va6ZiTwKKwu9TJ8LMxcLsFzJzv3xpVinxIj/8ndgs5LvUUJiZyY/yVz7aIApYrrwkmlHYOj2YZbvHBbhaMviaJsCS0ZAh9NbLuJUAgpBGlY8hQsU9OYt5X2BkX1oZHHNpR24EO7x+78//WKkmPZcIDhKrkQjFo0RufwmVgPDCwZcHp8Cyef2u3UaBGckU4fiJy2buk9TZ2XQG3xNpgiDo+yoqke3I81cg5TLQFeqjHuxhSGLSa43QoltUV1JlZ/8LgXnMvj9sGOx8H+0OwB/bVWJAJBq4Q+KUmkS75Ofga+vWrbWZ6Qk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ellIR0pGS1pFVG5HQlB0dzVZaEc2dkU4UW1BbkEwcFk2ZU1nQ0x0Tis5Z0cr?=
 =?utf-8?B?ZEt5MHdlZVVkUG54MTFHZVkzRHFNUEpyc1B1ek1yRGdLYmhhakcxVkFjYkl0?=
 =?utf-8?B?bU1kR3dMVXROZUt0eWVkVnFBR3NBM0pMYnFEbENZa1QyNVM0dzFucG13WWpN?=
 =?utf-8?B?NHVWTjRWWThyWXlaZVA5aXIzYnY1Tzl3N2lBRi8xZ0F5dUVaWXJWTlJ1cDQ4?=
 =?utf-8?B?UFdtZHZMZlhYUllPQmROS08vQTNIUzdEZUxTdmVleDFPcC91T0NQMWtzaklE?=
 =?utf-8?B?MFBidmlpL1FWdDM5OE9YamtkcmZLMlh2a3NDRUlKRVhtektrUHFoVGFJVUVs?=
 =?utf-8?B?RmR6eENVcWU1MzI1THNUbE5YS2o2Vk12d293UHloR2tucUN6MWp5aGJpSi8v?=
 =?utf-8?B?WHd5SWVpTGZkdjFzeVRRa2Q3VDhBVURzUXViRTdUWE93Tk5LWGRMQlVJUU80?=
 =?utf-8?B?OG1HbENCRjl5b0EvU0dSbStJcVhUYVZJVGxjeWtpMFphWkQwZmF2cnhtbmgw?=
 =?utf-8?B?R3FBVGpWMnYzaDRVeWMwYVF0SExmdVBMRFJuelorZ2cwVjdIWVJ5cHAzSVk4?=
 =?utf-8?B?UWNvU3B4blN5bkN2S0F6dU1mRENJQmVZYmkxZFBwR3J4YkNPcHk0TE9WWEFP?=
 =?utf-8?B?OHp0VGF3SC92Q1hhL05lZGd6THFBcTlkcENaWVVZWi9KYXhsSjhtM0RlaDFK?=
 =?utf-8?B?alk4Wmd5cFNkYUdzbnpmc2JBazA1aUJDSHlXODFiYlVkR1g2cmZVOHBWTjRU?=
 =?utf-8?B?Q3ZvRzl1Y3llT0Y1c0NwWkxWMlROU0FQODl3SDV4S1RUeWFiQXd4ZE5ZTDBx?=
 =?utf-8?B?WFRBMU91UitHa0ZVamJVZkV3K2g4Y1hsQS91QUZ6UUNKUTVTUzNic25jOG5Z?=
 =?utf-8?B?czQxUjVhUyt0WkhpTlJ6UUtpcEQvUHBuckFzVllUMXJhaytDdWNVSzd5VWpx?=
 =?utf-8?B?VnhLVmtpdnhVcnZwOFlqNVNuU0hHa3ZtbHdWVFhMUXZuYXN1MHpQbEdGbTNa?=
 =?utf-8?B?SGRSS2FjSU9wbTRTWFBsMW92MU5BSGErYWYwSUV5QVhYSkkyQVllVkljbW9P?=
 =?utf-8?B?UVhQV3dWMDluRmdLZmY5TWJPOHVhUjN5LzBwMDdUZWVodXd5K1g1ajlXQndz?=
 =?utf-8?B?Z2dORkllUkYxTUlZY0VBczg1TVRRS0FXM2FzaS8wcnZVTUFHVURZRDFueHNu?=
 =?utf-8?B?ckVKU1BKRGhrNXRTTjR3MllvWS9vcFVVMTAvMTZuTEtROWxucWt3aUxVazJX?=
 =?utf-8?B?ODhETWRmUVZjL3d4VGFudnNEZVlQUVFsODczaHE3ZDN5S0RhS3RsamptTjB5?=
 =?utf-8?B?cmp0TWVNWWxTMnhrS202SFhhakpSODNwN0VsZi9YYnlaUitCbE1nT0tmeFNO?=
 =?utf-8?B?UlIzcm8vWFZxZ1Y4YWJBV0gxY3BNbG02b1pJMUZCYmJOM1pQWDBwNDV6RzNq?=
 =?utf-8?B?RGs2ejFxemdzZEhNT2lqbW1MWUhYTVpnd0IrWTljV3BKZ09YQlpQWFY4Yncv?=
 =?utf-8?B?L1RBdklVNy80RTRMMzc2cUk0eG1EUzNSaldTY2xpUFBrTFpRelkrUDNOWERJ?=
 =?utf-8?B?dXNod2VYT000MzhENFFPU2svamZhUXpjWW4vNnJzS2xhM3Z2ZWFrMG1rNlVV?=
 =?utf-8?B?dFBKM2pvNTNlMEtKbGN6YUkzVTFVbFFWWmM5czdrN2FzUmVMWTJ0elR0VWtU?=
 =?utf-8?B?c1NTbzE1SHV5U0t5YlZOV0s4d3F5UWg1VlVWN2hRRXliVCttY00xdHlyNmM5?=
 =?utf-8?B?dVkxVG8vZGczSnZwSndKVDNXV1NTbGdiQlZnakdRdGxPVUlvZWFWa1hLL3V3?=
 =?utf-8?B?dG9qazN4Sk5kVkQ4RTk3MnBHZXdzM2pkaGZQYTBuNjhLcDl3R0VaMkUyTk9F?=
 =?utf-8?B?UGVBeEdZeUVZUkFMb0FvRis5WEs1N2kxY2lzbjZqT3grQWhBQ0w1RjM2bjNO?=
 =?utf-8?B?MEd2MzhOQkdmMTQrajAwTjV1UFBYM0p6a285NWJENzZZeTdMV0hNeHdlb2VI?=
 =?utf-8?B?U2Vwd3E3YldpRkltM2lkcXZsZGlWSEkydTd0QnRHcjFyL05naDdlamZYaEto?=
 =?utf-8?B?cm5tSGxTc3dDUGsybUFycXBWRWd3ajJwaFVpVVg0Q0lVVUd6eW0reEJpZkIw?=
 =?utf-8?B?S29TRGtsTFMwcmRsSm9FejlRNW9yVjVOK0NyZmRVaDZheHdFRE9TSFdJWmU0?=
 =?utf-8?B?ZTRGQXlRWkJ5blhkMXA2OWU4enQ5YzFFSE0xcTVOVlZHSng0ekwwUFhYc09q?=
 =?utf-8?B?Y2svNUF4bWFXWjM1dVRWMGlSeVZUbnFVT1haSDBISEVldzk1SGs3K1JTa3Mw?=
 =?utf-8?Q?sgAOOdLkQrkUmGVx66?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c9bd96-3ad0-4456-4f0a-08df5474a476
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:13:26.3422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iHu0ArWXd2jLNLnNJUlshd5jXdUXjLYSDNqOSARDtJBLV0GMLqsmvu3rUb/hFoPG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7367

On 6 Dec 2026, at 6:38, Qiliang Yuan wrote:

> NUMA balancing finds out where the memory of a task lives through
> hinting faults, so it has nothing to go on for memory it never makes
> fault: DMA pinned folios (VFIO, RDMA, io_uring registered buffers),
> hugetlb pages and DAX mappings. A task working on such memory gets no
> preferred node from it, and the load balancer moves it wherever CPUs are
> idle, often to the other package, where every access stays remote
> because the memory cannot follow.
>
> This matters most on machines with several NUMA nodes per package, where
> every die has its own memory controller (SLIT 10/15/25/27 for 2 packages
> of 4 dies), and for workloads that pin or use hugetlb memory by design:
> VMs with hugetlb and VFIO, RDMA and io_uring users, DAX.

So this is about improving CPU placement for pinned memory?

>
> Patches 1-4 sample the accessed bits of such memory from
> task_numa_work() instead of making it fault: no hinting PTE is installed
> and nothing is migrated, which keeps the reason for commit 03aa8e4f2732
> ("mm: mprotect: always skip dma pinned folio in prot_numa_skip()"), and
> the accessed pages are accounted as faults on their node. Secondary MMUs
> are tested, not cleared. Patches 5-7 record when most faults of a task

What is the rationality behind “counting accesses as faults”?

> hit memory that cannot move, and keep such tasks inside the lowest NUMA
> domain around their preferred node, in NUMA placement and in load
> balancing alike; within that domain they are still spread as usual.
> Patch 8 shares the samples between the threads of a process, so that all
> of them get the signal and the protection, not only the one that ran the
> scan.
>

It is unclear to me how these “counted as faults” accesses can guide NUMA
placement. It sounds to me that these accesses are used to identify
tasks for your NUMA placement policy. Basically, you are trying to
1) identify which tasks are accessing DMA pinned memory, and
2) place these tasks based on their preferred node. Am I getting it right?

> Tested in a VM with 2 packages of 4 nodes (8 vCPUs and 4 LLCs per node,
> SLIT 10/15/25/27, guest memory on host huge pages), all numbers from one
> run alternating the kernels. Single tasks copying within 3-4 GiB of
> pinned, hugetlb or DAX memory on another node (patches 1-3) settle on it
> in every run, and the slowest of 6-9 runs copies 43-52% faster. A nested
> guest copying in the part of its hugetlb memory on the other package
> follows it there in every run and copies 35% faster (patch 4). Patches
> 5-7 act only on threads that have samples of their own, so in
> multi-threaded processes their effect shows together with patch 8.
>
> For processes where each thread pins 1 GiB on node 0 or maps it from
> hugetlb and times 2^20 dependent loads through it starting from node 4,
> the table compares mainline with the whole series: median (range) of
> per-thread means over 3 alternating rounds of 25 s, cache-aware
> scheduling off; "worst" is the slowest thread. Copy loops over the same
> memory, bound by bandwidth, change by -14% to +0%, and hackbench with 16
> groups takes 0.957 s against 0.959 s. With cache-aware scheduling on,
> the medians change by -34%, -38%, -9% and -26% and the worst threads by
> -49%, -36%, -43% and -42%, with 92-95% of run time on the package:
>
>                     before          after  median   worst  on package (%)
>   threads       chase (ms)     chase (ms)  change  change   before  after
>   pinned 4   211 (111-229)  122 (117-130)    -42%    -43%       31     96
>   pinned 8   212 (122-231)  142 (131-149)    -33%    -35%       41     94
>   hugetlb 4  126 (115-222)  115 (113-125)     -9%    -44%       62     96
>   hugetlb 8  132 (116-223)  124 (116-130)     -6%    -42%       61     92
>
> Cache-aware scheduling (CONFIG_SCHED_CACHE) aggregates the threads of a
> process in one LLC by their CPU time and steps aside for processes whose
> footprint exceeds the LLC; this series is about which node holds DRAM
> the task uses, typically gigabytes. They meet in can_migrate_task(),
> where migrate_strands_memory() is checked before migrate_degrades_llc().
>
> Tried and dropped:
> - Packing such tasks onto the memory node by allowing an imbalance up to
>   imb_numa_nr instead of NUMA_IMBALANCE_MIN. On top of this series it
>   leaves pointer chasing within 2% and makes copy loops 10-19% slower.
> - Clearing accessed bits of secondary MMUs instead of testing them: the
>   same placement and copy times (133 ms against 134 ms) when the L1
>   memory is backed by huge pages, but with a 4K-backed L1 copy rounds of
>   about 285 ms in the L2 guest took 406-841 ms every 2.5-4.8 s.
> - Device memory mappings (VM_IO/VM_PFNMAP, e.g. VFIO BARs) through a new
>   vm_operations_struct callback: implemented, not pursued.
>
> Limitations:
> - Measured in VMs only, on an AMD host; same-package remote latency
>   there is 5-13% over local.
> - Threads that share pinned memory cannot be told apart, so the samples
>   are split evenly: when each thread uses memory on a different node,
>   every thread gets the same mixed signal.
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> Qiliang Yuan (8):
>       sched/numa: Sample the accessed bits of pinned memory
>       sched/numa: Cover hugetlb mappings with accessed-bit sampling
>       sched/numa: Extend accessed-bit sampling to DAX mappings
>       mm/mempolicy: consult secondary MMUs when sampling accessed bits
>       sched/numa: Track whether the memory of a task can follow it
>       sched/numa: Keep tasks near memory that cannot follow them
>       sched/fair: Avoid pulling tasks away from memory that cannot follow them
>       sched/numa: Share sampled accesses between the threads of a process
>
>  include/linux/mm.h                   |   3 +
>  include/linux/mm_types.h             |  10 ++
>  include/linux/sched.h                |  11 ++
>  include/linux/sched/numa_balancing.h |   1 +
>  kernel/fork.c                        |   7 ++
>  kernel/sched/fair.c                  | 218 ++++++++++++++++++++++++++++++++++-
>  mm/mempolicy.c                       | 154 +++++++++++++++++++++++++
>  7 files changed, 400 insertions(+), 4 deletions(-)
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261201-feat-numab-series-56b943ff20f5
>
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>


Best Regards,
Yan, Zi
