Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476503;
	b=KvtZ9aAhuxoOwrDeJIyhVqErLnoWhYXdgjaVbUVh6N5cNkZO4hoVTXGkxU8m1jjwH7Ta
	 p9MjGeKAmn3PZtJ5vAdRlr9Bh5Oxt7j5HMijtYQeDCquQqa4Jfqtd0YV4o0t6bhWEK1IB
	 KtlQ9820VQbostaYqcrNVOp0ZpWn12pWX0zkzCjrLyPRLAMuHsFtMCmpk05j7W51ew4P3
	 pgGempyX96f3CCJ7oeIuzAGtAM0gJ5guZX8b8k9YlP26r5imHZ2+IcwxZVguA0517eH51
	 vGUtV2J5bAlPZHv7yJpXsItADF+BazDd5mHZ9ILyONQt+yHf8NN9W/0RUyCn90NiV0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476503;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=1MUhWyGsg77YMcHALRT0PHGr5DeS8qXjIhdIfKEdii8=;
	b=VaMUTfjcUc3BnVr0zjMcB2rm0eUhjivne0niQUrPhdmRmHnjgm6pVdrj6E6/nN6eDTzG
	 yhSmyBKfOQQwFWUw97oKu+OhniqDBUXrS5lSecT1gRlPG8KxW0ajvendLOPHng8gQmlEP
	 N5uafJTH5WDq/o0aVcNsoMfaw5w9Wvt7n7AmVobAaEgPzmAu735CkEeSv1eMu8yyacYlF
	 jY7cGhEYGHHPeRkVLLHiN+VHE6rOf633tSkrSp+ygQhOXSsROnPVtk7g0uKcx1z7y0JgL
	 p+7kagbbYAeTxMZG1i71AuRhd0daoBGXGJVJs3KJBQ2CKjNnwIZEFzL58ChqnhqRO3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=processmission.com;
	spf=pass smtp.mailfrom=processmission.com;
	dkim=pass header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=NFe5bDld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.75
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022075.outbound.protection.outlook.com [40.107.75.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EF606A31D;
	Thu, 17 Dec 2026 03:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=processmission.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=processmission.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=NFe5bDld
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fLOME5xcj76F7OVE8IrVCa6Zi+ccDu6FYp3vIkahwcOXAVm1GiinRFcF11na7WSkVy9eiDogRaYaEtYVH3ECCfti6T0gCix/wrY+cgZN94hxT8CX7YOzMF8Pewl98DCZ8y8MzyXBxVpOP4MrsTZnXalEa/1fNdWb/SKkXZUq46jYHwIvXzPrZSG3JnWLNI0xzPZU5mS0simokizkzEMZkL2eR6/Ja1vzneRYKm4cu06j9N5mA0wzW3JrNCftyunHVX95RE9rMVzxd8GAAa1WiPFlCnmEpxFKxdLDBaTIUjGDMWFTm8PaIOvOdlyzOOREz7YN+lFABPK1dbqre4nQWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1MUhWyGsg77YMcHALRT0PHGr5DeS8qXjIhdIfKEdii8=;
 b=iuTybuoD+q6VFmMHupK6evj+aH7j2jikaua9lP3cyWzWs1YljzvQOx0hRohqQ148rIo4Nth5zPYgXVzyus1TkI/9W6lIsFWPD5eTRL3Mzf7V64Nd78ty2oEqxFsSjiX34hBtPD6ahSvPCH0jhJNrwQmK8pcrHL1DsQfcSfS7jOdL0kFa6xF2fXDyndsCpg4ANWvEYEf/yYH4aDOrtVd9Nh6y9tU4bb/jtUf0/FBIIioN82EtWWuI6tpzC50qxKG2khR6O+kYhRKIATlr80G20ZMHetc7GJVZI2dyJ7yrE7qJXGpDWMG62kkG4uISPtplo2VVcsE4YMaX3VW+HoYhkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1MUhWyGsg77YMcHALRT0PHGr5DeS8qXjIhdIfKEdii8=;
 b=NFe5bDldibOk4rGNKEzICKsbuTcg+4wznyOSnonEJ4XtpQozsEc+4ois8faVlCF0+N7acv4y/DW77GZUjmtl38yjdKYuWNWP4maainyI2UWC3+PfSg0e3la2BVq+ag9mcR1YLC2QErtQdGo46yKAZY93muqTmEHN+YAidHQ4ALFW/ceu9cA0fZqeguMIAgua8cAmUaZIo+xTn6w6fRc4GNsReBgaH+ErjvMPzfw+c5aHTy/GMRQHa2dBkMlUtclsi4h5F3A+0bEblVYlftS0TbQJ9X2nJWreRimyKWeYJXjAlm2D6RUkejlmkEYzgqEqpfqWw9yYWDHuTXNlS3FFZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEZPR02MB6634.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 03:01:38 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:01:38 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: Chao Liu <chao.liu@processmission.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] docs/zh_CN: translate bpf/prog_lsm.rst
Date: Thu, 17 Dec 2026 11:01:21 +0800
Message-ID: <20261217030122.98123-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <tencent_6DD8E6BEBB0EC2220B07C1C47A0621961F05@qq.com>
References:
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8P222CA0015.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::19) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEZPR02MB6634:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38681048-dc53-4c56-9cae-930ced909055
request-id: f59e195a-d1fa-4754-8532-08df5bea1160
X-MS-Office365-Filtering-Correlation-Id: f59e195a-d1fa-4754-8532-08df5bea1160
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|261026121527099003|260925021911599003|260925022911599003|260925021311599003|10067099003|6133799003|18002099003|22082099003|56012099006|261009223027099003|261026140227099003|261022113327099003|261102123227099003|261028144727099003|261026130827099003|261022075727099003|261022105027099003|261022115727099003|261021121427099003|261021130227099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	BTg7A+SQCwUxP0ZU6cdLVKI5EwCtn0/AGtdC16I4EtIblL69qdfmxGVnQ7yXa51OsotE3UvGBcNlChxi5AV9W1alCf4S0FYXwlHZqM6bWtwOir6d0x8M+5ZEnzCPym06SAeoHQ2PlXYxOl5qW7rybakrxKr0NS18mUv0sMCrJjl9K+u2EfLmjPL0e2EbYuDhUDodni+fOWaJe++guj76NDM6eFAp/3Wg4CYdxGrh7e2euICT6OW5KaOjcNIMIKj7qTeS5BvJZ0IghoKTItaBaMggtzvzXr2eFB6IqYzhhR7s3C5e80tAQfjpNSqJGd/d20aTQjrGnj16RAiurMdBBdNelpfJ5UpOZ2k2Jw0GJb/TBs2Z4uWAlxrGesMnti34/KwG14XSgFPiBVn8Dg89mjuQaKTHbXHi4rS9ycPN5nzoKXEpqDFKce0COq15FyusqjYGRCI38DyaOkl+zow5DH5fbFpgtAZsGx1q2rC1PxjkAiF6KVSmVHLT+VimjTToQH5fbmajjiV+EgdIrUFQNF7GyweQkWMsbOd2m7y6/L6hhGBwK3qAN51vSD23O0e3Z+gEYO0PBE2Sy77kQMsIdASfQhAIku9U9T3C8mHC0DE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261026121527099003)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(6133799003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261026140227099003)(261022113327099003)(261102123227099003)(261028144727099003)(261026130827099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHJkbTR3R1ZLUnJNTUt2VWhhOUFSSU50K1lKTFBPNWxlb0ZiRmw1d3NHMTFF?=
 =?utf-8?B?M2FJdzNObXVwNkcvSmU5Q1VCVkRJQXB5dUJ4a01CTExXaGFaaG5LZkdLZnBo?=
 =?utf-8?B?ZTZJTGc2OHpDWnVUcUhUbEdVcjhENEVGVHRNTytzbDNlZCsrczMzMjhpSHFr?=
 =?utf-8?B?ckJOWm9IUE01RlNnZXkrNEhvVis5NUJKdGoxeGkvNVNnVHhGSWx3eDhPcjVU?=
 =?utf-8?B?VGNKMkR1cy8wbFFNQ0gyeFF6cEVMOUE1R2JCOVU2Sk1vRCtYaG4zNktKZHlv?=
 =?utf-8?B?Njg0dmlmSlBuM3RmcnBjaGJ4aWhwWDRUNHk5ZFArVUthblpRZEt3a2srSGdZ?=
 =?utf-8?B?dWVMNGo3aitodTk3b05ndUcyYUp6Rjc4RDdFZ0JJSk5JNGpnMVRhckJmRExH?=
 =?utf-8?B?WFpHK3gwdVJETWMxbTJlcjZXZFBGSVVicEJNMXJqWWIwZzJacDlubld4dklV?=
 =?utf-8?B?WTdmUDM3dVRYUWxVTEk4SXlqU3FmZFBiVVFIa0RkeUhIMXpsU3hCREh1UWpl?=
 =?utf-8?B?aWhnajdtM3VUQ29WY0xwR0w2bGdIRTRXNzJsNUhKUCtGbGRtVmRzcklyODZ2?=
 =?utf-8?B?b01QcGtMWDVPakdKS0IwV2VEb3lDN1U0cWMwKytScmMzTzVUcWNzS0lTRkZT?=
 =?utf-8?B?a3dQUXo4YWVEQkJKYzdBOFZYd2liNnUvbTNpWmxjb05BZk1jMUt5TWlVL2c0?=
 =?utf-8?B?VkNaVXljTy9ZMzJwTnZ5bDFFTHJhTjdyMXNqdWFOQy9nMlpuM3d4UFkyK2t6?=
 =?utf-8?B?K0U2R1ZoOFdETmt3V0xyMk02bnV5TFJHK3l1aTluRHEwYkdyVFM4WTR3TFVo?=
 =?utf-8?B?TXV3elBQSUhxV00xQ3lzTzJOVjdIM0x4RGc4OEV0SDFZK0N0TVZGeVM5TGcz?=
 =?utf-8?B?TXRRcmhZNTJkRVBqQUlwSHMzSE1ZU1BTRkZsN29DcG14cXphT0Q5dHFVK3Ri?=
 =?utf-8?B?c1lCVEp4c29VRmFhQlBsdVVXUkpSZWplRWwvSjl3ckhUdEpYT0NNRStJcFpy?=
 =?utf-8?B?Q0VOcnA3anBZSWpJNHN1WDVIRHBWODdjdlVMWSs5RDg3U0dsQit4WFY2NERp?=
 =?utf-8?B?Mk9SaXFZZnowak80SjZ1NHVFbk9PUjU4YTRaaGN3VGhraEVwak9rTDlxcGJp?=
 =?utf-8?B?cEFKK0pjU1B3Qmk5V2gxdDlyazUwWDJrMVJWQy92dEVZZG1oeDU3OHFVOHRp?=
 =?utf-8?B?ZDEva2VhV25sRHJVc0ltWUYrTCt5S252RFpHeEhUNUpvYVpQRW1ldndBK2hi?=
 =?utf-8?B?aDdsd3VFc0R2cHNDQUI1S0NhbXYrNlhNUGpyc05vKzY0dzZJeFNRWnJUZWho?=
 =?utf-8?B?SEpRWFZkY1NqUGpPSW5UNkdQa3JGbnNYdUN0MEsrNnJTQjR5Um96M3pxTWNC?=
 =?utf-8?B?QmU0ai9FZk5ZUkZXMkpEQTA5bTNyYnk5eGFFZFFWT3lpODdTand5RE1vTWhi?=
 =?utf-8?B?UUJZSk9NZW8zRHpiT3h2MEFPZkM1TjdMdHU0Y3lveWZCSXNUT0xRNXNNNzZM?=
 =?utf-8?B?VXR4S2R6c2kremVnNkk1WW5sRUZlMTI4ZC9KMW5WRm4vU2pQNjQrTWFCZlBJ?=
 =?utf-8?B?THJ2NkdTcFVEZ0J1VDN5MGNSb3Y1K2dRVk9neGszR1dyTFlkeGtXVDlpRHo2?=
 =?utf-8?B?eXdLUjQ1b0pENkY5N0tvbEwwdTBKM3ZzUmVWMkVQWTVXUmpTRHJQQU9JK2Iv?=
 =?utf-8?B?a3BzTk5sVEZJbWRCTkcyalVkdGVUNG9KN09Eczk5Y3c0VmVWRVhHWjNkU2p2?=
 =?utf-8?B?MHZCdGdIMVhPSmw0d0FjK3FDOGNURDZ5WUloMTY4U2g1RzJaa2ZVQTAraWxN?=
 =?utf-8?B?WG44QXIxNU85cHJRbzNHOG44VURUbjY2RnVXWm93aDNrcE5DNWhTeW1XbDhy?=
 =?utf-8?B?bEhTbUFQSkVSdFVGTmQ0bXBOWFlBRjFaTTczSGZpeFdXaWM2NzZMWUtBT2tz?=
 =?utf-8?B?Y1p5UUtuRWljbFhlampYOTFicnNKTlBGblVkNFNhakpvOUlXWnpYTjM1YVVD?=
 =?utf-8?B?Y3liclFwbjVkUXlXRmhtSXJNYlFkWFlxRGZ0QkFBbkZGRHlBVE5iL2NDQVFi?=
 =?utf-8?B?VE1UMTFudUtNcVZnWDRyYkhrU1lQTXNJZTN2dy85cFFtV0ZCdkhHSURMT3dT?=
 =?utf-8?B?bUJvckVYTHUzcDlBR1pmcGFwL1RpWXB4UVBEVDJvUXZBRjd0NzNxeVordmlQ?=
 =?utf-8?B?NWhPOHg0V2dNd3ZSVDBpaHBPbFVFUExMOUlVWHZFM254bTBaV2dDbEZEM0cx?=
 =?utf-8?B?eG9rVnpoeUJBYUpHT1lTNFQxc0RRcWJ5UFZSM1hTNENhV1d0WXVSZ3k5L3Rw?=
 =?utf-8?B?VzFXT0tCQmgyNmNlYjJDT24randCOE5lZmRnT2dHMnJWejZhRjhiZkthT3Y0?=
 =?utf-8?Q?Ow+zHsdI2AneMjw0=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f59e195a-d1fa-4754-8532-08df5bea1160
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:01:38.3822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5lRU/vV9Cannnyb7/zOG8uRJxy7kSoSLq7K8TGCKdmLb1iNxYZZc7lqbIjm0FQ1Rroilpzvw5OTs59V9+sBrnP+vBpxJUVR0kB2vou/7sJs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB6634

On Wed, 16 Dec 2026 01:23:37 +0800 Ronghan Yu <dDostalker@foxmail.com> wrote:

> Translate Documentation/bpf/prog_lsm.rst into Simplified Chinese.
> Add the BPF and program type indexes so readers can reach the new
> page from the subsystem API documentation.
> 
> Translate through commit 6d2ed653185b
> ("lsm: move hook comments docs to security/security.c").
> 
> The author reviewed the draft. Codex helped format the documentation
> and check technical details. A partial Sphinx build was used to
> check the rendered pages.
> 
> Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
> ---
>  .../translations/zh_CN/bpf/index.rst          |  22 +++
>  .../translations/zh_CN/bpf/prog_lsm.rst       | 152 ++++++++++++++++++
>  .../translations/zh_CN/bpf/programs.rst       |  18 +++
>  .../translations/zh_CN/subsystem-apis.rst     |   2 +-
>  4 files changed, 193 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/bpf/index.rst
>  create mode 100644 Documentation/translations/zh_CN/bpf/prog_lsm.rst
>  create mode 100644 Documentation/translations/zh_CN/bpf/programs.rst
> 
> diff --git a/Documentation/translations/zh_CN/bpf/index.rst b/Documentation/translations/zh_CN/bpf/index.rst
> new file mode 100644
> index 000000000000..b1e38b703cfc
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/bpf/index.rst
> @@ -0,0 +1,22 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/bpf/index.rst
> +
> +========
> +BPF 文档
> +========

Please add the :翻译: field after :Original:, as documented in
Documentation/translations/zh_CN/how-to.rst:

     :翻译:

       Ronghan Yu <dDostalker@foxmail.com>
> +
> +本目录收录了 BPF（伯克利包过滤器）的相关文档，
> +重点介绍扩展 BPF（eBPF）。
> +
> +内核侧的 BPF 文档仍在完善中。Cilium 项目也维护着一份
> +`BPF 和 XDP 参考指南`_ ，其中深入介绍了 BPF 的架构。
> +
> +.. toctree::
> +   :maxdepth: 1
> +
> +   programs
> +

The original Documentation/bpf/index.rst also lists verifier,
libbpf/index, standardization/index, btf, faq, syscall_api, helpers,
kfuncs, cpumasks, fs_kfuncs, maps, bpf_prog_run, classic_vs_extended.rst,
bpf_iterators, bpf_licensing, signing, test_debug, clang-notes,
linux-notes, other and redirect.  Please keep these untranslated entries
in a TODOList section like other zh_CN index pages do.

> +.. _BPF 和 XDP 参考指南:
> +   https://docs.cilium.io/en/latest/bpf/
> diff --git a/Documentation/translations/zh_CN/bpf/prog_lsm.rst b/Documentation/translations/zh_CN/bpf/prog_lsm.rst
> new file mode 100644
> index 000000000000..f58d0b1162f8
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/bpf/prog_lsm.rst
> @@ -0,0 +1,152 @@
> +.. SPDX-License-Identifier: GPL-2.0+
> +.. Copyright (C) 2020 Google LLC.
> +
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/bpf/prog_lsm.rst
> +
> +============
> +LSM BPF 程序
> +============
> +
Please add the :翻译: field after :Original:.

> +特权用户可以用这类 eBPF 程序在运行时对 Linux 安全模块
> +（LSM）的钩子进行插桩，以实施系统级强制访问控制（MAC）
> +和审计策略。
> +
> +结构
> +----
> +
> +本例中的 eBPF 程序可以挂载到 LSM 钩子
> +``file_mprotect`` 上。该钩子的原型如下：
> +
> +.. c:namespace-push:: zh_CN
> +
> +.. c:function:: int file_mprotect(struct vm_area_struct *vma, unsigned long reqprot, unsigned long prot);
> +
> +.. c:namespace-pop::
> +
> +其他可插桩的 LSM 钩子见 ``security/security.c`` 。
> +
> +借助 :doc:`BTF </bpf/btf>` ，挂载后的 eBPF 程序
> +无需包含内核头文件即可访问自身的上下文信息。只需在程序中
> +声明相应的结构体，并列出需要访问的字段。
> +
> +.. code-block:: c
> +
> +	struct mm_struct {
> +		unsigned long start_brk, brk, start_stack;
> +	} __attribute__((preserve_access_index));
> +
> +	struct vm_area_struct {
> +		unsigned long start_brk, brk, start_stack;
> +		unsigned long vm_start, vm_end;
> +		struct mm_struct *vm_mm;
> +	} __attribute__((preserve_access_index));
> +
> +.. note:: 字段的声明顺序无关紧要。
> +
> +如果在构建时能获取 BTF 信息，还可以用以下命令生成
> +``vmlinux.h`` ，进一步简化上述步骤：
> +
> +.. code-block:: console
> +
> +	# bpftool btf dump file <path-to-btf-vmlinux> format c > vmlinux.h
> +
> +.. note:: 如果构建环境与 BPF 程序的部署环境相同，
> +          可将 ``path-to-btf-vmlinux`` 替换为
> +          ``/sys/kernel/btf/vmlinux`` 。
> +
> +在 BPF 程序中包含 ``vmlinux.h`` 后，
> +就无需自行定义这些类型。
> +
> +使用 `tools/lib/bpf/bpf_tracing.h`_
> +中定义的 ``BPF_PROG`` 宏声明 eBPF 程序。在本例中：
> +
> +* ``"lsm/file_mprotect"`` 指定程序必须挂载到
> +  哪个 LSM 钩子。
> +* ``mprotect_audit`` 是 eBPF 程序的名称。
> +
> +.. code-block:: c
> +
> +	SEC("lsm/file_mprotect")
> +	int BPF_PROG(mprotect_audit, struct vm_area_struct *vma,
> +		     unsigned long reqprot, unsigned long prot, int ret)
> +	{
> +		/* ret is the return value from the previous BPF program
> +		 * or 0 if it's the first hook.
> +		 */
> +		if (ret != 0)
> +			return ret;
> +
> +		int is_heap;
> +
> +		is_heap = (vma->vm_start >= vma->vm_mm->start_brk &&
> +			   vma->vm_end <= vma->vm_mm->brk);
> +
> +		/* Return an -EPERM or write information to the perf events buffer
> +		 * for auditing
> +		 */
> +		if (is_heap)
> +			return -EPERM;
> +	}
> +
> +``__attribute__((preserve_access_index))``
> +是 Clang 的一项特性，允许 BPF 验证器在运行时根据
> +:doc:`BTF </bpf/btf>` 信息更新字段的访问偏移量。
> +BPF 验证器还会利用类型信息，检查 eBPF 程序对各种
> +类型的访问是否合法。
> +
> +加载
> +----
> +
> +通过 :manpage:`bpf(2)` 系统调用的
> +``BPF_PROG_LOAD`` 操作加载 eBPF 程序：
> +
> +.. code-block:: c
> +
> +	struct bpf_object *obj;
> +
> +	obj = bpf_object__open("./my_prog.o");
> +	bpf_object__load(obj);
> +
> +使用 ``bpftool`` 生成的骨架头文件可以简化加载过程：
> +
> +.. code-block:: console
> +
> +	# bpftool gen skeleton my_prog.o > my_prog.skel.h
> +
> +包含 ``my_prog.skel.h`` 后，调用自动生成的辅助函数
> +``my_prog__open_and_load`` 即可加载程序。
> +
> +挂载到 LSM 钩子
> +---------------
> +
> +可以通过 :manpage:`bpf(2)` 系统调用的
> +``BPF_RAW_TRACEPOINT_OPEN`` 操作将 eBPF 程序
> +挂载到 LSM 钩子上。更简单的做法是使用 libbpf
> +提供的辅助函数
> +``bpf_program__attach_lsm`` 。
> +
> +调用 ``bpf_link__destroy`` *销毁*
> +``bpf_program__attach_lsm`` 返回的
> +``link`` ，即可解除程序与 LSM 钩子之间的挂载关系。
> +
> +也可以使用 ``my_prog.skel.h`` 中自动生成的辅助函数：
> +用 ``my_prog__attach`` 挂载程序，
> +用 ``my_prog__destroy`` 清理资源。
> +
> +示例
> +----
> +
> +eBPF 示例程序见
> +`tools/testing/selftests/bpf/progs/lsm.c`_ ，
> +对应的用户空间代码见
> +`tools/testing/selftests/bpf/prog_tests/test_lsm.c`_ 。
> +
> +.. Links
> +.. _tools/lib/bpf/bpf_tracing.h:
> +   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/lib/bpf/bpf_tracing.h
> +.. _tools/testing/selftests/bpf/progs/lsm.c:
> +   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/testing/selftests/bpf/progs/lsm.c
> +.. _tools/testing/selftests/bpf/prog_tests/test_lsm.c:
> +   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/testing/selftests/bpf/prog_tests/test_lsm.c
> diff --git a/Documentation/translations/zh_CN/bpf/programs.rst b/Documentation/translations/zh_CN/bpf/programs.rst
> new file mode 100644
> index 000000000000..f15523974746
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/bpf/programs.rst
> @@ -0,0 +1,18 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/bpf/programs.rst
> +
> +========
> +程序类型
> +========
> +
Please add the :翻译: field after :Original:.

Please also run a full "make cleandocs && make htmldocs" instead of a
partial build and confirm there are no new warnings or errors.


Thanks,
Chao

> +.. toctree::
> +   :maxdepth: 1
> +   :glob:
> +
> +   prog_*
> +
> +所有程序类型的列表见 :ref:`libbpf` 文档中的
> +:ref:`程序类型与 ELF 节
> +<program_types_and_elf>`。
> diff --git a/Documentation/translations/zh_CN/subsystem-apis.rst b/Documentation/translations/zh_CN/subsystem-apis.rst
> index 62680243e799..4f5146b6a298 100644
> --- a/Documentation/translations/zh_CN/subsystem-apis.rst
> +++ b/Documentation/translations/zh_CN/subsystem-apis.rst
> @@ -87,6 +87,7 @@ TODOList:
>     PCI/index
>     peci/index
>     usb/index
> +   bpf/index
>  
>  TODOList:
>  
> @@ -100,6 +101,5 @@ TODOList:
>  * hwmon/index
>  * accel/index
>  * crypto/index
> -* bpf/index
>  * misc-devices/index
>  * wmi/index
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
