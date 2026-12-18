Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797629917;
	b=GaCEjQbSvJpV1jCAKfKrTAql/JFsuktqcbgsxj61JCVyxRtvjThK8XdnFLBZttoXx6M5
	 02uCTnqTPv9zSB1xopiPs15rycw7/V603P7hoq3ADRJQXxSdFJuKoaj/a99/UFF85aPH3
	 JzYhgXhhG0Doge1hwKozaIM2Lau+VNg7mE3x9Pf4xaqeIZ5QQquSiCx34ZuM2PGgwlE0Z
	 VHLagysWeRmHUBMwT+Dl0eH4Lzc/8mFPb2KND7kNszvxrp9n1fhTpYVZaqdeilmZs8j+C
	 /LIVTmI6KXI3kM6L3dWon1P82iF660CYvDlKB7PqlqYsYKoAuK/F6TVMNpCReeqDfeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629917;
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
	bh=4+dKvNFJX0GY/AifZoxXz3WI8PYBxSM1b8HTg0NlIBQ=;
	b=i/pTiL851KNNN0Iv2Uomz8WButxoId1Lyz1Cvjl3Wgo0WdQ5CNxsUwBESRV4iFtqZnpD
	 S1W4mTlUCjJPTRNqlU32j7MAsFFDNzseGnlt5EENdk123IG8sQtf2hJY1GxUrgPAkqqMH
	 zmCAiAhlascCzZIpdYiUlx3DV8O4APTNt4vD2RLi1f19o6fYxDzJqoewIo4eLR1JpR8Zx
	 Aqflrpcz0b7TwP9sdMYRkpZf1X5/JMWYpl7StajKGWYiukHmHcl4DlR9reJvhAfJBDOty
	 BIGPhAvxWAx2iwKKKK9eQ4WO6NVmwT1J+hFXFQW3qRAcO1q9QkXWIyoflvBhd1JypWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VDdsRSsu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012023.outbound.protection.outlook.com [40.93.195.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D713F606A32D;
	Fri, 18 Dec 2026 21:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D713F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VDdsRSsu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kqozffLEXJHzFbmOEM3FKNLGgyr5GmRI2NzFvEwg8dxsYeHrX62HfkFVBsFJogR5w9znnapPrxR9jubdhrIeDA0RWgTGqDlQ+YgZOOFqAuXTP2W7mTVKVH9U5s8tqnNibSvlERgNOZX50UygEpnccBrJw1Y8JrGakHn9Ox7LiUz8GpwBZlIfYyUKyAO8O1onWwuD0Effqa9bt9CxE7LNcI6idNtuibhn0o+8s5DfqTj7WaLZ+hp7zyTiiq616EYzxRhLmlcOhVIOmalh4XP55DDA9bRcsEIPLfycILy0I9ZXaTkbSmBNKr4bNlP93NN6f0cWrDTgLxlN4TO7Op6hbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4+dKvNFJX0GY/AifZoxXz3WI8PYBxSM1b8HTg0NlIBQ=;
 b=i3NCStS6yvt6M8byA/ZcKfXYUBibpuV18jKXAuBcELtYlXlTSyVfweaxqO72Z9Nk5sDGeIL5yJOG+ZpP1srFH1/SwoTVd8GAtXD05YeKZIfVa39/u0cZHN0y0xvLOtwIZLuF0fnZhKJCkGPklymZ16Sm8tdnB8GukT66NTrKE1iNI60wfLInOybQAM3tAMkBX6F/1NUYB5Uwm95I/K1jwzbPwEKT0oOC9MMK7ASA9DeMn6VmTkkZa3UoU7PD4CWpOfQNMbGFvFMIl56SyIV9sXlW7918Om5lSo1syDEn6Ds4A7Harwaiofp3ssiBimgDwDvTYFcDPV4qde9DxG3T5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4+dKvNFJX0GY/AifZoxXz3WI8PYBxSM1b8HTg0NlIBQ=;
 b=VDdsRSsuUCsXECmafd70b/uu5oM82Pgp7TVHrJnID8ktd60t/oQ01CPRubBH1+fguUmuVJa+mtcw+uPiScA8om27RBkFQ4PEKgju9HOxis0xlmYNlImDj5/COLTzewy/exc25PEc2OAzkYvl4RD4P+2sU9cKncgQbTa3LTEziUQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by DS0PR12MB9447.namprd12.prod.outlook.com (2603:10b6:8:1b4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 21:38:33 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 21:38:32 +0000
Message-ID: <1f6f776c-8d49-4dc1-8542-f3624066aa64@amd.com>
Date: Fri, 18 Dec 2026 15:38:28 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 17/20] fs/resctrl: Reject mode changes for groups
 backing kernel mode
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
 <4556fbf2acbdfcaa601ac91bf0fced3085f3c57b.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <4556fbf2acbdfcaa601ac91bf0fced3085f3c57b.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7PR06CA0018.namprd06.prod.outlook.com (2603:10b6:8:2a::9)
 To BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|DS0PR12MB9447:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d21dcc8-26a8-48e1-e162-08df5d4f437c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|56012099006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|261022075727099003|261021121427099003|260925022911599003|260925021311599003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vH7pTzoopnJ2Y1S1MuDJvAcELbFEX37gr5cavFnUDU4H3clBVhnMuk3YciVk1/wt2Knnb/RCH3VqmAQ0RZnUAqp6+kDAsAjFOFQp9/QAG9oCRtXdNiLDIoY978Vea5xGyvNhg7X+NY8twpDL+1jGy9saKYodnrpnzNIhapihYL5OUcR2aWg3VXVUa8t+t5Xbv4yfucBBewGJyfumtr0M+QOhmMHIuPS5gx7UiONGndjXz92GwM8cBRjaMbdEEzCculctH65OaW5bCuUzEecsjyD8+xotgEKqxeGxrSn+i2LS9WwtasZRx1dyXeiZ0Z2v4+XqMJ8bm+YIyPZx4vVz1uXDDj3MRU7xRlvyqo41aBPR34bPq10knOvVe1nQRr+TyX2xqX50NpopcgzkqtkJBwSDDNQ5DTtmyv5hUXHcQrwgksi89dKjQY1YiFEi4Nmx4r4CBrFiMnL9SDBmVGhZ8fMhaHbGVYUhel6kqBdhoaREYltSO/ozlrogDHL/G6JnzBcjt4qrTwaHOm5/VaeZUF60uu9y7/tz20ETGkeRNiAQe4DBPDQuP7eQp83MgdCxGDZQayCIeSJx69yjBYFWYYnmUdpoh9cNkC/h9ZY+jxA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(261022075727099003)(261021121427099003)(260925022911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVIrcy8vd1JvR0NMWmVSMHArQ0VjUHdTdWJQelhEbjExa3pZYW1hbVVENW1v?=
 =?utf-8?B?aW9zK1dFU2FFUzBOQi93d1Myd1hkdTFLWEttcmNsand1QlgzTCtGOGp6Nm02?=
 =?utf-8?B?NWhoeXZZWmg2WVcwNHp2VExlT3NXVndaZFNBdkhBbnoyNDJjdWZPM3FmN2tH?=
 =?utf-8?B?Z25GOGFua3FnWTZlUU1KemZHY215Nnh0VEN3TDJWdVdZU2lxc2JtUEFqQ0dN?=
 =?utf-8?B?MU1KVURXQ2Nqdm8wQ1N3WnhMeHNTQmxMclhRQjhUSVhtOW1PZHNhQ0J3Qnln?=
 =?utf-8?B?SFl3MWl5MnVJSkE0d0tpbWc0anZDdWhVY29nSkgwUWJXbS9aYzlXQTJJWG5T?=
 =?utf-8?B?emJCeDRRZCtOb1pTMkpVYm1zS21mTEs2MEhKZHFVZFRSRTNUTUpFUGpHdFha?=
 =?utf-8?B?ZWVYNWJTZGV4NGwwV1hTYThGZ3FpblNheDVWNE1GSDNjODRTQ2JwT2xvSjhm?=
 =?utf-8?B?MXJTYkpSaURoRTUwV2l3WTRNZ0c5cTZuOFZ5c1Zmb0dIeVZpeFkwQ3dDd3ds?=
 =?utf-8?B?RlNabFFiWlpaWFYzSVViOVlPbTVGc1g4NWEzcGJwY3BrQmZodmlUa296REpZ?=
 =?utf-8?B?MzBrSWNrWHpkNFJ5NE9ST0RBTEpBYkV6S253UUQ3NjhtekRRM3V3MkwwSWVa?=
 =?utf-8?B?VE9NYlpyMEg4bFUzZzFWOEhIVC9qbmNEZWFLTXBoYnJSRnBuZE03eGZvbHBX?=
 =?utf-8?B?VjljaGhGRTE1Z2hxS1ZHYTZkNStQM2xaVmVYRDlVcTNKN2RzNWpUSG9yRG5p?=
 =?utf-8?B?dDBRTEowZTV4bk1OaHdFTkMwSkdLWnJaVnprSFJwRjNZL0F3ZGY3UE1GRTha?=
 =?utf-8?B?TUo2dWcxQzdWYW5ONitheko2S1F3aGRiZDFCNzMzQVdGWCs5ZGNESkc5OGlM?=
 =?utf-8?B?V2paQ08xZkx2b0F3U3NicW45ZWo4b1JBdnhjcHhtTGdkVFZPZzBDNkx6a2Zt?=
 =?utf-8?B?dXlUQ1pGUDZHdkpqWXBPNllPWnpucE1XcW5KSlFET0h5d3BKVDFZVmRwdFgx?=
 =?utf-8?B?MjY0OUZKb05hOEFWZ1RKM3FtRmhHSytNazJxeE44dGpjY1hoVE1mYk1OaHhj?=
 =?utf-8?B?bXUvNmhwcVhrVHVKTGkyZFR3TzlSSzRscjl0MHJneitKcU9vbnZ4NFVCMkZv?=
 =?utf-8?B?MVN0ekhycGtqYmFtRUNKeXdwaEhhWDVFUTJybm8wTThjRUZQdEtIN3pqL3Y1?=
 =?utf-8?B?TmZiZ0V3WDBTWlVLSTFHSzZBdmI4dFUrVUt3WFJ0eXVldlZwcGJwNXFjTUpP?=
 =?utf-8?B?bDRtdUV3bmtsQ25CcVQ0K2orWEtlVU5SL1JWMlJEeVBVOC9CazhsWlYrV09S?=
 =?utf-8?B?M21VM3JEckV4dnBqdDNtSEV5NWdvYytTcklhbHBBNW9PamRzeEdSd3MzSTV3?=
 =?utf-8?B?bVNFSGV0VFV4TVdDVmZ4UHdud2xPRXJ1N0N5QXZ5dlF1am9hMGtLcEIrbkx5?=
 =?utf-8?B?UWJVa3I5czZRcVlKSVFKdXBvYnA1bWk5S3FYVkloOHplV0xHQk53Z1lnU2NP?=
 =?utf-8?B?K0FVN0RhS1loSklNWTJra1cwZXlhckVBVnJ5eXVjdzBGVHlrWjhXdkFLa3B3?=
 =?utf-8?B?NzFQczNaVjhPTENLTm5xK1l2Z1pLSFIvS2tMUGx3Skxqc0lhd2RzekpYN1Zw?=
 =?utf-8?B?TGZOVzhFV0I2QUMyVjZqVXcwY2wyR21xaHp2VExMZmxtL1FkdzFObTY2ZkFH?=
 =?utf-8?B?Qk5FVEg5end4Sm9Hd1NlY1UxNU5XTUJFd1Z4ZTlLd2pFZkh4SHowQnFrU2Rn?=
 =?utf-8?B?V040b3l2RmVncHVLS08yLzlMTEhNQ21tbUlLM0RkNldSTzRxQTZVTjRkZmtX?=
 =?utf-8?B?c3RzWi9HVllmbVF4Z1BuNDFhWmR4TXRCSmFCUjBEMTRZMEdWSUZWWHhobUhX?=
 =?utf-8?B?eTU1T1NLUHdSZmcwanNpdU1COHZjZkJXd3JtMDhpcW45L201QVI2S2hmcXoz?=
 =?utf-8?B?KzIxbFIySWQvL3ViZmpyWUJ2eXQ3QnkvVXFtc0w2REt2d3pSaGZUS0Rqbzgv?=
 =?utf-8?B?SHhHeTlWcUZkNk9BNHVBS3FteGVwZHNXK0lRc3g5OTJKd05oeHQwYWhhTjhH?=
 =?utf-8?B?UHJqdnF0ZEYrY2pCdUdzbitlM1AxYkFyOHI0N3hCMVpDODRUYzEyeGloVWNF?=
 =?utf-8?B?VFJxVlFrOTkrK1JORkJHSnQ4L3hHOVBNMXh3WFlzK3BOc05lQjltMGlmRmF3?=
 =?utf-8?B?K09aSU1QWkl5Q0pHR2wxVC9qSmpjeldtdk5EOWt3YUkwaU9pVUdjQzZEQm15?=
 =?utf-8?B?VWFDTE1MbHVOWVFwQmJiYytWNGVKc2xWdFVSNTRZTFJOZjg5NVhGcG93MDla?=
 =?utf-8?Q?/UyQ9RWihLO+J1JtGY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d21dcc8-26a8-48e1-e162-08df5d4f437c
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:38:32.7159
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cL0mc4yO8KLGmvsz8qs+1Acm0IBPZ+C4JNVmhvm4MRTjoxszY89Y2uWB9kTdsx0M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9447



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
> CLOSID and/or RMID of its backing resource group. Since the CLOSID and RMID
> are shared with the group's tasks, the backing group must remain shareable
> while kernel mode is active.
> 
> Reject mode changes for a group backing the active kernel mode and for the
> parent of a backing monitor group.
> 
> Also reject reparenting a backing monitor group, as it would change the
> monitor group's parent and implicitly modify the active kernel mode
> configuration.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rewrite the reason for rejecting mode changes so it does not depend on
>      the shareable mode requirement.
>      Use rdtgroup_backs_kmode_global() so the checks apply only when
>      RESCTRL_GLOBAL_ENABLE_PER_CPU is active.
> 
> v7: Changelog update.
>      Moved the patch after the kernel_mode modify interface.
>      Added code comments to justify reparenting.
> 
> v6: New patch to fix sashiko feedback.
>      https://sashiko.dev/#/patchset/cover.1787772750.git.babu.moger%40amd.com
> ---
>   fs/resctrl/rdtgroup.c | 37 +++++++++++++++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index ef41ab887481..e2c9b38f9bb3 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -2046,6 +2046,24 @@ static bool rdtgroup_mode_test_exclusive(struct rdtgroup *rdtgrp)
>   	return true;
>   }
>   
> +/* True when @rdtgrp or one of its monitor groups backs the kernel mode. */
> +static bool rdtgroup_has_kmode_global(struct rdtgroup *rdtgrp)
> +{
> +	struct rdtgroup *child;
> +
> +	if (rdtgroup_backs_kmode_global(rdtgrp))
> +		return true;
> +
> +	if (rdtgrp->type != RDTCTRL_GROUP)
> +		return false;
> +
> +	list_for_each_entry(child, &rdtgrp->mon.crdtgrp_list, mon.crdtgrp_list)
> +		if (rdtgroup_backs_kmode_global(child))
> +			return true;
> +
> +	return false;
> +}
> +
>   /*
>    * rdtgroup_mode_write - Modify the resource group's mode
>    */
> @@ -2086,6 +2104,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
>   		goto out;
>   	}
>   
> +	if (rdtgroup_has_kmode_global(rdtgrp)) {
> +		rdt_last_cmd_puts("Cannot change mode for kernel mode backing group\n");
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
>   	if (!strcmp(buf, "shareable")) {
>   		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
>   			ret = rdtgroup_locksetup_exit(rdtgrp);
> @@ -4974,6 +4998,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
>   		goto out;
>   	}
>   
> +	/*
> +	 * Changing the parent of a group backing the active kernel mode changes
> +	 * the effective CLOSID and/or RMID configuration applied to kernel work.
> +	 * Reject such moves and require kernel mode to be reconfigured explicitly
> +	 * instead.
> +	 */
> +	if (rdtgroup_backs_kmode_global(rdtgrp) &&
> +	    rdtgrp->mon.parent != new_prdtgrp) {
> +		rdt_last_cmd_puts("Cannot move a group that backs kernel mode\n");
> +		ret = -EPERM;
> +		goto out;
> +	}
> +
>   	/*
>   	 * Allocate the cpumask for use in mongrp_reparent() to avoid the
>   	 * possibility of failing to allocate it after kernfs_rename() has


Sashiko reported:

https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=17

commit bb11566fff24dcfe49ee6a9ef20bd6ef111bbbab
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Reject mode changes for groups backing kernel mode

This patch adds rdtgroup_has_kmode_global() to reject mode changes for
groups backing active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode (and the
parents of backing monitor groups), and rejects reparenting a backing
monitor group in rdtgroup_rename().

 > The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
 > CLOSID and/or RMID of its backing resource group. Since the CLOSID 
and RMID
 > are shared with the group's tasks, the backing group must remain 
shareable
 > while kernel mode is active.

Does this rationale match resctrl_kmode_global_validate() and
rdtgroup_mode_write()?

resctrl_kmode_global_validate() skips the RDT_MODE_SHAREABLE check when
ctrl=inherit, allowing an exclusive group to back
RESCTRL_GLOBAL_ENABLE_PER_CPU under ctrl=inherit;mon=assign.

rdtgroup_mode_write() then rejects every mode change with -EINVAL
regardless of resctrl_kmode.ctrl or the target mode, blocking even an
exclusive-to-shareable switch and making the allowed state depend on
configuration order.

Documentation/filesystems/resctrl.rst also documents only the
ctrl=assign shareable-mode rule and omits the new -EINVAL rejection on
mode writes and -EPERM rejection on reparenting a backing monitor group.

 > diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
 > index ef41ab887481a..e2c9b38f9bb3a 100644
 > --- a/fs/resctrl/rdtgroup.c
 > +++ b/fs/resctrl/rdtgroup.c

[ ... ]

 > @@ -2086,6 +2104,12 @@ static ssize_t rdtgroup_mode_write(struct 
kernfs_open_file *of,
 >  		goto out;
 >  	}
 >
 > +	if (rdtgroup_has_kmode_global(rdtgrp)) {
 > +		rdt_last_cmd_puts("Cannot change mode for kernel mode backing 
group\n");
 > +		ret = -EINVAL;
 > +		goto out;
 > +	}
 > +
 >  	if (!strcmp(buf, "shareable")) {
 >  		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
 >  			ret = rdtgroup_locksetup_exit(rdtgrp);

Can rdtgroup_schemata_write() still change the mode of a group backing
kernel mode?

Because resctrl_kmode_global_validate() skips the mode check when
ctrl=inherit, a group in RDT_MODE_PSEUDO_LOCKSETUP can back
RESCTRL_GLOBAL_ENABLE_PER_CPU under ctrl=inherit;mon=assign.

Writing a valid CBM to its schemata file then calls
rdtgroup_schemata_write() -> rdtgroup_pseudo_lock_create(), which
transitions rdtgrp->mode to RDT_MODE_PSEUDO_LOCKED and frees
rdtgrp->closid while the group still backs active kernel mode.

Rejecting RDT_MODE_PSEUDO_LOCKSETUP and RDT_MODE_PSEUDO_LOCKED groups in
resctrl_kmode_global_validate() regardless of ctrl_inherit would close
this bypass.

Can removing a pseudo-locksetup or pseudo-locked backing group trigger a
use-after-free on resctrl_kmode.rdtgrp and program a freed RMID?

When a group in RDT_MODE_PSEUDO_LOCKSETUP or RDT_MODE_PSEUDO_LOCKED
backs RESCTRL_GLOBAL_ENABLE_PER_CPU under ctrl=inherit;mon=assign,
mon=assign programs an RMID that rdtgroup_locksetup_enter() already
released with free_rmid().

Removing the group with rmdir takes rdtgroup_rmdir() ->
rdtgroup_ctrl_remove(), skipping rdtgroup_kmode_global_deactivate().
rdtgroup_kn_put() then frees rdtgrp while resctrl_kmode.rdtgrp still
points to it, causing a use-after-free on info/kernel_mode reads.

======================================================================

I think blocking the pseudo-locked group in 
resctrl_kmode_global_validate() should address all these issues.

Something like this in patch 16:

static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
					 enum kmode_state *ctrl,
					 enum kmode_state *mon)
{
if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
      rdtgrp->mode == RDT_MODE_PSEUDO_LOCKED) {
      rdt_last_cmd_puts("Pseudo-locked group cannot back kernel mode\n");
		return -EINVAL;
}

Thanks
Babu

