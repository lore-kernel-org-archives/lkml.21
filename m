Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009483;
	b=qP1h5G/4sBvsb9ggaTDJBAulJD/6mj5ureDoNSIhznt7o5FEK6ad+4R7ZNN70ovImkib
	 +dyteb78fRZ7iD6wULB/ZwBUYuHY0auyVF8VZbGrw8sw19248pM8w8mUEgqQVOSCf+dJZ
	 A7WnhoVX3ug7hLx/BqcxezWf1+zsGk6xp9MYF43YPwclRFbgxVaHoAFabQfQPUOT/j2YP
	 2mK2sYZf+26MCb87Bu0TA6Xo4s6FOO5Ntl6OmjIeNC7AJGWd9+F669nfkHyB4GWwzzrMP
	 Hh6sxnHqhu+DK5Y8ZkOm88FW0x27a/n1IDHWZx7o0jwlWRt5XUaimMK1Bl9ACTUSohA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009483;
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
	bh=Mqh93woKFOMJcody3kA6JTWOHbe7LAyYTIHghdKFcRE=;
	b=ameJ6nAEnnQS9bxQhuZkQHJkCCucDCVeEQxew1Og2ieGN95YS2yAIYUPf+rH+jmjt/2F
	 DpKTuRGYEWdkh2ARUApMSHKXl2gIgXvb6f20RoOrEY8b++FK6JV6ocxrrejB4tRpxcFqh
	 hgzJCnFireA4H+TPtr67mLP7ZzcrDF+JsTUEzBSsZOY4oOU7omVjbJpx/nFCWNv2vgLCs
	 xXoD39m6pug4nBBvWW9Y3uc95F+OJMzQNpKLpk0XThcUQyqgHMthZQPtWcaY9F4kqI+ff
	 ghhqzyFx/3bf9ssT5qWnj2WW9fGKXp2OIyc6I4hFYetSQA1dctv71tPcstS1FLkmqgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zIZ3dpbA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.35
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012035.outbound.protection.outlook.com [52.101.53.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FC3606A338;
	Fri, 11 Dec 2026 17:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FC3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zIZ3dpbA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oCy0HIGGRrrsCsofqCHYiteE+P6is0K18vjq+FImVJzsMIWGqAGOR8Gig9HOGQs6IexMz247vD6S+S02xPQnTvfTop9Pgvt93CQz1uWJFk9o3P0Oc3a+D127Yh7vPLFPGkyPMGMD3HrI6iuVOgNmyFatm0c+Rr49iWxyddPxl99KVLZu8jOpon88A7btl3iR+nlclgNJiAOrkC6Y8IWi18m9WR5Nqc0/2LRWn0FvtRdKJeYA7i0iWC2CkfzXWsMBoGf7BmVjjS0zKE4VtYkayf1Ksu0PQVCoprHwPIe6Ys2QzZJtpkRqxRw5uOb9geyFZ6CIPK0i7Y14X/8bdMqK9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mqh93woKFOMJcody3kA6JTWOHbe7LAyYTIHghdKFcRE=;
 b=cSBDIWMWgjzWyM7EdwKb1vcFN0rYxR+FNcpg02gaF191meLzn9CAU5W2ghkZ6ASjnLmMZdDMuofdp3Rrw8S3qf+rnTP5jmi9VxqDIXw8fN8IVjJdEdAAOZe142x+E31fwULNDrhT+ZjfVar0iwGd+r+esGZt5QkpsURLgwHsSXetzk2u/03qxUiRcAljj/1PpfWpKzleL/XtF1f7E7SwkAyCoVyvFmrPE0SSaM0nR8hR/pzW7ATyNSQ4F6VRcuMabM5bmq7ZM0N1QkGIx5PtuMAQGpR8MVrOKVfSTHzpuk6KNCjAEscnAlZGHScPvHb3KRQ4qEttBcnS40gVcFI2OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mqh93woKFOMJcody3kA6JTWOHbe7LAyYTIHghdKFcRE=;
 b=zIZ3dpbAnEQDf2D+NR4U3OpGGmpOHPBfwCTTUo7X5bLun3fnaWOkA8QfHcvuagRybC+z+cEyGgXilNQ+So18E550iZiH3u4qfescrPlhcP8HUZCTS4Kyyq4CSdAo9yOGaWeXBGBRL8s5SgbRx6uUDGjEgM6x37Bl5N41G0hLFtk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA1PR12MB7126.namprd12.prod.outlook.com (2603:10b6:806:2b0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 17:17:50 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:17:48 +0000
Message-ID: <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
Date: Fri, 11 Dec 2026 11:17:44 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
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
 <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR13CA0015.namprd13.prod.outlook.com
 (2603:10b6:610:b1::20) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA1PR12MB7126:EE_
X-MS-Office365-Filtering-Correlation-Id: d7f851d4-ab23-440d-100f-08df57aaad8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|22082099003|18002099003|261102123227099003|56012099006|10067099003|261102124527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+UT7ke+Hl7h10kilkG8KrbbTEE5IeokAXNYKUlIZ9lQHvv/DZvIm3AbHWnXCqFtuF0W9CiM0bFcKcaCyYX3PFuyxcHmTs0JRJLXV8bD30XNl6mFTgvb3Q3YQQ2zFDGIbTpcVTsiwmhT3ZFfIe6bJIhqlwzCK7O5YmcpDxvQLLa27qCKMaKf3Kk/PAFAYSMn7KZkj7bX1yXw+57Y9bnY65yLqeo5NkY0RZrYniiT3PNC06c6g6jv9BiWqedpVjUYjZm4TfOISBcJ8Zyln4iPALRDtMVB7DI42Sn8SJWVtrIFkvk1lUcSeBzPFfkckw3wzDiga0mMBk8ZOo03E/M9yUkONPbob2DAVXTy9DETSsBKOhnCTwGi8hJUEWPCY5uDqYYK7w7//Z7wasllBDUdkmjRWLnnGpG8C4o0DTvCdEmXYAIaH1XykeWjzi3V5U4sdB3Z0Q3tZNCc2hBq352bGumfjDTKgqN6txpgo1uvc3nPqKDta9VnYGDKX1iOcIPSpQ0PEkDjivIWiN1wzydnTeNFiqo6argF00g3vAGLGmPn06ZlvGmx4mGXLl94UIzw0UcsVNJCA6X5ugwXcSKsE0U7sUnIGYcloRp/86H+x7gy/VOjcuHs1Umg9fBiNOuUQ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261102124527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGllQ3dpRlllSlFtMkpjay92N3NabHd0VVBhWEZJSTA1N00vMnhDM3VOdXY4?=
 =?utf-8?B?QVR5dytFSVFQRmo2NHZBWjBMZmt6VGtRNlU4Vm83aExPVjFib050eXAyZXd3?=
 =?utf-8?B?amZvL2c1RU9lQlpMbHFiaEVQQVR3dGRlRnRIc1k0K1h3UlVWS1lLQmk5cHQr?=
 =?utf-8?B?OVNIdTZEUlM3TUpBbUwxOTZldjJ5TGdxd0R0bHBUdFluMnpnNXphQ2QxUm9S?=
 =?utf-8?B?NWYvdllUQU5oZ0lrVUZORkorcXN0MmI4cmkvdDlaWitDS3BZUExFU1Z3Snhs?=
 =?utf-8?B?SlBjRG02OGVVdjFKc1hvbUZEZlAwWHdnMHVzVXM5RG00anBrTXBaTExwbWFh?=
 =?utf-8?B?V1lidlBxNmg2SGRCZVl0Wm0wWEVUbkhWMmFueldaWENTamx5K0NhZk1YckJM?=
 =?utf-8?B?VXIyS2JXNGdGdXJ6MW9jWGpqV1MyMGlGc3c1YWQ4RG5temxad25GMmtRMi9n?=
 =?utf-8?B?OWJkaXQwbS9pZzZMYXRBL2QxdTFuQnVYbUQ0dk1HTHdUWGQyWnNzc3lDcDUx?=
 =?utf-8?B?dUVVWUtzSUJTMlM0RmVDWG44WW9zcG03OHFjNDBjMEdINURQYUJ5V2ZIK2VB?=
 =?utf-8?B?L2tiWDBGYlhuSEQrb0kwSzAvY2FWZlBhaXlPTmo5S2YxWGVNOVNxNUt4bzhB?=
 =?utf-8?B?NXVMVUZxb0tGeEVab2ZhcEpTL3B3V2o1Z0l6RkJ3RUhaQ2w2WnFqQXJqQnM2?=
 =?utf-8?B?NURud0tXL3dya0htNHJvaE1rWE5vc3BuZnNBYW5MYzNpbCtHak9SSnNaZUx3?=
 =?utf-8?B?WWlXeENicmEvK0dGdEJXd016ZE1ia203SjdMa3MzM3JSWVJVNk01dDJxb0dF?=
 =?utf-8?B?OGJwZlBDQmp2WjVUb0VOcmhOQklOV0RzVCtvS1N4N1N0cXY4NFUxTEJhMGhB?=
 =?utf-8?B?VWlaeGZ0VG5sd3ArcWhIbnFUYTk0OUhSbzFnay9zU3VjUHBxc2NZL0pqbVlH?=
 =?utf-8?B?Q0NpTWlTbkMvdmNBUEJKMDhndEV2bmJWQmdZTDl1Mk91dS9PU3Z2NWxydHcr?=
 =?utf-8?B?dnpsUGRONURvb2YxdmRNOFU2RzVaRXFLWHphTFhxalB0Tnl2NEtmQ2kzdDNC?=
 =?utf-8?B?ZTEvMFQ2S0JUbXJCZ2YzRlFac3h0Y0xTMU5YNjZkYlZydkZBclN4MEJpU3lP?=
 =?utf-8?B?d0lUZDFqeDNOdFBtMmFwdThQelZHTXpIOWZCbWhWV05JT0dTbzBlRHl2dE1L?=
 =?utf-8?B?ekdPSmNHcW5pd3Vnb1Z3Tjk3eTc3ZG92cDc2Tjh5U0FMT1JjQ3JrNEU2dEpI?=
 =?utf-8?B?OEFMYkNCcWRPUlFhR2xaTVBOZ3ZJZWVWdjRGMSt5TWdZL0lLLzhHSHcrMFpa?=
 =?utf-8?B?eG8yeUk0alNTQ1lPVGw0Vnp3cjNFVXlNWkJMY1dUeFRsN2p1cGd3S0FCZVpX?=
 =?utf-8?B?NlVRTnczdmRmUDE3L1Vja2lTcEtYSUhXUmV6T0ovbGhJZERyYnIyZEFjWDlh?=
 =?utf-8?B?Y2FtWWZYdkxQVktGblZITE1tVWtHRVBKeFBPT0N1aHFDSnc4M3hrMUk5UFVo?=
 =?utf-8?B?QU1jTEtaazM2WGYxMSt6QVFrYmNMMU9sb3lTN1FRL2s0RGxka3h1VktBVk5j?=
 =?utf-8?B?NFg3dHdObVZSd044MUppRzVJV0N1YlJGZU9ZTm50OWJrbUY1MWtOQUw1TlZw?=
 =?utf-8?B?Qk54V1VGdGxKY2d2Qlg3bTA2RWFGWFZReDNrSXlBWVFFc1BIZ0hRVnBSa1Q2?=
 =?utf-8?B?cWdSdHVaMm9MLzRkbytaeGlLMlMyS25YZlUrcW1uejFSZTg3ZHVyUks2U1hW?=
 =?utf-8?B?ODBpb0V1S1Mrek92UzNZZlhZWGEyTDh3SUk1OHRIRXRQMGh4cXNLYmt0eFRS?=
 =?utf-8?B?SXp5cDdJTHgvSjlyaEFYeVpsRjIyQkZoTlFIRjRpeWl0cjJtUU44WGUyaHlk?=
 =?utf-8?B?ZWpBSW9iQVFodDNFVTh5elJoTXFRVWJtYTYwUEg0bTJVTHF6UVN3MXUyY3Qr?=
 =?utf-8?B?bDAvV3RKeElJbXBHOEpiVGE4cmZGeU4xeWRUckEzMCtPS0ovQ1B1d2EwMFd2?=
 =?utf-8?B?RlRsMzJuVzh5cWZxS051Q1NEaC82ZjNucUl6WjdhTlpMbUcwM2NCa2laWGsz?=
 =?utf-8?B?OG5oUDYrMFFWbUlrM043MXJuM3NOdnJwdVZwVVpDdEx2bVI0WDJvVmFEaXBE?=
 =?utf-8?B?eWd4ODI3eDJuNDh2UHV5a0ZNZjNMaWRMWnJmcUN0cWZVNkpMT0htK25KYUZW?=
 =?utf-8?B?UWFrcDh3aG1lclAvTkplL005UDlGZS95dWN3OFZQcmI0Nm1HMGJVeGROMUZl?=
 =?utf-8?B?UkI4Ym13MklBbGNzNmFaV05FWlh4WTU5RGdPSjNMRlRjR2hCeE9ud3RYamRX?=
 =?utf-8?Q?wbE90qEphSJ+iiJqgr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7f851d4-ab23-440d-100f-08df57aaad8f
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:17:48.1177
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RqRqy2aQANXplauTNLmaqZEWZ8D4R57mI+EaOoR3QAkaLwpriGCTSFynqsoZP393
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7126

Hi Yunhui,


On 11/26/26 06:33, yunhui cui wrote:
> Hi Babu,
> 
> On Thu, Nov 12, 2026 at 6:56 AM Babu Moger <babu.moger@amd.com> wrote:
>>
>>
>> Hi All,
>>
>> This series adds support for AMD's Privilege-Level Zero Association (PLZA),
>> which allows the CPU to use a different CLOSID and/or RMID association
>> while executing in kernel mode than it does in user mode.
>>
>> The implementation is integrated through a generic kernel mode ("kmode")
>> framework in fs/resctrl, enabling future architectures to support similar
>> functionality without requiring changes to the core resctrl code. The
>> intent is to provide a common infrastructure that architecture-specific
>> implementations can hook into, minimizing future resctrl core
>> modifications.
>>
>> The features are documented in:
>>
>>     AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
>>     Publication # 69193 Revision 1.00, Issue Date March 2026
>>
>> available at https://bugzilla.kernel.org/show_bug.cgi?id=206537
>>
>> The patches are based on top of commit (tip/master):
>>
>>    c6279551a44c Merge branch into tip/master: 'x86/sev'
>>
>> Any feedback is appreciated.
>>
>> Background
>> ==========
>>
>> When memory bandwidth associated with a CLOSID is aggressively throttled,
>> and a task with that CLOSID moves into kernel mode, the kernel operations
>> are also aggressively throttled. This can stall forward progress and
>> eventually degrade overall system performance.
>>
>> Privilege-Level Zero Association (PLZA) allows the user to specify a CLOSID
>> and/or RMID for execution at Privilege Level Zero. When PLZA is enabled on
>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSOC.
> 
> Could you please share any available performance data on the benefits
> of enabling PLZA on your platform?


This feature helps prevent priority inversions in certain cases.

Here is the text from PATCH 1.
"When memory bandwidth associated with a CLOSID is aggressively 
throttled, and a task with that CLOSID moves into kernel mode, the 
kernel operations are also aggressively throttled. This can stall 
forward progress and eventually degrade overall system performance."

Sorry, I don't have any performance data for this feature.

Thanks
Babu

