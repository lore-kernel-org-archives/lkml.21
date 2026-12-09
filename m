Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825782;
	b=BeY/g6s39xNBAxc8m37Mm8w+wPs7EIkz3I1CIjHwRmdEd92+NRcaynroCLWkA7t8MSoI
	 jWpQGdF1b/BxT5SpXaypev5+a/8tNLK/chP2beMZwpa2qEWw65PWB8PcFYHcGvYwioNp6
	 rtYPzIpWgd1nWKuiH4KwI+ZKoSQ/HDhrD5hNrYa+ZaxSjbCBoWZUWds2zVnxTG2NzbPIF
	 mD03To/l07R2txhJEk/WNAG/8FTg+btHUcuJYwLDVTn6osiacUGX02AVBpp/q3Z+5kVuM
	 NMa807RbDJW9JSNCCPZez0BFgKKl3+QPIFZGuFtqVF32u+q6YXxWkVoe3XUInWMDp8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825782;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=DWlw8VeaUnwJB3YFiqoEyEbTSHMglZi7fa9PE7dVxdw=;
	b=maaC+7ru23Z9ixuV4LjYElNE4ro8hOA0k5pN8bYN5eUUS8DwHtQHI3rGr0+VH/lbYLDU
	 X6+VinSvf2l3DmlZNlAlrjCQtRdkxaTOJc/2fFrVfw5c3q/FHIHrbQ/+FdrFBN0FVFqgy
	 BueRKzk9ahIB48rx+2YVpgiGkVUjs3Dzwo1k19fucoU/u4HenoGxrI88eOPuRB0Jw+G/w
	 HWNtPaiG4yIzcC6VJDBYkrmGOGpOvEpYlrQvAQVHsSvfk0jpBg9ByiFyjZubOCUi7hf1p
	 Dl/iCXelk2ZzpaZ1uhle4NMOKhzVjjhdi/hoZrS6ESBpSPQ1KOle39ScPDksRqJxAQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=W1k9onoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.85
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020085.outbound.protection.outlook.com [52.101.189.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D3C606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=W1k9onoS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wWJVsRMqD60O+oFEnpLwjng53QuOARhpAqls7GZqoAy1MqcMBmv9EwQAdJudlwZLk8O7059u4NNWLLissFMSPOxAh4lHSGU6JoALRvnjz1DhI/cQW2t4bwqWOsWEnBcTfVjnSsDk8kQ2slSfLLT7Af0FBGyWpnE3oaabiPEPFM3ldCna6f4mCt+8mUTo3sM0v2Bmv8SD8WY8d9XuCepRv08GVHdl4ggw/h1AKmUVhnHjwpf/K+z7Ee9+j0j04g/YKpfuhfzCld3KDMmINIyhEOm2vV0Ae7eWBaYwfnzSBAJxzqZHmBfrq/AdnDIyWZYdWi85sI6YwaV0eBuobp6tVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DWlw8VeaUnwJB3YFiqoEyEbTSHMglZi7fa9PE7dVxdw=;
 b=CLauJmpzEHk9CYs0DW74sujUV4/IxDjiv0InLDvtyZyyXaaSejjr0Ven/dea9ODfZeq9LMHe6eN8PN6RTaERGmfFlO1kDo5/DkByR/umPuTFKOg1iU0ThIZjXDN+S38FvBm051hjB3gvi4UNMYH7jY9+6L6ZBd48WiQREmSFbnfYNma6697OUtUyX2WtZGHNOYGdjYUicfOwQeqdWpj92JMhlzhrU8QpaBgmbfnES1ytSOYPB9IzuJowGXFqEfpVZfqSbZXZQBMpH5tEcz9BgPKlaD/gH9ytAmEVwfos6lv0RMudfs0SBF+fUtuex/8v/0zwMPuaSSU7PL5LOAhsEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DWlw8VeaUnwJB3YFiqoEyEbTSHMglZi7fa9PE7dVxdw=;
 b=W1k9onoSVLkKUk1wcCw8Yhis/3BklGCQyRrwPzZMWHQGxT90ocft0nrj+UYWwR7prCekDr3D+Z2179xwGSRPDARSbYGp1mTPqtN4ovoKQduOmAsANOm6mTvNzq0twgFUfLeq1242pyuxGJilffHS/Y051Jtr+/UcXE5DO0m54mg87ujJtMQiJCi3E9Em9OK52GkFTOSl+lWg7TFd9Q3R6BfJJaauiMLXqdIYPI/H3WDgo/3bKsdLObSFShdlqVAaMN/C42Qpm/FVQVNcBeIJLFywSyxB6k4W6PFcpUtEjeqKbo3EALKOYKFrVxKmCNbP55B6BjT1FnjS29a9P9qFGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT1PR01MB8313.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:c0::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:16:18 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:16:17 +0000
Message-ID: <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
Date: Wed, 9 Dec 2026 09:16:16 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the donor
 stops donating
To: Peter Zijlstra <peterz@infradead.org>, John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Valentin Schneider <vschneid@redhat.com>,
 Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>,
 Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>,
 Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>,
 hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 "zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>,
 "Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
 <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0275.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::26) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT1PR01MB8313:EE_
X-MS-Office365-Filtering-Correlation-Id: 5392ffe4-0778-4aca-4e03-08df55fefdba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|22082099003|18002099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	EEZoRyhtwWoauAEhvwJkxypI1TcUErGpbnp8bZ9qAjh6BVxwl2/sdXAqBhJGbNdYsY4TYO+2I4EJzcJzKSLrRnQScMk7j9Mcfi8GoVejT6+JbPodC51acgQ0eT2kAFfQ1LChYnro2dUcVpuh3ts+maPxKq5bYwMBmYIYU32G8iJpXMQztz3HRdztKsADrCbN3Yf2mGttqNZBpd/Ok3Tggk74e0TZQQ9LUlfhKJgIm0UPw562IyhgQSBbftsVOun823b8y3oz3zv/0IHOV2lHsPwwoGUxt6ku04Ysr+jvCnFGw+Y0UyJIGH8T77JHtSFC+5hKqAMIb01jXDfzCIlAcm7V7pmimzBi3/gv9WC9bHqpS80LEqOm1rvjC7qnWAs2Di17/nKOdeTB/OsYpsro9qcvktlQfu64UhVThr2QftVRVq/4xF+nc3OmHg6hOMwnqQB6YUdM8pLHxV6/ifGuhZUtaMlMdK1dLTOJs3Um5+LPfJpSpL3RnFhF/YF5AezdkKoIuyDHasxG46UVeZa89+gM5WCy4miAZD+mRlhbPR6TXb6ISLyx3tLvLZvaYGOo9vmEiIMc2xmb0u85967VSAcIVrxMezsMrHEvQJzDvQk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(22082099003)(18002099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RElnSlh3NjczMVkrT21YTk1KYVdyV1Q1N0NLUDFpdTNrdVBQL0l2YmZKSm5E?=
 =?utf-8?B?MlEvVGtLOHh0cHFsV2V5UGdxZEhhZXlpd0pjZXZwOHVLTkx6R2pVYmdqZUxz?=
 =?utf-8?B?ME1sdU9YQTZhUG0zVEppYUxzVUkyYTFONXN3aWgzN1pCby9Gc3J2SGR3VDhG?=
 =?utf-8?B?Y2ZjZjdPQytmeFM1cmkvSFgxS2RvSjlJdllRNnRRSzBYT3pKcUdlRGZFTE5z?=
 =?utf-8?B?UDhWTlVFakhmSFVaOUprdGtWQ3pQWjBvVkc1dmp2SUJnZlVkZkowZkVEcWhm?=
 =?utf-8?B?aWRjWFdBUnY1WXM2bjEzanliQzFvRkRXWjY2QlRsZjY0aGRBNDFkQUg1UEFU?=
 =?utf-8?B?N3M4dTlmdXdJRUo0eUlNazVHQXZ2bmlFd25KQVF4TEoyUlhQaGdvMW1NdHhk?=
 =?utf-8?B?aW9Lc2JOeGhicTN0L1FYVkpoRVFqZnpCWitMbkdRS1NVTzRsK2YyeEFoU2l1?=
 =?utf-8?B?bHdDSG9Pcm5Ld2F6R3NsM0ZzN3NQSFgrMEFiRzFNOGdyaWRtS2xoYlpMTDA4?=
 =?utf-8?B?ancvTzFvVnJ1M2tZTlpMSi9tbnNzVVRpblg2M1E0TTdFRmZ1MGl2Mnp1WUtU?=
 =?utf-8?B?b1oyNXVlUHFqL0Q2TEsweVh2UG5HQ1Z1bEwwY0QxWCtZOGpQQ3dDS0xJVGg3?=
 =?utf-8?B?NFdRZUZ1cno2NVBCa05EQlpaUnlxZk56UkwvSVJmaWlydDdiV3dQMzh3c1Y5?=
 =?utf-8?B?QVNBK1NjZDNkZjNJM2RDbGFDa0FwYTJXZ1NrdUdhUHZUL1gyQnNySkZmMWZx?=
 =?utf-8?B?eDhpa1lITjBBMnpvellBb1c3VCtzU2t2bVo2dnVhSi9aTndiUUgyb0FUZEhG?=
 =?utf-8?B?TXgyTTViTmZnejV0ZmRsZVBiMmx4VUtVVm1iZTF5Y2YzOU9UelZDK2dURGE3?=
 =?utf-8?B?Q1I4R2o1SnlxYlNjTDd1eUczcW1xeGZXRGZ6TTIyYU10Q2NCcHEvK2tJVUZB?=
 =?utf-8?B?TTJZK25sektraHdYVThTUnIvOEl4aTk5N3UzM3c1OEEydlU3K0tBeHcrcDU4?=
 =?utf-8?B?Z2ZUeFplMlJPWmxEOXVUR3BxVUduWVlXN1VnMDdGVENpTVphTXQ3dThXT2g5?=
 =?utf-8?B?clBGdkRQUHBYSm1GMHhNcTFnclZ4dlZDWm1ZZFpkVlJxcWxKYVoyaWg0N2l6?=
 =?utf-8?B?WGo3d0Q5RWNqMWsweWYyaWNGY0VwdnpXL2x2c2NtS0ZEcmZQWExLaWVSOTJU?=
 =?utf-8?B?QkZYTmlOM0dDT0NSWmo2T3Z5bFFoVCtrdnlta3RSQVdXemxJek1KQ0I1YnJj?=
 =?utf-8?B?dmE4QTY2RFB3N09JaGpyVDZKNEtvVm5SejZmUm9GNmdUYXRHdDdaYmFnM0VQ?=
 =?utf-8?B?OEZscC9GZWJtblY5NklHcmNPK3JIZDdOTDVuVkx2MDAvZndCdUlVcis3NEdD?=
 =?utf-8?B?eWZkK3RIeGkwZWo2VFNPWUF2ZHlyMVNmak5zUlpicUMyN3RCMjRjVWg1Z1pP?=
 =?utf-8?B?THB1WXBoOTdnVEdJN0Y1RGFrWXdCclc2ZGJTR012SDlpM0d1TWorMDQzTkNU?=
 =?utf-8?B?eE9WUUtXNTI2cFJSM2NuLzFhVHdXMU9RN3UzL0JZbFNBME5TM20ydHpaY1Ix?=
 =?utf-8?B?ZlZHdm5XdU8veU1hd3JGbmtORi9iMDU2a3R1Z0ZINnBhWEJJQlYwdzFpTHk1?=
 =?utf-8?B?bDBFeEhMZUdka3hIdEt4SlZTbEREc2dDd05LenBQMU1hQlZqNHEvbTIvRGYv?=
 =?utf-8?B?NU5YbDRmSm9JSUJzM2lGcWU1dmhWcWhCOUFCWUFJTFBaQWo4eXZtNkxkUkVx?=
 =?utf-8?B?Wnl2Y1NSUy9tSzk0Mm5pRUJvYTRwempGQzdqQjVCTGtpeThqU255cWRQNGZJ?=
 =?utf-8?B?emhmRjBBNE1Ga3VaSHNwVlVtamhTd3Z4NWY4em15UHhLTnZmZGY2VEtBVGpG?=
 =?utf-8?B?NzNtWkxpMUJrWGtCNnNjR0RrWEJKZjFLSXNmSDBBL3NmK0Jwd3BrQmJCeGI2?=
 =?utf-8?B?RHR4aGR4V0gyN2tMdzdMSS9UcS9HaGlDTHZ5bjJZWjhzdWNqdWtqaU5sNVZ3?=
 =?utf-8?B?UXhjZUdqSWxuQ0lYNXFBTlNKeGdKWkQrWkpSQ3dKVzVGbHJCcG5Ebi84eDRk?=
 =?utf-8?B?Vm1hUTBJMWR3bWtTODF3ZGl6eTgwTDdSWVkvR3JyalhGNmk1WG1JRlduVHBB?=
 =?utf-8?B?djlOdlBWUXFlSGRZeno1WndDbmpSb3AwZmM3WExqVzV3aWM2cHd4Yi9iQWVQ?=
 =?utf-8?B?SUFEYXNISFJvZUxJcnhGeWhIYmZHY2tpcUNZYWhGc2wrOUxRbFNIdlFuTUU3?=
 =?utf-8?B?c1hDRmFjYStvbFpubFU1d0N3UDQ4Q00wMk43Z2FReis4OWRhTitaRjU5Z09K?=
 =?utf-8?B?clJLS2dBa2FEejM4M3B4aCtMNXpxZlFqbFJGd25NL0R4Q3ZNRERKMHZpTlZk?=
 =?utf-8?Q?CAXiB2XY90GCc3UPAh3z+AaUm4YHJdN0SilJ5?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5392ffe4-0778-4aca-4e03-08df55fefdba
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:16:17.7880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: If3ZEVVOQvyKdZ71+0uJqblAfR1lDv+NPIxZsTbcXi7Le0jm56dws16LRq4rXp2hSVSONdoWEXwv/zzyovTIGAWfXDS7dS9q19qmSCOAtts=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PR01MB8313

On 2026-12-09 08:12, Peter Zijlstra wrote:
> On Wed, Dec 02, 2026 at 03:52:33AM +0000, John Stultz wrote:
>> But the donor can stop donating while the owner keeps running. It is
>> woken,
>
> I are is confused; owner->blocked_donor is per necessity a blocked task.
>
> Per patch #3, any such task waking will cause a reschedule. And thus we
> re-evaluate the whole thing.

You are right for a wake-up on the owner's runqueue, on a preemptible
kernel. Patch 3 requests a reschedule there, and __schedule() then sets
blocked_donor again. The owner schedules at its next preempt_enable()
at the latest. Until then its CPU reports no RCU quiescent state, so
the donor cannot be freed. The changelog should not list the wake-up.

>> or a change of its scheduling class
>
> This one is fun. But I'm not immediately seeing how its a problem. That
> is, we should reschedule if the priority of a blocked task changes,
> simply to re-evaluate the proxy chain, but without a wakeup, the task
> cannot go away.

The case is a switch to SCHED_EXT. scx_prepare_setscheduler() takes
the blocked task off the runqueue with sched_proxy_block_task(). That
function reschedules only when the task is rq->donor. In a chain of
three tasks, owner->blocked_donor is the middle task, not rq->donor.

>> or of its affinity takes it off the runqueue.
>
> Changing the affinity of a blocked task like this should not affect
> anything as long as it is on the blocked chain. Such changes should only
> take effect once it wakes up again.

Agreed that it should not. Today it does. affine_move_task() skips
rq->donor, but it moves any other queued task that is not running. The
middle task of a chain is such a task.

> I'm not entirely sure I see this working; per #3 any wakeup, which is
> required to exit, will cause a reschedule.
>
>
> What am I missing?

In both cases, the blocked task leaves the owner's runqueue before
its wake-up, so patch 3 does not reschedule the owner. After the
switch to SCHED_EXT, ttwu_runnable() is not called. After the
affinity change, it runs on the new runqueue.

Three tasks form a chain on CPU 0. X waits for a mutex that D holds.
D waits for O's mutex in mutex_lock_killable(). T is a task on CPU 1.
The signal arrives before CPU 1 picks D.

  CPU 0                                 CPU 1
  -----                                 -----
  O runs, in the kernel, preemptible
  rq->donor == X
  O->blocked_donor == D
                                        T: sched_setaffinity(D, CPU 1)
                                          move_queued_task(D, CPU 1)
                                        D gets a fatal signal
                                        D runs and exits
                                        D is reaped
  tick: quiescent state
                                        grace period ends, D is freed
  mutex_unlock()
    __mutex_unlock_slowpath()
      raw_spin_lock_nested(&D->blocked_lock)

This comes from reading the code. I did not reproduce it. O must stay
in the kernel without scheduling while D exits and a grace period
ends.

If an affinity change of a blocked task waits for its wake-up, the
affinity case goes away. The SCHED_EXT case still needs the clear in
sched_proxy_block_task(). I did not check whether another caller of
deactivate_task() can move the middle task of a chain.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
