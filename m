Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832924;
	b=4AksotAAZYp5LND08kK6VJZF25UrJ8fFW8+w43MKoXG2q+gpXCcsd2bku7Oxc482aH93
	 /wvbSrLt0UvemAfeKxtl42pnNGFtsONw4Fjb3+M2XtPxlb4uhEzu6CyVnEB11oHJ2NDC7
	 vxyE+AJE0JzLU5Q18OURFVZ+Q9Xcvs/1q5aO889KzuA/JbhOaETNYLj/zDvUCsFcuSdkx
	 E72KCS2UcFHST2RXxFAwWJlGOuljjXpCt9SZzU4m9ozxO6nFav9GXqcupA4yxaTBf94Tr
	 tXuvVfFHi6HlysK1gbBEjRgHjSVTyT+PvhTXk4jFEsPWmSe1nT3yC6DVLVSt2i5HtNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832924;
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
	bh=/AwKVNiou8bLrfgEQRx+fjIQUyABTl7BzGG0cr+PFRY=;
	b=Oe+eCnudCkNkP8AthJaywxI06t1QDm558pLklit1IjjaJrUV5jZp7B4431f6CJN9F2Vh
	 VqoTrkn1NozXi81z6AxVOjHhcvb+zkxnfIW/I6HqTdtQXjfiUpZBTBPOH+ofKPY4p7ZhR
	 H5jU3UsbMLt0ihJb+ruklRTZ5tfE04iUHU61eRAVrxiPB7P4ovM3x61VJPvIUJ3B5MHwY
	 pC3KAO/ZQxp29sk6LPNjJfpJgLfLNdkJi+nAd8gK+WTBEg2qmbtb1CJ734fqkkfHiGqV9
	 ALWBHQi6ZoSbzZ4wDCFm+fmpM2Kkh34UvfZ6OqdZN6AUiwQ+xAq3Xl3fboVWHglgJbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b="Kd/HPDty";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.123
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020123.outbound.protection.outlook.com [52.101.191.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBE2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Kd/HPDty
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FBJ9Cm2it63eoy+tRpWJD0jAp0qXy0vo1VoIvtEMN63zY7AK2i3AwbK3pjky3Bjn9sCOxhLvhhSfH0NsqJj+pjEjFS+VnhW4kjhWLOuJKPhaEXG3hFqMYrW0ctltZFdDgeIadS3tVoNUYr82VDClDJlcMkGZrdwuPry+HQmPiAQ3GVRAvXGAzULwsJ5hIYo0ncDYaSv8vcsir8zAiVPiefmighygwK85iU/8cszBKXbxH9t+az5ZjxmslcoJV/qqVPXw9Grj6kBYqI+gWDONBKBLuWpEStPlXAVU95lzV4L31H3aYE7mpHtI4/MF2TqIkbcfqShrT2SXrXawyGycGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/AwKVNiou8bLrfgEQRx+fjIQUyABTl7BzGG0cr+PFRY=;
 b=jvP1GcipEHca3SoUYZHqHgFQqco+mqPbeFTzFFBdzlS0eU6WMUR/nBSbp1UlyoLb4ExH/w7HZ2fgVAVekqgZ2FS1KRG9bZ75fKxnXNmgHYgok76ct6u5bHI75s750lLjSjkssvkbwX20r56GrW/nGhc1xXGnRgKXW7cNOUAS6mNKKSkqel7kL98a/YhcNJ2ZULtQ2DgA/E8XXoDuOpDinN3MO6ltbp58NGbliptr2MHNfEO1I4rOamT24c2QVNxvqi4gvck8LzaR+KIN2y76c/S2kcMED2PoT+PwcSoLU+l87Abmy7DG+YRZ0OK1lBHHvbkQ40INCxR5b9jRXDvdEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/AwKVNiou8bLrfgEQRx+fjIQUyABTl7BzGG0cr+PFRY=;
 b=Kd/HPDtyb+f8e9r2oyXSp+icfWstFMRRY3jqmT7JPV8oc001oORM/9ERBXbWM7bo7FXF1TzLeRStVUZm370ZqeLYKiMFrsvDOMBgEX4rXnrz/+TulcXuTSOJoRQcbkOGXxKVqJVh0BuF/G4eI8uJNghh2bwKhlwpLwHRKrOyWlzl+298kL0UllB+QvRyX62pDyq21t+Gbsai71gOLAa455qJPd1zBMuaV0Rh3RnsqrX1L3+zEp8+DQPqf26e7t3aJYziFVo6PqI3plss+d4YPX+vpLMjtnto/09auj9ORJ4bKiLBFYOQGKAJKJhypB9ZfvdM5Dx1GFaPxM28WPypDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT8PR01MB148638.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b00:13::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:15:18 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 16:15:17 +0000
Message-ID: <64b7c757-8e76-412a-abda-9caacbdcb994@efficios.com>
Date: Wed, 9 Dec 2026 11:15:16 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the donor
 stops donating
To: Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
 Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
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
 <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
 <20261209143311.GU2883950@noisy.programming.kicks-ass.net>
 <20261209153922.GG83911@noisy.programming.kicks-ass.net>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261209153922.GG83911@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0089.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::20) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT8PR01MB148638:EE_
X-MS-Office365-Filtering-Correlation-Id: 8db348a5-d4e6-4b0c-303c-08df560f9d88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|1800799024|376014|10067099003|261026121527099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	iAfK7Q/h88+AjNub7FRbRV7xAMQ1wzChsfINd+OfkWabDwC14mLzgkz9N8sWLcgVnxR5PZAcUnql6IyxZHygUVdc4Ny/9Lg4QUkEN4w44VEQ7gYcWQ21jSjl5a4gfvG3TnGGwjZxB8LGn3n6e/zK+27UaC1xxAwgJDSf2ftMKCp6jHiAgjJQfmMZfqNqopKyjKhYURFR9RpGyeXg9KelTfgQMnY0+Ep2swG9lEfwSJBiQh6WKzspgPBJ63lx2r78Kg+FuoMcbHW+UIBxI6IK3avtBI9pBOrMLRvy9AVleM91IMPJS6XpWB+8xORzgPMX+JygGSx97m668mu1dFkD0EkpCpSDyY7kNZSOOjrkGgajdWTP6cFzFaVlAfV+tDP0H3zl6a9JM3GQTZfq4IOTQmZqEE6ZNvDB1PmFS+uAIvShEBLlp6CZoyvYU5dgvabSjX3r+H4N3Qnn+nJjP8wt/jdEEUwZqR33PYjXZVwdkgUmtqaFDZyl8Imh7OQFz0lI6wvuUexhzHGfHwntx/137P5CcHD4UrPJS/5evkvaGeop6qnw+D8SKsTxrA+OQlU/vTJ4DTPydbuSFycwbEAvYhRLvboiFXaxehJUfHR0eYU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(1800799024)(376014)(10067099003)(261026121527099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YkRVTEc2bnRrY2l5WjZ6RVZJMDFMTWFNVHJzOHRGbHZDdCt5RE9jQS9jZEZV?=
 =?utf-8?B?RGRTdCs2enhwQlB2UkhEVTBQVytxOFBEWE5kenVXWkxtTGE4NlVSRDl5emRy?=
 =?utf-8?B?K01Sc2hMVHdYOUtQUVhnZHFRRjdyTXZIQUVoQS9KeHJrSEpzOUxZYm9udnNL?=
 =?utf-8?B?UGp5eVN5eXEyUm9kREFzS1RhUnJuMjRGSnpUKzhkRTFmN2ttVitoUGlGMzdR?=
 =?utf-8?B?bzZyT0NtaTZJZ09rOW9VZDBWZjFwNHV4UmZrV21ROVp1dEZFaVBiYmlacWw2?=
 =?utf-8?B?UUxXWmwvcis3VHJOa2xGZys1VmNRWEpJME1tL0tVelNsL3BCZGFxNVFFM2lZ?=
 =?utf-8?B?ZUI1dXpZY0oxbThyNG9UUG0xdVZTclI0K0lOdTFiSzVrVGZobFN3dGtWVlZQ?=
 =?utf-8?B?KzlRcW1xUmViYnFjNG9jcG1OUkNZL05SU1FnMTUrQll6c2M5TmgvMHpieCtK?=
 =?utf-8?B?em5MbHBqZDc0bG5JNkdOSUsvMzNaSS80UTJzWTRnNGZqZVFwV2F6TWxONlFK?=
 =?utf-8?B?bzdpbHcveHF2ajFuSksyOWVsWUZFbWRONWxsUjkrQUpGbkZQdjA4Mm1aTFJu?=
 =?utf-8?B?VnUzVUlFZnMzeVRDTTZzYmMrNGc1MGZpN2w3cmZ5ckh6NEF1MklJK29pbnpt?=
 =?utf-8?B?cWkvUkg4MjFnSnlONU1BTlp3em1kTEdGTDhNN2R1cGxMR2ZFUUgvMUtDZkxZ?=
 =?utf-8?B?VFZ4SmtMaUFCaXZLYlV0d1RET3lLNCthS05uTk1WQncydDBaMG1Wdi9YcHZt?=
 =?utf-8?B?TTNWNWZSbDVsVldFRmRXOGR2SHRSZi8ydnNYNDkyRG1jajhHUXhHM2NyVWY1?=
 =?utf-8?B?MUsrTUFaNjhjNXlHZG56OGV5QW10UWhMdUpvTmhGTmNhWjFQUktMQXVtRlVq?=
 =?utf-8?B?eGJKNjRKZUFKZzlVTmRvcFpkOERTNXFCTmtJQ3dMcWVvVDRMT0QwU0dqTGw1?=
 =?utf-8?B?dWg4b21HVGFnREl1QWFLbFRQcFJJOXk3TWF4NzJyMURGNTk2QkRGYjg5Rks0?=
 =?utf-8?B?MlNSV0g1S05LcVRsbkhHQng4ajVhVzB3dC9OekJJcE1hRmZaWkZUMk50dFlM?=
 =?utf-8?B?VjJLenlxcnFGWWxDWWpzdytFdjJCQ0hqMFBUc1lZTjluVjRaSTBNMVJNY0V0?=
 =?utf-8?B?Nlo0ZkVmRWtQYm9wUzdwRUhDRnhtb2FEU0Rwd2hLdVVrUkh4YlJXaVRrK1RW?=
 =?utf-8?B?L056SnZEdUFxaDlmMWFvOFV2VWRaRUZUTFZyNHNGKzJ5RTh3b0lvK2dnaTls?=
 =?utf-8?B?U0wrOEhGZWFmdFRTbE8xUi9FaGlueC9YOVhQd1NHYU55dEVtUzZDeDh2UHN2?=
 =?utf-8?B?RFhEMU8yTDhwNFp5YkVITjd4WWpzcFhrSFNIQ0NuaTlTTUZRbm5BTE5pNzZp?=
 =?utf-8?B?Q08yQlFIQnN0R0FsOHVSdFRJRnoyeFQvVWRVQjNyN0RNUVUrdlg5U2RDMXB2?=
 =?utf-8?B?NVQzY0Q0aG1jMjVlRHZLQ2cydktJdlRTa1M5K2kyUGMwQ0dRTU9pWEExRHNp?=
 =?utf-8?B?UEJWekFHWTVNVGFEdXRtRUZNTDBoMWlsU1p4WXAwb1dBb29TcWFadjdTcm02?=
 =?utf-8?B?V2JDU1QwZFM4SlI3TDFjbm94b0QwSmJ3VXFwMVR3Y3BBUG54a2dUdGR1cG85?=
 =?utf-8?B?NEZ2ZGxDNjJJbUF2YU0zcUlsUG45VFJjRXd6NC9xRU1LdmJlUjVtV1ZGZjhX?=
 =?utf-8?B?cEFmT0Rmd0Jxa1QrbEhCeml3ZTliQWhaNjBGb2Z0UFRVQm1EZG9ybGRWNmVl?=
 =?utf-8?B?RWxNejQwS3ZWTjVGQ1ZZUEVsd0QxUDRFV1gzQ3FJZ1VlV2h5eUlEMXVNd0ha?=
 =?utf-8?B?elppR1VzelQvVzNocy9UZ0tnSkpJdi84UkFQNXB5S3pVR2FZQUxvZVJLK1gr?=
 =?utf-8?B?ME1ZSTAva3RONmhNSjNyQVR4dUNMdG9JMVpsM1BERmZOalpEN1kyczNUbjVt?=
 =?utf-8?B?OTJsYnNLUE5hTWZDaGlvWCt2KzROSUU3SDRFSXNtQk0zZThHYm15RWE4Mml6?=
 =?utf-8?B?YUtkc0t5azRjYW43WjlqOXdHcXliK29mR3BheGQzWUJZWGJCVE9zSUlENzZD?=
 =?utf-8?B?Z3dDOE1JMDI3c3FhOWlxRkZOU3hoYXhYQ1ozMDhnNGVaaHcyMGRxYkxaS2dM?=
 =?utf-8?B?SnZ4OFRtMXllTkgxWmMzdTJ3NlgwTlZPZ2RTdnJzZTQzWDhEdTVUOGRFVWdI?=
 =?utf-8?B?ekJZLzFseVFOSzRrcTVHajBtbkt4alV2WXBkTzNrcW1pMmxkQWVubG15ZC9a?=
 =?utf-8?B?bGdMU0txK0x4Mm9SdWpveUpqRzBEWk10bWZNT2YyeitWSitLckpHcmlKNlAz?=
 =?utf-8?B?VkR5WDVpRU1MNGJNVVpRUFJkTzh5QytwR21qL0hsVjR4WHlPTmpLNGhWWVpk?=
 =?utf-8?Q?bsNy1ja8Ud7asRrU=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8db348a5-d4e6-4b0c-303c-08df560f9d88
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:15:17.8234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6vRr4255l93q23hzWsydyVbBCEuIsoBgjXAKBPa7O2Ny456fg1pgqzc7Qx6Fjv4rNHQWAVx1ZbJHPsuwKupTyKNXfVTSiMjti0kEFnYAkQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT8PR01MB148638

On 2026-12-09 10:39, Peter Zijlstra wrote:
> Something like so?
>
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3030,7 +3030,7 @@ static int affine_move_task(struct rq *r
>  	 * current or previous affinity mask)
>  	 */
>  	if (cpumask_test_cpu(task_cpu(p), &p->cpus_mask) ||
> -	    (task_current_donor(rq, p) && !task_current(rq, p))) {
> +	    task_in_donor_chain(rq, p)) {

I tested it on v34 without patch 5, on a PREEMPT_LAZY kernel. I
applied your wake-up hunk in ttwu_runnable(), where v34 has it. A
debug check in __mutex_unlock_slowpath() counts each hand-off to a
task which is not queued on this CPU. The test:

  CPU 0                                 CPU 1
  -----                                 -----
  O (FIFO 5) takes mutex B,
  busy-waits in the kernel
  D (FIFO 10) takes mutex A,
  blocks on B
  X (FIFO 50) blocks on A
  rq->donor == X
  O->blocked_donor == D
                                        T (FIFO 90) spins, so that
                                        CPU 1 never picks D
                                        T: sched_setaffinity(D, CPU 1)
                                        Without your patch:
                                          D moves to CPU 1
  O: mutex_unlock(B)
    __mutex_unlock_slowpath()
      donor = current->blocked_donor
      debug check: is donor queued here?

Without your patch, the check fires in 27 of 30 rounds. D stays alive
in this test, so the stale pointer does no harm here. With your patch,
D stays on CPU 0, and the check never fires.

With O and D SCHED_OTHER, your patch lets D run outside its mask. The
unlock hands B to D and wakes it. D then runs on CPU 0 in 26 of 30
rounds. Your patch leaves the move to the wake-up. But
proxy_needs_return() keeps a SCHED_OTHER task in place when
task_cpu(p) == p->wake_cpu, without a look at the mask. A FIFO D
takes the full wake-up path and runs on CPU 1. From reading, v34
already lets a SCHED_OTHER rq->donor run outside its mask.
affine_move_task() leaves the donor in place too.

With this on top of your patch, D runs on CPU 1 in 30 of 30 rounds
with both policies:

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4145,7 +4145,8 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 	 * in-place wake-up skips all of that. So their tasks take the full
 	 * wake-up path too.
 	 */
-	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p))
+	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p) &&
+	    cpumask_test_cpu(task_cpu(p), p->cpus_ptr))
 		return false;

 	scoped_guard(raw_spinlock, &p->blocked_lock) {

Your patch does not cover the class change. A move into sched_ext
takes the middle task of a chain off the runqueue with no reschedule.
I ran the same test with scx_simple loaded, where T calls
sched_setscheduler(D, SCHED_EXT) in place of sched_setaffinity(). With
your patch and the hunk above, the check fires in 27 of 30 rounds.

With this on top, it never fires:

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7206,8 +7206,14 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 	if (WARN_ON_ONCE(state == TASK_RUNNING))
 		return;

+	/*
+	 * A task in the middle of the donor chain leaves the runqueue too.
+	 * Reschedule, so that the next pick walks the chain again.
+	 */
 	if (task_current_donor(rq, p))
 		proxy_reset_donor(rq);
+	else if (task_in_donor_chain(rq, p))
+		resched_curr(rq);

 	if (!p->se.sched_delayed)
 		block_task(rq, p, state, 0);

Andrea's series moves this code to sched_change_block_task(). The
same reschedule would go there.

An alternative is one reschedule in dequeue_task(), when a blocked
task is dequeued from a runqueue that runs a proxy. It would cover
every path which takes a blocked task off the runqueue. I tested it
for the affinity case only, before I had your patch.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
