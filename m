Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992581;
	b=qz2NP8IwnJ9VRxHQ4iHpQ67IfMvclkUdeDyuVq59ad8w08zQt+xbayCJOB+Mm1fsSU+r
	 f1uH047eHqUuQsu7gzYfLfFyhvk0Qd4gT03aqKfv+htl1fbHioBhbBN0SiEt9tyMvARvE
	 vZp4eqMPhy+LLGJhaRLPR/wG35VAcNw+7P/mtVKkyD1GoyFekPt5OxAkwNtB1ppBTrElJ
	 fwwrNCSggRJ7L52h+B1t3/KSPNbzSd61Yeml/27afJFDjJv5ANS2QjriG7MA4sMWF2icO
	 hhqu1j47tIWIyV6peTEDrfSJR1YeALBwR0IZcqkyJAO8aBR9SO8Qim5/vTToXmcChcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992581;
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
	bh=3itgrr8trVqYQ8/PzEmdkHS59oNHKowLiG+saWJ2A1w=;
	b=oeGyOy/dVRsys5XBnv18o76qkrcvBWzZX4inYKWAWwZEYwQzHy9m/sTGWZsptOzrq/7n
	 M42hUh1i68q8ZI+VumusTawRSxOgzC5aSJcyhusjFukUGjz6DniZdUEQIfq3qxj0zC2Nm
	 06eEnl0A6X+OW6yT+iPn9tlvRvYWk0pzpK5ZJghqzwwvjk1B+2h2dMxOC/+bZh9Inp9mc
	 MEuoDvKMzzzepLVITzLSwdshZn5XH9k21IvPBA2ouakB0z9koSUKGfkLVHqonPCPJtcZT
	 yNSMcXJxHH3OL3AyEvBqodlOD+JVfmn/6Zy+d9axsle0Fmk2HcTxNMIuVHSXjciebtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="MwyN/wts";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.19
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012019.outbound.protection.outlook.com [40.107.200.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DFD606A31A;
	Wed, 23 Dec 2026 02:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MwyN/wts
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bsu36AtNdtUeq7SuM/+5qeq9Ur7Gg37ztDTO9ApjOYAFS0c1rq7YYGUgiRAEc8+hvzAB6SwHReRXusrtZ/PWV/WjBctNRPBMw8PLkQOGMaxrR0iHXhgbrdqhXV1Nqb4IpTCT/hj3MZe0qapgw4W9uyDlflPkJRv9eLsB4oqPjxbS4HHfWv44ZLSgJ6UuOXwoX8+O60AQPQL61uREO/5J3/q/PYn4f5TqdqMCE1HzdwpZ+Yx7Sp+8PAy99L2qXIuTr+wxfzapqT8D8E9lYakYBKXmBKdC7sMNLPqscYq+XrPxYBKchHqbPo7kz7PGpM52eifTTIbsKa13aQDa0gbyUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3itgrr8trVqYQ8/PzEmdkHS59oNHKowLiG+saWJ2A1w=;
 b=Y2AazVXsBFh/lpCoIZpajB+C/2q7vjGH5hIPT9wThZtq+J5DtYjuLbGYTsgg8Knfx9YNeZoivPNQ2uvfZhjhIPr4E3Q+VZm1XkXjq5qx31kupm7GFofy51m71vSZ7XKW4s9kYFHu4naP76+/bMZks7eaXSvPDq4DYWrv1RlFD5+HmXzrRSzFCA32nD1TlqeTBa3e/Kk5AMoOIHjOzjfeidTJTw0aZRVdSW0ukKvKqyTXyOkwENNmX+V5sRxi2s7LolIZI+YrhzHY7OJYNC5KVqN+yzHw2nxT5QFUJF01toYAt3m11+XQEo34xTG94a56B26hWWGWnRTpI9KTZxFnnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3itgrr8trVqYQ8/PzEmdkHS59oNHKowLiG+saWJ2A1w=;
 b=MwyN/wtsxeBT46PrzSi8cz6fFnUSwfumsbbLKvZlmbiBuTC7odxhGZh1+LAJWIdDLGxJVCXBEFkWYyh/uuvIbJOp3UvtZqb64PkEVahD7BZiMaw1J+rraMUoyCCtdw0zUGAGQQlNbNSg6QaxhjwriFQsXJd8d9mlQWZgyhx1ab3QoLIlSr18cRv1JAzZEDbLn+Ux2rIwX829MxBJFWYbCPOwPGuw8KdD/E70bL5NEmN++n8/E82DDwgAkLiQUwIuQ0PQU6gIWJ/Q9QJUjHA+a4rdcsULCi3ddANOceiMqhyhcBhoH4v48NGqj6pSxG7ee7YmkTkwXtsyipY4ebmHww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by IA1PR12MB6553.namprd12.prod.outlook.com
 (2603:10b6:208:3a3::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 02:22:52 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 02:22:52 +0000
Message-ID: <aa5f9a49-fd31-4c88-8b6c-43d50434a006@nvidia.com>
Date: Wed, 23 Dec 2026 10:22:45 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx5e: use test_bit_acquire() in
 __flow_flag_test()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Cc: Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
 <98adbad1-192e-44b8-a515-b7d09848746e@nvidia.com>
 <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI1PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::14) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|IA1PR12MB6553:EE_
X-MS-Office365-Filtering-Correlation-Id: 9374e663-4b84-4969-1f49-08df609ba598
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|261026121527099003|10067099003|261021121427099003|261009223027099003|261022105027099003|3023799007|261102123227099003|261026140227099003|261028144727099003|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	vxPJi50zuwAflpdKi+7IbhXg721PK7DlGGEcyHLxD+yE0pOAgVjmHrzgkJfLtYbjU1lDlyBaD/+xpHSfnYZr/trconoBCPRxz42IynxifhUGFvz4xxdSWpmN1MIhkbJRPxUrn+rGTWSZIYiQpm0Xg3oZ+F0B85/s1ppNIpmH8uTMn/zQmAeZNBagKDzfz7CAMEVf/et0TjYkj1QLy89oBB8acST9urqZtTHYZHUvJyMJ+rXYsSpyuKUxuLxLYlcgMchCnhppjL5nwauU7VkJpkhPOrCNVzs9DGI60Q02ppo8WWZOZ3s3MSeZr0eqXpk17DcV1eWb/H0Gf/HYw4oquDpWmGRoVOQo5nL5kgO//FVNnpP45Uqp2SieolDAfAr1aeGxIk9bw0Ll2JNrVxcsKgctB2g/x2iYDrofBbuE1HA+neVLm88h+t13dMLlp50SQnBdaS3r0ai+zJjVIHy+4zXlxnU7yvfyW2PzWAoyDhYIcpJcp+MlHi2jCFWmeridQzdt5eGc6z11CiBlOekzOm0GtMvSVI6y/8uYYD5moAaqBNTZEBtUUb0cyva5wPHh9GFOBqgPZwkHT79fMZyDlSHN4DEt1a+30RDER7obqHhhg/Lfiikj/MxMZPqX5HDosOZChnYU3KpynD/45JDUyvgjKuhETS1208ohonATHeg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(3023799007)(261102123227099003)(261026140227099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bG94UFF1bnBQcGhlN3JhTlVxNkcwbzlRMTVHcHFSczdqcVEwb2lLa3BVQy95?=
 =?utf-8?B?TDd2MFhGUHN3OW55NXRONEh3QWtvTEx0ZHNRdzlJTkhYejBEQ3hxNUtNUnh4?=
 =?utf-8?B?bGdhd0lWSEt5aDQ2b0x1MXVNVFVEU1lmN1laVEZWN241VHlEY3h0bEczY3Nl?=
 =?utf-8?B?d0ZNVllQZ1ljUzd1ZmxsQnVnTVQwbklqUVZLOXlET3FyWnVDa254b3A3VG04?=
 =?utf-8?B?NnVTd1hVaW42eTcwQ3F5YUtvZzMyRDB2b2MrS3gyYjNtN3grc1pSQ0FaQ1F0?=
 =?utf-8?B?S1FSMmN2Zlg0Ymkwa1hIaEtYelNjSy9TelZTeU8zOURxZUhjZXFybCt6K1Qx?=
 =?utf-8?B?VkxZRkhCTEpES2w0OTVqaFZ4Vm81T0N3UVBMNkc2eWFydG56UzRBbjhtMHU0?=
 =?utf-8?B?Y1k5UC9YMGxpbTNtL2hxcUIrMW1mVjBYY1BCZXZnWGF1cyt2VG10aEM0RE9j?=
 =?utf-8?B?NnVsU0kvWmQ0aTVyWWhtMitBSmljTXR5RXk5Tlp2b2hTeEEycUk5a05BTkVa?=
 =?utf-8?B?TEFXcGNoMUg1SzAwaFp5WnJ3ZVVNVGpZMjZYSWxtcEM1ZVNWMXBSSThmSXQy?=
 =?utf-8?B?VVVtb1lpWWpycWNmU3BUbHlZeU9iNXkzM1pqam5qOEQxVExWTS9uSVVNWndl?=
 =?utf-8?B?NWhuQ2ZYOUh1OWZrVkZaejlqbVVNZmNsSUdCY0UxTE5KTVJsSmVQcWY5M2Q0?=
 =?utf-8?B?YVozNDlhZE1GN1l5R1pCMDNRQ2RBN3BnOGlGelhLWGxSVHEzcEVCcktSclNp?=
 =?utf-8?B?QmI4TnpSWjdyRFhGbWRZWFlRejBKelI0cGNzV1dkMjBlMGhqMVd5WFJ1d1JJ?=
 =?utf-8?B?T0pBL3h3aTFJcFpkbDk0RjVIeU9nWGpLc3c3OFplTWxhazdJZDlJME9GczBR?=
 =?utf-8?B?U0VKVXE3d2djSjRqaGFyK0VkSEwyV2FsT09pL3JndlNLR3E1RmJvV0E4VlFS?=
 =?utf-8?B?QkNwQnBVM2tVNW1CeWU4SnFsSmZ2SHZHMVdjVnc3VmpBNi9nU2xpbWRzZDdl?=
 =?utf-8?B?SXc0SCtJckd6MG1QWm5LL0hWM0tnMFRkRzhGQ0ZQOGpMMnRpVGs0czRyYXZs?=
 =?utf-8?B?RTRTUkR2Z05XellBbW45YXJpb3ZtL1kya1dRSmVidjFxWnk5OGhUcys0Z3kw?=
 =?utf-8?B?UkJIWjRHMFFQbS8xSldPZWhZSFVjWnc1cUZnanR5S2hUVndHcjdORXN6U0Rk?=
 =?utf-8?B?RnY5Zk1qUUVTdlY3QjlXNzEvZ0pDTU16VEVvZzRIdnBrWWViNlYxMTBLL2Rl?=
 =?utf-8?B?b1ViSVF0QW52YjNVTU9NbnhDTGpJZnZHWjI1T09aRzNjazBvRmdyT3VYOUc0?=
 =?utf-8?B?MFpqcUhkOXFqc05KUUhuclB5M3loNFl5WktrOTgzRW1HQmhoN2R6M3dUNklx?=
 =?utf-8?B?YnhQM3ptMUtJTUFhcDEraUtEZFUwZ2ZIUUs1MGg5Ry9nVk9yNUJ6cDRMSU9o?=
 =?utf-8?B?bnpyYm0veVA5TkhyS0VQQzRuSWpyMm45N210anVBeTQ4ei9pNjdrYXVPTFZu?=
 =?utf-8?B?a3dvaXFsN1BPUGJzd1I3Z3pCc2dISHFtSW5ZZVN1OU5aSElvRzJ5akRxMCtm?=
 =?utf-8?B?WTc5OC9senFjMnlDNS81aHhHZDlUaXdFUjhLa3Q4ZlVNRkdadVVYeUIvRTlB?=
 =?utf-8?B?bWRLTzdMRzk3YWdHeDZ4eW1zaWVvM3E1cW1KVldaS3VXZFlrdXF3RDhtQnA4?=
 =?utf-8?B?cHpwUmYxa2c3TFhTQk5PcXl2T1h2SjRxcWJxRmQzbUYvMHNLS29pcVMzQmhu?=
 =?utf-8?B?U0NRMFJnZXdsUUlHa291c0J4UUU2L2FlbnFGcWJLTlBFVVNBRyttQVhmMWRt?=
 =?utf-8?B?TjI3N1BTNWl2Nml1MWlZVFEvZ1ZXaHFHTUhDM2ZGbjBCT2ZKVkk4UDBwSWpv?=
 =?utf-8?B?dzdVTGRLWm40dHVHWEdFajdNanBGdUtXdjRsNGI5L1ZlMU82U21pRTNtUWN1?=
 =?utf-8?B?Rmo4K2p1RlNwNExMYStMYWl3OTQrbnBPd0hnL0RGd3pxOW5TT3RTUE0weXJt?=
 =?utf-8?B?R0c3cXhRWk5keFRQbCsyL3kraGVIRzNLL2QwTzYrSnVkRjRyaHdDNkV5WmJ4?=
 =?utf-8?B?Q1hldW10VkRPZHZnQzdjR0JtRzdBUndHTWZ5cU1MV1BHQjJNL0s0eEhvQ1pK?=
 =?utf-8?B?ZTBIOUs2VkhYekM4NmZmcC9yNFhuWVZTVnc0eEhlVjRCU1pQSUt4RnN6dFNL?=
 =?utf-8?B?NC9EZmpmWlYvSVhPSVBMS2ZuU1NNSDI4b3FyM0FXRDgyalI1M2hGbzgrRFdz?=
 =?utf-8?B?Uzk5OU5YR1RYc0ZsMVZ1QWt0UFFKVUF6cGZaTmZpQTF0RGRnTzVEL2VMQzh2?=
 =?utf-8?B?SUxIa3d1bHRYaXNKVE9DVytHK3lkU1oxVlVvZUNZa3FtUGd6TGREdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9374e663-4b84-4969-1f49-08df609ba598
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 02:22:52.5730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0ZPxj8DbrIhsCNG8mLl/yWnysfeHGNBgbLLOYz1EMbQwgdusGnqrSXyYnS9v0kI4KTqFuumgvXLaF3tXmc+Qgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6553



On 12/22/2026 10:54 AM, Yang Wang wrote:
> __flow_flag_test() pairs test_bit() with smp_mb__after_atomic(). Because
> test_bit() is not an atomic RMW operation, smp_mb__after_atomic() does
> not provide hardware ordering on weakly ordered architectures such as
> arm64, riscv, and powerpc (see Documentation/atomic_t.txt).
> 

This is inaccurate. None of the three architectures overrides
__smp_mb__after_atomic(), so they all use the asm-generic fallback,
which expands to __smp_mb() on SMP. This emits dmb ish on arm64,
fence rw,rw on RISC-V and sync on powerpc.

Please explain the actual problem with the current implementation in the 
commit message

> For example, the writer initializes the flow counter before setting
> OFFLOADED, and mlx5e_tc_update_neigh_used_value() checks OFFLOADED
> before accessing the counter. Without acquire ordering on the reader, a
> CPU could observe OFFLOADED while still seeing a stale counter pointer.
> 
> Use test_bit_acquire() directly to express the intended semantics and
> allow architecture-specific acquire optimizations.
> 
> Found by static analysis scanning for smp_mb__before/after_atomic()
> paired with non-RMW atomic operations, followed by manual code review.

Which tool did you use?

> Cross-compiled the two affected arm64 objects against net 8092f60a2062;

More than two source files use flow_flag_test(). Please specify which
objects you built.

Please also include the recipients reported by scripts/get_maintainer.pl
and post v3 as a new thread with a link to v2.

Thanks!
Jianbo

> the race has not been triggered at runtime or tested on real hardware.
> 
> Fixes: 226f2ca3075a ("net/mlx5e: Change flow flags type to unsigned long")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Use test_bit_acquire() instead of smp_rmb() per Jianbo Liu.
> - Explain the OFFLOADED vs flow counter ordering scenario.
> - Target net, add Fixes tag, note arm64 cross-compile, wrap to 72 cols.
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> index 1ceebab4c..38556cfc0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> @@ -180,11 +180,8 @@ static inline void __flow_flag_clear(struct mlx5e_tc_flow *flow, unsigned long f
>   
>   static inline bool __flow_flag_test(struct mlx5e_tc_flow *flow, unsigned long flag)
>   {
> -	bool ret = test_bit(flag, &flow->flags);
> -
> -	/* Read fields of flow structure only after checking flags. */
> -	smp_mb__after_atomic();
> -	return ret;
> +	/* Pair with the barrier before the writer sets the flag. */
> +	return test_bit_acquire(flag, &flow->flags);
>   }
>   
>   #define flow_flag_test(flow, flag) __flow_flag_test(flow,		\
> 

