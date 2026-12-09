Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809854;
	b=EIYGf2uYFs6jidnBjAdreuxgkud0in+SQAkSl6/3jLi+GzkFgVBKG70sC9NiT+3ftMkL
	 AKmIAJwTa85/ImY5cX+sd2qOGR+daL5X7RlE639fE+0jud8LEacQNnJsMMQaOXevz3ntc
	 uHyJ9FXwN/uADnnihJyGmanMlmYbdotVGAU6BAjKPmEbH6DaTxSdK3jL39evhlTRAKcPA
	 DK5Y8R6Twd172M51+PiCwYCzWdCUBLYoTPZxo0kNxjkcyJsjDVQkYEzyIDY2RijFWgPJE
	 UPk1pLs9ltHU4kjyG/Nhv8+GtBMa7T07xiSplQo6GQWpeiH4WhOU/78RAsuKKB1nO9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809854;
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
	bh=RJx93wNCdlAlU/jHzDh5QbTsWuoPDM395p9vax4nhuc=;
	b=SkP9yLIRgakGvaAnBNtfLnB4u9b+JwXdyrHWY9W4o/BDGykLOzqcUF2PJNoazzXsPz6F
	 IkYpXkcpZ2f6W/6fpJIBpYNJSFCptbRuFqNTQDJCS6VxuuiE2aOKaos0cA9b2yMcIgGue
	 +PHNSCfxa1Odg6MB53r3gtewabgzBtCSTGIW2okWNbULxBK6pCZDv4zDyoSIwgrhs0zZu
	 P6ajc1fmm65Yg80Xx4QZkV3CvLjQG1HirF7G85LmHvVzqpj83XV3EWoyz7HHupLIDz0Ra
	 r8Ahf4vMOyjH7P2rNLFS4iH25D7r+3aGNLbw/Y5oqgUxHRWR15MrCP91AAtGvyPh4hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yT89+qvN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011069.outbound.protection.outlook.com [52.101.57.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79751606A31D;
	Wed,  9 Dec 2026 09:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79751606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yT89+qvN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hk//z71lEGUYg8mrIef5wfGqsE/xsKPZOK4ImxnCVSyFiSzXbXGBekEX3etAFVV7xKb9anSTEUxH+VfQUwrZxtCU82y+osJJsGGPm73pzZYxOSKfdqTXxFmUO5yMpnesy2JOMFmwxS3bGBX7m8AwvlCJH/8lTcUnhNHKDm3RPE2BkuAeRN5IZjZzkgqDmoWyrLPGArMaQdp1llU9kfUtJQtjsvMo39MnMYEzbfuD021vb4YryIA5I1wmoxc9GHsB/chkKtBzIgKrfpxx4zyMm5x2E1W3tg6LY5Ef09Rj+PTKyHsEDkFdzbwjmGpDWtr/zVr7/vlkqduqi+1rPMuNoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJx93wNCdlAlU/jHzDh5QbTsWuoPDM395p9vax4nhuc=;
 b=xru6XpJu6jFShR6b2OCfzrCwW3m4Nhc7HGDk5t67+RuAGwzbHqO2M/OTb3JrPNGkWmIbzrAe5nOB4Vepi+YrTA9R/kQGfRvABVsMphzAPaVVBjzMbKFOijRb5IZSiPhDBfBBXHzKmerB6qL4cnd3Qfd7D3xWlDBejfsHW+yXrgGAPp1PdnLQD3l+gxZYC+uQIgcIM3DEUaVMeV98nyngoY9VY4JSIx7oNUbIlisTGXFUUTZACyz+CoLFo1y4GwDrZzRFDKROIp1PuBofZuLJYnnxluHBwmDVLG1sfF0+ofXh1Ktr/ZRZprh8i+pduC18S675NLCrIdlwso7zx0cpag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RJx93wNCdlAlU/jHzDh5QbTsWuoPDM395p9vax4nhuc=;
 b=yT89+qvNQTQu5ZucWboGeT6F0Ellqe7rTnBTDJlBKjntlDvYw6Cl44VqCejZe+9z6ThcHzELHg395YnavAcp3tHAm7/HEyEx4JTfiZixYoRFkGbH5TSNVcnsO7OSsM0sFtn3NzoviLrqYoKMV20c4Fou9lEZlNQwT/F/DCAobFA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by CY8PR12MB8313.namprd12.prod.outlook.com (2603:10b6:930:7d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:50:48 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:50:47 +0000
Message-ID: <4c8bbc9f-ecc7-4d6f-91d7-5f43dcc0e1b6@amd.com>
Date: Wed, 9 Dec 2026 15:20:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] EDAC/versalnet: Fix NULL pointer dereference in
 mc_remove()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-3-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261208124624.460000-3-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0017.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:265::13) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|CY8PR12MB8313:EE_
X-MS-Office365-Filtering-Correlation-Id: 589ecc19-f7a7-4720-e11b-08df55d9e69b
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|261022113327099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	KIMj7ON+Emht1mZM9KaVrxSipdKyhZ5jmv9SRd3se0bO/+81QnfU6FC4RMOZ8EXFrMOQchmqiLktZjfHLMxlzFsY8eEMxW2g/6lh7bAk2B020EBzuzyqkNIDwXG3YFWPa0nWyJlrpKVrOX7OTbrkm9xNasamDMAOhtO2GtLm3nIuZjHGYZ+X4g1SyOioqZ52Ps9oI21B/Y/4T43iQz5lcvnND6hyTH07W20UpzWDoaltywMPzGV3oFqGr6ZW578bYOq2zPRwHROrAwGKT1WiQL4FtLPC9s9QHLdqlqNXSBEkbayeK2W9bSkE8oRZzmc9qiHQyDhtwVD7HnNU5JSPC2K9AR4y824N1xsXZDKNrAUlh8b9kO8FOB0EpZyiWBGmM7hp1KqVUvv82tL2BD6xCzXFZqLYrLAKKfEizi2pS0z20hOG3H99F0JHwKs1jMFwaYIfdpNFh9mPSx4Dk0Sa1vLVfO1HPJdxH+eBQZB8iy1WcebagDFRUdcjoWL1ZnDdikXggG0uncRlw3MXG24l1IYAMct9nChdcrq73jg2u4v9yR5OYxW6CGKqlAAHx67xOMO74r+ZH0DPjnCTbnnUkdi8kkcze0HFJ0kbl2EL1Z14gxWyGYVLvYrjSXIecVHO
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(261022113327099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUVKbUxkMnRNSjlHTk9pNDJOaEgwNVJFRWp6OVIrQkNBZG1aS094K0VPYXdh?=
 =?utf-8?B?UnNNd3Z1MEpaOHRRZHRXNEN6SnN0TjVIRCs5aEh4RTI3YVA4MFJodEZicmRF?=
 =?utf-8?B?UWdMZlkrREJtSUxzUUhzK29JNkh2K2FxQXNIazEyWlVOa2RGRTNNbmhCSUNL?=
 =?utf-8?B?bytVVzN6Z3F2Z0toQXRMWFR4dFhwSnQ1NHFkaVJBQVRReHlrcWRURjR2Mjg2?=
 =?utf-8?B?VXpsZkhNTkNkZFl6ZFpva1pFMTcwd3R6eEhwdlNILy9CTjYvWEloRUdZMDhk?=
 =?utf-8?B?UktQVjc2bjVGUXI5RUJnM2FWcXVndWJ2VjMzcWNNejI0TUlHTDNpQUc4dVEy?=
 =?utf-8?B?cXhRcWN3MURYUnVyc2dtQWpVQjltdTh0NlVRK3k0VG1sd3NvblB5OTBkMWdr?=
 =?utf-8?B?WW13aWVXWHFKVWxxQ09XYWpiQVlxeTBuYkJreDhFMUF5c3VBRVpDSUFhMnhq?=
 =?utf-8?B?QUtYRVhlRWlUNXpvcmVLWHdCcTQ4VEd4RnlOTGY3R2tEcHdIRm9qWXpNWVF5?=
 =?utf-8?B?MDMwU1RkMXZKNkh5MWlMN1IvenFlUWRMZWIzNG84K0Q0NWdwNDdnbDdmczZu?=
 =?utf-8?B?QTVqQ25mRHJseDBBOFErMTFkYjN6RW8zdW9peHNpaG12Rm41VmJES0lQUDNK?=
 =?utf-8?B?VEp2TU5Qb2lwazl4L2lJamxvRmlxeFp2Y1Q0NGFONVlDUHYyWkNLWXphRzg4?=
 =?utf-8?B?bllXaXkzQnYwZFI4TkhDc09yZjAzQktPUFhNRHN1ckVPcVpMQlpTc3FMVEky?=
 =?utf-8?B?L1NtdVdKZ1RJai94MkRNa0JUMlgrYmxLazl3Q0lNQ0FWNmxtOVRWdHJ2dlg4?=
 =?utf-8?B?KzZTRWZjMEN3NGl5TUliSVNvRXFNQzhTV2ZOU1dzM3RsT0NGZGsyWDFEakMv?=
 =?utf-8?B?eHBZa1pQbzNPZFRWajh2RXpWeWozK1R5Ym1jUzhUcXU5L1ErMG5rNjFEb2FP?=
 =?utf-8?B?dVBTWlJBM0dSQ25lNGJBbjh0NDNISFp2eVdUQkRRbjVNS0h1NHY3YmZXa0Fi?=
 =?utf-8?B?NFMvZnowODArcTFFZ1p5cksxanNqbDNUNnZhTU9COGVwVit3RFpQNW5TN2Fh?=
 =?utf-8?B?VzN4K0hJeEoyWlNRcGhlY3pDQnlHTHZoR2pRRTZ2RXlodUljTEp0T3dsYit4?=
 =?utf-8?B?K2duNkxYQnNPZklGZXEyYS9Nc3UzZWVVem1wTWlnN0owYTl4aHdVRUVyUmk5?=
 =?utf-8?B?RFBPejVqUlN6ZVVzYTQxamdqd0tkbWhLNDdUSENhMG05U0VhQW5kcWd1dWcy?=
 =?utf-8?B?RlR1NTR3bnFpb1lUZFcvdzFoTW4zNDFYUURFbzY5S2FsTDhDeXdUbVNxenNS?=
 =?utf-8?B?VmtGZnJZbEZWMExidEJPaVU1WUx2ZlVtYkFINUpKODRKV3NKVy9nS2dURVVK?=
 =?utf-8?B?enJZRk1mQzQ4ZHo0NGczVWRHM2pjQU9ra0MwNXNCT1Q5ckRPbUlFcWtMMVpX?=
 =?utf-8?B?UzN3czJsNjFMd0hvSGUwVXMzSE51NjhOV1hjaDhOTDBoRnVtR2MrTFo2MFJk?=
 =?utf-8?B?dFhTdkxGZjlLeWFYRlUxSGtqMWNFbDFVWStiZ3NQVUVLZCtTejNXOHpmNm9j?=
 =?utf-8?B?WkNHYXdjMjFFdityQjdDM1hhM1Rlc3lTdmt3V2ZjV05oTS9IRkc0WkIvZnlX?=
 =?utf-8?B?dURyd29oZ1hFOHVFYjJNUUpNRnV3c21SUkRSbk1aSnVSTENjcFJHOHVPN3RE?=
 =?utf-8?B?Y0NFUFB5YUxRU3FrRTNqT29JODE5TXpveWpqeGt3dTNJMGE3ZHI3ZWJwb0lx?=
 =?utf-8?B?V3IzdnV6NGVqUytCSURHZ3R3dFk2RFpwd3V2RkxFQWdNMVErQ0NBZ29zVmk3?=
 =?utf-8?B?UUZlN0lrZVZLRXNSM015OTQzcDlTTjZmd0RuWFVoMmoxOHFqSzNPRStINTlE?=
 =?utf-8?B?MGhZZXVGTzFuUVZpUzcwbkx5WEE4Ym0yQTdocURzU0p3OWJzdERWUkhjNU5E?=
 =?utf-8?B?U05YdmUvVnM3Q1Frd2R2djJTbkJVelptcGV0UjBqS2U2clE0ZFg0dnFEcVFa?=
 =?utf-8?B?aFI3a1NQVVhsSTZXamgxODRyYllGdHdyTnFvRmdBdXYzZnl3STlXVXlkR2sw?=
 =?utf-8?B?ekRGeGx6TWZJL01vRyt2MitTUFVtZUhBOUlzMytBeEJlYXdvUGZOYXk1Yjd5?=
 =?utf-8?B?K3h3bnVBMjV5d1BlRlM5MHlMaU9NZCtHQXpuSWE1YmFzSWc5NzRYSWZVZlRZ?=
 =?utf-8?B?d1VVVG1Cd1FPZGFONi9NZndwaG1taktxaXBIZ1JkU2NHRmtEMHpBTlk1Mmp0?=
 =?utf-8?B?UGQycHF1VTM5U2hCTlV0ZXlieUYwbXhCSWYvYTdjYTdNTnhjRytvanhvNUZK?=
 =?utf-8?Q?Ec6PkGbcwVgwJdMdnM?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 589ecc19-f7a7-4720-e11b-08df55d9e69b
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:50:47.6490
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FHBW18TNDIJl6HxhvlNXEbg6RhLebVqmhiiIbgxbQV/ODKPFkmHgLR6123jekrR0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8313

On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
> The number of enabled DDR controllers varies per platform, and the driver
> registers EDAC instances only for those that are present. Teardown assumes
> all of them were registered, so unbinding the driver on a platform with
> fewer controllers dereferences a NULL pointer.
> Detect the number of enabled controllers during probe and use that count
> consistently for registration, teardown and error reporting.
> Enabled controllers are contiguous, and probe fails with -ENODEV when the
> platform reports none.
> Also remove a comment about finding and registering the first enabled
> device as it does not describe the current code.
> 
> Fixes the below crash
> 
> Call trace:
>    mc_remove+0x34/0xa0
>    platform_remove+0x28/0x68
>    device_remove+0x48/0x7c
>    device_release_driver_internal+0x1c8/0x220
>    device_driver_detach+0x18/0x3c
>    unbind_store+0xb0/0xbc
>    drv_attr_store+0x24/0x38
>    sysfs_kf_write+0x44/0x54
>    kernfs_fop_write_iter+0x11c/0x1e4
>    vfs_write+0x188/0x2c4
>    ksys_write+0x68/0x104
>    __arm64_sys_write+0x18/0x24
>    invoke_syscall.constprop.0+0x4c/0x114
>    el0_svc_common.constprop.0+0x38/0xd8
>    do_el0_svc+0x1c/0x28
>    el0_svc+0x24/0x60
>    el0t_64_sync_handler+0x120/0x12c
>    el0t_64_sync+0x174/0x178
> 
> Cc: stable@vger.kernel.org
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v4:
> Remove a comment as we are not registering only one controller
> Update the commit message
> Reorder to 2/7 from 6/7 as it is a standalone fix.
> Sashiko warns about the
> "Would CE and UE reports from an enabled controller with a higher index
> be silently dropped?"
> This is a false as Vivado ensures the contiguous enabled controllers
> 
> Changes in v3:
> Update the commit message
> update the numctrl check
> implement get_dtype
> 
> Changes in v2:
> Adding the device tree parameter was suggested in the review in v1
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> 
>   drivers/edac/versalnet_edac.c | 67 +++++++++++++++++++++++------------
>   1 file changed, 45 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 6965c7bdc919..6ead249025b3 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -138,6 +138,7 @@ struct ecc_status {
>    * struct mc_priv - DDR memory controller private instance data.
>    * @message:		Buffer for framing the event specific info.
>    * @stat:		ECC status information.
> + * @num_ctrl:		Number of DDR memory controllers.
>    * @error_id:		The error id.
>    * @error_level:	The error level.
>    * @dwidth:		Width of data bus excluding ECC bits.
> @@ -151,6 +152,7 @@ struct ecc_status {
>   struct mc_priv {
>   	char message[256];
>   	struct ecc_status stat;
> +	u32 num_ctrl;
>   	u32 error_id;
>   	u32 error_level;
>   	u32 dwidth;
> @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>   	phys_addr_t pfn;
>   	int err;
>   
> -	if (WARN_ON_ONCE(ctl_num >= NUM_CONTROLLERS))
> +	if (WARN_ON_ONCE(ctl_num >= priv->num_ctrl))
>   		return;
>   
>   	mci = priv->mci[ctl_num];
> @@ -652,7 +654,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -663,7 +665,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -781,38 +783,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
>   	device_unregister(dev);
>   }
>   
> -static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +static enum dev_type get_dtype(struct mc_priv *priv, int i)
>   {
> -	u32 num_chans, rank, dwidth, config;
> -	struct edac_mc_layer layers[2];
> -	struct mem_ctl_info *mci;
> -	struct device *dev;
> -	enum dev_type dt;
> -	int rc;
> +	u32 dwidth, config;
> +	enum dev_type dtype;

Follow reverse xmas style.

>   
>   	config = priv->adec[CONF + i * ADEC_NUM];
> -	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> -	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
>   	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
>   
>   	switch (dwidth) {
>   	case XDDR5_BUS_WIDTH_16:
> -		dt = DEV_X16;
> +		dtype = DEV_X16;
>   		break;
>   	case XDDR5_BUS_WIDTH_32:
> -		dt = DEV_X32;
> +		dtype = DEV_X32;
>   		break;
>   	case XDDR5_BUS_WIDTH_64:
> -		dt = DEV_X64;
> +		dtype = DEV_X64;
>   		break;
>   	default:
> -		dt = DEV_UNKNOWN;
> +		dtype = DEV_UNKNOWN;
>   	}
>   
> -	if (dt == DEV_UNKNOWN)
> -		return 0;
> +	return dtype;
> +}
> +
> +static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +{
> +	struct edac_mc_layer layers[2];
> +	u32 num_chans, rank, config;
> +	struct mem_ctl_info *mci;
> +	struct device *dev;
> +	enum dev_type dt;
> +	int rc;
> +
> +	config = priv->adec[CONF + i * ADEC_NUM];
> +	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> +	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
> +
> +	dt = get_dtype(priv, i);
>   
> -	/* Find the first enabled device and register that one. */
>   	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
>   	layers[0].size = rank;
>   	layers[0].is_virt_csrow = true;
> @@ -873,7 +883,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   {
>   	int rc, i;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +	for (i = 0; i < priv->num_ctrl; i++) {
>   		rc = init_one_mc(priv, pdev, i);
>   		if (rc) {
>   			while (i--)
> @@ -887,7 +897,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   
>   static void remove_versalnet(struct mc_priv *priv)
>   {
> -	for (int i = 0; i < NUM_CONTROLLERS; i++)
> +	for (int i = 0; i < priv->num_ctrl; i++)
>   		remove_one_mc(priv, i);
>   }
>   
> @@ -895,7 +905,8 @@ static int mc_probe(struct platform_device *pdev)
>   {
>   	struct mc_priv *priv;
>   	struct rproc *rp;
> -	int rc;
> +	enum dev_type dt;
> +	int rc, i;
>   
>   	struct device_node *r5_core_node __free(device_node) =
>   		of_parse_phandle(pdev->dev.of_node, "amd,rproc", 0);
> @@ -934,6 +945,18 @@ static int mc_probe(struct platform_device *pdev)
>   
>   	priv->mcdi->r5_rproc = rp;
>   
> +	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		dt = get_dtype(priv, i);
> +		if (dt != DEV_UNKNOWN)
> +			priv->num_ctrl++;

Making the loop break on the first DEV_UNKNOWN would both enforce the 
contiguous controller assumption and document it in code rather than 
only in the changelog, at no cost.


> +	}
> +
> +	if (!priv->num_ctrl) {
> +		dev_err(&pdev->dev, "No DDR controllers enabled\n");
> +		rc = -ENODEV;
> +		goto err_init;
> +	}
> +
>   	rc = init_versalnet(priv, pdev);
>   	if (rc)
>   		goto err_init;

