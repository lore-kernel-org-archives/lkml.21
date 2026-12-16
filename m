Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393448;
	b=NC07uTgruVaenH1qvJTJwo8HVhEUA9x1r/A7xS9P5YzAw63EaM8UEWlklq5kGXtaeSNp
	 rM/lpBrCVFtywFOWCKCNI6Y1UwjR4RzaRYhEwj0wgREDQQr22J+FECkAtpPjMwIZHcxA4
	 9qmRwczbcIUACknIddN4T3QLaQkwoCmvURLmZf1N2+nZgZgBdVkkMfqQwEaCDE5AdCxg8
	 RfvBqqs2F10Q1z4DlFiaGJaXKT3trHIP7RifikDOX2hN1mmzBhfdA5q/yiSHoh2CyBMWC
	 fTdl9W5Vh0sncseKD1JHSnc1ukogbpUOP92mt0l3PlYtFwjiAzm+JgBocOCBfmTNltg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393448;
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
	bh=OVMmHgA6qyJBp55RSct7yN9aACzIX7G9O+nU8OsgPy4=;
	b=H9y152motiHj/x4yrz+VB/cQaTU8lnHNJONAKTYT5uDKJTISI0NsfuUX8xRDI5VMiQSL
	 JKn2heXGibQCp57/bPIatYQm/u7sjHQpZeO8PajsTuOIG2eUfoWDSRZDKMf0wjqC+joHa
	 g19wqewUs3ENL05QOf1U35BTsHWeZp4fowX4Jml1eE4suDmbgJsYwFjAL8VtEPZAMBfTd
	 wGFt+yUYEALW+BvgBIxqxAts23Y/CyLxU+dJuoWlI3HHOePTFfkWDKVggqBUORlegUN4X
	 83aJACg1J/z3G89XT4pEE7Ho593lu/NG7vDXZBbM/dNCMwlilsQfhmxPXRxcDR+/djw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p+HUECY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AB4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p+HUECY7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=swxwOfZa70UvRaygkfv908WVlJNBfWwGjoRLD98O1KHVrb3ZncI1OYDci6oscerafy5ecxVUqIQcvjsVA4bTNbH8C0g9zaPY0rwCgcfL/hmoaN5e+Gch/r2xgOzxjXRDuOTpAn2fU1cOBbHW+igCaVqtAH20FQZPJoInsaeDedvEzWnlR71nCyFBVI2+0QGrIB5j+sUfZgjK8Nq5bLOpeO+UWibfXal33/yyWDuBHrp9kjTXjSL4ZhCaGKAKmMlgWeJsIjYsVMKyB6oPY6sRRfALJ5IaeLBbOTWLIWgp/JG2Nl5S9vvhgkSiS0C2JFOf6VokZJTLvEod5Er14JwElg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OVMmHgA6qyJBp55RSct7yN9aACzIX7G9O+nU8OsgPy4=;
 b=AnDsj7xPFOvflI/qIAsDB0I/A0msZSNmNw3r0Avgag8vQ7EkVUL50EfLSZzVk3D9SKmkUHUUWqxpO5Zue91H2W1bguGXW0EmIwgugDNfBwxxvuNDAxLYXW5enzFVVG1fqoXhOD0S2VfZfCR7rhxO1QWwV81W3sP+tzocJ0398EbGfcmBiqxLmSz5F5ADVlkHjd//2aJyti1nm1q1Eclo9mJyGYydYY6N0ATpcqsafDRh6YINgOLDqkTRuc5gsZC/xsmlkMrMa0waiRwwyH98Rdmm8CSjAt/P+BvledSbKU+6JD8xtOmiAKGcKmynr9RsXeZx2I7ore1qzLeWhBvImw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OVMmHgA6qyJBp55RSct7yN9aACzIX7G9O+nU8OsgPy4=;
 b=p+HUECY7fbUH18uIDKAPUdDM1Mry8uiCecQQL+I1t8jDH5Y/f/YM95aqCeHKsYPRzN/Hr3DrQMOqQ3i9WQWLlGttZsOJgSJNXJ6UPoryld3teoK/6wHxCTagFVkFKSV0OOYPo6qaekL2Q1Kax5w1zl1lUjhazkfwSunEiRw6CC0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by FT1PR12MB727195.namprd12.prod.outlook.com (2603:10b6:170:2c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 03:57:23 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:57:23 +0000
Message-ID: <5ca9aea0-a3f6-4338-9651-acab85de7b07@amd.com>
Date: Wed, 16 Dec 2026 09:27:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] i3c: master: amd: Add IBI and hot-join support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
 <0b2d6e05-bd9b-43be-b9ce-eea8bee33a41@amd.com>
 <ayGB6kq3xZh3zoxa@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <ayGB6kq3xZh3zoxa@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0066.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:267::7) To SJ0PR12MB6942.namprd12.prod.outlook.com
 (2603:10b6:a03:449::13)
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|FT1PR12MB727195:EE_
X-MS-Office365-Filtering-Correlation-Id: b1330363-152d-42ea-bdc9-08df5b28b0c5
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|4143699003|5023799004|11063799006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CuUFdLglurBuiAjeii5XIWYRrUBYfogLT82fjG8U3d7zYBQu6yKHuci4aBX8QoutGWQq0P97uJUTIs6I6CoH+NvVXkT0nLtUEvLR4BXZQRVWfD47AUzLrMZVjQeQbKr17irrozjHRw9uID6OHxljZnvQI/F3Gc4YIjYerkU1Xq4bcJp8WV2BMm1FQP+sYrFjISKw/OGmX2txXD1CCnG13DO98GrQlHZd6INcS0pWpYbhBXs7NISHsMR9wU5UdyKB1rl3zMqFmSX94DpvZuiyFOxaeNHup5ZQdy4RLZo91d1ZHecqLU5+07AuHkqdGNO4Ap1Kg33pHyhaVkpHbeJ+PY+6KfcXSeGXkFNe5J7qDOgJNoR/ruRYmq4+eoXjWa1xPXgWojKMNASmM9zB0gr7Jb3HR4/RvskJQPKkJxqh+i6//kuBvq+ksRVK12gMFN8R2afLb/azvf7dKPMno3BXDjwmbvx/WsmWDwZPcljJLnapoaOHmV8UB610Wezzwvqnoiz4C9MJ7WzfmVrO6tMNYohaTFbuDgjPgwt9nYPncL/DJWzgshQh0hzK33EY6iPeTFcesCNawYlcs7uppI2t5O9P5c+jSCWQmn1x3u7PXus=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y01XeHlmLzJhbVE3TWdxTkwwUFpzaklTRDVxdGVDWFlnZTY4djdOU3VmOEl6?=
 =?utf-8?B?RWxYelR4RU0rc2dhNTdVZDFVcG54d3hWMEFzMG1xcTgwMnhjUlRxM2t6di9C?=
 =?utf-8?B?NDhMZTRWTkh2V0NtNEVJTzQ3aWxWL2dOSHlxRDE5NkRrOXVMV0pnVTQzUXgz?=
 =?utf-8?B?MDl4eUlFQ0FvU0VCd0JIeW9wdXltZldrQU9QcmNaQkxBWnFPd0t5MGFaTnMy?=
 =?utf-8?B?emJnaFBRZ0hGWEZRalpQdmgzdHRsaHh2NmFSTURBQThoSTltUksyQXA5dkcv?=
 =?utf-8?B?VE5tcjF4U24rVkdzYlBaRDlkUFU4dEk0aUlKZTZMQ0IyMFNyVDFaSzhyZjBI?=
 =?utf-8?B?Vk5RV2VPM0JMU0NLVm90OUV3T0JZaVZQWjNEWnFVYUVnamFGbkxDK0RNSGtI?=
 =?utf-8?B?MjhweGsyRWNKYVhZNlVQY1M3K1hqK1FDUGwwNzN6UEl0K3dNRGVNL3g2UElZ?=
 =?utf-8?B?MDM1SnJlTnc2cENvcWVxTGhMdmJhaTdpc1ZBZ3k0SEMydC9POWRhaTEvOTlw?=
 =?utf-8?B?Tm4xZFNTM1JyOVJFS0pqblI0ZkVQZG1qQnhqNkxMQkFaVTZZTHBSVXNUZlZG?=
 =?utf-8?B?Snd0VisvZ3I3L2VESktvdUh2M1lPT2pqdXBkT2pUd1ZGU1kxeFN6QW8rdmRT?=
 =?utf-8?B?NzBUL05BUW9XYlZNbU9XcXBWSzdnVnIvWTBsSTRJOHhvbGVsTDN2UElhZUgr?=
 =?utf-8?B?MVhQZmVXQ1FBZ080UHhjZG4waTVUa2dOdHJrdi9GN1hCUUNNUnVUVk8zQXhN?=
 =?utf-8?B?K01ZNzNaRkNwTUE4dVcwQ0tVSjQ3RzFJLzBZZVNCN0xtNEgrWFp0aDJMNHh4?=
 =?utf-8?B?azhvd0NUSFZDdUFQK0h1czRyNFpCOERSdXp4TFd6eGdvbFRJRHlOZkhMeFA3?=
 =?utf-8?B?Vzl6OXU2NVFDc1JibU1JRFM2S0ZMMEZrby8xWkJvcUR5SnNaSHRNZGFrbmFv?=
 =?utf-8?B?ZUVjcjc2OUZRcUhqazZKWWZGM2x4MHg4RXRSbm5NQllvK2x4Z2RUd1FXbkww?=
 =?utf-8?B?eVVNUHlRdmd6L0c4bDcvMXpVT3hTQ0Qvb0pyR3h3WVF3UzdvWGJSZjFrZHVB?=
 =?utf-8?B?OEpjUEcwUDNGTUU1am9MbklHaE1GcE5hd1NXemxjUC9yakpDclpOQ21CVVBB?=
 =?utf-8?B?NXNHdkg2a3YyT0tZVmtyaEowWnJDZzQ5UktVbjJacHlSNmtvMUpad09PS1BX?=
 =?utf-8?B?b1dLL2Y1MmpNdmNtZVBKY3JiaTY5b3hoNktjenduK0dyZkFueGM1WHNqYytx?=
 =?utf-8?B?YkxlMXNoNWU5RFZKU2N5NE1uL2t3eTVyOXczU1piUEY4allGQSs3RXdMZ2I0?=
 =?utf-8?B?V3hDSjJDRXZld0lHcGF4TnFpTHl4cnYyTnJCUWJUdUptTHNMRnUvc1JrUTBh?=
 =?utf-8?B?bmpSYVV5UG5BZEZzRTJOeWlZemp5TldjeUhDR3JkeHV3d25ORUVESlRHZloz?=
 =?utf-8?B?S2JhTGtmY3YrbjZMNThTVkdXNVlLSWJ2VElaQ1B3bEdXSUZkZmowbmcxQ0s5?=
 =?utf-8?B?TXJQa2pWYlF3cFZlZUpIUllCdW1JNzl6Y3laUVlhTENpdU9kVDlVN0JiYWNL?=
 =?utf-8?B?OThJTmNJUjkzVnBjbkNRcXl3RExTR3hXdHcwR3diR25adzZHME5oYjlaUG1y?=
 =?utf-8?B?WHlseVl1dGFHb0NFbHdEV0JnL0JpOC9GcmtqMWNaQmttV1JtZVIvbVlrNHZN?=
 =?utf-8?B?WTdYQ3krTGFLdFVTYTk3R21zbWYzNGhnbG94bVJyc3ZYN2ZMbGFDbHhHQmlH?=
 =?utf-8?B?VU00U3plQ29aR2dTZnl6YURRNHNuU1ZVSGgvbFpKSCtsbitJTVB1Y0VaU2dM?=
 =?utf-8?B?QUpvOUxUUmF5ZFYrbHdXSU5mMXJHbEdEMkxUVVN2UWF6cVczSmkzMUNPS0Ir?=
 =?utf-8?B?WGluS2xwRXRZVFlKSzhTL3pqQWpNTXpxd2xQSkRNZkhxVFhhK0pJMW9PWW1R?=
 =?utf-8?B?N1l2bkFQSGg0cTMvYnR4OStvZmxuVlBFRzZLT0tEMDVkUUFnUTMxaWtmWDl4?=
 =?utf-8?B?OXNsUjlpTVNNMUJ2RDNvUm50UnJ5YWNNbUk5UFlpUHpJdm5WMk1JU20xU2Mw?=
 =?utf-8?B?b3ZGbFFkajJzZk5zQW1VN01ZNUpZQkl4MzlKQUhvaFBsQ1RPK1BQU2lWWU9U?=
 =?utf-8?B?ZUtzdFZGemJRcFBzTzdkUFhLRWRmOGZuMjlSRUxFbWpNVmRNSEVVdTJ3ODFi?=
 =?utf-8?B?U3FEQmIya2xZM2RlQWUxYmhza0p5NzBzMnRGS0J5QVVQOUdxcHV0Um1KT1JJ?=
 =?utf-8?B?M1ltT2ZnSzNKRXZJOWx4R3NvSUN0S0xMcUJyem1GTC9VdXNUMFgwSWdxclB0?=
 =?utf-8?B?YkY5MkZXcmh4aWdDUHZSRmlVWHVBdHVmb1AxM2NzQW5ZK2NqWSswZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1330363-152d-42ea-bdc9-08df5b28b0c5
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:57:23.5953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gWlVrDP/itWM2hmhhEBWgCPlbJLLBkW7nph0bFPDwU3uFXO/m4lLPQxUShwRcOQB7F5v0riAserQKQNtufZdSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB727195



On 12/15/2026 11:37 PM, Frank Li wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> On Tue, Dec 15, 2026 at 12:03:23PM +0530, Patil, Shubham Sanjay wrote:
>> Hi Frank,
>>
>> I am addressing sashiko review comments [1] [2] on this series, let me know
>> any comments from your side. I will combine the fixes and share next
>> version.
>>
>> [1]: https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=1
>> [2]: https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=2
> 
> You needn't wait for me before address sashiko issues.  sashiko issue
> should be reduced to reasonable level firstly.
> 
> Frank

Sure, will send next version with addressing sashiko reviews.

Thanks,
Shubham


> 
>>
>> Thanks,
>> Shubham
>>
>> On 12/6/2026 9:42 PM, Shubham Patil wrote:
>>> This series adds In-Band Interrupt (IBI) and Hot-Join support to the
>>> AMD AXI I3C master controller.
>>>
>>> The controller interrupt remains optional. IBI and Hot-Join callbacks
>>> are registered only when an IRQ is available, preserving polling
>>> operation for existing configurations without interrupts.
>>>
>>> Patch 1 adds IBI reception, per-device slot management and recovery.
>>> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
>>> Hot-Join acknowledgment is disabled by default and can be enabled
>>> through the I3C core's sysfs interface.
>>>
>>> Changes in v5:
>>> - Drop the capability-property binding patch; keep interrupts optional.
>>> - Register IBI and Hot-Join callbacks only when an IRQ is available.
>>> - Handle IBI completion on the falling edge and recover from errors.
>>> - Fix IBI enable accounting, early-termination handling and FIFO draining.
>>>
>>> Link to v4:
>>> https://lore.kernel.org/all/20260909071340.3649271-1-shubhamsanjay.patil@amd.com/
>>>
>>> Changes in v4:
>>> - Patch 1: Restore v2 DT. Keep xlnx,in-band-interrupt-capable and
>>>     xlnx,hot-join-capable in the AMD binding; do not move them into
>>>     i3c.yaml.
>>> - Added Acked-by: Conor Dooley tag.
>>> - Patch 2: Probe "xlnx,in-band-interrupt-capable" again.
>>> - Patch 3: Probe "xlnx,hot-join-capable" again.
>>>
>>> Link to v3:
>>> https://lore.kernel.org/all/20260908094257.3196120-1-shubhamsanjay.patil@amd.com/
>>>
>>> Changes in v3:
>>> - Patch 1: Move in-band-interrupt-capable and hot-join-capable into
>>>     i3c.yaml and drop the xlnx, prefix. Keep the HJ-depends-on-IBI and
>>>     IBI-requires-interrupts constraints in the AMD binding.
>>> - Patch 2: In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
>>>     popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
>>>     address. Call i3c_dev_set_master_data() before publishing the IBI.
>>> - Patch 3: Probe the generic hot-join-capable property.
>>>
>>> Link to v2:
>>> https://lore.kernel.org/all/20260824044835.2924141-1-shubhamsanjay.patil@amd.com/
>>>
>>> Changes in v2:
>>> - Patch 1: Renamed the properties to "xlnx,in-band-interrupt-capable"
>>>     and "xlnx,hot-join-capable" and expanded their descriptions; expressed
>>>     the interrupt requirement with dependencies: instead of an
>>>     allOf/if-then clause.
>>> - Patch 2: Do not lose an IBI raced with a transfer - the IBI ACK is now
>>>     held off for the duration of a transfer so the target retries, and one
>>>     accepted just before that is delivered through the normal IBI path
>>>     instead of being drained, which could also consume the transfer's read
>>>     data. disable_ibi() returns early on DISEC failure instead of
>>>     disarming and desyncing ibi.enabled_count from the core. Added
>>>     synchronize_irq() before disable_ibi() returns and before free_ibi()
>>>     frees the pool. Reworded commit message accordingly.
>>> - Patch 3: Use the core's i3c_master_queue_hotjoin() instead of a
>>>     private work item, and only queue when the design is hot-join capable;
>>>     the core owns the work and cancels it on unregister. Reworded commit
>>>     message accordingly.
>>>
>>> Link to v1:
>>> https://lore.kernel.org/all/20260814115155.3974988-1-shubhamsanjay.patil@amd.com/
>>>
>>> Shubham Patil (2):
>>>     i3c: master: amd: Add support for in-band interrupts
>>>     i3c: master: amd: Add hot-join support
>>>
>>>    drivers/i3c/master/amd-i3c-master.c | 640 +++++++++++++++++++++++++++-
>>>    1 file changed, 620 insertions(+), 20 deletions(-)
>>>
>>>
>>> base-commit: 1b9e6e5a451a0d3b74b6cad85920b77bcf32e221
>>

