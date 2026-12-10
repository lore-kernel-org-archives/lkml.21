Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926779;
	b=HRy/lSTylJ8XiByd7RSVYkOYBk0S+aDcZATNsIdmKzK9Tbxj9YNRcBlGmxjPjmfJc41I
	 deoluGMjyGBDpPE2gpYhAWlGMB/2DU+vzt+SV4T0WkZjsH+KPk4B7Dkg773yZArWlFCEo
	 yz2VkaUvdoFwph/NaULpURBOjSTbRRggtpLK2wxA64kAQxu3xpWnqDNWHMS48vVHS0ba+
	 JJxzwsFuyhFGdnzVFyyGHi4G13xfmbrqq9gc3J1rMfKSflvveJUsy3qxlNUP0MQ9XX1lW
	 aWi7qCK9DarJ7rUD0nNXPnj/AgAbBEDANn4QV53PcERMw3ZAVi0KR43DIuvlZYMiHRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926779;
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
	bh=KxleXUyecD6YFze1fEXahtHGsVFLq8LiDpA5yC9OwgM=;
	b=k0RqZYxAAmJaZBRSpC7LTPMOti+qe7YxaovjxwnCplVxeKxb9VW0SiaM0GRYNooe6VN/
	 y/F+PKWjeO+XwH9x/KVg6kZzZddCMKXDFcTnDSvs7wk3RFKdyvVAa1Iar9z/vz1DJFkg2
	 p3Eprw9w4Eg8JS63HZXUX+Bk2ilS5ZDZcWyVm+bEw8I9OdhtNzcdyioZG1lqi5F3f2E9o
	 pivu7+7O+p8hCG7LstPPWjh+9NAlslZIE9NEVDr8sZ8p1jbhy8d6yXJ8IPD2svAjIb3vD
	 SOHuYQ00kLcjzuSuCQMDIdbDknNTuBlE6NRefHsIy+16tBF3zBOuT2VY13n75O8zP4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZnscqU4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.39
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010039.outbound.protection.outlook.com [52.101.85.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C63606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C63606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZnscqU4o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FbiUFH0rEwgT5EID0YDBeBKpu0Pm4KeurvPPkAytOIRSkOFIu5REjHzpLtiLOBIvCka91kkENmMYV7bT8LYCrwW1o1AIisg1oNK2IF+3467EN+z1Eq2niDsVuCi0xnIzSVed6Kun3LG6AD+LQNiU/tWzMTy4EfN4KbEoiaMdPOVMz7V9xiIlZDrok24DG86LIpwkSD72r+DX4kx7Mof4twQq2IFUXK6hI9WG09QVA07RhXvIYTseD7LVF79cg+cMG85+/yviyr0t0kMzTyEEwjbdJtaa6vG9ZNFxClZ4RyrEL/y8ySE/lBAlJLUr9VNM3+XvvmmjII2IwkJ9CKJNAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KxleXUyecD6YFze1fEXahtHGsVFLq8LiDpA5yC9OwgM=;
 b=nGvoltO7mBg2rivl5iyvoFkOSwSWjtqQ9sP51uhjuh5vmio445/RM39WWqrI4qjFyozK/rrhlNmxCkIKvFHZGxlUzBBVKX22dPAXzkIooPeSxh+8CkIL0zOhxJj1saqPc9QVqnoLRmBHFGc9E01bFhsIictDqGZ2oZOjwf/GbO23iuhrxhDjpr5xIhMbuqs2aorZg+46PQsYPbRJPK9/MH3a1vu6bU4qbqxNfBlCWgsmK9innMGfe7emtrrIgBLoVV5pU4e/LAMUYD3zznMsARWVSEpFunVNuwUGB2/eHtwJWFpQ4aV1iyeyNYUMYiMy9QzNwZZnqko9wbQMU0WbSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KxleXUyecD6YFze1fEXahtHGsVFLq8LiDpA5yC9OwgM=;
 b=ZnscqU4o/ry1GD7GLfRpsXFUaIUE4awC0lmNB2qMpFpkfSIznKXP8P/Imf2DaAAK18GcYYXe8SiYk4m4iNu2nxIw1dG0aGcdb0cHEqzzCk046dMYG4uwZzAvH10i9A1wMFjq51RNTz+jGAWw8/MM0QlccjSWWj7+wvvTdJU5u70=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CH3PR12MB7643.namprd12.prod.outlook.com (2603:10b6:610:152::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:19:27 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 18:19:27 +0000
Message-ID: <1eb6499d-1b9e-4817-b53a-fd45b9d61d71@amd.com>
Date: Thu, 10 Dec 2026 12:19:24 -0600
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
 <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
 <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA1P222CA0050.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:2d0::25) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CH3PR12MB7643:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bcd0a88-9499-4ed7-eaf5-08df56ea2018
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|921020|10067099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	WGCQ6ryWgTLuCIgjqD6PkxGv//wp/pW6cUkTN6RZI4xyn1oCLQY4y2wz61lj4jG5ONge9uCskghDyx/HvEtqYaakFbJI3dk6KG07fEGOJBqyqkbs8K41whkV6YxfDdlrtSq9ZQRB5uJWaXUjcmiRFCY1aPgtKtKE0CfjMktUsgc8WVRhByaWiSAl0JrpYGXW5QTY9hG+Hyw2qOtvby/Ga2RV1HVSnGsEDERcwRWW0rIav2mzHuXjiegLq7K8vDCzYdgKKCXVqUVr4Emxk4Z4aSrg1h1oXcae6/gUh72BUM7SVeAvi1WTomTxw22LeV2IbozhwGVAFR024UwJ+80Ji+S7m8xi4JLddc3jZBjqeAckZxm1J2uNcllTvlhcA0BvZ9rASzpLIjIEzDwG8Ck4U24ZJDCop79vULUiFbJ/+i8L4HQvqREM76lqItw02TVbTxmYbfbpZEcl6WXZFSROyBH7PHovXha4yXthlTQlMvu1kkYfscEsMSl2C4bcRLubYMC8VywoXaFBFPj2IVLOEJTnbC3Tv7j8NDgi3dR5f7NRN6ylyLYV/QNtYYgFsnP7aph751Opg7/f8exWmMj3J77Bc0YT0puXr3UVF7DjmMeZrp9E+tFRZbpObIxztdq9VZFT1rteJod/pW6LPl8Y1cH6h3qKTDQfcRqcTdI1Iuo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(921020)(10067099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0Y1UHhkT0tYWVFkQ0tuLzVBTHVkVXlhUVFVdExCMHF0Y2xqVDBsdGlWeE5Y?=
 =?utf-8?B?SGtiUGNUNnV4OXRjM0tCeE1QNFg4YWRWTWQranNrMTB1a0JGOFJLeUltQ3Y1?=
 =?utf-8?B?YStwcG1XYUJYLzJRcVVXQ3VUdmRvN0dKWnRXOFRiMWlWNlFMKy9vMk9DRllx?=
 =?utf-8?B?TU9XM2VUT2MzbUxSczBNWUVUTUIwVENPcDk3OHg5Sm9iazN1MTFQU1duUTIw?=
 =?utf-8?B?aDFLZXlLYkN4aWIrcFp2Kyt1Nkp6d3kxYVp2YVNJTTIyQmc5TnRvOU81TUU1?=
 =?utf-8?B?dWNUbWFqK1d2cWh1RVBJcjFPU1lzdk53QlVEditscDh2azdSZ1NvK1BxcjE1?=
 =?utf-8?B?eG5wZU15ZzFLcWZvQS91bVpWSU4zWFFtYm5iZ1YxNnVhZzNnVXp0SlBGQjAw?=
 =?utf-8?B?OGlEZjAxcHNSRzhBakhrYlZvVmgxZldQaWFWeXVvTlRtWHhGZ3l4N2V1MUll?=
 =?utf-8?B?MHd1VCtFRnhGY3dhdHhLckQzT01oZUtreTdpblJQT3JMUmM1VUZ5dEhmalNC?=
 =?utf-8?B?bzdIWXZ3OFhOV3RNQXp4YUpKVWN2Z3FvMkJSTytrSWEva3FycFlmUmFuczVL?=
 =?utf-8?B?cGVhTTgyMFlRL250YmZRdXZVV01yV2Y0a1FkRW9TN2V4NlV3b3htUTliQ1Vj?=
 =?utf-8?B?UmM5UTR4cVlXV2JBaWV3QlB3TDVGYzFEYmxIMFhWNWZrcnpQWUhvY3VUb0Jt?=
 =?utf-8?B?RXJFd1lpdUo1bDJWREtjWUFQdXRXaTNMeExOUW5vRFVTcVZNT3lsYmZvVFM5?=
 =?utf-8?B?Ty9RY1BBSHNUMlgvd2ZONEtJY3FJWVRzNXhFekY5WEFOTG5IcEtydVlzajdG?=
 =?utf-8?B?cUIwYldRcFhtUnRuNWlDTlFmVk9GLy9tZ25qRkdkZTgvRFNCaDhVYkNuVyt6?=
 =?utf-8?B?ZmxVU05xeGYxZ1l4ZDhOSHBBNUVtQkp0SzhKT1MwbjcwS0ZnMmM5Wk1HQVY3?=
 =?utf-8?B?ZTcrWkc1NVBOeDZVYkdGU3h1YW01ZmVmQk1GazJsQmNCTkxQUGk4QUJSSS9W?=
 =?utf-8?B?SlVubC90eVJ4YXYyYTdBNVJuL1l1U2NsajJpbWVyM2dtKzNoNjZxTUI3TXRp?=
 =?utf-8?B?emRJODNZOTFKUldpc1pKNGcxY09pZlJLNXJ6SFdTVmVMTEtHcEhlRDEraWo0?=
 =?utf-8?B?SjN4L2Y2R2FEUVp5OHNmaEM0cEFJQmhzQzg5T2ZKOHZ6K1M4UzdTQnBMSlR1?=
 =?utf-8?B?UGFXMEpwTEg5ZG1FUmF5NzZNSGJqTFNTeTk5cnNlcWdpR2ltUTlaZ1JQempB?=
 =?utf-8?B?a1BzVWlNU3E4QU9EcjJWUWRxNzNiVDBZUWl6eWpiOERNTGE5dWZ3MzU3dW0x?=
 =?utf-8?B?dkxsbzFrcStSMFNwa1ZRZEpkL3ptc0tFWDUyNENIVzJTei9SUlN5S1k5ZHFF?=
 =?utf-8?B?OG5ESDFNd1FtZWJKWDA0VVJuZ2R3WUlYZWM2bHA4L2kxdDhwRS94bkJVaXZB?=
 =?utf-8?B?dTRNQzI2QTJyeGZiMU9TK3RJR2FuUmVRZVNEYm5NMFRTUmJWWnVqL0tRN2dj?=
 =?utf-8?B?TWRhWlU4dlZQa3RuZ3J5ejVDSUtYeUNVVGkxRys3SG9uRnRML1MrZUMwUVpl?=
 =?utf-8?B?QWhkSzk4cGZrSEtPOHNxbjY0cEh6b0NFVmhncjdzWVU5QjZkWWFibDlUQnY5?=
 =?utf-8?B?cUNGeXpjNGdJTFpVcDRxTERhSkM1UjluU0JNLzQ1NGtNU3FVaWFieHBXUy9m?=
 =?utf-8?B?Z0xxaFpod1cxWWZhTE5ramovT052NFhwKzBwSUJKWmFtQS9LK29NTXhaa2V1?=
 =?utf-8?B?Z2tpc0c5T2FnVjhMbWVmMUdLazU5bzBmRzlsQ2tZL2xHdFJGMGd2SU1UOTlQ?=
 =?utf-8?B?cmdHS2ViVktBSjhmdzYzck9BaFJBRzFkckFneDhXcVUwb3RSYllXSlFQV0xm?=
 =?utf-8?B?emtGRGF4eWwwcVFYYmFpbTNnWGFWMGo1MUYwYWlLcEpPSU9uY2Frd2MxbG5W?=
 =?utf-8?B?UmZWQ2NPdnlkVm1LNjg4ZWpZWmhTeEZwT3NYZjRyUXd2RkkzUTVtT3hHMmI1?=
 =?utf-8?B?Z3BGbHlIK3hvTnltZ3lPSC9GUWtNUXlNS29XZEI1Z25mcUhPOGlNcmJ3bitN?=
 =?utf-8?B?SzFJVWQxOVZJVlhPUER4QTdCT3pKUC9UcjVDbDR5WlREZEJzdVV2SWxHNXhv?=
 =?utf-8?B?RzR2akorU1lzekNjTTBnSFNLbFF1Z0p0Yy8zSmZZcWx0ekdWZE9aMXBqa0dW?=
 =?utf-8?B?MFJjZXJham11RkNHMDRSRXl3QVdzQUY1UDRtVTk2R1BpSWpkb2xMcTlZVmg1?=
 =?utf-8?B?QnRELy9WSi9SbHVON21RKzVVYS83TGp6SWppOVJtOXU1OVpGNjBROEVzejJl?=
 =?utf-8?Q?6LyS3Q6lLEjco0Zu1D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bcd0a88-9499-4ed7-eaf5-08df56ea2018
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:19:27.2268
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P5iOOXT6ur9zZhza8ZHyAgGNmWSxgnQrnBLWmVW98bhnREQLaMrCNm6+y3KDe3ss
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7643

hi Reinette,

On 12/10/2026 11:15 AM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/10/26 8:29 AM, Moger, Babu wrote:
>> On 12/9/2026 5:08 PM, Reinette Chatre wrote:
>>> On 12/9/26 10:06 AM, Babu Moger wrote:
>>>> On 12/7/26 21:47, Reinette Chatre wrote:
>>>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>>>> On 11/19/26 23:04, Reinette Chatre wrote:
> 
>>>>>> One question about the naming:
>>>>>>
>>>>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>>>
>>>>>> For GLBE, the naming would be something like:
>>>>>>
>>>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>>>
>>>>>> Is that the expected naming convention?
>>>>>>
>>>>>
>>>>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>>>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>>>>> ... what does the third "global" scope signify?
>>>>
>>>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>>>
>>>> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).
>>>
>>> This sounds like the AMD marketing name as opposed to reflecting a property of the
>>> resource self? What if another architecture comes along with the same feature and calls it
>>> "Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
>>> terms but instead aims to provide terms that reflects what the control _actually_ does.
>>> What does "global" signify? Could you also please consider my question above?
>>> Since the control name already contains _two_ scopes (L3 + NODE/SYSTEM), "global" reads
>>> as a third scope that I find unnecessary and confusing.
>>
>> AMD's MB control has traditionally operated at L3 scope. However,
>> customers sometimes run workloads at NODE scope and other times at
>> system scope. Managing bandwidth controls at the L3 scope for these
>> workloads can be cumbersome. Therefore, users requested controls at a
>> higher scope to better align with their workloads. That is why it is
>> call it "Global" here (meaning either NODE or system wide scope).
> 
> Right. To use this new feature user space needs to know what a domain ID represents.
> The GLBE control can be either NODE or SYSTEM scoped and the existing planned naming
> (MB_L3NODE or MB_L3SYSTEM) already reflects that accurately. Adding another term
> ("GLOBAL") that can mean "either node or system scope" when there is already a term
> that indicates the scope specifically is unnecessary, no?

Yeah, that is correct. We don't need another name.

I misunderstood it looking at RESCTRL_CTRL_NAME_REGION0_MAX and 
RESCTRL_CTRL_NAME_REGION0_MIN registration code.

Just add the control to the default resource with the new scope.

+       hw_ctrl->r_ctrl.scope = RESCTRL_L3_NODE;
+       hw_ctrl->r_ctrl.type = RESCTRL_CTRL_SCALAR;
+       hw_ctrl->r_ctrl.name = RESCTRL_CTRL_NAME_DEF;
+       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.domains);
+       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.emulated_by);

This is fine with me.

info/MB
info/MB/bandwidth_gran: 1
info/MB/control_mode: [legacy]
info/MB/delay_linear: 0
info/MB/min_bandwidth: 0
info/MB/num_closids: 16
info/MB/schemata
info/MB/schemata/MB
info/MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
info/MB/schemata/MB/min: 0
info/MB/schemata/MB/resolution: 8
info/MB/schemata/MB/scale: 1
info/MB/schemata/MB/scope: L3
info/MB/schemata/MB/tolerance: 0
info/MB/schemata/MB/type: scalar
info/MB/schemata/MB/unit: GBps
info/MB/schemata/MB_L3NODE
info/MB/schemata/MB_L3NODE/max: 0=4096;1=4096
info/MB/schemata/MB_L3NODE/min: 0
info/MB/schemata/MB_L3NODE/resolution: 8
info/MB/schemata/MB_L3NODE/scale: 1
info/MB/schemata/MB_L3NODE/scope: NODE
info/MB/schemata/MB_L3NODE/tolerance: 0
info/MB/schemata/MB_L3NODE/type: scalar
info/MB/schemata/MB_L3NODE/unit: GBps


> 
>>
>> We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on how MB is configured on the system.
> 
> Right. Depending on how system is configured the arch driver needs to enable
> the right control. Do not use a generic "global" name that leaves figuring out
> the underlying system configuration as an exercise to the user.
> 
>>
>> Now, I am wondering what changes I need to make to my code in [1] to have the control appear as MB_L3NODE.
>>
>> [1] https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com/
> 
> ok.
> 
>>> I understand "GLBE" to control _exactly_ the same resource as the existing MB control
>>> with the only change being that the user sets control values on a collection of
>>> L3 QoS domains.
>>>
>>>>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>>>>> highlighted on slide 5 of
>>>>> https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf
>>>>>
>>>>> I understood from your message
>>>>>
>>>>>       https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/
>>>>>
>>>>> that you agreed to this?
>>>>
>>>>
>>>> Yes, that's right. I may have missed something while porting GLBE on top of your series.
>>>
>>> There indeed seems to be a misunderstanding. From your answer I understood that
>>> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?
>>
>> There is no issue with the naming itself. The only requirement is that the control name and the schemata name must match.
> 
> The schemata name is the control name.
> 
>>
>> $cat schemata
>>              SMBA:0=8192;1=8192;2=8192;3=8192
>>                MB:0=8192;1=8192;2=8192;3=8192
>> MB_L3NODE_GLOBAL:0=4096;1=4096
>>                L3:0=ffff;1=ffff;2=ffff;3=ffff
> The email started with accepting MB_L3NODE but ends back at MB_L3NODE_GLOBAL?

What I meant is that as long as the schemata name matches the control 
name, we are fine. We can simply add the control to the default resource 
with the new scope.

With above changes.

$cat schemata
      SMBA:0=8192;1=8192;2=8192;3=8192
        MB:0=8192;1=8192;2=8192;3=8192
MB_L3NODE:0=4096;1=4096
        L3:0=ffff;1=ffff;2=ffff;3=ffff


Thanks
Babu
