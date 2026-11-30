Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019303;
	b=q1zWwzaBn4XiZc0O2iMlkxY0m3ENaM5V+yd1vXLvgU8Ykq83tB2agHKO2fYqWCXQJl7A
	 tyhEtpOl813rPiN/pnbDQyrUP5WZov17xSWWWhu+0wxwWTHhZfI3i+55G7wgDI2tPdC7x
	 vzvr6wsyIL0uaJ0TWRbNu0jxwfip9CVldhnWhC+hgjTodf8ieuSz9YcKlucPUKj/PWo7K
	 NTHCm5PEgATyxGOopxSmWKe3wjTdH5XPlfpK6EBmt8jpFuJi1GbgU5KV2UIcrcEvSVoxS
	 nXOuJBxM33UjdEOlLxI1SlOcYGlCO8lETWDECG945x0iLtkfEznMJyrpBcZTqlvMgtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019303;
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
	bh=WTtW2BkyQQIqBs46q4P3S9qhTbUdCFc7IQrAs6BGHeA=;
	b=YGnyC39v4/fRgt5P9KmM3ePNzwGwEEo5G3Gqy8HqosH47WnURmEjqB60XBG6akd/Z1yf
	 WsL+jheYgKgnWC/LkvOLoYpTimfqFZu0TAB77N5KH6J0HBAT6TYMeIEyPJq1Yp/vQufeP
	 tu476UPNexytnfENLDxdjhEuWkyQLjQBnL4QIZtKDvUQ1US3LTKr/RrZ9KKPKB/vuWtDJ
	 eijybsYwlMGT2xjVjJt/AV5kLiKzzbEhdddQnNC/k1oVLY6ZEUMhKPnnRKQQ+6VSSxiEy
	 D2QNgwLQCnTwHwqSdp/xiQeceVjPG59uJJB+ODMf4jTP73R4/UDNBNkRl5QujosO9UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Iv5eTvFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A85606A330;
	Mon, 30 Nov 2026 06:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A85606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Iv5eTvFo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d0gIvjgwx2SVxm1W5iTjg2YuPdzn7oIYoGUobwwXxv8Qe87kT2H4O4VU5yCU5y3ybnY+Bi5fg1gvsGzOKU0fmw4e98p8B56nW5bwg9kfZiRb1E+CVHqG3qj9kZYtT/u3LwVJ8pxF4YCuO9TqqxTlzDwr/Oiqh0oMDCP02ozQ4/I4na8QR+ASw2wqwQSTmPtKAp4L/Riyjv1ve88vS8GPm9eZQNMX23glgCh8jy5aBqKiQUlkZB4AfKEetJKVgb+K+RwLGbUuOZ7hGeECSt7gwoQ0CTTGxQO74cLxEt4Wmpvmqt4x42Db8w3cA47w6s0C2xpbCZD+c2qv34FARO8J+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTtW2BkyQQIqBs46q4P3S9qhTbUdCFc7IQrAs6BGHeA=;
 b=XFfUhgJ5WjlhzBzlYPZ4VBxib7b+ZXoVARHOP1L82wBUeqzsE+uXRIjKRwC29k/CPeg+2JXhlVtjtmdUzJs5MmGt7Aorsrno4DsLo0onduA/MXbV0V1V50RATviDHccfNpb1tYNRFM2KEgRhoslR0zcji6KN6JY1R1ja/OPcmrYS//UL9Bvi6dbs0QnBIUh4FZDxTHEki+oEh6o9gSNuJ3VzW+menU4H8+Coa64iku0g951Jy4OFKXb06VhujM22C/jQaiL1u+9prvo66UZ2UZU6Lr+HcKnMzoxeVnaF6Yc5OSfVor2H4l9/RKo/O4NGJ06Loze/9Yw6mmO9QAAqCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WTtW2BkyQQIqBs46q4P3S9qhTbUdCFc7IQrAs6BGHeA=;
 b=Iv5eTvFo0UojhHioqg/rYLppvPe5UO2dGrojcXYR2uemewT6rvemoc8JjItqJtqdFTGvdyFJ6Hwo9/raP+6g1UCETUrrJfJaUU+dxqlKLWo34Dt4j3svdCEmzVDp83/i7uldlNt1MJlcrHSrJ5bEsTCcm/pjA+BN6Y74PhzU8a8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by MW4PR12MB7214.namprd12.prod.outlook.com (2603:10b6:303:229::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:14:57 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:14:57 +0000
Message-ID: <44eae8d6-b74d-4b61-9389-e4a54bcb76ac@amd.com>
Date: Mon, 30 Nov 2026 11:44:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/7] EDAC/versalnet: Make dwidth per-controller
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
References: <20261127163853.3563991-1-shubhrajyoti.datta@amd.com>
 <20261127163853.3563991-3-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261127163853.3563991-3-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0025.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:273::6) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|MW4PR12MB7214:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b3be68d-8257-4b3c-4e5c-08df4ea9420f
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	K92byzd8oygAYcjyJ1iHo5BbeMM8z/1fhXZlMA7Ym6qez3h6lqCFNbxozXJgCZzsJbajn3mJxd7sfC8UiT989NXrXg5LtMjNVGCpzCItVNyOCPsI6zk0Sb5J3jgO721+TMPS9i2qBcobiu9t75c60rUonyrpdAIkmy1FYT1NueXBat9zxJfIPtcZpC4ClX2ufFQefrfTsY5GoYFiknU/mfaGSLsP8t8LlrQ//PtIrrBX/ZVvbaHBCif6mocWRDBH1BhvbMKvmgjDxbH+WVg0r1bNBXjwKfMtxSy0Dob7RbWKz53NjqnS5QnuNkvoPoBY6/mbvoHV+hNEXXCRnzLy4EFiKhSEY7gtu/H/FSnNDE+cVYANS6Ge+kELVK3ZJvtHrtiirZr0Bukqhr8wq3Wp/oAYnwi8TEO0/nycVsQ9Hpm0qssoFjne11i0d1qt88P0ewOCGgh4tZQJLtgQnWPpk9h9Ec2k1g6C05wWrS0Cg9aeEPlN2x3u4BRYRtxW4ENgapf26YXRtMqkXpbnQAvAJJxFQlDgl1Lc158H9QVYvbSMgjhV7yH0Lis2qp3Ko8B3nhVEamXoZwpAdCILZ5WsJn2Tf7uNwnIwljm61XRim4U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3BBU1ZqNnZHR25QeXpkaFhlait6a1VXR1dYa0huclJaQ3BaMzJ6VStZYzFH?=
 =?utf-8?B?aUxwOWYzWnVmSy9TeWFQZXJPWjJxWGZYcVJoK3NOSUNTZmJEZmlzOTljUFF2?=
 =?utf-8?B?U013TkhhL1B5dVFZSzN0N2VGTEtia1Q4RmtaQWNsQW81ZTZDTDI2SDNkVnRo?=
 =?utf-8?B?WkdBMGJuVEV2YmwzY0piRWROZ3dGczhjd0tITDRtc1paU2V2c1VRTUpNWlNT?=
 =?utf-8?B?OEpONE41cXRBbHVFRjYwNnFsUUkwK2lqTUhrZGJmK1RKcVIraUZMWU9QejA0?=
 =?utf-8?B?ZjNhWmp6N0lSS0pIQ09LWmFvYkRJNHordmdLcGJKNDh4MHdldElsSGMwenlD?=
 =?utf-8?B?ZnZMVnVrZjVxdG9jeWVucnp4c3ZHdnNoZGFXMDNPWFlCSHFYLytkL2Q2Ry9I?=
 =?utf-8?B?R1FEbkd2WDNjNVZsY3I5QTJMQ2NoSVRCU2JiODFucTBZcWNteGpycmNId2Nx?=
 =?utf-8?B?T1lGYVNKRDMybW5FNThUbmEyeVZHMnNZam5kRWpqVGRRcHpIMHZOd3JxcEdS?=
 =?utf-8?B?YWlJMnY2UTVSLzJnMjdpa3c5SStiVzloaU42bFhkbVlDbGtTeSt6WnQvd2Vj?=
 =?utf-8?B?ZmVCRkJSNlYvN09sNklCb2o0bWtlRTNCeHNQWnhoM3R2RDhHOTQrc1hobHEw?=
 =?utf-8?B?S1VLTGlUbHRNVFppSnF4VStIS01aTXBFU1Vmck8xWmY1WU1pVXhBR2grUW5H?=
 =?utf-8?B?Y0IrQUFyMElJY0hEdmJZU0JpM1ZEL0Q3UVZwdHo3dVRla3VkUkdQWisvOXV2?=
 =?utf-8?B?dkJxVG5HaWN2UjRlUW9aaWc2QlU2MGREYWp5RnJOdzg5RUpxTGFvckJvT0Zw?=
 =?utf-8?B?NlVSZ0ZWMXVKZEFQVUJ5c2JIeXpXVzFpcnhRU1FnV0U2bkFyQk1zYjgzanR4?=
 =?utf-8?B?TmMrWXNIK2paTndGdXovaTdHS0R0SkZMTWhXcW1rRlp3bTVhWVdFdFZqMlNH?=
 =?utf-8?B?TjRlQkF4MlhHTS9jczZHbXhYaW1zaFljNDF6cGZ4ZTNPYlBNWUVCYnNqU1Y4?=
 =?utf-8?B?Y05sYmk2aDYzdnZ4M05ZQmlGQTRDd3VHRDBCc09vMFAzMWtEWU5wQ2paTWVu?=
 =?utf-8?B?SWx3b25iOEN3djdWTEp5cFljNmVmS28rU2oyRHppelI1alQ2aWkrNVFXajEx?=
 =?utf-8?B?T3k0NFlEaWo0RXJlY2tkeU1EQnZIVlo5algycmN5dDUxSGRpSzdkOXdXbmRi?=
 =?utf-8?B?SDA2WHpNK2twUmhpTVV2MU03SDVCUVpWdFQwOWtNWUtvbkw1ODdoeW0ydERq?=
 =?utf-8?B?N3IzR05TVXRlRmVTaVRHQ0tGVUdiS2lta0k3Y2NLRkNBZHNUaTA4STcxcGNB?=
 =?utf-8?B?Wkg2TkJaWWFvNVhUL0VOM0hEUUdrL25KSkp0UG1wa2wxVDk3b1doVUR3S1Np?=
 =?utf-8?B?Qk5iSE05OUdUZmZLVjVtZlV4ZjhaaDNPQjhVQjBJVldXQjBiZXBKc3lFWldG?=
 =?utf-8?B?Qi8xYjAvWm9LdjFxQVowYUdvUDMyT2tHWWZLV0puMGpyTS96ZGYyelNUMDZC?=
 =?utf-8?B?cUQvRmZWcUlCS1RVYTloK1I5WUwrZDVCeFJDbDJ2aFNaRm1yNVVUWWVyZGQ3?=
 =?utf-8?B?cG01K25iMHFtMCtkdEp3M1lXK0xyVWN3NkpZRlR2Ny8rTElxNWVLbUpGQ0JD?=
 =?utf-8?B?Mm9lQlJTWExYNTk4R0k1UVNXRGJxc2RsVVZ4Yko4Z094d05YUmhORWdIMzhE?=
 =?utf-8?B?MTBRY0hxRzJuRUZOcG9IamIvdnkrZHpPK1drdUhLaFZSN0NGc2J1ZHcxRFBG?=
 =?utf-8?B?Rms4UUJ5R0R5VnpYV29YRlNpek54UEF0ZXNZVlVzajhVLzhBYjZFanI4WHlK?=
 =?utf-8?B?SVZpcG1vVEpBWC9xZ09ReUo5NjhTZ1BjUXJucFJUa2xJMzQzdDMzRHRyR3Mv?=
 =?utf-8?B?YkdtdFVqNkxZZmNsOGFHU2gxVjdLTzE3UldSSzhkQUhJdkxxUmpkVmxUNEFV?=
 =?utf-8?B?T0NsbmppcWxVMzR1VWtWemV5RUZDSWxVSFVqY1Evc1d1citKSFV1WGE2MjJ0?=
 =?utf-8?B?aFZMVkNzSTlBRFpCZS9CS2V6RjJvT0ZWRnF2ZHhTaVFCQUJEcm1wZWhVN3Er?=
 =?utf-8?B?SE9POUhhWUNJLytDWDBSRVRBUlI2aE9mMTNGemRmc0ZsWk5SbnlWeGd1ekZR?=
 =?utf-8?B?QllPckY2T0ZVdFpVNWpSa1IyNC9Wcy9ySVloOFRzamJ2MjJFd1BrSm1qYTk3?=
 =?utf-8?B?Rm9vSHc1U2dQRU4veTUyL1pBWk9RWFUwUzUxQ3ZPRmdoSDY4R3JLTUc4cXBZ?=
 =?utf-8?B?SjFsZWF4WmJvS29vZTRldHdOT1NSWEVBeUp2Y3c1VkJJVkNVYjhwUnBDaW93?=
 =?utf-8?Q?XrdgfRlYloGkv670S/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b3be68d-8257-4b3c-4e5c-08df4ea9420f
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:57.5612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YPxgcGrIwvESPdTu45NjySTlUFQaYA3iTYcCnt9jy5VHFEshikyMfBswZxtz52UK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7214

On 11/27/2026 9:59 PM, Shubhrajyoti Datta wrote:
> Currently dwidth is a single scalar in mc_priv, so each call to
> init_one_mc() overwrites the previous controller's value.
> 
> Fix this by converting dwidth to a per-controller array and passing
> the device type directly to mc_init() from the detected dtype.
> This also updates the DIMM device type reported in EDAC.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---

This patch as is fine, but sashiko points to a preexisting issue in this 
review. I think reordering 9/9 to second patch would auto fix this.

This problem wasn't introduced by this patch, but the slots left
unpopulated by init_one_mc() are still unhandled.
init_one_mc() returns 0 early for a DEV_UNKNOWN controller:
     if (dt == DEV_UNKNOWN)
         return 0;

Similarly, in remove_one_mc():
     mci = priv->mci[i];
     dev = mci->pdev;
Can this dereference NULL mci on removal for a skipped slot?

> 
> Changes in v3:
> Updated the description to dtype
> Update the memory allocation in edac_mc_alloc as pvt info is not used
> 
> Changes in v2:
> https://sashiko.dev/#/patchset/20260724171945.2812749-1-shubhrajyoti.datta%40amd.com
> New patch to fix shashiko review comment "this is a pre-existing
> issue, but is the per-controller width overwriting the shared
> state for all controllers?".
> 
>   drivers/edac/versalnet_edac.c | 18 +++++++++---------
>   1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 405d994303c7..8decaba19048 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -140,7 +140,7 @@ struct ecc_status {
>    * @stat:		ECC status information.
>    * @error_id:		The error id.
>    * @error_level:	The error level.
> - * @dwidth:		Width of data bus excluding ECC bits.
> + * @dwidth:		Per-controller width of data bus excluding ECC bits.

Nit - data bus width

>    * @part_len:		The support of the message received.
>    * @regs:		The registers sent on the rpmsg.
>    * @adec:		Address decode registers.
> @@ -153,7 +153,7 @@ struct mc_priv {
>   	struct ecc_status stat;
>   	u32 error_id;
>   	u32 error_level;
> -	u32 dwidth;
> +	enum dev_type dwidth[NUM_CONTROLLERS];
>   	u32 part_len;
>   	u32 regs[REG_MAX];
>   	u32 adec[ADEC_MAX];
> @@ -399,7 +399,7 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
>   	else
>   		ilc_base_ctrl_add = ilcmem_base - low_mem_offset;
>   
> -	if (priv->dwidth == DEV_X16) {
> +	if (priv->dwidth[controller] == DEV_X16) {
>   		blk = err_addr / MC5_X16_SIZE;
>   		rsh_req_addr = (blk << 8) + ilc_base_ctrl_add;
>   		err_addr = rsh_req_addr * interleave * 2;
> @@ -473,9 +473,9 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>   	}
>   }
>   
> -static void mc_init(struct mem_ctl_info *mci, struct device *dev)
> +static void mc_init(struct mem_ctl_info *mci, struct device *dev,
> +		    enum dev_type dtype)
>   {
> -	struct mc_priv *priv = mci->pvt_info;
>   	struct csrow_info *csi;
>   	struct dimm_info *dimm;
>   	u32 row;
> @@ -501,7 +501,7 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
>   			dimm->edac_mode = EDAC_SECDED;
>   			dimm->mtype = MEM_DDR5;
>   			dimm->grain = MC5_ERR_GRAIN;
> -			dimm->dtype = priv->dwidth;
> +			dimm->dtype = dtype;
>   		}
>   	}
>   }
> @@ -846,7 +846,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	if (rc)
>   		goto err_put_dev;
>   
> -	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
> +	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
>   	if (!mci) {
>   		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
>   		rc = -ENOMEM;
> @@ -854,7 +854,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	mci->pdev = dev;
> -	mc_init(mci, dev);
> +	mc_init(mci, dev, dt);
>   
>   	rc = edac_mc_add_mc(mci);
>   	if (rc) {
> @@ -863,7 +863,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	priv->mci[i] = mci;
> -	priv->dwidth = dt;
> +	priv->dwidth[i] = dt;
>   
>   	platform_set_drvdata(pdev, priv);
>   

