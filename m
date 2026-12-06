Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796525417;
	b=25wDJoOrFJnSmT20tfPFooLZisvbNrAC7oxRVlI3Wsfiqu6yM7pqBp82T2Bzm9B8+3i2
	 p4rvq0CU5d+/ZTPvhzJ/sOt8Ae/h0A35jpp2WTTMxYLN527tDm7ahxaIQxc8BZJ3hwWQk
	 BcNniJDclAnHwnDZMLKh80FSIXO5UDhUsnXrFym0itDw3C4Et5nVtjlTaIFRNLwqP3gEx
	 ZwA6BbHK2RkqAZGMdzmRkHmgMT4ktWPngUzqkB/bI2pXM2/W9SZWo28xojDBdSyfnbky9
	 eIQ2eZMgrUYxZB8/jSJpxTonG9cCzhE85h8h55tE1lHcH+7mEdTHlGuCms7VqOJjsxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525417;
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
	bh=HcTqAax+gCn00W10V/f33TPs4rgpGq3vCnyr75pIliw=;
	b=urZyzoYjvYFXpDk5Jm9IsycWz/9c4sAo9o3eGYKFK6mt6g1l5bPoVVIwt2d1rjLFOENY
	 BSIGWW93IrVD/9n5a7rNAsWJan/Y2Foff94WFVtZrQCoObIWeVY1CkoxeDjbC8dfRUssy
	 GUxNtBdfdVh+MJd1QhMe/+e/PLvrI/k3GfqrgBSBm/BINiVasoWXrksdxn9je8rKedDhp
	 a1BtNji5Jq7E2BjrKuprNaEHN/cOqy8P2UekbtVtDHg5D6FMJ0IIf4ya2gDG1T0gO8JLm
	 /LupX2iFIysUYqOvj5HfSxC3dppmSAhqyhVHxbnHlhJ+CecF3WYvVlTpCQe8xgeO16w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O2rMOPtK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010013.outbound.protection.outlook.com [52.101.46.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DAB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O2rMOPtK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R/tSgdgBjM/sDJreypPAH703rIbfl9yGuCLCjMWoDvu83QVwq5VR7yyBTYO9vVVmCSjUWyhCi8uIIcG4DzYPQl0DnQ+ReamypAHZL6uM3tv715bzFKkSwGClp+5dr+u1c9DUhlBzw9g0MYoiC5wgcZkW9FLN0o7+OrCXD+lXf5QPqx3duQ5xnduVSitizwbvTK+Q66GuJS5fYJgKAUxLhVmKiOv4v1rxBjGAO7eq5t+Ec5IjCGzIwiEa2D2YnHujqK8juVkmXKSsAg/eDb9lBTrpypluKWzZigu2eAmn2mXgkOWLw8hqLwMajSFHM6N0PBeXnatiCNH9iuH0g5ndag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HcTqAax+gCn00W10V/f33TPs4rgpGq3vCnyr75pIliw=;
 b=jwUrgu/ZEfP/iFwTWENKo/BZWefGez0D8XD/BjERO69oVRHos7nml0kteb4Tk1r87aH1M//PJiQfo/EHM8rWyGTNhyI5Dz2MGPzbmHjHzGI2FOCqxHzA6jVVdlsC6E24O3DHquG0CfQBf19gd89c/OiQti9Xx4MeU0ETQretIKfd2MgtEonS9vjlWQf1G+PFStEgD/RNZJ+H0HfFC1ZtNRe1mFL4QnesJzuIe2PN4GmKIJr1VVZMEenJwGpMkta9RCYqiVQ5lbJ/FocklwEHI+Yik7pIL4Twu42Wdpswd1AQuTawlkUXPixepeN5vpNnl67Dd8XWKdNGk8lgcHnxMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HcTqAax+gCn00W10V/f33TPs4rgpGq3vCnyr75pIliw=;
 b=O2rMOPtKUFYQRWx4bl5qtqGSC309u/qlfoZPvLRxN/Hjt2OcX1/E8S/d+3G6LA6HMEv7bL6xcY4zEsVdqDqLfd8+DoMCgt6zU+bYEYSB0PIN/cs23V/tqe00l1kAYvs+pJJfCTbTw1UWPcZbdqG+qCmFaz+a7jGvreihkzuBVYA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20) by CH2PR12MB4312.namprd12.prod.outlook.com
 (2603:10b6:610:af::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 02:50:13 +0000
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4]) by FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 02:50:13 +0000
Message-ID: <c5d8f69e-1d2a-4169-876f-6cd8b8740c29@amd.com>
Date: Sat, 5 Dec 2026 18:50:11 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/7] x86/apic: Add an SVSM APIC driver
To: Tom Lendacky <thomas.lendacky@amd.com>, x86@kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>, ardb@kernel.org
References: <cover.1793926736.git.huibo.wang@amd.com>
 <c8889d168ee6ed808cd96b461446a1e0f0114755.1793926736.git.huibo.wang@amd.com>
 <65f8c473-8931-4e94-9d03-29175ade5fbd@amd.com>
Content-Language: en-US
From: Melody Wang <huibo.wang@amd.com>
In-Reply-To: <65f8c473-8931-4e94-9d03-29175ade5fbd@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0186.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::11) To FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20)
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
X-MS-TrafficTypeDiagnostic: FT1PR12MB155092:EE_|CH2PR12MB4312:EE_
X-MS-Office365-Filtering-Correlation-Id: c9c546b5-fc64-4348-9390-08df5343a689
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	820CHz0M9NT4ns1gBpGgyGkObjy2JCkJak/zDnMBu0u5AUnGeeU8E4gsX2wQCcu9SaME4g69UnETRxyZLcXCC9Xo0eNTxRS2dAkowCPeVyWaGM2lVVr6n44eviCFET+xnpdUCZqhmAC3tPsAdjpvEl+8KI6ORAy40LrluihQfdqAm0q3FkmNRelKLVEcxUcERn3T8lTIGYXaLKD93Y9FBrC97LV90dBUyDR3a+/7ITnaPCpQTLqDupEIMX+dRE+n9HBnFyVnk4DlgLs2jRlasNAdYvQyoe+1jjiQdlyVLNdzA6zb6Dnkp9Cn5ygKkc8pRDOiyMXZh9yHDAPgTN+UkrHFN9jjvZfDyqgBt+H6Ho5zr7bryTQg4/a/DMIKmu/DFwt4FFYypiK7cmf2YbUAl7UEsGV3MM3rXG42iKJhwK83l5XrpjwKMqNSw8YxcZblEc46kwBVZMzzevp2hGZvG9k8uteGOBHQF2M71VbIPOK8rs7o2b0gDzAAj6ldTwznlMccSde8is7RLZWpEXjGbCdvRiYOs8mMYIrwUgr8hfDYiYhqBEHFFsf6fOgjGgSYWk/aWit0OzaB2iySfw9tXsNoYkZ1l4UBfwsjoCzN90oHq8mPQHtexNSb6SsBKKXJ1X5CKVZeYCdLM/3dVKwRVHqo3SsDf+VhMWLzbAYke2M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB155092.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlVZUlVMWTV0QmdvWVV2VklYUzRWalV0Q3RGbW9QS1VhVkZ3NTAvWlYwZXY2?=
 =?utf-8?B?WW1wVndjVGk2L3NKZWlhKzdrTWd2enY4NmVzeWMzZERqSFJLSmlrN1dHZHFI?=
 =?utf-8?B?Y0JuVVBreC9wdHo1SmZjc05Ha0I1bzhUWUdVdlBnK0RMZWtKTVFGYlo1Y0dj?=
 =?utf-8?B?UEpFWDNIWFVoajBLU0I3eXJ1dXY2QzJ6ZnN6MStNL0wvMWVRbTdxTGx6eU90?=
 =?utf-8?B?WEpHbzJTRlZzRmdnYk05RU51Y2V0ci9rOE5QOWdjWkhsODgyU1ZJL09HV0tB?=
 =?utf-8?B?WWk4aytsUS9lRFMwaE10ZzF5OXBNckpLeHBCYzg5M2tOY0xEYUdRWkJaTkJm?=
 =?utf-8?B?bU5xeEE3RmM1NjQxa3pLMUZMZGVydFc1eTYxdzUvRS9DUTEzRk9CWnNBSnRm?=
 =?utf-8?B?ZW5NdkxZTEw4NXY4VFM4N0FBdERJbEJCbzk0dk5JcGdvT2NGMVR5NUt5ZnRB?=
 =?utf-8?B?eSttdlA4OXcwdm1zb1JaS1RHeFdINU1RL0hHVTBCb3Z1ZEdxTGFaa2RDamEr?=
 =?utf-8?B?L0pZQ2dBSFB6SHVCeU5ENmZpS3lSTlJZVGRGU1d5UjZsbjRMWk0yUFowRWcv?=
 =?utf-8?B?aW1tZ3ljOHhEUFo4Yy9HR1R5OG1ObStjS3lEbjVQREhnQUhPbHoyeTZSZWgx?=
 =?utf-8?B?Z1cvMFIzNVh5OEsva1c4ZTZnYk1LRHd1M09JRzRLNGdxUGtYMlBYOElnZVFX?=
 =?utf-8?B?N0pTV0xmcjdnUmZwOFFKR1hsckRSa0d2RCtOVGdtbDBvKytiNzZweGNDdDll?=
 =?utf-8?B?RTEwNmZ5YVMzQllvZmRPK2tteEtkb1BjTjd4cXNLQmo0V2luOVV2ZmE0UEZR?=
 =?utf-8?B?QjVKTzlWdzM0ZURVRFFhNDk0eHNzNUxpT1MzdG5kUElMdmw0SFMzNTJvSGJa?=
 =?utf-8?B?NVRUOEJLK2VPZVlBa2k5Smc1eUo5NFR5Wkd6NFBRNXlVTWtNTngwbHNZNm0z?=
 =?utf-8?B?aEFiZWk3dnkzS2thZW5wVjlHNlZSOTFwQ1lrUTJaOHBxTG5JQk9IbjJsaEtm?=
 =?utf-8?B?NGZmQmEzWDBneXdQa3JZeXVOVSsxeWk4akpTSWl4VEFtN0FsSnpnUjk1NmpL?=
 =?utf-8?B?cnlZR3R6NnlKaFJ2aXBWSkhWWXpXeXhUKzhPYUdmV0t4MXpCYnJibXpqVmRV?=
 =?utf-8?B?S1RRY1J3WjJrZjV5TWJMSldRS0hpTjJRb2ZWYmRuOTBQU3BYaXo0VFhMS1Ft?=
 =?utf-8?B?cEpQMXZxZDE3WU9RbnEvWnVRUFc4aEViV05vTEZZU0tBOEJiVnI1dHNZaGhC?=
 =?utf-8?B?bUx6VElwSS92eTB4NVk4ZzB0aHVSdFFSTEhJRmk4TndwQzdqcU1Ba2gwTmJw?=
 =?utf-8?B?ZWVTQ3M4S2EzMi9JZXBLWFVnRVJ2RnAvZGFOZmtwQURCRjRVTkpCRWNCQkJo?=
 =?utf-8?B?bjdrbUNLck5OMUJydTVaUGNoQkEvM0RhVUVnNUpoemdKRXM0N0lMcUdtdVNU?=
 =?utf-8?B?dVdNUkI4ekcrbkg2d3EwOE9kUVVHUVIxdmRGNHhkWk9HVFJleHVEclZzdGox?=
 =?utf-8?B?YzhYUjZUUEkxTEJ6TTVycXFZY3M3ZDM4cWZQbGdnTlJ6UWdHekhRTmxlaGV6?=
 =?utf-8?B?K0IxREgyRWNGUkIwY0t2allIOHJXNGF6WHpVd1ZCNzBvSW5ta3ZVQjY0R3pP?=
 =?utf-8?B?V010Ry9vWUtjMnBxSUQxUFFNN1hQKytuQW9Galh6dnFUS0V6NTJSUmVPWFFu?=
 =?utf-8?B?YTdtamxYS093MDZpc3F3L2Rid2lFdW1helZqVW12VVFSZHZqbEhma0RwcTBl?=
 =?utf-8?B?SUxFeFowRTJ6N3RpeW1Tay9IaFY1bGM0NWVQMmhuSmd6T3Z5V2l5czNYbVY0?=
 =?utf-8?B?aldpaW15VDVvRmd3bGFHZ0Y5VVRRMVIxWG9lN2VnM0tmZk9KTVQwUnIvVzVo?=
 =?utf-8?B?NVQvRWR3MHRqYzNJWW5EdmdCaExuSjhGRXROd1E4elZhZXYvcmcwMWhtbks5?=
 =?utf-8?B?Uzl5MHB3a1B3anVsK2lLMGVlVWlWRkozSVJXVnBsd1p1VWJZN2VxTThSZGlW?=
 =?utf-8?B?VDFQd2ZRcktUZzhsck9RSDFKUmdxd2l1bm83ZVdLdGUvcWdVWXAzRFh2MytU?=
 =?utf-8?B?QUFIYk5vZVNjbDVRZkFhVWpqcmkwUHN5ZmdzVTJ5dDVVenJzZitPUFZnZkJC?=
 =?utf-8?B?eHpHNHlxMWNVUi9UYXhDUCt2Ymlsd0IrMXlPRGt0TkhDSERFVEhOOVAwZXpN?=
 =?utf-8?B?Um8vRThNUXZxa0tBQjZkTTBmSVRTNUlpQ2hmZDlHaDR6TmFDZ2Q1N0VPb2dY?=
 =?utf-8?B?UjJ1SmhlR2ZXQTRjNzNZand1eUlXQVRyTC9wQ3RhN0hQcEYzczBTR0NhL3I1?=
 =?utf-8?Q?5EKgowBYf7jcPnUpM7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9c546b5-fc64-4348-9390-08df5343a689
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB155092.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 02:50:13.3733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2aE62tPQQzhZJcm3+ZGk/Ez8BYMcd/nnhZHki1ATGfnwxUOLOwuuQs4/HcKnlTex5aXvN4Cwb9P6cjqJsHqUMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4312

Hi Tom,

On 11/20/26 12:47 PM, Tom Lendacky wrote:
>> +
>> +static int svsm_apic_probe(void)
>> +{
>> +	if (!cc_platform_has(CC_ATTR_SNP_ALTERNATE_INJECTION)) {
>> +		return 0;
>> +	} else {
> 
> No need for an else here if the "if" above has a return.
> 
>> +		if (!snp_vmpl) {
>> +			pr_err("Alternate Injection in VMPL0 impossible. Terminating.\n");
>> +			goto terminate;
>> +		}
>> +	}
>> +
>> +	if (!x2apic_mode) {
>> +		pr_err("Alternate Injection in non x2APIC mode impossible. Terminating.\n");
>> +		goto terminate;
>> +	}
>> +
>> +	pr_info("Alternate Injection SVSM APIC enabled\n");
>> +
>> +	return 1;
>> +
>> +terminate:
>> +	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_ALT_INJ_FAIL);
> 
> Should you come up with individual fail codes for each of the above?
>
It seems too many fail codes for Alternate Injection itself while there 
are only 255 values total.

>> +static u64 __svsm_apic_icr_rw(u32 low, u32 id, bool write)
>> +{
>> +	struct svsm_call call = {};
>> +	const char *call_reg_str;
>> +	unsigned int call_reg;
>> +	u32 reg;
>> +	int ret;
>> +
>> +	reg = APIC_ICR;
>> +
>> +	call_reg = write ? SVSM_APIC_WRITE_REGISTER
>> +			 : SVSM_APIC_READ_REGISTER;
>> +
>> +	call_reg_str = write ? "SVSM_APIC_WRITE_REGISTER"
>> +			     : "SVSM_APIC_READ_REGISTER";
> 
> You only use call_reg and call_reg_str in one place each, no need to
> create variables.

Sure.

>> +	
>> +	.get_apic_id			= svsm_apic_get_apic_id,
> 
> Should this just use x2apic_get_apic_id ?

Sure.

Thanks,
Melody

