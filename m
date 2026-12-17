Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541377;
	b=cv4mQVudLuvuUFrBJK27Kyjj1OdV+xavAFHT/aYW7ZfH/dS6fzlGIVL/Hd7CXOyKHlHy
	 X+v+Vmx9D3bIeGdgnZNLcFSVo5rympzRTaGgNAW8OlTK3zIw2ItEpxFCgth81tIxDMnLn
	 Fy1hnmNf0VZ5gGiF+yGCrOIUlwBDvYwANWvMWvtaECrDgYyoI3hTz+jZkizz/+DDaBKsb
	 9GyH/kU9EWU96TxIBFwU4YKFeaGtevn5xnJF8hsDH+7UcAVnVXupSkOqblk95CCuSx4v+
	 /gqpok0peTxP4s8MY0O932fbPG2ZFuEPeX9YgwlGjHvxJ0kPbHcm4TNmKeDAeU1cx5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541377;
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
	bh=AF8HkB4ZoRUFijj2zMHhALTH0htx3TPwnU1fl0GxboQ=;
	b=LO3b+L/3LvtueX6KEhgnuSvp+KaLddadJkfKq8CiCGiOSr/us/ZPT/W4Qlw0T6UE4V4V
	 KNr7UmhRdyAJ1Ur3cje/aufXtYObeqB7AS1qx8+8BIw8HW2GtPjLmGCljUXV+G7TniqlT
	 smNJsXSNE1qFNQhrwJ1VktlrpTsbosv8iDTXRsGOnyOuY2KerBy3RlJ+z9E4dnXB1xRjH
	 itbgyLdCFmzOyaAFPVpSIenGzyNZiWnnkvmKZpN3SSdLHtUvBZWzTHFTbFYhcS67/pEYE
	 AQgsyACVc4Q08m1WxMlQmj7Wz63/0eM51pok4Uays4gG1mR5R45SLx9Ar56W0CRnckg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AeiCoM5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.91
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020091.outbound.protection.outlook.com [52.101.189.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC674606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC674606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AeiCoM5y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SMLMS4QhR5jkTcTCRAfl1T0lbVJ4bSxsANgnP4SOtTzZkG9XvxvYOkEONtlzJEqQi6VN0ScFVdn3pMdj559kN1ugjwRAWDaQwqtyNBKWnCnFiZ+TaQoJQnZrbAdDBqftij6VVIvuEAvItOzowpgIE7grQGiPUxQE6u5rM+3KrS+G6+2Mw6P5aOhI8BwNXW09vacyIpQ0R0eBZhGTtZsyjEynkyPsFdBds463e/5AIxnCiPfw8gNGGuRzXXe++GGGmB3F5zb1BN3klRnPgx0vTapDYV2k/pE3SO6aQqCwnE2xDWbyepOoKL1lBBPjW9LX373STpDnnMwAxMAai0wC8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AF8HkB4ZoRUFijj2zMHhALTH0htx3TPwnU1fl0GxboQ=;
 b=HqDFd3hypy431gRun8lOJV0J9DjaoLZjFAdkZ72BHuyuBflYXWsRzSkPt9OqxOPVodupfLBce2DR+XALgP3F9LJdVXCsjQ8905g1/REmFEKL7SlNSrWoF0akK330eoLnbuDf2D+U5S8WRewcKNQRsZHkEyz/FeCzTM+fBXEPUuqqdhzgh18XGzSYBq5cRaTiIgtf5YSr7nC2TU9STozYFRVxvoHOwLn4LB3YyRHVL+Ar5v/lQkAaAdjfs7/i5u7jvIuKTLuyTJqRJsUyAypM+S6Oucl775h8CIHGN+LN9LzCCiLDRHy0LOtT2Zo3/fmzk2QOmkBrKdTvSFprOCO6tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AF8HkB4ZoRUFijj2zMHhALTH0htx3TPwnU1fl0GxboQ=;
 b=AeiCoM5yaPMFsgEVjbfS8axP74o0P0HzXOs89wlejepYmt3lzgCPSKWoU/7iGagbW/lqf6tWSisEVsuq8mokTY5f6X7j6jEm7DGYijY5NIWa+lmifyFgWbGwNuGCbMpKPQNnW/Cclu79M8Rr3aJ4iQb6TKZVwpUTEArZn7SP9ZGznXE6QLep3gcx1WG1Dzdrj19lJbvuCQH0IX7cxI0ZnD/fFjHKEpreYOoyk07kfYdtnU1PBc7hrGpWyt0YqFmr1nl1J4VPyY2VMJOFJKv11U6oORXLPhTohZ/umgvKNOUyKP9Atlo+bKTW9IxTDuCbbuGrYesNrZTZ9+SR46j4kQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB10710.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:103::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 21:02:49 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 21:02:49 +0000
Message-ID: <4b571b3f-025d-4bdb-aa95-8620ff672b0e@efficios.com>
Date: Thu, 17 Dec 2026 16:02:48 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/deadline: Use rd->online for DL affinity checks
To: Juri Lelli <juri.lelli@redhat.com>,
 Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
 <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
 <ec5386fc-11c5-406d-9669-7e38b80695db@inria.fr>
 <ayP0KG3tCL6LPljs@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayP0KG3tCL6LPljs@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0353.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fc::7) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB10710:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f796237-83b7-43c7-6564-08df5c811ba1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e37il92jb5j2nWOGJ1xX6B3xwtBGmTPDcF3LFbZnh78bK1jzZCzvkYn6tT3vtA53dff9YwK29dIn++2LRRipIh2wfj2xuWnbM4Gr/+KRxY6/VLSXXc11RaeT7QguhMb5y4Nhq7izArqbGeKMWtaNkJUAngJduEih0yeWvNHuIc+1LL+xd8LLsy74kdMM1dBtau3uvSFrzD53vc4DmE94w1crkA+esT7RE1oD+hsniiTcA0d5tedU3GUSEhmzFvelnTs03nwRvSLnFQDDo75HMOXP9QV57gIBvo90/ZdNT9Eia+eqmVA4x5fKVdoGXU7u1I6+V7/U9uv0+jUZc43DEvyypn0sG4CZ1tqXWTNUaVBt6jPBCqzoIjC6MQEevunkdL6Awe0jxDJptPu3MTnq2VKgYshIyRFrVL+lzzJ16KQgh2swkHy4pkRXPEhLvY/VYRNLaD4QTKHWh3adonYlcxHN204uGsRfZLKaFCAi6X8boHBORlKIbo1rGktgKVA7Lk3ExD+SSXLRazEaI/atT+fZFcrykN4xjxRDSiDj0a1u37mPr1mIHWbMXs44kdBM57KKPaeVS0foKTsDEF8FQQbaM+F/XfjEoa97RFPaG2A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ci8yZzRmT1l2KzFuWHE3OE4zdGMycWp4WEhURnFxclkrckFCUlYxNTl5eFpJ?=
 =?utf-8?B?RVp6c1crYkNwY1N2VVpNZUpSSTlEd2MwRVpxMkhKM20vR25EUFVONU9RQUdQ?=
 =?utf-8?B?UGVRaXhBbUhxOGVzRUNQdmFhTW9DNkdnSE5tTHJoaDJhOGZMSWh6TXJsUGU3?=
 =?utf-8?B?ZDIzVGlNUllLRGYzZ0lkVUFrMzJ1ME5uUlVQeERGci93V1dsWWY5OEJ1cm04?=
 =?utf-8?B?STZucmorRlJRdzh4d0JDdExjY2RMc08zR1ZLYkk3bTJuWU00R0RkMklKY1FI?=
 =?utf-8?B?SCtkWU13RWxIc1N0NGpOVklZalZ1Zm1sQ0JzTi9uMVV5UEYxMFZvQUJVbmEx?=
 =?utf-8?B?V0c1VDZQQmI1bUp1U3BOaWFsR2pWbTJ4OWtnZFh0KzUzZVlBOHBKV05pTVg0?=
 =?utf-8?B?UHdsWU1DUkxmSEVqaHRlOXhrZUVZOXFrQTFabnZZM0s0RytvWkQwU0RNdjlU?=
 =?utf-8?B?Rzl0dCs0SzNFUU9pZVJrbkwvVjJCRUZ0Y2RUZG80d3FTR0FCb1FhOVJtc2cx?=
 =?utf-8?B?WVZFcUkxeml6a1VPRHB5aGVkRnM1VEtxTDViRzFEL29YZmNTdTQ3YlZhbkhr?=
 =?utf-8?B?OGNsNkFZQnhDMCtkK202MGVnUnN6OUpMQmVXTTFFNU83WTFkeTRmTHE5LzR3?=
 =?utf-8?B?eE5CbW01WGR5VXk2TzRlcWxKTkhpY25ndzZZYmxiUGxOWjA4TU93UDNieGNn?=
 =?utf-8?B?UlN3N2E3ekhEWk5tMjRuVStqRTA0TXkrcHlUTk04T2RJeFl3bHd0NE4vSllT?=
 =?utf-8?B?cWZHNDZWRzhzNFJjcWM0Um9TaG12MUVoTHZNUm9yaTRZUzhqT1V0aHNyb1Rt?=
 =?utf-8?B?MzdiQytnOXRoeWxJOG5EMEQ0cjhNSHhxVGEvV2Z0MTRnS2NmRGFZei9kbHlq?=
 =?utf-8?B?MW5CdlF5bE45SXIvSUlmeFBSMU5MZnB6TXhMTkpjRzg4clRKSkFkNEpJSnNL?=
 =?utf-8?B?b0ZSbEsyWEUzWkJqSzBWTWlseTcyZTRyemMybFRjYiswTitIb3k0dFlTSkdm?=
 =?utf-8?B?ZWpWNXU3TUI3SEVpUW95YlJ1K25jMzdVcU9PWmcxZE1HT1hQdVVOU3h3Um5N?=
 =?utf-8?B?cVZnTkdTTGpDY2tqQmROVUdsSDhjOEZVL2JJY2twcm55UjJQQlc5a3pRSWt4?=
 =?utf-8?B?c1IrVkVhZXNHMGxVQ1QvMmxlQjQ3aWlRbFZiMVB3cCs1MjVZV2l1UGt0MWxq?=
 =?utf-8?B?NVpxMFdHVm9lbFN5aUdHM3Q2V1JCcVZXRzBYOTdVbURrWXg5THdIVVhBaWov?=
 =?utf-8?B?VlZNU2xINTd0azFPTnJ4cGJjWmt0Y0QyaUxTQlVQcmF5Mlc2Slk3b1BGdmoz?=
 =?utf-8?B?TTVoTE5IOUpWL0dYQnV6Y0xUenNhUHdVMzQvRmlYQmEwMVRoaVhKSzNpZVZP?=
 =?utf-8?B?aFZraHVsTUZVMGllTE1xK2szOG0wQ0FxVXo1RnZWc0pWL0pZbUpXaUw3TTRO?=
 =?utf-8?B?N25raDZwOU4raGJBZDVVanMyUDhPeW52c1I1MHpBVUd2WUpDTlY0K0h1eHRI?=
 =?utf-8?B?a0srMjZBbFNxOWVHQ2JLamFlVWRBYlZHRE1RZTVNdWZTQUNnUXprTGNXaklu?=
 =?utf-8?B?cWdwYUYvWG83UE5BbUJkWXl1TmNZbkg3RzJtcmk0Qm1teEZ5SkVSQUdydWQ2?=
 =?utf-8?B?dnBXdWN5Tm9abGdDdU5EQlg5YURyRk9BNkM3R0JuNER0dTBqYnBBZGtwbDJF?=
 =?utf-8?B?WWxTTlB6OU5mL0hDU1lPbmVPYytWUk42cnphUE02aHd4WTFoemVCUjJMNFpN?=
 =?utf-8?B?Um9FNDlNTTM4SXpHVmlWN2JFcmpqZ0MvUzFBYnNxMFdueFJGczJxV2w3YitI?=
 =?utf-8?B?R1Fsc2gyd0xoeHRyM254ZmdvSnkwdnRXeTZ0aTltakQ4N0xhWXBUN2dkOGkw?=
 =?utf-8?B?WThwSEF4aEhZanRhQjg3aS9aYnh0UTRnUStGRFdoUERYbXdJcks2QmJqTnRV?=
 =?utf-8?B?MFl6VkpBSlFnVGYwVzRMemhpdDBWVXVONUpEYmxUYSt3L2Q2NG5idEtObnFQ?=
 =?utf-8?B?cWhBSUJCM0Y1S1BmUHM0Nys0cmJkcTVNM25SUDdIT2p5T3lNRDRWQnQ5ZzY0?=
 =?utf-8?B?V2picy9LOHJzMFdycFc4ZGZlM2YyZlRtd004MEcwRjZ2TXMrY3Z3NVNtL0xB?=
 =?utf-8?B?YzhnR2dveU1NKzBCWS9yK2tKakRjT3lWOStoSEZxMnJML2tad3lSMlZvMmVS?=
 =?utf-8?B?MlYvL25XNjZUZDd5dXBqSlVEdVJnYTE1WFh1dDVGMXozRlhDU2NEYTlhb1hP?=
 =?utf-8?B?cWJaWFpoT0ZzNnBUZGQzSkNubzBXeUhvNHFDQjZmZ3FNWkdWemt0dVdjd1I0?=
 =?utf-8?B?ckxLZnZLY0Z5ZEM5cElXV1B6b0pjK2FsN3FkSVhGZGdFa3dpT2RSaHEvMnFl?=
 =?utf-8?Q?EoIVzCM0MIflVqS950a9EF7JoLwJolIG3KjZL?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f796237-83b7-43c7-6564-08df5c811ba1
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:02:49.4969
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kS534Pyk148UuMqg8mJBgHHRw8BjRftYVx3KmGgbzAI848CX381HaYgA5FopBDQvYKYdtJnmFEmUrOR3PTPJsY/EMZLLdVvkJeO1N49kXC8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB10710

On 2026-12-17 09:39, Juri Lelli wrote:
> Hello,
> 
> On 17/12/26 14:43, Keisuke Nishimura wrote:
>> Hello Juri and Mathieu,
>>
>> Thanks for the review. Your points (and Sashiko's findings) make sense to
>> me, and I am happy to have the fix included in Mathieu's series.
>>
>> Is there anything I should do on my side?
> 
> Yes, a v2 please, on the current base, with the changes from my
> previous reply: test rd->span & cpu_active_mask instead of rd->online,
> keep failing when that set is empty (the sleeping task on an offline
> CPU), and update the changelog and the comments. Mathieu can then
> adapt it to his series when he picks it up.
> 
> The first commit of [1] has deadline_bw_test cases for it:
> hotplug_isolated checks your isolated partition case, and
> hotplug_sleeper_pinned the sleeping task Sashiko found. They could go
> with the fix.
> 
> (Mathieu was dropped from Cc, adding him back.)

Please make sure to CC me on this series v2, I'll wait for it
before I send my next deadline series round.

Thanks,

Mathieu

> 
> Thanks,
> Juri
> 
> 1 - https://github.com/jlelli/linux/commits/tests/dl-offline


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
