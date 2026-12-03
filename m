Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318230;
	b=RghCNhUd2d9VHIebmr20yNum2Lu2btoZKoMPqTa6l8lKzDZWZTbW35/ZXxyFV91x5xaQ
	 xZ5aMo1cJYGAyhoHQPnBri0MlLZuYwxlhtnWnNgJBUwCNC2Zt2a0W7tD3S++0vfgYWwL1
	 co5ULvOeADo+j5e3qsVAAWD12ANMd8P3vFAjWyNTzOrJR7RTqwtg4WhQ3nV/6FbkW+9hJ
	 xAPtOWjsPg2lfSPUUpUL8dxE1vY1zozxT8K7fPfnMr2xtMz8gAmeQZyUhTXrLln0Uom8+
	 CN5JJzz0Xc25UrlOvv9VPnIb/3vEcg7KD6G+wnhUPBH7DbsTxWYhAQlvsRx6tZmYD/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318230;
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
	bh=O/Brw1NTBFedKu2aPimgeE5HDssuFuz2dYUn6wyw50g=;
	b=Isf6APnvHxMlOFy382YZD4moT2EJBlvfWjSpCqAhXHeIpQsxPrYSV0qf59LLTK+d0wqo
	 Xxdy8qi6c2KYt/i/eL53khWVYACmzC0YWFxaSlXJwXgp/ZReW3mQQhVGCwAlDBIbY0nyK
	 fa+rAvjtxDE00HNF+FgZHAnEuJAV2mIOltR/2fwvtAeDDZ31S2jfOX+YBRYkX6vxmI8Uo
	 AeqJnG6pRgARiyarZ/H31pQZa0jE76NPTyi7L7H6BrK2xde0HFpE55Q37t+vSPIb4S0BZ
	 v7h5lK02K0YWWvhhuHX4HETXlCGwCev1tLK/rZ9ZT2heekTd2QIdpVaefMWZ26c0cLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LizDstuq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.50
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013050.outbound.protection.outlook.com [40.93.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87476606A322;
	Thu,  3 Dec 2026 17:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87476606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LizDstuq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTY9iawf6cy5rvIEsMRb7uonzmhp4s7TTSebDvZ+OtVHD99ptDvUZn97W/z0qBdB70CNpXnYsrXffsYnjHzCMqntHoigK+a4N+MYVeOBfluYn9sB7mb7UWEpQy3zthHwqH2SpJT57iLpdRW7uQaQ0xcNVyexC4jikxDhmRdPmuGSTNoTor+cfySxQCnLopL0AwwLbBD7XCHbzdf3T5RS0o5fYtmM4c7YIMZZzzabniZT9ZK91S0T028AO/W4aYf2k3x3PcwAB+Ezc8NSCOw9Xx1KwZz230G71GrIPULN/UxoMytzEqepXQL80yjn7zC5gkk7FJwOBIAZ7gfkpLIJQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O/Brw1NTBFedKu2aPimgeE5HDssuFuz2dYUn6wyw50g=;
 b=H8FexQNy/IOhMEKEcJtqEdh5YXoWHp/f4ib3/d1ViBYfR9VUfoOUGz3prDlC82ezgTCUN2EE3O+ij+DG+ffV2rzeRrI9Slk4d2dGkZzIvb1f86LZcV5EwVixHekXaY6dJKGJ7NtLehQ2vPSh5lcpCVcYHiEoVHE0fg6VdlPEM6hnlD+UQoJTwnj6wtKP4e9mGTgjKnxXeJlc5PHV+4zCNDPjYxaDWtI+QOweWuxpsRJ5BfFLqQFlnQyfr7llmZHJt/+mGTSYHWs63KcotDjL9RjrHhVAHbQ+jnrss51bgl3dg0m0HF+rEmjGNBO2UYNUc2wd0hUWz9v0WjUcWGHqzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/Brw1NTBFedKu2aPimgeE5HDssuFuz2dYUn6wyw50g=;
 b=LizDstuq7ycUxr4eLg9BCSX0xIk1Waod3fODSobhd5b9cwVP9Wdco4rdCmazE512g3I70wkETybOP+uoHAt+MJLHCeNtAu6dzfsq8McGnIHEO3/a5Qu001JotufvrI0ckTvaZCY9clCWIjVV9Dsq2gU66+xYyFMx5lDXBC/HfKg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by LV0PR12MB297887.namprd12.prod.outlook.com (2603:10b6:408:608::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:16:57 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 17:16:57 +0000
Message-ID: <82114d9c-0db2-4d2e-b081-a5f01501d9b5@amd.com>
Date: Thu, 3 Dec 2026 11:16:53 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 03/19] x86/resctrl: Add PLZA MSR definition and field
 layout
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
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
 <bae2ddce091c40f38cb61900828b655014dd88d0.1794437052.git.babu.moger@amd.com>
 <b42fe81e-54e4-4deb-88de-efcfe2d7fbaf@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <b42fe81e-54e4-4deb-88de-efcfe2d7fbaf@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0101.namprd04.prod.outlook.com
 (2603:10b6:610:75::16) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|LV0PR12MB297887:EE_
X-MS-Office365-Filtering-Correlation-Id: d0edde7f-0e2a-482c-4e35-08df51613bd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	pnIsueSTuTOSh7jCKrmlSLBSH/d8QQRvVroQ4sD/LsC7k/f8NDFZ3ZFYh/oOUfJAFlcgJthbvINfKeANOqYxkpuMKC9jzWaMfFUW83Dq9Z2ExAGXWyskEs0Dr1++63X4q5WZ83ldtYouaCrKzzHaFX+ufMVjqZexpdfkcJ74geGpIr1g1jDicKAHFBM3J/ptQAgnWG2ZAZXiisf0UPVHq0Ium6SFoP2KFSTmPVO14Khpub0GWKQwmpc4016J7es41ZK1LhRBg5eD1zEEGdLBHLLCh56wrm8KjYRrYqSni0Jttk56pFNK+LJaygKeLcyzLg0ZYcyLiQ+Sk+Ednd10v+r7ZKq6Ni2geiYtDiAubEOOQzd2bkQE+EC2fNka5qhRDjJKf044FO3R7i5YdVssG8dSlN5VMml4ztpha5VeY+P+IuqvQfpqnPz/d+2eCJl3iMCyR5z5gcrn5bzM8d6WcpMKKNsNmaix+v7zrQSnTvvNKPlfGsbxJK+LWSJVOOinAkKSefpXmWldg6QvAeqXK8B+MwhckKJ8ECcJCyVbBROycti3ZFXQ6C6ang8c0eH4uUbicey//Zg0HD6paFFVC8OLzgh2fXKys/lOPGurx6JEJmQTUH5/dOzR0tgI0h+oUvPumW2jpG4WY69UgJVDVSFzaOMj+zpmprdGiTANS+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MXVITGcrSThKSWhZb21jWDJ5cEc3aStsM0RzdTNZWHkxMlRCclF5R2tXLzFx?=
 =?utf-8?B?bWdtbzByVVRRdXZadktZR1ZML0JuM0ltZjZyYzVwRllPRE1ZVEVHbjYxb0Nq?=
 =?utf-8?B?RGVZK2o3SWx1c2VuNkZPdHVWcUVqTm4reUU1VWgwNW5vcHFZYkxSQlJtbW81?=
 =?utf-8?B?c2ZmVjFrRTM1aC9kcitnNWREdzg5ZGEyNjF5SnI1VDBVR001c0ROVlBqdlJS?=
 =?utf-8?B?cUY1YUxzZUZEbnhuNkRJY29QS0lubmlIaUV4cWJVZ3ltYW5OeDd3SjB4V29F?=
 =?utf-8?B?ZjdhZm5odzJ0Z0g3aXBPeW9IZ2VBYmxSOGZsbUNQWUFTZnNVVVVWSDJFMkNL?=
 =?utf-8?B?ZmJydnlSbm9jS3h5cXg1UytFMTdZNVU4dWdDOTJPdmFITHVRUkFyUG9pQnVo?=
 =?utf-8?B?Uk5rc2RNUGRCWjB3aVdyMzRRR3lnQ1QvWW9GeU02NER6U1B3WFFaazk2SnRL?=
 =?utf-8?B?QlhHNnZ5cUU4ZkFoSG5FaHFhYWdjQlVEK3cyTHpLc082ZVhBV05ONzlvNDcw?=
 =?utf-8?B?a1pkYm10d3Z3dFZjMDY2WHZoUU1zdWJzTE8rWXpVRGxVNWhOa3cremhsdEx4?=
 =?utf-8?B?ZVF0djg0WWJqTDVrMitrTFgvdXJJY3dhMVl4WFBlUjJmdThaUWt5Tm9jOXJ6?=
 =?utf-8?B?Zk5Zc2x1QjA5d0RGOEd6Vk93RXlCdk5UelNQcXkyZGx0azVDQlBlZkZtbWpT?=
 =?utf-8?B?WG9CcStGRTZFUkJ3ajdyc1JDQzRoWk1lcUFsYWhZZzFCQk11MnN2dWYwSk4x?=
 =?utf-8?B?enRSSXFqTSsyK3JmdmpONnFKTXNXMitOTWF5bWlQV3NtUGkrU2hHZHdWRTJV?=
 =?utf-8?B?aHp1VDB2RWxUeXZmem1HWHA2QUNjaVJQcXcwTlhlMU1IaHB1RldCMk9hKzNo?=
 =?utf-8?B?MjlkRGgwR1BmcGxQMm5Kc0hpdlg2QUJoL1pkZmlLM1U3elhnSHIwUlJOV0h3?=
 =?utf-8?B?ZkxoR1FTaFVud0xOUytGYVN0emVScG9hQkR3K3ZnZHl3WHRObTNYUDRFR3Z5?=
 =?utf-8?B?OTBPdnBDOFYzc09MbTNjVDZqWCtGWC9wMWU4RlFYdUFXcWF6ZE5kREFLeCtq?=
 =?utf-8?B?cWVkYnQxenU1RmoyaWZWRlIxb0dzcmhsaTJSWmIrekYrQ2hYLzlFV2ExN3c4?=
 =?utf-8?B?ZnczcVlsTlBITFV1SDgvWVExTkdGLzZFczNOakRTME9BVGNoSUpjREZEVzJC?=
 =?utf-8?B?SmdBWDNaS04zcW9NSGRhc2xMZXhrUFJMWlJERUtYUGI5VnpzQU5lSWk1YlBo?=
 =?utf-8?B?dlgrNUV4SFkzU2xud1BETjdGcDBSOHRnbm93cXJYUmttK1N0MVprLzA5TDgz?=
 =?utf-8?B?VnJXTm1talRsZWJRSVVnTkpEam4zZlZFV01JMGd0TjFwQVJYNUJ2Vm9YWUZR?=
 =?utf-8?B?RE5DQkNXNkJxaUx1SjB5bnhUUkprRGdpdWx4RHd0OWpMbEdpZnFWSFRLc3Q4?=
 =?utf-8?B?MXRkdHlYbkFaVE0xSDBXUzlwSDh2NGtjYjZaZFVQYTNIR2VLMVRSVjRIVW9P?=
 =?utf-8?B?T081V1FvOU8xM0QvODN0eXFvd0VjRmFhWSt0VFZaMEM2K1NFRWRoU2kxN2xI?=
 =?utf-8?B?WU5GRWlUY1E3anlLcW16a01jQmVCZDRVRk55VTdaY2NXT1Q2QStTdWM0Vlht?=
 =?utf-8?B?Y2t1UXR1c0JQekVYbjRNRXMrbXVpK2lBbVFyTUR6Q1FVN3dubU9MbkRQOVQz?=
 =?utf-8?B?WWZrbWJJN213WnlJSVc5MHQxNVNyMksra2ZmV0kyUlJKUUt6STIvc3FwY0hL?=
 =?utf-8?B?NVdOZGtFYldBZ0h0R3BJOGVFNUFPbjllUHZwYWFxQk1PVloxZHpvcyt1cUFw?=
 =?utf-8?B?RWtQc3JObDVob3l4d0Q0WUJRVnNYUXErR0NCbEEvSmsxYmlnSXhZUmRrejhQ?=
 =?utf-8?B?TzFBQU1yZ3NDcE9DTTVRUzJ2cXJSOGxzVEJ2YXJhMzVoOEZzSnA5bEhibTZ1?=
 =?utf-8?B?NDNUVisvM2dZSkt6MGgxODFad214aXNVQVFTNVJJclVJeUtkcU5sUVM4cTNS?=
 =?utf-8?B?WlUrR3c1THUrSkxHcDREMjFndmhvVUhDQ1JyWFlwNjd1RU5FbXI1Rkl3VmxW?=
 =?utf-8?B?NmNBK1JoRmN6OUJ1ek9GYlQ1a1BWSUY0MFpQakc2cmR6TWoxRTBvb1k4ZVFM?=
 =?utf-8?B?MDBGM3BrYk1BVGNNS2d4Sk5hRFhpNkQzM0J3T29SRVdSWnIrb0J1cVoyWTB5?=
 =?utf-8?B?Ny9POTMydkZ1Y0lVeWJpZ3BrMUNybUVIV2ZzaXI4eENNMytTbUZ4Yk1qK2hN?=
 =?utf-8?B?QWthZFc5aDArWmRXc3Y2Wm9qemtGNXRWeHJkaGF6MEt6VzduS2xYU2N0TjF0?=
 =?utf-8?Q?yWoUt+9/YFwWJNSdxh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0edde7f-0e2a-482c-4e35-08df51613bd6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:16:57.1744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9AtB1ykRi6+YWiLpRBMGtFZbizPFoCYiluZMUO3YUoEQEajzvb0D0JekQQ5EqEFm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB297887

Hi Reinette,

Thanks for reviewing the series(quickly). Much appreciated for the quick 
turnaround with all the other work going on in resctrl.

On 12/1/26 22:43, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:43 PM, Babu Moger wrote:
>> Privilege Level Zero Association (PLZA) enables a CPU to use a different
>> CLOSID and/or RMID association when executing in kernel mode than those
> 
> Please drop "association".

Sure. Will drop it all the patches.

> 
>> used in user mode.
>>
>> PLZA is programmed per-CPU through MSR_IA32_PQR_PLZA_ASSOC, which contains
> 
> I assume next version will rename this (and all its references) to
> MSR_AMD64_PQR_PLZA_ASSOC?

Yes.

> 
>> the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
>> enables PLZA on the CPU. All fields except the PLZA enable bit must be
>> programmed identically on every CPU in a domain.
>>
>> Make the register and its field layout available in preparation for resctrl
>> support of PLZA.
>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> ...
> 
>> diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
>> index c0914829a925..13f81a0587b4 100644
>> --- a/arch/x86/include/asm/msr-index.h
>> +++ b/arch/x86/include/asm/msr-index.h
>> @@ -1306,6 +1306,7 @@
>>   /* - AMD: */
>>   #define MSR_IA32_MBA_BW_BASE		0xc0000200
>>   #define MSR_IA32_SMBA_BW_BASE		0xc0000280
>> +#define MSR_IA32_PQR_PLZA_ASSOC		0xc00003fc
>>   #define MSR_IA32_L3_QOS_ABMC_CFG	0xc00003fd
>>   #define MSR_IA32_L3_QOS_EXT_CFG		0xc00003ff
>>   #define MSR_IA32_EVT_CFG_BASE		0xc0000400
>> diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
>> index 03cb22f4e607..d75013ede600 100644
>> --- a/arch/x86/kernel/cpu/resctrl/internal.h
>> +++ b/arch/x86/kernel/cpu/resctrl/internal.h
>> @@ -226,6 +226,55 @@ union l3_qos_abmc_cfg {
>>   	unsigned long full;
>>   };
>>   
>> +/*
>> + * Privilege Level Zero Association (PLZA) is configured via
>> + * MSR_IA32_PQR_PLZA_ASSOC.
>> + *
>> + * @rmid		: RMID programmed for PLZA.
>> + * @reserved1		: Reserved.
>> + * @rmid_en		: Enable RMID for PLZA.
>> + * @closid		: CLOSID programmed for PLZA.
>> + * @reserved2		: Reserved.
>> + * @closid_en		: Enable CLOSID for PLZA.
>> + * @reserved3		: Reserved.
>> + * @plza_en		: Enable PLZA. When enabled, PLZA applies to the
>> + *			  given CPU.
>> + *
>> + * The MSR_IA32_PQR_PLZA_ASSOC must be programmed on every CPU in a QoS
> 
> "The" can be dropped.

Yes.
Thanks
Babu
