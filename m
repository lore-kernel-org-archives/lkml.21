Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923483;
	b=xb0HsCR8xlweF5BjMe4l7DXebsC111GNhjPtlFTqxUzJxcBRx/R2WgR9vGuKqbP3smGe
	 nE5YFA1xrhSDYuP/kilnUY2DJwdLTwElIrrDCJP4mOVpoHKHYjsvI+01D7Y22gEuKuOSx
	 /hUGoxrKU3C5D/uCPD7/OhsHmq6NGaeWKiFG0CGKKsZ+sgV/fb6J3OEx0vy2SZPbFACtz
	 Vtvbfkj5SCr9hrwqF3A7RbN8D5eanDlxEdxeRC3ad5o15firYZIwWBfO3cR6X5wNaxhhy
	 ZNTHRRxxulGWS+GCxqIFLi2e3O8EPw9ZY1ywlKcBJT/VYn2aNfJn3itVvv4HLR1TWyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923483;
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
	bh=9nSKi+Fn5RJXEcXk3sMDTD8icrPPL2uKDShdU5Xmx2A=;
	b=Q9itkA21Z6NAA+eEOGSfM2+9t4OwpgA4AxRlPnTLBNA6xsUP9t3Oy4O7bmZ8nS3p7pjQ
	 DZQYCW037YPs9TZ+deWMFZp+WiWtqN41n3ExugLCPRVVsBcgz9QOC1hvuw81ulQDvduWa
	 zEjPQMvYMbUvsGeNrkoNoGFYq/dijGTtZEeueFbwfjDqhh+sU0ld0BfKAAbY86IcjsCda
	 6wJZkgVR+jZq9nbGoM8TXAA4PlwtNAa4aIkOWluKyMBRl7+pSbTBeLmpyLIYNbe8t4/oQ
	 lz3Avj0ba9iXcb7Np4pP/vuLqcDW55lL4eoW+lxJL2HvuIu3e06SfFbnSTwPakkGOpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ry8lrh+e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.71
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011071.outbound.protection.outlook.com [52.101.57.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD349606A334;
	Tue, 22 Dec 2026 07:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD349606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ry8lrh+e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVjp1CvDIapy6mB/OSyb8rnDKu/LAgmqKrE6IqzFmxZu9TQx5HQ+WHU3NYLMS7AS5g2HM9PBLTLZXFbHYjqwyWEyH+BNIon3ALEG9XKLjwMQUhk+Y6iz6n3jZNUJjBsoePv9NLMTG2UHjmZKHMItqXkZwuE1GZH7hB2FClMJJ2h4GlZiPOI1CFURGQNQfL7bLQP+WcXJgNd8SY4sT8d84L/sRKut6U7vJRyzJUMPJNJyl6H8EKLoOz1Q35YUv6ODAJ/fL2EiXtuMZUujkZ8O404Vz7AMnhmUWwgObbWPJPEbNBYZXchJqGm4wNNmEk7OOKnWf/rKkbLtUFfK1bl+ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9nSKi+Fn5RJXEcXk3sMDTD8icrPPL2uKDShdU5Xmx2A=;
 b=M85n/nsrootI1d9qeAtmnc4H/nNJYVqGfI0xAyQHfVerFF5V0hzlXt3HfRhAwUaMElHAyd6dkL3ophnWb7Z6t+Z7Qrw3acxgCCrMw4x+q09s8xPBcd+E43UBPb9uO3xg77/9OCgywehrSvbGPMiQs7iqYSJbtNi4BrZj2yO6pdDpyNTYGoXEXi10MEHw2XPNZbXbkXG4K26qcS1NFA27YTQiyModRaI+T9NzwLR+pBZRJIIpMpVW8hwnqgtoTs3PBLsCM9154gSp/yE7hfHB3Pos9O41NqFrEOpZGbROr56l3ojQrrZH7RUI1tOFocolvVqJxKuizMGbPxMCNQVIUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9nSKi+Fn5RJXEcXk3sMDTD8icrPPL2uKDShdU5Xmx2A=;
 b=Ry8lrh+erBqXzzfyDhbgi6CirMvhwD78COyvy63gjPIfbiip3De81wqbt6ZdYOPHirRJ+0/SBxHkiEvoEpoAePZfCh7CMbcE08JS3sOkHMIfMSJWppCYXeXhfJwAnX9iHaMD4JKIRcX82MyQ3He2ZbGS4Y1Oyc244xuXd+8Aiiw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN9PR12MB5354.namprd12.prod.outlook.com (2603:10b6:408:103::22)
 by SJ2PR12MB7962.namprd12.prod.outlook.com (2603:10b6:a03:4c2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 07:11:18 +0000
Received: from BN9PR12MB5354.namprd12.prod.outlook.com
 ([fe80::7ae3:c4f2:733a:50bd]) by BN9PR12MB5354.namprd12.prod.outlook.com
 ([fe80::7ae3:c4f2:733a:50bd%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:11:18 +0000
Message-ID: <c548d8e7-e75a-4396-9fda-5cd26d5fdf2e@amd.com>
Date: Tue, 22 Dec 2026 12:41:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/3] misc: amd-sbi: Add TBAI trace-buffer access over
 I3C
To: Greg KH <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, arnd@arndb.de,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux@roeck-us.net, naveenkrishna.chatradhi@amd.com, Anand.Umarji@amd.com,
 Prathima Lk <Prathima.Lk@amd.com>
References: <20261111054034.2453874-1-Akshay.Gupta@amd.com>
 <20261111054034.2453874-3-Akshay.Gupta@amd.com>
 <2026121850-handcart-glancing-6120@gregkh>
Content-Language: en-US
From: "Gupta, Akshay" <Akshay.Gupta@amd.com>
In-Reply-To: <2026121850-handcart-glancing-6120@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0039.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:25f::8) To BN9PR12MB5354.namprd12.prod.outlook.com
 (2603:10b6:408:103::22)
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
X-MS-TrafficTypeDiagnostic: BN9PR12MB5354:EE_|SJ2PR12MB7962:EE_
X-MS-Office365-Filtering-Correlation-Id: e84e13e6-b692-43e8-e1a6-08df5ffac63c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|56012099006|11063799006|4143699003|6133799003|3023799007|18002099003|22082099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VNasXy0cTBd3eypCiNqAbp4iNaTyf2huzu2v6sUABBSyGookoG0xEHgs9334uZ1/zveqYuRNEjdXc8D0KU2dAIF4y1+S1YVGczqDr0EkHTO3RvK7rzAgSB/1UkH21I/myxEJjGp0JxvGdsVbX7RowZyUbGr/ym8urhailHBC8IFJlmcccVyj1dZLKiFJS2QdfVcq0wZa4lsthN0uZgtt8R6g1JQSu6luxKSFRaiGe3cCmj8sNmfVzNqlEmlkL89rsVUoXOLLKdIM3OtVIzlAkDtXdvIW8DORw9r+SQiwhIFwM82ANVaw/YHptvv6KqdECChjNVxydr3irl99Scw9X+rsZkXPdr89P5KfCjwnR4z7uXLh5WEhAZK5Qr42LAeOVYn9bS9o8CoTW6mMucwxB/ndsK8z4OCza1QggTa3/704NghAFDIjojyvwuxt0o5nLptYRVnHRtIJG44y1yD8s+STJ60rN6oJx7QCxKsaHw2BKPX6wcrYmAaD5WlD36mkF+AFXmfDhKZdb6as+DYPFb2lORHZXTMM+tJA2e0rKz++RtyDuuz+RhkVwx+Odl2FoXnE3sRauwIWgVdZInO7qjffBIv3hmJ/HjQBrXB8trvrGp5zvRidKlCGctPDuRISFlmmZXzJ+Lv9rWQtrmGd8ZwLYIVhDOO/N0I+lp4Wrfc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5354.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0VQV3ZBRGowRVRYSEVOOGd4WTJSK29tTFFqMkM0bFh0WXNCQkwxVmZtNlFU?=
 =?utf-8?B?cjRqR1Z0eUFnTmJXU2ZoaHZmU2Y1dFg3N09mVUR2dE5HNng2RTMrUmR2bUFN?=
 =?utf-8?B?UDd2YUNwNVhvamhoalF3ZEw1OGczYVl5TVk1ZXlWWHBWK083MXd3VDFzcTc1?=
 =?utf-8?B?NTlIbkVRMm8wQ1locWo4OVk2c3dUV3cwYlRJbXBBN3VvL0RVRGlPaDJMTGJk?=
 =?utf-8?B?UEdiU3A0VytRdXNyaU15am4wSE55cC9vOVBIWHF1dXJlN3ptMlNnWURHcEFI?=
 =?utf-8?B?bERReXZZRlJlU3ZGSXhGRmdwanRUZHFDdjRRTXo0V0VMUnowOGNUWVp0cnVB?=
 =?utf-8?B?cGNsbkFiYUpTZTNPV3FTRXVOSFN4Uy9rL2dMSGNPRS93M29reHRCLzByMkNH?=
 =?utf-8?B?ODJPUWovK3IyaGRoVG5VVlhacE5OamYvbWlWVXRzR3NTNnd4Yk40dFVETzJG?=
 =?utf-8?B?N0NqeHZBQ0pXSXBEV0M2SEpmNHhLVHY5L2FMMmk2RDhCNUU1QzhDd1FQSzFu?=
 =?utf-8?B?cmpPeGY1UUJUV29SU1ZWbzZxMW9PN0o5aHVCb1NmcmIyYlA1RnpIMHNGaWNP?=
 =?utf-8?B?RGNxb2VqL2hjYVhGUEt4bit2QlRjbXYxdzRabTZlekdrd09lR1BRUmJ5bGRj?=
 =?utf-8?B?SXJIYXR4MCtXejJzblNWVFhaNHpDdmswRDRFeUdaR3h3RDBMTW50KzRHRzRE?=
 =?utf-8?B?MTM1TVRnVGxzaXV5WDdNWTB6NXJOMko4WXhzbXU4RktEOTBtc3hqVm80YnVq?=
 =?utf-8?B?UWRldGJodm1sYnJ5U0ZGMmpESzRlVmtCblVIUDdnRzlQUzVrWEVWc2ZUSmJ4?=
 =?utf-8?B?NkdRd3pqQjhMYW04K1FzSXd1Y0VjN0huaGNLV1JRN0hpdnlyS1Nsdkx1dHBI?=
 =?utf-8?B?TllvNnIwQm9FbHhuNzl2bFNVYjhEOVZXTWt4cExIbTAyV0d5ZGZyM3hBZndh?=
 =?utf-8?B?OVc4ckJ1cHlQQ3JvZXhBUlczWGpibTN3RkFYQng3QlFVSlhWdWpHc2daWk0v?=
 =?utf-8?B?WFF1ZzRGU01ua1ZDOWtnY1NBVm00ZXFmQkdNZHZjMHR3WXZaVlJMZUliOUpH?=
 =?utf-8?B?dVBuZ2hyQjhDSjFDN3AvWURyZmVkczYrdnppT1RxUTFwNHRCQ1QrZDlXWFRq?=
 =?utf-8?B?cjd6RzhBT1VuOGFLRE9XQzVkaGIvRG9JMXVWVUl1SUlkYWRkekU1UitVNUhZ?=
 =?utf-8?B?OEc2QldHNVRua0N2NFJMZ01pb0NSWjkxN3FwbVBzdWdwUHh6YmxLVndWSGpk?=
 =?utf-8?B?Vm1wZlh6czlZbU1OUWNzaDFvTFR4eU05N2M2d3dMZk1FMklkWnZ4VzV5YjRo?=
 =?utf-8?B?VVVIN1I3bTRFdnBiZWNuMFVBOUtMYzREcG5nc0lBb2Z4VG1MRDNueStDbHo0?=
 =?utf-8?B?VndsQ2ttWEtZYitIUWlkSHRLU2RBK1g5Y2xRcEMwTzFBM3I3NmZCdlRPUTNN?=
 =?utf-8?B?UTAzdG85Z1ZaYzc0YmxaVjEvajdOeEx5ZS92cVlmSDZBSGtkdEd0cXkwcy9r?=
 =?utf-8?B?bzFGQVZZQ2d3WVROUkhVSHcvQmxkRTNxRUd0Z2RVMzM4bGFFT0xESDZwLzVw?=
 =?utf-8?B?V0MvQVJsQkl0cERrekk1bTE4SFFGeENwU0Y2cWdxdVdtT0U5N3hENkdpL2t4?=
 =?utf-8?B?SVUwQkVBZit0VXZtSzlWeEZMbmdGUjV1bnBjLy84L0hxWDNTUVBZSFowSlpC?=
 =?utf-8?B?b2M5RWRiVTFySG9kanhsMk04Y2lJNU9COFViNkU3RnBRZmRLU2hPTEV6c2tw?=
 =?utf-8?B?ZU03UjJaZkNicG1ERWF4RWZFSmxjbkJsUW1zYjFUUUIrd0gzUVVhTmdLOWRz?=
 =?utf-8?B?dFcwRmxHWUNQUW1ycVZ0SDZoZWRtYkdBWWowNUJJUkpTck9UV1VxS2JyQ2k3?=
 =?utf-8?B?d3JnMFR3TmtJSFA1cXhPU25SbTRueWM1Wk9NWGl5N2pzL3dUckhXdEdDdFJ2?=
 =?utf-8?B?aFpFQ2U2azc1YzlhZXVlQ0V2Y0dQaCtQZ0V0TXJ0cVQ5Nm9lZEcwalVKcnVk?=
 =?utf-8?B?c3VVMVE3eExUYXBzVjErU2RpUGlPUGg0VHlqUzJmZmZ3cE1MRWJiYmlQMEl0?=
 =?utf-8?B?akhvTkx6MCtoc0VrQVlNTVJTMXpjeStxWGlNcWNPd3IvVG1DaGhGZjJDTzNr?=
 =?utf-8?B?NmlhVnl5OVNBQ2pPSnV2V0dOeDdlTE96VTRrcXV0NEJpTUJyWGNRMzZQRmlO?=
 =?utf-8?B?OERXKzNWUTZVTGRoc052TDIzMkJhRW1zaWwyYkJINnF4U2pHNmQ1YmN6Rkhu?=
 =?utf-8?B?OEZCbHhUZG5POGRnUUhLNTZVWnhnaXN1anpuUHEwTEdhT1Nsa2RianhGQWNN?=
 =?utf-8?Q?BOLZtJ0Ggnn2iFAHHi?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e84e13e6-b692-43e8-e1a6-08df5ffac63c
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5354.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:11:18.4944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mgznz/byLezBcWtaNRU/45fckeTXQfjX7YI1a3KFcA5742R0E+3eTcXm1JgWM9o3Dc+Q8V88ZEeAdRuCBk/4yg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7962


On 12/18/2026 1:00 PM, Greg KH wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Wed, Nov 11, 2026 at 11:10:33AM +0530, Akshay Gupta wrote:
>> +/* TBAI trace-buffer access message. */
>> +struct apml_tbai_msg {
>> +     /*
>> +      * Output trace-buffer data read back; accessed either as dwords_out
>> +      * (up to AMD_SBI_MAX_TBAI_DWORDS dwords) or bytes_out
>> +      * (up to AMD_SBI_MAX_TBAI_BYTES bytes)
>> +      */
>> +     union {
>> +             __u32 dwords_out[AMD_SBI_MAX_TBAI_DWORDS];
> What is the endianness of these values?

Thank you for the review comments, The trace buffer dwords are 
little-endian.

The driver copies response from the device without performing any 
byte-order conversion.

I will change dwords_out from __u32 to __le32 to make byte order 
explicit and document it in v2

>
>> +             __u8 bytes_out[AMD_SBI_MAX_TBAI_BYTES];
>> +     } data_out;
>> +     __u32 logging_en;       /* Reserved, must be zero */
>> +     __u32 fw_ret_code;      /* TBT error status */
> Same for these?
>
> thanks,
>
> greg k-h
fw_ret_code is also in little-endian. The driver uses 
get_unaligned_le32() to convert

the little-endian TBT error response before assigning it to fw_ret_code.

I will document the byte ordering of the remaining fields explicitly in v2.

