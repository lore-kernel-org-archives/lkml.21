Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795925469;
	b=F1DXF9uZNdZohHTsvB+iwlYh9bssHUcjrCJUX7+cw/kR1jnj22ree2qjYivwSb7mgEbI
	 i2mU3erCH2mR/6g9AAi1nNwaKUZroQYUMijQ5Ea8Ka2tnLm/dyUh+7YUV7uQdlUAKIb2Q
	 e+J61vOLkmBRhvqKyrj4x8yU3H3J/TllEn9WILJe73KC4xYdSgHuEtK1+zsV/kE953fHg
	 ZPX4J8OuPR/2k1wUcQPtvad1E4moUkUiEw99a8jlBR2B4Qi2wOjZrpM4wi6cPG9kL1pwI
	 tRS8NKbwK1z0WpNWTxD3ytLVt28xzx7JJh0/8TzySfB4kkaYxbA4sENy8yriC2ym/UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925469;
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
	bh=BixXpd+J6JYTAfDhKIskyU2ZQXHxQjVYwGyvaatyNmg=;
	b=Pq2ps/jdkUe8OJ7eHgpedLZZtfGaKyZAtxQptaR8/4B6AwMG5jyc12plA1/xMcBeIla5
	 1U3jkeyzYv3qr/fnamWKATobJ3rb1ads5zlrcotfM4lUlcn8mpaHSpXT3JK3rFAFBPKL/
	 PBkJG28rDubOetgTmDhaNNZaLz1HqYg6Bpu6TlE7icrWPTJjpWZoHYXqOkZK1P2tW2nMO
	 yJf8BEqMw3tE8xshRA2CXjwBCMeXCXzlAG3CVG7RF0nMdqWkD4kHUvx45k7HE11Oknt0e
	 9TU3rDGgT1mPdr1S7kykZnPCP/UDVIVW+B53mAKTA262OVjHNcIbBnUUSluNJYQlRlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P+qdRZtb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.33
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010033.outbound.protection.outlook.com [52.101.193.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C21A606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C21A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P+qdRZtb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Muq1+1WNS6aHvZSyvDQbGriei803FSJQ2zJqCC6jjjNKaV6kgI7zC2H+oMlpF1bUzhYHVe6bRSVYBGemNOGmKdSq3KZmt03a5Y+xHU2YZksXeyx2IcbS05zgK5OCbkduKsXkKSrGjPZcmw5p++b1iVAgOoINEbPDZ2Eo9IvduxH89YNMb5kAEa5k4SvgmODABzU4zbp5x4gbXtm9tTUJDFgjIwX1209oHcV2NRYave+n5ldThmDDqf4XIyGld7a9iBpsZcbqQvQhtpIIH08kLxHclorNGVWJ+eOtxVND6uUpqfQE1cKo2qB5L+5bZKCDnuHUX72/v3EvEPLqnZrPpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BixXpd+J6JYTAfDhKIskyU2ZQXHxQjVYwGyvaatyNmg=;
 b=IyOCdjXBTbU8XKaXQEvF8+nqZTDPmz2a2QmLqWR4dvpDKX8FPR66dRZwHZOuLNImg+LCOgtsQtY5airpTByNnMPPxrZVrBxLe+1jS1IJqhA7pvLzY/kFyqQyfUxI7YesukFSkaiUgRFR0apGqcAZEfffo/jwXv8/6Ry9Cjc+VBu3TgU2ZyF0Erk17MRoSFJxdDHUtYKRNTEINkY/oRkcFRlqIY/cArgk4+TsBmi5Fcprm9MWRbQGSNO5z6dzwhxNNWBqRqZUeKoCF9HOc/jhtW/i2st4pj6DsZErAbVboLNL8sdN9/LompJzjfnLadnqhJFtCNiO51dM42g3QwyeIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BixXpd+J6JYTAfDhKIskyU2ZQXHxQjVYwGyvaatyNmg=;
 b=P+qdRZtbrbHTfeDX66mOFqJedrgl+ZAdhChCeVUbiWkfgJLc9SF5V0dvUXgC8a36AGoQGUvnT7jW5E2Sc211yJFvwFxKk67l1YQec7/+t8JuOZWSGrx7pZ4bwHv5tIRGbkX8YUBzlCjlYSDi8Oydpk3V+7vCa+mbddUbgouNZpc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SJ5PPF09E5F035B.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::988) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 04:11:05 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 04:11:05 +0000
Message-ID: <69119e3b-f9aa-4254-8a2e-04a7060b4806@amd.com>
Date: Sat, 28 Nov 2026 22:11:02 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] x86/amd_node: Continue initialization even if SMN
 reservation fails
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>,
 Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org,
 Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
References: <20261124162337.GD2156781@yaz-khff2.amd.com>
 <20261125113322.53103-1-ilan.bonneauzamon@gmail.com>
Content-Language: en-US
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261125113322.53103-1-ilan.bonneauzamon@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN0PR04CA0204.namprd04.prod.outlook.com
 (2603:10b6:408:e9::29) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SJ5PPF09E5F035B:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f0e6117-40c1-4679-a2ff-08df4dcec9be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Cjgg86UWc2cBJ8vcZanz0+vrZfNWjixOCvCrvmeBPDjqRvMmAmR+746B2JTK25O+BZyJupYBp+4guXG1yGLqsaq/27nRUolVLEd0lQuz3UU5ESMLStx0c9CpndwGWF93VUjpkKT0P//NHz2u16j3Eg5L542oFKrSjZkGLjpIc9vAjchkQeaVRSg6Q1MgblCowplEPFJy2vqKhbcCFRdRcgcrqyvD5ya9W5xC/i8RbsZYH+QQc/iGoC0Lgo5Ngl+kA3hHkwYQQlONL2Tz/eTy6O5dh8ugXMRsZH49q7Ol58kp6wKIGW1w2QIS06FiAbc6Zem6udmh85p9bj/joZa7to9OGyQ6UCmaHxUssjGbXPQBMLLHDH1QOjdnjAeWNyn0orQtXM3FkuoO/2T5u6sUqnOCdskIoL8zIbl75Ux/MA/NwOCuh2Ot5wxtC/3kxbXrZ0X4C3q+x8CuJHYGyf4QVyHd7OKjsAHwrgmiibUtdueybLR7lzLZG0WN5eu5hCfY6hMvcUgrDH/m7POjgCq0aRkNU8G0QrUD8FXkSUZwS8hCfAwFm5zgsziB17LRRxDwzLFJjB14i/4EMukEiUEyxv9E07PMqNk1XWn4034f151fDrPrC6dV3+zxVfpCzAxGKffD9+SFJkOvFkD1lFPWLkp5n7tBqqtjzftO7hWayqk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TnVQaU9sRDN0MGpvbVRBMG0rcVhTQmJPSzk2T09qU2pvZ2lpSTlsSmNrMmlx?=
 =?utf-8?B?ZHRDOFpsQi9FbW9BVUtTSTJFOHVpNWxHZnhTbTJaOUk5QUlTbjQ1WG0xelZT?=
 =?utf-8?B?SlZCWWR0eTkwa3ZEeE4vcTJEY2dkMWoxSU94UHlBQlFrSW11NUZnU0luOGxG?=
 =?utf-8?B?cE8rOVZkZGxnYUt3UmMzWklQZWFqVHhER0pNeXRrMytRanVNQitUM0RVMDdH?=
 =?utf-8?B?eFNkNmw5eXlmcHd6NTV1VWxKZlQ5c0NWOUZOdVdRZXlkd3dPYkxaRTM0VnVJ?=
 =?utf-8?B?UWhtV0plU0JpTnJoM2dCck03cFRiYUM2aHYvRGd3RVBRK1NXc3c1YldTMVhX?=
 =?utf-8?B?cUlUVlFZZEdEQWhCUUJwN1NYZHNqZzFjSi9JL1UxcHRzMUozdkFwbjRSNVN3?=
 =?utf-8?B?a2ZKODhBZm5xdm9YbGY3VTNhRzVDRzFWQ2plY25TOEdSU2VKZzlPMDJyYVp1?=
 =?utf-8?B?QVhKYWtqdm5Fa0Z0Ukk0alQ1NTlJbDBBSUdhVzZhcHk1bzQxU1VKLzV3Y1dD?=
 =?utf-8?B?b3hucjNqcGNrREVnVERucEV2MnVERTFSQ2pOK1hEcUlNMXV6T0w0T0c2OGtK?=
 =?utf-8?B?elhVUGdvcUszazBwRktReFZpTDlad3VndFA2QmZKWkpJYUJURHU4eDJmR2R1?=
 =?utf-8?B?UEVDY1ZMcFZVMmd1TlV1aEE3dnRnc1FQckVvMW0xUkdocHJhNlpKeWRPUXda?=
 =?utf-8?B?MTQ1cXplZFBmWWZBck1ERFI0MElXd3FHM2srSUhVWGZkZVBLMWZPZzR2T1Rs?=
 =?utf-8?B?OHRHdFUvQjIxL21SQWxMbDZVcFh3MTNqQVM3cHVkOWpwbU02NFZpNURvMHBS?=
 =?utf-8?B?NFp2aWl3cFllS25LRzVSbUoxeXZsSUJFYyt0NGNza3RVdzhQUjZKRHdPZmdi?=
 =?utf-8?B?c0xKNHo0akY3QlJYbFpkV1lNQUVQdDQzQlFXRmxZNDgzcWFGbUFEMVlVcXZP?=
 =?utf-8?B?NmVQRXhTZWtaaGc3eG9vN3B4Sk12SlhDN09FTlpnRmpIS2hIWEZVcC9rK2NZ?=
 =?utf-8?B?SUpJQ0h1M2swbnBvakxyZCt3Q0RneTZoajVkbmMxVUxEczJBYWFpZzJGODd4?=
 =?utf-8?B?QnVxYlg3U3RLRlJSbFhwUU4vWEF5NUUvNndPT3p3T3hZVWU5RUNyek1iUkVt?=
 =?utf-8?B?NFFjcTBaamFxRlVWWGVPdExyNW5rOHN0eGc4OU1xOVRhVU02Z21nOTQ3N2lx?=
 =?utf-8?B?RzR2cnhsQWgyTHcwWEdSbC9OM1hTelBjUk8yVU1sMUlQUVpmTUZ2aVVnd2dy?=
 =?utf-8?B?WXUyL2l4MFkvZVdxdndZQUVyaHBwaHpRalZJTHloaUg2WmRHK0NzQ1pUd1BZ?=
 =?utf-8?B?WVNwTTVvcEszcE03bUVhY0RSdmIyVU5iTHdiRk9pZ3JZNE82M3ZRVnhRRG5J?=
 =?utf-8?B?ZWt6MnZhZlpqV3o3WUJyUXNpS1phN0JaN1Z5L2p3MU1HSEZtNkhwNnkxR0Z5?=
 =?utf-8?B?VG1sa1h0Z0RwR1pwSkNzT0VaL0tCbjljc1FKRjVJcDBOU0ZUZ1RrZFVtMllD?=
 =?utf-8?B?ZFBTYmV6b0Y2cHZtMElvRnl2VEM0aUxHMXg4NTBWN0pWakxTbU5JMmsrSkw2?=
 =?utf-8?B?VWdtTVkzc3hnK0E4RTNadDl0TkYzZUE0TDRxR3BTQWlTallCR0ZoZ0hRV2RJ?=
 =?utf-8?B?b1MwbU9QWVpTTUQ2d1JZTm1OS3h1ZWo5QnFqYllZdFllRDJPNnJnVlB5K2VC?=
 =?utf-8?B?dCs4SHppOE9IQWs2cTl6MkRJNXFNQlVOMU1CRXU3WEdjakdwOFBDRExqM0xR?=
 =?utf-8?B?bS94MFJ5YmpIaHJQY25tQ2I2Q3VONm9LTk04Yk9SVnpQV1BRaWN6NjhrMmdu?=
 =?utf-8?B?UnNoZnBob1hEYldtQjM4dWRxalBUaWtmQjc2OGFGWm5kdVNJQkkzT0xUTXhB?=
 =?utf-8?B?Y1hrdzA5aEJuN2tJelV6WGZiSXN3aWZURnE0RmhmOVJRbFhHNmhFN0dUSUhO?=
 =?utf-8?B?WWMvVnYrZ3drQkJ6RDFQVURZVUNNZS9XaG5iUDZNaWRjb0VrcmEzQVhHOGlw?=
 =?utf-8?B?UWpYQjIrMmpnbFdVT1FlUXVxTVdhRjFNM1k1MXk3VkxqWnJoYkRtSlNveUhZ?=
 =?utf-8?B?Mk5ITCtvRUJnZXFKWmZaQ2NnVW9icE8ydVZ0RGVUeU1DdUd0UDZnNVdzRUlv?=
 =?utf-8?B?cmpYRUVPbmhkWTM0eGNJdzJMS3hENVc5T1p4WTFHTjRqV3ZoTXNpNEVLU1dF?=
 =?utf-8?B?OFB3cjV6ZXkvZ2pkNXdVRG5YZGxkTEV1YWRFd3hNMGZxd1I0dHg4bWd0L2hF?=
 =?utf-8?B?SUVlcGVjbzlUU29QMnRkWGgyUFh5cXVDTFpWZ25OSkpaaHZ0NjFPd0JCTTVo?=
 =?utf-8?Q?bA28QeLUidcEHcaYfF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f0e6117-40c1-4679-a2ff-08df4dcec9be
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 04:11:05.4926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OlJAPCjvCeh8N7llt3OrD1OOE5XCuNdeDQgo2iElvzUKnhp70mPO7FWYk5cAdDDCDBlwu3WQErY0dXfP9aaGlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF09E5F035B



On 11/25/26 05:33, Ilan Bonneau-Zamon wrote:
> Currently, if reserving PCI config regions fails for a node, amd_smn_init()
> exits early. However, keeping successfully reserved regions active helps
> prevent userspace from accessing those registers even if one node fails.
> 
> Change amd_smn_init() to attempt reserving regions for all nodes
> unconditionally, logging a warning on failure instead of exiting.
> 
> Suggested-by: Yazen Ghannam <yazen.ghannam@amd.com>
> Signed-off-by: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
> ---
> Changes in v7:
> - Keep the diff minimal and focused only on changing the failure handling
>    from error/abort to a warning when reserving PCI config space.
> - Drop unrelated comment, whitespace, and variable initialization changes.
> ---
>   arch/x86/kernel/amd_node.c | 11 ++++-------
>   1 file changed, 4 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
> index b7926ba3610a..4ddfbddbdbea 100644
> --- a/arch/x86/kernel/amd_node.c
> +++ b/arch/x86/kernel/amd_node.c
> @@ -250,8 +250,8 @@ __setup("amd_smn_debugfs_enable", amd_smn_enable_dfs);
>   
>   static int __init amd_smn_init(void)
>   {
> -	u16 count, num_roots, roots_per_node, node, num_nodes;
> -	struct pci_dev *root __free(pci_dev_put) = NULL;
> +	u16 count, num_roots = 0, roots_per_node, node, num_nodes;
> +	struct pci_dev *root = NULL;
>   
>   	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
>   		return 0;
> @@ -261,7 +261,6 @@ static int __init amd_smn_init(void)
>   	if (amd_roots)
>   		return 0;
>   
> -	num_roots = 0;
>   	while ((root = get_next_root(root))) {
>   		pci_dbg(root, "Reserving PCI config space\n");
>   
> @@ -271,10 +270,8 @@ static int __init amd_smn_init(void)
>   		 * entire PCI config space for simplicity rather than covering
>   		 * specific registers piecemeal.
>   		 */
> -		if (!pci_request_config_region_exclusive(root, 0, PCI_CFG_SPACE_SIZE, NULL)) {
> -			pci_err(root, "Failed to reserve config space\n");
> -			return -EEXIST;
> -		}
> +		if (!pci_request_config_region_exclusive(root, 0, PCI_CFG_SPACE_SIZE, NULL))
> +			pci_warn(root, "Failed to reserve config space\n");
>   
>   		num_roots++;
>   	}

So what about the case that all of them failed?  For example if there is 
only one root shouldn't amd_smn_init() fail if the one failed?

Or if there were 2 and both failed shouldn't they both fail?  Perhaps 
it's worth keeping a counter?
