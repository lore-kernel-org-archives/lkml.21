Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063911;
	b=jLRa+aCaWq/sCOSFG6rF51H0jytptreXNxefhQQ35ccp8S80Tk0Nz+uE9eNUuPqWstgu
	 vcBGGbqZzz6LMd/O/ZRgfkYY2F7U9NCC6FBSH1UTc6sIaDaFPdjDJ83L3m9b0+qMO6E1j
	 /UOuiOtRzI2iqDSxD4XIy8utgq5WjG7oKGNV7LZETFLmBiIpjVpzKEtpzCmjJVIc44WhA
	 7NlI+Nn1OVcaOYcrueT2VM49pB4m2tEo8onNNSU8C4fU0oQw8pc1PjJUTeEP3VLZicqvm
	 q7/q8LQfHzkH+VAoFj3vCd2bFbHCDsD71IHGESKrWLzqUqnohoU14sCqxNN68GL+92g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063911;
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
	bh=zzL/TT1+IibdAqNwzHtAy3EKttFl/9zTLJa/UHrq1VY=;
	b=X4OiCa7DomJ8AJkQrKzdh33z3m7AG8JhbyPQEvxL13kl9Uq5zk+CQe/rS0FtYUp8X7Ns
	 3s8KaEIuu/QvJOhrmewE8vBPb7YazTRDnca2fkVegTuicX4wtjbpl+1s2dd48Jycgx78C
	 EE8tDEEPKbHeme7zPjnau9Ha7RHComO4vm2g/p2MBzxIwOL8xfV4ZnX0xToTe52vkEwTy
	 VsAFgXWtu1t53Wth3RzYwVR2OV4dEM9jtc7K12a2iwdXbe+/9I/XYUasIG20wRvKw78d0
	 DRMXTXRPeP+RcthYkSiOzMXhE2W1sD50Qqr1ing2kcD63qV9xh89hdqzCS9MwceLq9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hJIXJ4ce;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012069.outbound.protection.outlook.com [52.101.43.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F53606A320;
	Mon, 30 Nov 2026 18:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hJIXJ4ce
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bPZln9BjU8siNPVHqfiXOIpczWTEYxE8OWl+gqCOWuyrNon0HHYaYd+5LursGHeRZD+EJjnwypBeo9TJ/7H5JebmBUpn+fNByE19extps14zQ26GvPlYfhi3iEzQtiIYlh21kX4qTdho91vpXlYglh8SeB8ihO3AmwLEUTHqf9oGua0o23RfVGjxtf/vSusHGlRLiXspf3ks3CPoOcF3uJHX+3AzfIxMJIPcEBVDHJQolCkvOOpjG7X6JGgtcDYtbbfSW1JKAPPZR4y4mppCOujLGBuEfirV3Ou/Saz7w1gTfrRV1/wag8O+/xYvnBzCqo2Et4ZufmMYn1DMPyA0eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zzL/TT1+IibdAqNwzHtAy3EKttFl/9zTLJa/UHrq1VY=;
 b=PGmV4hZoqDlmrM6iEBAb7gOB2LubqSmNQuitoP2j+8bSWJWVqVWysqkkiKytz9EI4q2piKkVJFxruhjjuaBkbRCz2DmtpplRYRrmC8QyWAa961sanG74JJh2C1Wy+Ctu04DSxXMfOVxAXOWsLXzMOybn27GKGI5LUVU3/UJj6dgl6Uaj/xywE4fMo4lQriCCCylrWTG1UoH0VtlHnp+3zi8zmfCCTNPMafqA0glJjRHYFSiArWiHbXJC3uEznSgnITzTv5DUmXx4MDrxYkX2pyr+2F+sZlnJBdi4LI3XQzsgCxngiFHcReqkXdRYuwjv0MNFbD0WhuKb9sv8THEjFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zzL/TT1+IibdAqNwzHtAy3EKttFl/9zTLJa/UHrq1VY=;
 b=hJIXJ4ceLcGD0v77uzskEaAoiUtbZr8ARq+DVlVKr/S45cPKr+PJcz99zmUCaWl8Yid/KW05TJP2mEqESA66DmakhFMPMcgv6pOm0jEr3oWTfCyJq7S5Xy4ME4/SdItQqY8ONjWg/YlKtcM+hE7keKHFErFhCs3oShPUhyi4vt4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN2PR12MB3485.namprd12.prod.outlook.com (2603:10b6:208:c9::22)
 by DS2PR12MB9712.namprd12.prod.outlook.com (2603:10b6:8:275::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:37:15 +0000
Received: from MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9]) by MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9%7]) with mapi id 15.21.0639.012; Mon, 30 Nov 2026
 18:37:15 +0000
Message-ID: <80ec6718-608e-4d50-9d57-931be204737f@amd.com>
Date: Mon, 30 Nov 2026 10:37:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the net-next tree with the rdma tree
To: Jason Gunthorpe <jgg@nvidia.com>, Mark Brown <broonie@kernel.org>
Cc: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Networking <netdev@vger.kernel.org>,
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>,
 Leon Romanovsky <leon@kernel.org>, Leon Romanovsky <leonro@nvidia.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Willem de Bruijn <willemb@google.com>
References: <aw2ZzMlBrkJvRd-G@sirena.org.uk>
 <20261130162840.GS114472@nvidia.com>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <20261130162840.GS114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::27) To MN2PR12MB3485.namprd12.prod.outlook.com
 (2603:10b6:208:c9::22)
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
X-MS-TrafficTypeDiagnostic: MN2PR12MB3485:EE_|DS2PR12MB9712:EE_
X-MS-Office365-Filtering-Correlation-Id: d319ca8e-ff26-4cea-5a55-08df4f10f49e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|261021135927099003|261026121527099003|261028144727099003|10067099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	4xqrF2HAkfyL9JC0c58o/rifQOjjuHquHieIOmDSew3g5FP8j3RUu5eZn5MIpE/60k3uvFfeEli503kl4t74qxUqef1gTdFB/4BsFJwLe4x5SEQYaYKX6s3imsTKGgXNb9dNzo9+qZA3ySNpl6S6GtPsS0t13KdH5leUaljI8YBbo4sJUnQEKzdJ2fI57wOpam7EYMs9QzjPwM1i2dgf5T1QbPW5Z+V/Lcdvpjsln+0iin42MpMkYrVCiZkwY7th7lo2ggkFCfnWasff0nlTiKG4PAYF2y0H1tBcgcAwzFvQalf3xHPLN5JM2tkiQACWYjDUvfj5s3snnOohNfJnzx5gPzVedMqdJk5gZd00bsrWOxXbvtpeAaan0j0TE6CNoj6wmjM6ulhIXJuC7Zzy8TCwiU8YSzObuuRPvM3OJQJvHiB3pmxf1X/EP1rE3ldk3x7dX2QR8oCzLMHWWazAXPOxbXWVdJ6Q85E3OjR2YqbiORJR0nDEMQqAFkOa4eHwzicgs86Wtvm4G1fRHcsJaUXj/RdYFdghKd1ba/ZLOhW8kT1jwOCltCgotAwgN/AEBlErhlfG6HAwYL48XCUS0yd05wp1MuIM4PKsaq+isZQXYgiPaJGfyEcrHFfTLNz7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB3485.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(261021135927099003)(261026121527099003)(261028144727099003)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cTVzVEltTGhKNXBiK0JkMjRHak8wOHFRV2d5N2xpb3hGayt6MVZPRVM3Y1Z0?=
 =?utf-8?B?bmp1NzFtb3psdm8xWlhDck5IUjUrSHJyajY0WW1teFdxbDg2VVhYZlBtSUJh?=
 =?utf-8?B?dytYbVVZcWl2ZnpJbHVsNER3WldWRGpHanJjNkpxaUY0bTByOUt1UFRFQUFh?=
 =?utf-8?B?bk5ld21JZG5UeW8rMHJ2eXMzQVEzUHEyOGtDT0hIaHRRR1JFYjVwQ3gzbjR0?=
 =?utf-8?B?Yi9FQm9nSnVBc0ZqSVI2ZklNRUFuNTE2Q3lySS84MUcrWTAxWWhFTXRGWFhI?=
 =?utf-8?B?NUUySVExUGwweXpGM2dkR2EzTlNXVkxJRGZYZ1Q1RGhhNXJwNTN4bTZ5UFVN?=
 =?utf-8?B?RWdNZ002eGw5K0tZbmFJRmw3M2pBRWVyT3l1dlNyMVF3UERXYXZlQkpNVFpo?=
 =?utf-8?B?RFBlK3NuSlVoWUpyTHg2UHVDb0VFMTYxTzI1OUlRWjl0RW9PU2NuKytmalhm?=
 =?utf-8?B?QVdoSEErRi9hMFpKczlQSlNZVDhoYnowUFlnNi9aVmduTzErdXZ4VVZjODJD?=
 =?utf-8?B?S1ovT29TTS9KRlJCeGlkYytmd1RjMUtiYkZXN3ZmVUI4bWhHTGp2VXFBOUN2?=
 =?utf-8?B?MmR4UUlvcHpENzRTUVdFUENtcFoxbGdpeDVUWkZ2WGdzWmcreVg3ckVYVXJW?=
 =?utf-8?B?NDRlY2VmTXhRUnBNd0Z6ZGxLNlR4WVpjbFJrSC9kYmZ1WWZLNkFWbkNYalRn?=
 =?utf-8?B?RWZwZ0IvSHNKbk9ZMk11NkRXaHliQXFDMFROWWU4UWtzdHplUGtlakJxblNs?=
 =?utf-8?B?eUpuK2pRV3VwOGpuZWhFdkFlK1RJU3NobnpmdmpUMFVTSlZFYVZReXR1Tkkw?=
 =?utf-8?B?dkJCME5nbTZBZlZXUUlSdVB6RHZhb2Y1N0lhTTJKU2lCRjZKU1FoUmpYZExy?=
 =?utf-8?B?eU9BVUJtcE5qVWYraXRzZmdFM3k0bTROL1NNZVo0Sk9HdHhqS3Z1dS9mdWlo?=
 =?utf-8?B?MDZCakhhSlJWdXJNTnlMR25mTExmenp3bjRHMkFMVVgrbmZyaXBFY2R3MllO?=
 =?utf-8?B?QU9mSzE3bEx0SURXdkpCa1gvNnU5cWtoUlo4NmVycDBZVUtpNzJPWERwRkRX?=
 =?utf-8?B?a1lOQ0JveXF5NHd0ZEk4bWZJL1hIWFlMOXA5bTNVOUJ3MGVMRjlSbngreUhQ?=
 =?utf-8?B?MWppUjBpYVF2OG9JN2w1dWdDanpDNWRSeFlOQ2N1d2NUYWM1T2RtVCtPWDZo?=
 =?utf-8?B?TWo4akMrWFNvb3gzcW1zU0lHampNZnRzY005aFkzUG04WGFpdHM0bXZVWmdo?=
 =?utf-8?B?VGlLdnVjdlllUjJRbzFXcFpuRFBya1Fxci9mdWdaWGx5RmZUWDZkT2tpMkZG?=
 =?utf-8?B?UmQyQ0Fhb3NKL3JsQVlBejBNMXJiNGE3di9UTXA0TVd0dllwcXh6MTd3Yko0?=
 =?utf-8?B?VTRCZ1AwbTVnQXlzTHBDQ0NIbytIRVE0VjQzeUZRRDArWGJ4aWo0OHNwN2FH?=
 =?utf-8?B?cWFXRjJ6bkROZnA1aFlObzlXaHZQdGZjQkNYeE9tdEw1a0lJczdTZEl3SzB6?=
 =?utf-8?B?dkJjQXQyYWd1TGRTWDVWRUZhRjUyc01aMk1FR3lGdUsxWFc0UWtWMEJmbEU1?=
 =?utf-8?B?L2JhSHoxbk5NbUVCZ0lYQVpsbU5NZUt6RWdTcFdJM0I4SkVTNkJOSHZmSGp2?=
 =?utf-8?B?WkVxMWd6cDZRb0lPZmJ3Z0Q0UnhjRWlOMGVIbG0vbW1yUjhFdnlBM3EvL0U2?=
 =?utf-8?B?Slp6MzNjdFBOUFhjSGVpRHZUY3ZYenE5OWlnT0NHajR2YzZVckovVURiSFND?=
 =?utf-8?B?dEpzOFhtZ0h2eVM4MGtIYS90elhDc082b0FuYzFTWkJtRzljT1dIUEdVR0hD?=
 =?utf-8?B?SlpWMm02eXFCa3h6Nm1yNzhnN1Fza0JZWFN6Z1B1WnN5ZHJ1a2lDTU9pSkd5?=
 =?utf-8?B?bGs0QU5LcURXWHQwcW01aU1ON1JwYWQvaEs1ZXJPRXV3Y0NWdGtRT3F4T0JM?=
 =?utf-8?B?bzJFcmpVVVp2Ykh2eVNvOHg5OGY5KytlN0pLWHlIQlhrenBlc3ZMM2gxVlFj?=
 =?utf-8?B?L3JHcWVnYzcwUVVIQXhhQytoajhNMGp3QUFESHRHSXViRExKVEtlb1VQUFZt?=
 =?utf-8?B?azg3aU5XczFpemUxcmhiREhtc1FDSTFXQ0I1T2hMbjJjZnkvQTZ1MXNINi9n?=
 =?utf-8?B?ak5XdnlXbXl5dXYyTWZSNDArS0xvcytmTFRZUnB2Qm1SNGxmS3BwNTlvb2Jn?=
 =?utf-8?B?ZUVvNFlKN3ArRXdCNE43aWl6UXpFVFNmRlBZeE5kYm5hZzlaK3NGeUprQlRG?=
 =?utf-8?B?QkowMTNMemNrbTZHMFdMMTA1N3g4NVZuaXRyY0RvTzJsdmJML09wVHFXMkxP?=
 =?utf-8?B?TDZ6cEpvUjJaNzArYndncUFIUk8xSEh1dlVVQ2FHSW85ZWZwMUxzUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d319ca8e-ff26-4cea-5a55-08df4f10f49e
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB3485.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:37:15.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+FBNjZOh4ervk87h5HmMCXA8/yoGBZJOzaN+2f/PAcTowuzAHJLwMBAtqRfQ0fqHeIOGhiY/qZiQLB/vZ+URw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9712



On 11/30/2026 8:28 AM, Jason Gunthorpe wrote:
> 
> I think we should revert f3085f053e5e6 from the RDMA tree??

Sorry about this. The conflict was mentioned in the net-next series'
cover letter, but I should have raised it in the rdma thread as well:
https://lore.kernel.org/netdev/20261119-b4-ionic-cmd-timeout-v3-0-2cdb8fca15fd@amd.com/

On mainline the RDMA commit is redundant: 54b7ae13fea9 ("RDMA/ionic:
Use the ionic command timeout for the admin queue") in net-next removes
IONIC_ADMIN_TIMEOUT and already defaults the admin queue watchdog to 5
seconds. Mark's resolution, taking the net-next version, is the right
one.

Reverting f3085f053e5e6 from for-next is fine with me. Its only use
is the Fixes: tag for stable kernels; if it is reverted, I can send
the 2 to 5 second change to stable directly once the net-next series
is in mainline. If you keep it, Mark's resolution is all that is
needed.

Thanks,
Nikhil
