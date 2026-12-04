Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405061;
	b=SZ+a3iHCTz7k5KWD+mghLtNF+ErPfrOBAdoEHd3MhmAjoYEe95eEyxT/wwJoVT57Fx8/
	 Q7h9kAh78AUiNiw1WKcAPAvZlcDcYYrVIaVWyjgARa/ARbWqQ/R8fuFKP2+e25mQFTjfc
	 3gAU2oXx7ZzaiWzD8xf9cbhb3Bs0WEQR7f+TekJ8+S0lfmliIqXaUU0W3OcXzHPl5tMX5
	 G3AOe24SeKgT5Ww4hjc/Roiji90AiA+kGp9YNCgLpYQ5/HCV1qI2khSg2n8qBXA9RiTlL
	 Cwe7wZZX69D5lkCTAJyLB2desXHqzvgR88n+wdN5Gt/wYyio6BVIiIlhgsdqzKGM01w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405061;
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
	bh=Tyr2+zj3pDFHzMCS6o7BbEqJrQ/uEuJ5a3ZCxfFw8Vo=;
	b=MxxkGFRQ5ZTiDrLRMqBv5wvjXIikoUnfr3Hfd7M9j9roaNgXifP5tvzq6L3zWDT4Ad7f
	 AjsFuxzT05mIZ0p/6WBc6JRymTyBQH5WQ8CfNDOOTBx6FhW0RnH9Y1GcldeVuS1zEcRMO
	 E+CMZ2738nl2JTNg+uZoA1/K5tdomMe9VmzcVQzZ87PpgLaqxkV0U4LOKIs/JqE2pUim6
	 usJv0YEvCpGs8llp3S9ebhKdtnEJkhJvryNJevQqk4uWVa0EdwjYoivAobAuviOm1phJp
	 4D13ug3c1YfKBqaaZMeHX2w2Jzuf6x5Ttr3qCkiZoHR8mW0Q7qnayviB1VRYV2cq+/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CTwfhri5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.45
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010045.outbound.protection.outlook.com [52.101.193.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4F1606A32C;
	Fri,  4 Dec 2026 17:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CTwfhri5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cS6jkNvSUtvLGUB4lTtjfHT3gV9/Ozrt5RwYrLdKKFFye2tH9+CqkTRXtUG4tJQ7uGpKbCfl7fMlxisw3n9zqFoQhgb4uPti6XQtgaTu8X+W0Cs6kV9bOs3izHCC0/5AOxAmyhuVNelfO52mhjsu7pSJKvMqAU+GtjmdSf09/H2DymKxT9sBNTSSMl7SJgspd3v1fkRDgNLQeGWYa0gWlmfiC4AJV52iW5JgDMtyNZxGIOz2jWrDXLehau+B5TvqB1gA5C1B+wlfCKhXpsaguCSbqL15gA8Fq7S7ciXxp0OwG3Jab+U9rOJmGWMZJM+WWbDrOXbfKKgXB9m0yvyD0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tyr2+zj3pDFHzMCS6o7BbEqJrQ/uEuJ5a3ZCxfFw8Vo=;
 b=AWCU2iz2v2J9ENIvTKxLOK++5U/eGWTyYQkFOcTeV4WAc21ohen8szQkgMBY0qd+UCkbvjJe7SGXCMchd2/dvtFpWFg2ldvih5dRg2LOPi34ssNF56lXdfGRo5YeuXDOn60ocJPHlOwXNSHL74ffzInLCXvveos7rcf8pUup/561kmMPkLbRRmh9X8ye6tnjvVlH0lELWljNJb3bcjb43gyEaReFjGXMmxiMOyJEPEeovpz3yXnWPn0pprQ8/wKASLPFaKIMe1e3qzTZCxn2Z4aX2ZS8LVTEX9yTfWVUxskUp3oaV2DnR+k9KvO4HUdTGmEirCv8iUQrCbidHd/Hfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tyr2+zj3pDFHzMCS6o7BbEqJrQ/uEuJ5a3ZCxfFw8Vo=;
 b=CTwfhri5wca9dIkOnsY9JALk0PJ9ZGg8BuWYOseIUqNXHtTPj8VOTp+mcoZGEPPEXkq4zI2ir0xEXLagn32YuPpaHmVYr8dOE1F7MeViMeTC9TjIrYqfKy8Qa/z3zY5mXSHTyRdMKCQAaDcWf0b68ZIj3bWtQznw0HfzmftSDWg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CY1PR12MB9601.namprd12.prod.outlook.com (2603:10b6:930:107::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:24:14 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:24:12 +0000
Message-ID: <b48e21a6-bcac-4c72-bdea-6e36082c1248@amd.com>
Date: Fri, 4 Dec 2026 11:24:09 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
 <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
 <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
 <450a267c-3cf8-4cca-8292-b73546d18e3a@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <450a267c-3cf8-4cca-8292-b73546d18e3a@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA5PEPF000004AC.namprd11.prod.outlook.com
 (2603:10b6:80f:fc04::4fb) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CY1PR12MB9601:EE_
X-MS-Office365-Filtering-Correlation-Id: cc5e9eca-5afa-4348-58d4-08df522b69f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|261021121427099003|261102123227099003|261009223027099003|18002099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ftuo+2lbQPla4rU63g+KtFeefjhshNSn6iEo88rcP+FwnAvSbAFNfcRXO80FpoJvAtL9hMQ+sxjN3jjMH0eIwHuY96tgCW6zJOUMZ7uqP6/N+SkUTCpt4/87lRsINwUdXr/jhZgmSQd8+ylgICd1s9LjwsyHjhZ7fCpn3KbDLH1xlidlT06P0iY5bwQ4tCifhdCdXmRoQXxxssLV/Iq/Xvc0koVJAucrrd76+qAf8bUi2K4SnNC6EbHRvhVP37ztQ4YFuVa1dNmYQhAzKrfPUADNhued6aQj1peLLtq0rH205K4lGsXyrhcvVSxMRLgP1RhqdjPWWEoujV1fjdDZ4MmaslJiXeoNmLXTdvEEuoo2WSsX5CJoLbuO5qGLBAkUOVgJktJvnhR0lElc4vmRxSWxosLNKwx7yMc1meGFm2GZ6JbgXXdQptk9Cdze2nEklz/wt12dSwQE1pIE29gDKCcyzip6UQSYkBNyWMMZTLzwlz4oGDk3Xwb1z66Ru3njrpn0se9zVlHcKohgHz1kvuP8cRVuCBjNVtGqNkd+sXicr/RxjeMLfJEC67Fo00KZexes8b8uFi3m36ciHtwhT4DJN6MgtULI80yeBraBw3p2pI7gm6xR0xXHlKZNaDY+mYsgWJzAz65XNnQBFJRX5xjTGPPQiSJqTkT3PfZBit4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dUQxS1FKUUpyVTlsdi85OXhaYW1SVkZ0eERYakVjVWpqZWo1N0tBelp0QU9t?=
 =?utf-8?B?NEc3SzQrREo1UjdsODlCa3BmeW9qYWp0b2JsTjNCaURwSzFFa2lZYkIrbHZF?=
 =?utf-8?B?dXR5c2ZtMzhiUjZoZzBQZWZ6NjdGT09lTmlLRUVTQlZmOHNkQTkxUHlsaFYr?=
 =?utf-8?B?bUtOR0xoTjNienoxWVdLYlVrNU15Si9jZnY1SjRrMkVRb3ltaFNiaUMxM2hG?=
 =?utf-8?B?R3dlcmhIR1p1WXF4dHdqZ2RNQWpNRCtQMk52dnRMTlNXWmppanBpWkR5RzF2?=
 =?utf-8?B?UTJaazYyK2FqQkZZTmlMVjR2YzhFd3FkNjFOeDFHNEJDTEdma1BzeFVzNEtO?=
 =?utf-8?B?K3FBa29UNjdSQ2Rad1FjRFNBSnJWeHZXMjNjNjA0aHE0cUZJTUM0NVhCYmJ2?=
 =?utf-8?B?a1ZHUGdLMVRjc3ZqYXhqYzFaazNxSWVhY2oxNWE1SGQwRFc2ZDczWUxaa211?=
 =?utf-8?B?RlBERnBQc09GSE5BQnk2WStDeGQxUFFTVVBDZUVtWVFlVElrVDBMQmpweWxX?=
 =?utf-8?B?MVBvcEErWUhhMjBuMVZSM1NoMFNYa2x1VVN5M2U4Y2VENHBYUHRGNmZhMDVl?=
 =?utf-8?B?WFZYUVQ5Z2NKSlRwN2FyazRPT2F2ODcxNnVyT2JxblhKRndFRmRuOXdRWEl0?=
 =?utf-8?B?UC83V1A3cVV0WDJ4bVd3aU1VeThwQ0RmWVMvQXRiTHVKUEJxNmczNGhHNC8x?=
 =?utf-8?B?V1RoUm5vOW8xamczWi9FNzJlZ01KQkNzMk11clUzYm93QjJzL1g1dkhmYTRV?=
 =?utf-8?B?b05reWxCRjlwOHFtV2ZzMmZCRHZibzF3bnBQUkxUQnI5bm13N0JBZSt4Q3pr?=
 =?utf-8?B?ZHVobytrWk04M2F1QlVaVFo1Y1dZcVZOcWVvZHVwUTVGYUhzOTc1ajE1eENi?=
 =?utf-8?B?MDJuU3pTbFhMTDh0d3o4V0dhR2laQTlVN3lsdTBIcCsrVzN4ajB3MjZDQUhR?=
 =?utf-8?B?VUhQaG9GdlZPSUNOTFphQ0drSDdtY21IN0xxUy9IM3Y0ZE1GakNLdUlPSllG?=
 =?utf-8?B?bjF2SDRPUWxuZzNDR3lScVhYUVNTQngvN09FdWtpcThNSFE2bERwOHR2UkZv?=
 =?utf-8?B?VzlpOUJoUzBlSjRPRnhnTFVENVduL2dReU9jNm9wVzI2c3Zvb0lPR2ZsVFBa?=
 =?utf-8?B?VDJHSzY2M2w4N054dDdQcW5NaU9INCtYQUJUSVZ0ck9GR3cxMTVLRFM1bEVJ?=
 =?utf-8?B?VkY0NGVXWlIyUWFaM3pVNnJRaXh4RWROMHZZMStNeEpoSE5rR1NiL3ZLdC9U?=
 =?utf-8?B?aU1vY3VwTGdzaDVwUXcwTXNhQWdSQkc1UVR0WHp0TTFZTXZraVRnUDJ0Rk5t?=
 =?utf-8?B?MzBuYVpBQStlYXZ4RkphMDErZW51SVJIc1haNWRyWVhKQklBQlQ1Wjh6ODMr?=
 =?utf-8?B?Q0tiZnVGQmUvY0dGWGFFWG9IeHlZVkxTN05rVXZvTjA3TmE2MEFiVkZoYmsr?=
 =?utf-8?B?Unh0K2lkZHYvSnVldW1zaWhPcWswSzVXRjlYWEJzZkRrSEtVRi9uTGZsWGo1?=
 =?utf-8?B?MmlDVjVvZGs1Yk93eFIzWXBzY2pzK01RUHExMkFiQkNYMkZ5RmZyY29uWHll?=
 =?utf-8?B?c2FoMGJIL2QzZzNoQVExZjI0VWdMYy9Gc0ZGejVaeWVpaDRPSzIyWUVQU0l6?=
 =?utf-8?B?MXVpVXFxcHdYVEJ3T2Rjb25pR1lPd21EUFBISnA2a01JbU5GSTJtN2pPeDF3?=
 =?utf-8?B?NHlZVzkyckVBK1hZV3U5YWNhcmxEOTRCY1I5WmVDSTc1czR3bnR6RkQ3V0tj?=
 =?utf-8?B?b3RPdXhZbUtaNWVwVjcvbE9oQzVwSFdXbzJpdlVlVkRRL0ptL0tZeE5Scmty?=
 =?utf-8?B?dW1lUDRMTXEyZ3JVY3dpUmdwNXBKQ3ZuSEtMTzhZN214cFhKUnBNWUdZRTNM?=
 =?utf-8?B?NlBhakdRLzNMRXh2eHNIZW16S2I4UGVXZzM4TkNJYVNHVDdHQ0lleFRXdzRJ?=
 =?utf-8?B?TUJXNlNYVXZTVmVqKzhxUnR4am82R0xCczV4U0YvMFhPUWZGaGx4N25jc0Vx?=
 =?utf-8?B?ZllxU1Jod3RCLzc3OEJSSkJ6clh5Uyt3UnN3WWozNFNrNDlYaDJyUHNpQm04?=
 =?utf-8?B?Y2Y4Wk81bFYzVElKMzV5TzBVUU9hWldneThUN29HR0NMbGcwOW9JS3ptU0pm?=
 =?utf-8?B?bVZaQlN0ODhXVmxXSXJDOVE0aGtxYjQwYytTeFc3WWNJVndSdGRzRktMWGVR?=
 =?utf-8?B?OEpzWjUwb3gxeW1xZlJNYlN4eUszMStoRnhFdkNuRGlpRUZHbExmUkNLcTNk?=
 =?utf-8?B?NmtzK2VsV05PNnJsVlBYbFBlMWxaYzBDRDVaTDNTMlJGN3o3MDRQOFNVK3Bl?=
 =?utf-8?Q?wj1kQ2jCIh54I3r6Nx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc5e9eca-5afa-4348-58d4-08df522b69f6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:24:12.6650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FBYKPjBgtXeAYQeZuAJtXfBCzu1sawRZN1gPgleIQyGufOb1+5ftZpYRRUslt58E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9601

Hi Reinette,

On 12/4/2026 10:33 AM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/4/26 8:21 AM, Moger, Babu wrote:
>> On 12/1/2026 10:51 PM, Reinette Chatre wrote:
>>> On 11/11/26 2:43 PM, Babu Moger wrote:
> 
>>>> ---
>>>>    fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>>>>    1 file changed, 27 insertions(+)
>>>>
>>>> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
>>>> index e62a277dee85..38aa0c0cfb7e 100644
>>>> --- a/fs/resctrl/internal.h
>>>> +++ b/fs/resctrl/internal.h
>>>> @@ -314,6 +314,33 @@ struct mbm_state {
>>>>        u32    prev_bw;
>>>>    };
>>>>    +/**
>>>> + * enum kmode_state - Kernel mode association state.
>>>
>>> Could this make clear that the state applies to one ID at a time? For example,
>>>      "Source of a CLOSID or RMID used by kernel work"
>>
>> Sure.
>>
>>   * enum kmode_state - Source of a CLOSID or RMID used by kernel work.
>>   *                    The state applies to one ID at a time, either the
>>   *                    :qCLOSID or the RMID.
> 
> The second sentence may not be necessary but up to you. Mind the typo though.

Sure.

> 
>>
>>>
>>>> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
>>>> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
>>>> + */
>>>> +enum kmode_state {
>>>> +    KMODE_INHERIT,
>>>> +    KMODE_ASSIGN
>>>> +};
> 
> ...
> 
>>>> + */
>>>> +struct resctrl_kmode_cfg {
>>>> +    DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
>>>> +    enum resctrl_kernel_mode    active;
>>>> +    enum kmode_state        ctrl;
>>>> +    enum kmode_state        mon;
>>>> +    struct rdtgroup            *rdtgrp;
>>>
>>> Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
>>> the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
>>> enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).
>>>
>>> A system may have many resource groups (num CLOSIDs x num RMIDs) and with
>>> a large NR_CPUS a struct cpumask can get large.
>>>
>>> It seems wasteful to have a per-resource group struct cpumask when only
>>> one resource group ever needs it.
>>>
>>> Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
>>> and also include the cpumask on which the mode is enabled?
>>>
>>>      * @cpu_mask:    CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>>      *        Contains only online CPUs. Empty while
>>>      *        %RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
>>>
>>
>> Yes, this can be done. However, it changes a few other aspects of the implementation as well.
>>
>> With this approach, we would no longer need:
>>
>> Patch 11: Add support for hidden resource group files
>> Patch 17: Control visibility of global per-CPU kernel mode group files
> 
> Why? Moving the CPU mask to struct resctrl_kmode_cfg only changes how resctrl stores
> the data, not how it is exposed to user space. The data continues to be unique
> to the resource group associated with RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode. Only
> the resource group assigned to the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
> should have kmode_cpus and kmode_cpus_list visible and when the user accesses
> those files resctrl will show/write resctrl_kmode_cfg::cpu_mask.
> 
>>
>> The remaining challenge is finding a clean way to display the CPU mask when RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>
>> What are your thoughts on handling that?
> I do not expect any changes to how this data is exposed to user space.
> 
> The problem is not clear to me. Could you please elaborate?
> 
> 

My bad.

My mistake.

We are still planning to add the files "kmode_cpus" and 
"kmode_cpus_list" to each group when the group is created.
The visibility handling remains unchanged and will continue to work as 
implemented in this series.

The data representing these files has been moved from struct rdtgroup to 
struct resctrl_kmode_cfg.

Sorry for the confusion.

Thanks,
Babu

