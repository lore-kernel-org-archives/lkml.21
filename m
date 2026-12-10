Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920164;
	b=2MXu2mZxWaDjTvG+atN9Vuh/ci+wbzFUdpi/n/U6a5dhBvq+pUST1e2Ef/30+Z+l8mZm
	 BszSqlrV/7Mer3u4j5sB86OSOWI4GY+kbeVj6NmzArBYEhHLG7lHW/lG0AzY/cKHXvG3X
	 CtJJAN/VfspeOStRfbpAY3ikfPfwJjVE7Mrsjm1QV8OGvXszGTRleCaZIV+V4MxTwx5hN
	 zM5M8nTYy5Ic9+2GyBOegR3eSOqgDv3Ur3SsfpLwAHifmN3fdVsP5xkeKTEz8C3a2pS0b
	 PFCsr8P4xo6GvM+g2+OStHV0IN8uu0jLfiHJUYHAYkeTd7IxcWopIFhvrR2S/ErXt+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920164;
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
	bh=Xumv8a2sVKrjOOmjAD8wqJUp42KhpD/89vrcw9k555o=;
	b=k0h6DvuGGXZe7HiLpaTBxdiLWssutiJryYSw0PlMJzu4JHo22vFh3ruZDutWpJ5/FI23
	 VaFi6EKD0xyT2JJEv5Hmib6rUqiNWLEF5VOyQaX/huM0swXbovJH3jxhd2DF9uZmQBitG
	 QupyJmXf1RabkxI5DmPdIMdSnLtkh7CdaUPqqHVqZZ6hFiFbWAhonGprg1pHMj+P9mK/Y
	 f2+tnL4mqQX6auMk2iZJwnWjuHPuKW0Vnm+YW38UnwaAKUYv2JKNG1AO/wu4Ol6yKEhBO
	 pppoOcfb7ZqQhr+mHIMupDBrBh66MN0lInsjRqmvpRT1MS9QpZnnpZVjj4dQsn9fNXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OWDbTl2s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.28
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010028.outbound.protection.outlook.com [52.101.56.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D87C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D87C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OWDbTl2s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nXihfJxS8Yjn9WHWyOhX+y4EHD3104IadbwJCLOeP9EhATMZEPH5EvEHi1MSKOSrRkt6wJaLDZ4YOUoNORkjP60QtzS1pA5i36exG4bt+sS3Q1C7Etf5blHwIChwILiFOwBPDVLAOuYYfTOsE+J1XvSWy9Na9PeYtQNi2gb8ULWTUILyQXDnxncotJBEHGZvXSPycp1EKG+I4mdyXaurWi8/s5y+jzvTnLw/QDXmZT7U5+fUiJ++Vo0/sNQ89NoYKu1gtAdIVacrXZX/ZpgQF5zq+FHlyZmaF/lT/RY9NjyCvbMyVq3oDGJ3NYyKp/vIM6kpeu36/4ramUdjNTWmpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xumv8a2sVKrjOOmjAD8wqJUp42KhpD/89vrcw9k555o=;
 b=duW/M6y2sU25bZYipSkp+v5n0Ngu6UOJnIKjBle1e7Hcmfkiry6CKJ9G49PBxYU3JhXj4WDh3NuLSYnl8avvZiocdsOVe8UCQPnNVE921v8tgee9u9ZDp0l9ih/CyLxaQ4drP4xmRilKaVy6okKzvfLW/v8dqH2xTNp6pUzVJWG8wpQhwIz3GnIj26BjLhrDaRmrhPqE6JFhHUeVp7/N0JDhUTTfw+kuZnbZbGk0M84A1aBke2v1WE5qh1P+IOYuLhHxOp+nHTd4+//4tm6cTfX/DdYRTZUrtcP4zPt/k4gRjQQeT0lLwoTDifdlkqwQRmu3RmUFdXPV6bcmcqPvqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xumv8a2sVKrjOOmjAD8wqJUp42KhpD/89vrcw9k555o=;
 b=OWDbTl2sVBwa4S4JXEaVql1FC8pdYo79LO1f1s9DazYIupLEuW/DxyM9Ze8yERSlqzTm/0IRU+0OIDiHYQCv7KoM/rKVlwP/XbyeDqXjBUgnaWX/wrwbtE9rE0L7E5+fBeOmTs/E7U8EkgADKbKhGuPtPqGCszM65tmq8o0aJEg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by PH0PR12MB8774.namprd12.prod.outlook.com (2603:10b6:510:28e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:29:18 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:29:17 +0000
Message-ID: <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
Date: Thu, 10 Dec 2026 10:29:15 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, Tony Luck <tony.luck@intel.com>,
 Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Drew Fustini <fustini@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
 <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS2PEPF00004556.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::510) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|PH0PR12MB8774:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cc16b50-6f73-4179-82f4-08df56dabc8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|3023799007|921020|22082099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZcKiM4Ub9ZtKFKn475sA0o3IHVrveNY2bMG0sE+A3yJJ6YkM4eDm4mP1w9waCuHwcmLhSFXZl00dNsBhkvF8xa0wkb7g+TnCE2/Ziy4oyIuZ9m47YRsND8CfYEtBg6DUjNBLDQBB683cOpC4kB+Wt0BHUZ3PSRo7gB0AoZzrHkUDFEOBIACTTxu0D+EhtSIgFz5p94KDRKtL5o3F/SQ0K4FEBRuebPJjMCQ3x/3j7JdBOPh46Z5U7yBRODSBXOY4sKkfcTquaT14Xht3B8MPE/LfCKFdC56ikyH2SGU3xNPWaKT2eqBGgTKpL1Q8fO5V72+EgEJmFHUIJUJmcjIHWqAYI2UwxnJ6fIobH4PiEUoyuJ+OPolTsGGeVoTfBdLO/I3VaQozudimWO8ikpX+m3w9psrSWA1A5YYYPe0CBM/zmjdreFr3lDsX0fxdvP44kuegOcC4RSQxAfTWFSNfkbHQKbfMRHJHX7Dol2Ys64M+aBodlcvLi/7gClk+gNoJHLMT8nk1YOhIWF+7bUHTGGjzD+r7ym70ifzbeUgF2shEJCcYaLupLGfTf6X7sVeB5z59x+521Zj/SP7iGC1SfEKhkxql1R9YijyASidlGw6i/8cApmaCAjejUuGCopOszn3W+h7KXlyhVx4BWsKD7YtcKRINZkxWLs5sxNNggbk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(3023799007)(921020)(22082099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFZlZGJrVVF1RFBPVk5LSzc1ZnFQa1BmTTZJaXNmVHdyaXRGUElqMTVpaXdX?=
 =?utf-8?B?UHdwZGJrcXBBbHMwZlpQSkFKYmhNWGIrdFhTTEZ3ZkpRclhZMHhPRUhGVVhO?=
 =?utf-8?B?ZlJXZzU1WnkrTytHWGorNlFmMHM1Q3hzUnYyRDFSOEk0SDZrdHVWYjFMVjRK?=
 =?utf-8?B?dmo4MDdWUTFpU0tod2JDVjUwb1dWbk1BclFBVHpEc0cwS3dUOXJjd0VKbG1i?=
 =?utf-8?B?aDFQZ1pkcTRoSFdkZjFrRnJQZW9mUmRlM0kvck0xU2dXaE02UFNaZFhLSitD?=
 =?utf-8?B?SDIrZWtNcFh5dUtqRk00MGhjdTMyb0xqYTNsbHF1UkNtODhYZ3BpMGNQZTE0?=
 =?utf-8?B?VVZpNm4zL0htb3lHRkdPcEhVaVBPRi9nREorTHBUb3gxL2t4aUc4NkZBdHhW?=
 =?utf-8?B?UEVnZ2UwVllGS1dzUGw0bTRvWFZTdDRuNlV1RG9wU2RFU3g2RDgrUGFjRjBk?=
 =?utf-8?B?aGNEREtKbWdtQ2xWOGgwQTIyQVFHRWQ0ZmN4VU5OSHRLME1rakxiT1NSTVpy?=
 =?utf-8?B?ZXBvZ0Y5MXFVbDhEdnhtSFFYeU8rZkwvaU84Mms4dW1XRm9zdXUrU1FSUStI?=
 =?utf-8?B?YTdWN3QvQW5kU3FOc2k4YjRRRmxOWWNRcGdjZnd2b0ViN2xpVzFwSlhLNGlV?=
 =?utf-8?B?a2l3ZkhKZVdHaDRYcXl6Q1JDcDYxVUVGcFFIbUdsQkRPOUZvWUI2UXBUZmlU?=
 =?utf-8?B?YUJFazV4eHZFSE1vcUovTmJZdUtDemU4bFdhYno5L0lpWVJlYmhJVWZpZVYx?=
 =?utf-8?B?OHBqemY2SWJCbXdCS0NnS3huNVoxRGtrZlV6amhqSm13YWFrb0FpNUY0R092?=
 =?utf-8?B?blg0TjZBVWQ1M3dPeEt6Um1zdXRFYlhXVlIvVVdJNmtKZFFpN1ZHeHovYlZE?=
 =?utf-8?B?WEdRSW5HZm93ZWJKVXhOa0Ixdm0vRXNmN1FMUVBDNUFLTHZrcWJsZ0JYWlZ5?=
 =?utf-8?B?RmJya2Y4OHN1SDF5NTlnNUF0RVJrWjZmcHZMd3oveHU4VEJ6VzZzNERmRzFv?=
 =?utf-8?B?TWF5a20wVmdWdTRIM3RFenRlOFpqQjBiU0ZUdks3eHRpSWJ0UlFhcXZ2dHRM?=
 =?utf-8?B?djdrdkNxMVVJZG1pMW9WdjBqemNid1pWc3FjOFBtT0hJS2xqdm5iSC84WlE4?=
 =?utf-8?B?cmNEVmlDSVJ4UmZpZU9hN1RvY1c1R1ZHc0dId2hldUJaalpKeVIrSTROcFl3?=
 =?utf-8?B?RnpheVp3WVE0d1lhTFVnUFR4b21zRG1GNnIxUzRzQkx4L24xQXBHY1FmU1ZE?=
 =?utf-8?B?VzRsNlNEQmQ1b1cwMGQvWWw3eFhjc0Z5M2tnR3NuKzhSZTBxVklaYnpsWS9o?=
 =?utf-8?B?WEFvZGhMdTljUkxTN3IzVjY4cjEvRUxrQWpHYkI4WElWWHU5eDRLZjN3RFVY?=
 =?utf-8?B?WUNEM0czTklaM3cyNFdBUFQ2aEprSzVPclAvOTl0RmFrK042SlZiU0VHdG9x?=
 =?utf-8?B?MC8rUUljNENMcVBrNGdkS0ttOUhYK3FFTFJRUmtFTUZ0RnErZk5CV3BwL1Ux?=
 =?utf-8?B?TE1jVU16d1dtcjhKQmxiUWdIMENaMzRVVHZ2QlNFd2R1UXJ6MlpUZnd2STJp?=
 =?utf-8?B?R1ltZjYyL0NEMUgyUU5MRHdCOWdjaFVFaHBlaUNuNXJURC82MUJKaTRSUmVv?=
 =?utf-8?B?WDZndldjaFNIWUpCeEI5TlVPQS9aR1FJMXFFYXNJaEkzY3FqM2RrcmJSWVZS?=
 =?utf-8?B?N2FnWEJGdFpoZ2JTMVFCSzBHUXZPQmFlYmI0U0p1SWVocDIrVG0vaE1DVVp6?=
 =?utf-8?B?bVErbXZlY2JhM2ZzR256aGxwUnd1cGU0dzV4c0Y3anRqU3JzVHNnRW1tOTJh?=
 =?utf-8?B?Vk9FYkNMeXIvN1Y1Sk9jYytscjl2SkVkS3JTSkJMZTFOZEdWbU55NFJYdGtS?=
 =?utf-8?B?TGxsVlZRS3IvRVdWOU4rTitKSVo5WktSQlVmYmFLNHF2UDVMQXMreVdDemVF?=
 =?utf-8?B?MUVzUTZuTTFZeHVKUC84MzZzSC9WY3czY28rVHk5dTRzbzdRRE14aVE5RSs2?=
 =?utf-8?B?UW83cCtLdHVEb3MzU0VYU25ZWk9EQmozKzI5YjFYK0lDT0c1UUlkcGVxQmRK?=
 =?utf-8?B?VGVDbHhXTWhLQUZDQkViVXhnK0IrbURGNVhaaWhQajJJREJZb2g4ZVpkZkVp?=
 =?utf-8?B?R3Y4cGxQS0JHN1BjdWxoUytYREpWd24xWHorUndZd3pJaWV6Y0sreUZ1dzZX?=
 =?utf-8?B?K05YeXpaR2tUMEpJeVlpSFU4SGZ3dlpVc3M4bCtxMGhGclc0VWFiMzVSbmg2?=
 =?utf-8?B?SytBOERmb1dTQ0c3SDc0RG9BSTNjTVpMcFRJTUpPUXdtMmNmOG9SOGJYcnpC?=
 =?utf-8?Q?i/s9byksJ6h9wa5Z7x?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cc16b50-6f73-4179-82f4-08df56dabc8a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:29:17.8057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o1RZGxTtK4VtvOxhHOKQzJmsk2HgJqRF2JSyuOqFlqkl7k76uqT7+cbaZ8/mCHXX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8774

Hi Reinette,

On 12/9/2026 5:08 PM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/9/26 10:06 AM, Babu Moger wrote:
>> On 12/7/26 21:47, Reinette Chatre wrote:
>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>> On 11/19/26 23:04, Reinette Chatre wrote:
> ...
>>>>>
>>>>> Also, I was expecting the x86 msr_update implementation to be converted into a generic handler, as we discussed earlier:
>>>>>
>>>>> https://lore.kernel.org/lkml/6e440b7f-66db-4c4e-a6ac-2cb418739bad@amd.com/
>>>>>
>>>>> Do you have any plans to address that in this series?
>>>
>>> oh - that feedback did not land as intended. I intended my feedback to be a suggestion
>>> how to solve the problem you presented, not an offer to do that for you.
>>>
>>> You and Chenyu may want to compare notes here since based on one of his
>>> fixups sent in response to RFC v2 he clearly is planning changes in this area
>>> (notice the "hw_update" instead of "msr_update" in support of the MMIO requirements)
>>>
>>>      https://lore.kernel.org/lkml/aoSCMZs-gwu2LTdc@three-body/
>>
>> Yes. I see that.
>>
>> https://lore.kernel.org/lkml/698e1e2d342df6e726cd5b5952923cecbd94c805.1785680802.git.yu.c.chen@intel.com/
>>
>> It appears to rename the handler and follow the rdt_ctrl_update() flow.
>>
>> My case is a bit different, as I need to modify the entire flow.
>>
>> https://lore.kernel.org/lkml/a2a06bd290e68f902be9e7cc3ad35f0a2211b950.1776980182.git.babu.moger@amd.com/
> 
> I did not imply that you can copy Chenyu's code but instead that there is
> already similar work in progress where a single architecture needs to support
> different mechanisms to interact with the hardware. Chenyu is adding an MMIO
> mechanism and you will add another.

Sounds good.

>>>>> I haven't ported my GLBE code on top of this series yet. I'll let you know if I encounter any issues, but from what I've seen so far, the porting effort looks fairly straightforward looking at the sample code.
>>>>
>>>> I ported the patches on to of your series.
>>>>
>>>> One question about the naming:
>>>>
>>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>
>>>> For GLBE, the naming would be something like:
>>>>
>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>
>>>> Is that the expected naming convention?
>>>>
>>>
>>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>>> ... what does the third "global" scope signify?
>>
>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>
>> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).
> 
> This sounds like the AMD marketing name as opposed to reflecting a property of the
> resource self? What if another architecture comes along with the same feature and calls it
> "Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
> terms but instead aims to provide terms that reflects what the control _actually_ does.
> What does "global" signify? Could you also please consider my question above?
> Since the control name already contains _two_ scopes (L3 + NODE/SYSTEM), "global" reads
> as a third scope that I find unnecessary and confusing.

AMD's MB control has traditionally operated at L3 scope. However, 
customers sometimes run workloads at NODE scope and other times at 
system scope. Managing bandwidth controls at the L3 scope for these 
workloads can be cumbersome. Therefore, users requested controls at a 
higher scope to better align with their workloads. That is why it is 
call it "Global" here (meaning either NODE or system wide scope).

We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on how 
MB is configured on the system.

Now, I am wondering what changes I need to make to my code in [1] to 
have the control appear as MB_L3NODE.

[1] 
https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com/

> 
> I understand "GLBE" to control _exactly_ the same resource as the existing MB control
> with the only change being that the user sets control values on a collection of
> L3 QoS domains.
> 
>>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>>> highlighted on slide 5 of
>>> https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf
>>>
>>> I understood from your message
>>>
>>>      https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/
>>>
>>> that you agreed to this?
>>
>>
>> Yes, that's right. I may have missed something while porting GLBE on top of your series.
> 
> There indeed seems to be a misunderstanding. From your answer I understood that
> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?

There is no issue with the naming itself. The only requirement is that 
the control name and the schemata name must match.

$cat schemata
             SMBA:0=8192;1=8192;2=8192;3=8192
               MB:0=8192;1=8192;2=8192;3=8192
MB_L3NODE_GLOBAL:0=4096;1=4096
               L3:0=ffff;1=ffff;2=ffff;3=ffff


Thanks
Babu


