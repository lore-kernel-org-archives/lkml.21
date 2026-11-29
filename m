Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795993215;
	b=aPoD28RugBf+ak3h1/FQ+ApXT0+5IbTd2cCclNzgEzWxgSRNcvHsCV7RNHWw9HQ0jqZX
	 YUYONNGVV9NoGVY2cUTd8D2kVEPVwSyPyevoFHQZCbxWxgiLzjlWmT2L4rski/TJZvvNK
	 7tYUelrrihGo3DyygqCmm0zjjn/tibbeowPXLOGa16fFZUwa+ytvGnhcKwZl37eLsbHUe
	 ZJ6/pmqd2ObBDh4fqmgyok9bX/TYn5OZEJcq1mc9onBMnOklrLopWaz9j/1UhhBSRBuEx
	 aHPctR+GojVeiX6KRUvNCqbBsE3nw9WLGL46wAghnDxOkD39VK5z0aaSRbK+TMdTgmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993215;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Cc:Subject:To:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=bff9x3jShl03LKUzzvHDwLIj/0We6mQoROAOUeVENh8=;
	b=1mXZlhtJTfc1+gKvuZb3WBdXdfJbJ2WiAQdv9zsTw/ppsnczDsRHWrxj96G8QA074FAI
	 6Nx7VYL3kwl+zp//NqBvTek6APKWfDVt5ja0dt/XDeLW1X2dCSbxWp9bfIvDBEaXSL8wM
	 a07nczemx7ohlhVCHIB+a6yl2CZdBDQFWWnCAlDWjZwMQ3PaSaMnU3VzELPTsNA2PLEVh
	 6VWQkjrcYltNC0sHLV73s427O/monrLPP3MtfQBb1VmmTI7lH0lDV4krwNYcdCyZyxUCY
	 onLPx8ZqHHiNlSnN2jlp1LQv/5qRWPHWdZ01iItHaXr5CveUKm+8ovD+AUFE7CGN/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=KZQDZhgU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011027.outbound.protection.outlook.com [52.101.62.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A19606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A19606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=KZQDZhgU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IBylNGA4yjgCJJH2Q/n8XzVJBJCbxC7osvinwa8A/+agP/82/kSy8zcZ4QKLywy//IuzzZH/1XmN45P9KCItYTwvN0rs3qINzT+5bIyT7FxE46nE8u4hFFmgHUVPlRqYaIKhOfeUZJoZYAeLVhB+N8Y+xvwOH7fUihqoWOxh3cz+rb9UaCNmj3WOaEdOaUaJFnKD9CS1KSaQU5gUiXh4IAmJHZhrV5NRrz9N9JYhXs/OKvbCgf3yM3K1A7OjIC+SFv4hq7wUm6HcnDmURQK/0ac/jrClztNUevnHqGD6VmRxZ2F38Chjqth0PnGqEetyz0y5/wZ2SczngU8vtLJDVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bff9x3jShl03LKUzzvHDwLIj/0We6mQoROAOUeVENh8=;
 b=jWO3I3/x7eDN0fBBOkwHxXAKjkXkN3NQnrnDzed3ZoJBM2zIBMO82bT8J4st3ApH5o0+8IUiTtEdWaKOPHFoQbI6c/5WtwApgASUypOlsyS6YtrUHXCkBhMrl478tnWCSxv0CUwLyZDGkzgBJWMtjAT6WFFXwKUzW8Bj2ieDo13BcPlPO/rjgHlNFSqY1NQxOL3gU/chXfnJLpOVIp/UJaPdQ9wlCKEtKh1x9ezMuUANjXp9AvPYfKi3582ez5U/U69X3orHRgm1qZZUsOvsTdn5NeJp6txSRWaDq3OpK2cVbXflBdWymkiHYizDJk4PwCZYz3hm9kd7lZQiv6CZRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bff9x3jShl03LKUzzvHDwLIj/0We6mQoROAOUeVENh8=;
 b=KZQDZhgUecsZ55WMGssEneZ1rLVU3JxC3Eg9hcydzpMCIOwrEkHTxxVOJZWCDEr/PXtx6EubYuvMvq+dlDi2Q3gcadSuhIpSNMuugspNwuXDJt3TmxL1gdlIegA5WlMBRyKoHqAp/TLJ3Bt3DECMDBFy+9X5RZwGwyVk8AOh6nw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH7PR03MB7389.namprd03.prod.outlook.com (2603:10b6:510:2ee::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 23:00:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 23:00:10 +0000
Message-ID: <a3c9436a-5f4c-40c4-b99c-b148bdc6c6af@citrix.com>
Date: Sun, 29 Nov 2026 23:00:05 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Kees Cook <kees@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Subject: Re: [RFC PATCH 00/27] x86/shstk: More shadow stack enablement and
 path to IDT support
To: K Prateek Nayak <kprateek.nayak@amd.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261129222953.9124-1-kprateek.nayak@amd.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261129222953.9124-1-kprateek.nayak@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR3P193CA0005.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:102:50::10) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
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
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH7PR03MB7389:EE_
X-MS-Office365-Filtering-Correlation-Id: 71035e0b-493e-4ff1-76bd-08df4e6c84c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|18002099003|11063799006|22082099003;
X-Microsoft-Antispam-Message-Info:
	iK1teC5pwSbDHzxMKJvL8c4rTbfUvUS4q6qHbWZ9C0Bi5Fofh7EEsW8P5kySKELyCLJONKMaqXwTyFFiPpNsbB2ktimBY8Pmi4V2e8CvrUG3oP/GLH6ApD6p/g9FVjlDfJDFaFrS0qkMxgM7mc4N8ZV95cYhfHbKFFHjQ0oEx5t+SugG+OVYd+1tEZdzbW+rPzaMrLh97tAaW8C00VeLxa9L2nqGcxN56tzx+wE5YFzvD3Xmeu9lcRUFqtHqm01sPT7MKCwemJfl8AMVFlVq7xDQepWLuvKiZ0WyPAJI2GRWMQYyNFNpZeMS3ClrnzdVcuVA1lsFC6U860bwH2eMrhQKdTpPa23iQzgfKcIurM+LFRWeeJ5qXdFQPylngeCedWfoevVE+G7oP9MkrUQRJ5pnemLKqhbm0QBywZf1RSxcCLeXel6w3dQrCGUYxCUMQ7GYcYcBHjEN7HTQQcppfNQTOio2twrjP2br6fWj5SynBZuA+p9yYZF/EU2ODtvtMFvOqqcFVT/er0gufQpluS2XkLdsaDx1PqEOLbobIaJhAgzcYSUQNiU3tjykKP//Jh8sYg1fBCf8SA7H/pBz9Oy/MgLuM6UknBJGhbVIgO3uPuf9QHwrWz+0ln9WgrusrYj6mKDJogP5AKdMqU64egLRtNbXp4cBN3KDyyMvw4E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UVp2bDFZZnlBRDZLbVByajF0SHNVRW80MUhIMXVHTDlab2VManUzVVE3NURH?=
 =?utf-8?B?bXdlTkF1U2I2U0NVSDNnS3ZLY3BhenlzalVTQk5GMndxMC9Tem5QTCtWK01v?=
 =?utf-8?B?RlFISmZyN29LMEQ5UDM0dnN0eHdibFBrSFFiQkxmWUIva3U0ZFhEdlhadFlT?=
 =?utf-8?B?bitYSHE1bmdFU3A2dS9EREpWbDhHbnp2QW5ma0NpNDUwd0RmN3BCNS9IRkNh?=
 =?utf-8?B?Z3Njd2Vjdm5uK3g0Q0xLTnR0NEdZUGtoV3JhUDllUEZyK1lac1N4bUQ4dUxL?=
 =?utf-8?B?N0dhdExaazV4ZjU2NFNPTW4vVTBKaUl0YkhTUmJzWXZiMzNsSVM3WlhPKytP?=
 =?utf-8?B?SklpaDBFK1djekhYVzhKRDNIcTZLZnJxa1FEbFUreFZPUElIWVN5YTk3OTRV?=
 =?utf-8?B?RHc4V1FLKzcyNVlBV09jRVl5a3I1ZjJwMk5NNHRhT3dPallJaEJxbjlUQjlF?=
 =?utf-8?B?aENkS2dmMG9PenJzYTJGd3pxdWlqK0ZpUjBPc1JsNjZKcE55S2hwT2hZV1Ra?=
 =?utf-8?B?UG54cWZOdnEwcHpyZUc3c1RyS2tYQkNTb2JvQjhpUlFySnRXanM0KzV6MEph?=
 =?utf-8?B?SFJDWGxqNmlHSjNCVUg5QWwzamc0Y0JRNzVkWVJEWmpUN2NSRlZ3WWZ1SExH?=
 =?utf-8?B?UEI2K3RMdVpGQnNEdTRuYjYxVGdwdGhjTXcyZkYxcFJ5NmVsZUNldHRRMCtB?=
 =?utf-8?B?U1RGbUVUaFlzb3ZWc3pVRVcwY0tkaUIyb01iQ294dWFyZ2IvWXo5dUtUTHFK?=
 =?utf-8?B?dUovUXJtNUxmZUlKS3FPQ2U2ZVg0NXVMaGc1bUc5L00yNGNWSjdpMVNOdlBx?=
 =?utf-8?B?TTBrTk14eWJITC8xc203ZUFlU3pMeFhJSTA5bEVJQzZqeWdhT3RTNmFILzNW?=
 =?utf-8?B?ekllZmVxUkFhS2tXUzlubzROZTJFVWNpd3EwWmFnUkhRMkUwQUlOMU8zbjZK?=
 =?utf-8?B?Z3ZvV3RVdmNESFpBYmN2TWxBM3Q1M29JZlczQ3pVQ1graE85YnpsMXhZVFp4?=
 =?utf-8?B?V0JhVFVzT29sV3ZFYkd2T1dIcmZxYlVmVmhkaGtiY09HRTdBdEdyMVk3alVG?=
 =?utf-8?B?ZUxrU1ZHc0lFNUg4R0dXUVFJbndPb1kxYjgvaUxmeWFuL2ZnOG94K20vMDlF?=
 =?utf-8?B?aGpSUGk1RXlGakpXOGJxQUNkemcrZGpUTXluNFlXOHQ3SE5tQWptQ1lDenpD?=
 =?utf-8?B?Tm50ZEhiNms2cGtacjJESFBmbXh0MHFZTG1wUmd2cm05LzBUWStUQTI4OU53?=
 =?utf-8?B?NmgwaVF0b0J3aVFkdHR1bkFMd3dlKzNPNEZFelVHSnJiMnlsbHZHKzFxL2tN?=
 =?utf-8?B?amtYWWEwbXRCZ0ltUlZublRReUNhRGVHTW1lbE1zK3dEM2EyTVNjeExlZkpU?=
 =?utf-8?B?V3Z2T1hIZ1lvMlk4S0NCL0wyYncvN0hQdHlBQXVqOENqdFlUeHBEamo0TndR?=
 =?utf-8?B?VnNPZWdaNGc4YUFMVkhDT20vSnNQYTRmdFE5N2trQ0xaRUM4MDhwMkQxcDc2?=
 =?utf-8?B?OGpxc1YzbzVYRWp5OEQ0ekZkbnRKVkY2MXd6dm1lZktnaG5XWlM1RVFWYzRz?=
 =?utf-8?B?TEFFNytNY3I3aE1aMmROaUVUWjJReWNzY0UwMDJnOGhQQlUwYWJVY1AzeDh6?=
 =?utf-8?B?UHduTGt6NFVzRUxuamJOMGt4S0kwLzh3Z2RJNVFmekV5eUt3NFhRczVoUWs2?=
 =?utf-8?B?YndKRTZsN3JwbzlING0wL1dQU0NCN2ZZWWl2cHd5bFBxUHZXQnNyaDdEUDFU?=
 =?utf-8?B?STFyRkRSVHFDU2krci9VaXluOXZESDVuTnZISW1pZG5mT0dvaThzcklSTjl0?=
 =?utf-8?B?bXlBUEk0aWxRUHpkUWFPaVZ1K21mWXQ4eEhaRGtyb01hWDB2eW5paGU4cHpG?=
 =?utf-8?B?ak1RU1NReHYzTXlrV09QdC9vVXkwVGhjTXQwWDMyZHRFTEVSTGdMZE1ZUDBr?=
 =?utf-8?B?Um0xVzZDNWwxazd5cEE4czM5aWVoNFYwOG4xNGZRUklEc0hsOW50VzF4eEJU?=
 =?utf-8?B?dmRyYnFrUm9HTnZIZWdkcWZFVk5FcUdZQ2pobmd6Q0JLRUVrTU1pTWlaTzZt?=
 =?utf-8?B?ckJhdHlSbHp3NHNyekxONTVleE9OYUtXSWEydElESVVTWlhNUkNQdzJMWjli?=
 =?utf-8?B?QTJ0K0N1UUx5RjZxNlNleUtqZjZuQXBYSkNlcFQ3THc4SmVzUVVuSm9VNkRp?=
 =?utf-8?B?NFA5ckZiSU5JWnJ4MkVUSHExcXVUcktUMlY2ckYwQ0l6VzgrSFg3OENIRHhQ?=
 =?utf-8?B?RStDU2RkVU1QVXBQQ3kram1MMWhIMGc0Qks4UkFxY3JmZnE2TVAzTnBMODBu?=
 =?utf-8?B?VkRtNVNEWTdZK28ycnVNc0Ixb2xxYlhyb2pLWi9FZGcvK09oTUd0QT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71035e0b-493e-4ff1-76bd-08df4e6c84c4
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 23:00:10.2675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vmz9uZrQ+xxaUu2D52RD3NH1VGL6QMb9XGq74eVyLADRtXJyfs2sFBmgBMc6LT3VaIqkRa4jCbrT54ICpddoHyNcixyNgfQCIM5NhvQM3nE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7389

On 29/11/2026 10:29 pm, K Prateek Nayak wrote:
> Write-to-CR2 for serialization
> ==============================
>
> CPUs that don't have SERIALIZE and have X86_FEATURE_KERN_SHSTK will
> default to using write-to-CR2 as serializing step. write-to-CR2 is
> available widely and although the comment in sync_core() suggests XEN
> may have some issues here, CONFIG_X86_KERE_SHADOW_STACK cannot be
> compiled with XEN yet so we'll consider write-to-CR2 as a temporary
> measure.

There is no legitimate dependency CONFIG_X86_KERNEL_SHADOW_STACK and
XEN; it's bogus and needs dropping.

Xen PV guests will never see CET (SS or IBT) and never enter the
CONFIG_X86_KERNEL_SHADOW_STACK paths.  Xen HVM guests will, and they
will work as per native, just like KVM guests/etc.

The change you've made in sync core is fine.  IRET is used because for
both XenPV and for UML, it will serialise without trapping; it's a
performance concern only.

> CALL emulation
> ==============
>
> Call emulation requires a RET frame to be inserted below the FRED entry
> frame. FRED frame is a { CS, LIP, SSP } pushed onto the shadow stack.
>
> To make our lives easy, we push a corresponding metadata frame onto the
> regula stack on top of pt_regs to make the following container:
>
>   struct {
> 	u64 metadata;	/* Context */
> 	u64 ssp;	/* SSP at FRED_ENTRY */
> 	pt_rega *regs;
>   }
>
> For CALL emulation, regs_emulate_call() helper will use the SSP from
> this context to overwrite the CS in the FRED frame with the return IP.
> The original CS and LIP are moved one slot up to make:
>
>     ...        ...
>   +-----+    +-----+
>   | CS  |    | RET |
>   | LIP | -> +-----+
>   | SSP |    | CS  |
>   +-----+    | LIP | <- Jump to CALL site
>              +-----+ <- Top of stack
>
> Text patching events always occur at same FRED level and SSP always
> points to address 3 slots down. regs_emulate_call() will then notify
> FRED_EXIT of the patching by setting a flag in the metadata.
>
> FRED_EXIT will see this flag and do a dummy call, fixup stack, and
> overwrite the top of shadow stack with a SSP of three slots down to
> complete the FRED frame which matches for ERETS. After an ERETS, the
> fist RET will mismatch but rest of the RETs are balanced in RSB.
>
> This is also the same method of doing a direct call via ORIG_RAX in
> ftrace_regs_caller and has been adopted here.

MSR_FRED_CONFIG.SSP (bit 3) exists exclusively for this purpose.

There was a reasonable amount of spirited debate required to get that
into the FRED spec.  It would be a shame not to use it.

~Andrew
