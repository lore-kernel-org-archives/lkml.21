Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564663;
	b=sNIX3lILIW84+hdDY3h9Ze5txzYUBfu803L9Y56oHgC7i3W8RU5UBJpktpwktoHMsyAU
	 6k8oWYGV4r4OOR4FmobhyZxMYmA2VwcIncfldHgqMeR1w5+8Udcoy1WcD5qz018vGh43C
	 5KFHtZ7SibMRah8Hd2h66rvowUVeJIeM+dWXmL8PHOOx96gO5yOQOBvLuCZIgrEX5iAmN
	 1yHFocLfQsb/G3Y4sbv66SZXNceF3O+GxMkkqUzazex4Wr0M435pMj9iLmEsJL43kY2JK
	 gILHoYW9N2fj7eiazenD0wMtNYeS4N3Lc4o/8RZdBM29ZsaHhR4893pFmqmLcUOwf6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lfsNPCPMFFmQgsOhTVK2jvOOySm58hLXeQmNt7iYGBg=;
	b=PjVR2GSRtGBnrhz0AolMuFmVhtVSnHnnMDDXh94VZn3b2l0YRB7iaT5FQa8DFgn4rA25
	 7JnqUYgM19c2DiA9oQnHybxA9kGwfBZR6Vlpk6dpZ30Iq/1YhEsVWjYCVWGGGD6CDBydI
	 mBUjRAwDJorZPMT3CzH8n8037NgUo6hXh9260i+WAaF/8elnzGr4aebJcSCrOqm8QjA0S
	 4+cLs0eF3m8ebr/inDVxkrMnrUoEcS8d/KpC8PIpFsyfxACkhwTxjDLMGh64O/E1GAXDQ
	 /3vVZtxoXhtVKrCEDWh5n6YWrptfUqWjmcdlrv+EAUORS0uCTvXi2MOD+Ffb/I+6Bhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=QDEkOKME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.112
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020112.outbound.protection.outlook.com [52.101.191.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0606F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0606F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=QDEkOKME
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSZSj5VtX/T3lsO5YGyr02on6MyVemEFu8q4h1bYgAN0SXUC/AjxRs0QCtKjBxldVYFyKsQogbc25iltTqHnp4H2aYS3UdYW8c58tmeplk2mgvZjwC4/DSBGEFyOKEW9nZOOsaMrMqRXriSf/gbyn1d7titDJDk0oa5h6QCzfXDxLqQPSl6J2jKnkt/UdM6QypHX9S+6cuZ2WnDckR42EtQzCCFmD3px0YFn/Hl7df6RG4WZjbXO4fH0cI1v224RjF/Ieni09cl875bnpNGFaVUpcnxTRuKijsCwA9WO7mdYsvz1wH9VV+pL78jIGSQmkRTBuajPfFda0sCwB9SQvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lfsNPCPMFFmQgsOhTVK2jvOOySm58hLXeQmNt7iYGBg=;
 b=tAPWB8j+MW60i0wbF/mwR3ug9G0p0gdJXJeSPY4zAyCZTIv7gTNTwyqtPj5DD++JRYiCDHOHwsZt4xRIooU0qniTAzJfJGVh7PMzun/7l3ETvl2ap/eHugYzK9GhDqW8IWD+8pbpUTyXvECHZjozhpGfBlGOmzglWVJkIczD7uCn30dlG25CmHcDGUa8CCtCkVWCrCyE8ZDLzzaMsOJZeaDAbROwLM/E20EP00rTd70nufWdJODgV6bM+OMUNqurVb0+yRydVN1Um3p5JjxME0xiHg+fRWIItwTqTslKUW7WatbqQcrlWgrmzhNBI0MZH7rszXJ6MNMmP37n97AKHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lfsNPCPMFFmQgsOhTVK2jvOOySm58hLXeQmNt7iYGBg=;
 b=QDEkOKMEAtdyK9BNFjPzZRph4yvpp7RsYVH6Svj1Egx7CYxVuSkChr+kYVrvZFVxkkcbHvvx7h8hTKegGpoKqZWgfXwrQn0IcYNbJzOI9mmHvjnuO7YctH4YGpaWSA1kpiWcuM7rY3Du6iWgGY1ERPBYt6zNniJImtIPDOFmZv3NHbK/9TdJWESQqdA2MuCunJSeHgMkrZ+VG/DJUQOrcaTK4z81nmTdir0/bMoauIreY7arDONhxFKooMWtWwUfORxqZG3XIvKwyXrzntPwZPl0zuwFdj7qDO28C3VsLNHQ2twFbFFcn4ILPGV2aLNFJQGrGCU+yI9DYK8KBsLwXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB9235.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:a2::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 03:30:59 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:30:59 +0000
Message-ID: <40751fc0-95c6-4951-b16c-bdeea2a60791@efficios.com>
Date: Thu, 17 Dec 2026 22:30:57 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
 <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
 <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>
 <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0157.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::6) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB9235:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c88df0a-faa3-4ef5-790f-08df5cb7555c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|376014|7416014|1800799024|5023799004|4143699003|56012099006|6133799003|261009223027099003|18002099003|22082099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jA3xJYicrPIrpuEHrWNCp7p1Zo3StnSck1fIOt+To0gj9HX+7Mc0EA2qim5wcyA7kv3dZONi0sqdSX38pRbNbNq3JosvA9jHle/x3Eyt8ZNIQnEXQxXvc0nk62sGQQfSnceHBpEQC0thvBuXH5oR79w6V2kgB9Il58x0rkdytIh+tdFeBEesa01HhAqOJ3HtBhNz5nx2DL49aLb05/b18zVtkN4fjcUnwiEXDDex3Xx1M49c8tqNjM07po6NXMB+PCrrg1p+6zT2Y3jYhOpE2KgLGaxzI5Qmnk7c5Wl9BZYigTPBifNYZ+iHAQ9yXFxZG1eABSYcqQL03JETopWb4NBITFL7NqNesaOTbKEEPGdkz5NhXNWe05KbVZF8Q+BW1S/Et7vMX/c5TcOaqCDZ+Yb3XWNz31oTk0tMhMatH0ITnBOnA9CfdB8rSkONVnClft6Ya8U0308jyCRg33XnCrxla5jrl7UpunZIAUwQ33f1LCH6pS0/eadSbzUp38Uwg8Arpj7H2XiGAe9Ra/r/9Q7+Ih5O6pLFwMAPd8xAn7Z0mEPD1EFeR4X9rs+Wwqf15OeAAzQvEYrldycGRB8c2/rpFnhglDWNwcJczkd9U+g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(4143699003)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVF3dkZBNUVxZ0dWalBnSmFxUWJyOGFPbUhGb3NQajM1VW5BamRNRWI2eERr?=
 =?utf-8?B?bHpMd2pVNDdIVHM4dDlaNDlGNGtsK0ZydktOb2dSSHdNOTY1ZlBpTXJTRVJS?=
 =?utf-8?B?c1BjU0VSWVdOQmc0V1ZsS0NVTFlLcmtadGtxSFlkeVVoK0dha0o3MTM4dVNP?=
 =?utf-8?B?bHFSRGgyRVhQNFlZQVg1ZWhkMkJwS2NGVE16VzZiNE5GWkZ1SXN5ODFmYTdI?=
 =?utf-8?B?TUdDYXpWYlJWSDB3cC8vVU9vRXFpY0gvSjNuUDNyKytNUlBaTnJ5MVNEWmU1?=
 =?utf-8?B?UkRjSFU1SU95enVqNVZnRlFndFVmRmVGeWRra2l4RHlVMjlLNWovMjZRbEtT?=
 =?utf-8?B?dEcxMHhjYmxGOVJkL1BWQnhvMm9sTVltMmhXVkducHpqMFFpamZwVGlrampF?=
 =?utf-8?B?QUdvTVNYUTRTcSsrcXhVZHJGRFc5cXUya0pnV0R4dGt5eXlJNFZwOGJOK05M?=
 =?utf-8?B?bFQ3YzUxTGppcHl0eWFuT0lWZUhCekdXZ1phRUZVWGpGNDNTZ01YV1g5UnIw?=
 =?utf-8?B?WDZvWi83VDF3VlMvSU84amxHak5KT3NLQ1Q0R3F6MkYra05RZkg5aWhJRzY2?=
 =?utf-8?B?amxoeDR6b0M2NnBzeUE3L0kzVVVaSVBidy9HeitaclFPb2x2NHJ0SGREc2dI?=
 =?utf-8?B?SHZnbE1tOXRYV1BEUWVTaU9KdHFVYWhCelpjZ3RuenI4Q2o2bG1jSHh4SHBw?=
 =?utf-8?B?NElva3c5Nm9qKzZEM2M2Sk11Z1I0NTUwbURLWjE5ZVNDbGU5R25HQjV5RGhw?=
 =?utf-8?B?a1R4L2tyRjRIQlROeXZublNtMjdmZ3h1cHlHWEJrRU9qaU5IZ3V4YjRVZzhW?=
 =?utf-8?B?TTRPUDh0aVR3OXRrT00xRlpDZG9MZW1WcEEvTjhpWlpDMXZLZWt3MmZ3RzhO?=
 =?utf-8?B?QzJvZjZKaTh4Q29Cc1hjMzY2VmYrbjliK3dSN0Z1M0c1UFBpWHVKM1VRQnFu?=
 =?utf-8?B?SW0zaFF3bXZqOVdIMmY3MXpTMmIvYUR3dnRTOGVoT0xLMW4xZmg0U3lRK3pW?=
 =?utf-8?B?dm0vcDlyR3psNUNHd3JPMzBmNytvcGx5Z2hRdjN1V2Qwc3Fpc1NyQzdXbkJ0?=
 =?utf-8?B?SjBleGo4cm9OODBCTElqcmNJRkdpZWVEc0ZzUkc2ODhWVmFtVHJUOGNpUWZE?=
 =?utf-8?B?MUorbjA1ZjZyTU1HbnZKaFVzLzVHS2tSUFhIRVV0THJuQWU3cXZqYzBucmlL?=
 =?utf-8?B?Skh6VWR5TEovRk9Oa1BUYVpDVk8yQzJIcFk1dGVEaU1ISjd0dVZDbXpEa0ky?=
 =?utf-8?B?THoxQlcrTTBEM0dValJLcmc5aDFKQW8xOUM5NHJEbmtSWUFzUndqSk41S1NI?=
 =?utf-8?B?WGJ4K3EwdG80MzV1MUJ1RTFtYzlQSFAzT0M4cm95bnNsMEVjci9WaWl4aGpt?=
 =?utf-8?B?d0pIamlBbUpvZUZ3M1VScU8vcGRGVFFXb0NZTk8xbndiZ2RaREJZZ09HSVM2?=
 =?utf-8?B?bFVMbFpFM2lmR2lyTGxrQkdHYkdUeDJDS1RPdWhEUDZEbmZUN3FGbS9Vc1N0?=
 =?utf-8?B?MDJ3cTF5eXoyUW9Zd3A5d2dHN2RFUUNuNGQ5aFlodFpyYnphWlhyMENnSlZS?=
 =?utf-8?B?MGVKVDcyRjFxQkRET3lwVTdTTUNlVDFCMlZTeUVieURMbkYvb1RjdGhUcWVq?=
 =?utf-8?B?YXVPWCtJL0ZUVE83bGVjMVRqYmlnc2ZSay8vYmhGQVhlcWJSN1VSejlkRlhv?=
 =?utf-8?B?QUdkbVFHR2grQXNFNTRTOGY0NUIxcmVvb2gwS28wMHVjK1V5eml1d0N4Rjkw?=
 =?utf-8?B?dVpuR1EvRHgyYUo4dEJwQ2owMUNVYlBtU1pyNGNaUFVmMjJDYUJkbFVqMlRP?=
 =?utf-8?B?dU1sc0FOUXNUbXpESlRiS3RDQ2hXa1dkZi9ETE43ekJ1eHhxVWgzcUs4M3gv?=
 =?utf-8?B?RHBITG8zTVdDYVJITVVDZlh3UmxWa0FyR2xzRlZ0OVdYcFhEMG1kSGowWGRZ?=
 =?utf-8?B?Y3dPY0NGcFdKd2lXR3lXSkZrYy9OWWpYOW5rUDN6UzZoc3J2UEVNYVZoamUx?=
 =?utf-8?B?UmNqQXUxOWlEd0Zzc3pTTzk3WmE1clh4d3dIRG1vQnU5QmNTUk9RcWN4Ulhr?=
 =?utf-8?B?YlZBWTQveVlHb0JHSkFxYTVXYXhKTzE3N2tnb1RBMDJnOWFRR29WTEtwWjNI?=
 =?utf-8?B?bmovMTNGbVBYc1RZbWxNM3h1UlBsQlF0OU5zTG9FWXZQUUpsa1g2RGVMWVc4?=
 =?utf-8?B?TGZ3K3A0WSs1NG4vSUtycFlqSHZqL0NQNWlBcjJLTXFDeVVBK1h3eTZkbm9S?=
 =?utf-8?B?TWZJdWhOL2Jxdk1Pak9NWTVvZnE3WUY3NTAzbkYyT0g4dXRpK0c4V09iY1hT?=
 =?utf-8?B?Z0VqV3NWRVJwK0RXRnJ0aXFMd1VXdzc3Q0E0MXozOWcvVHJaVmhSRkhMM0J5?=
 =?utf-8?Q?ZnUS+XT/roO+rPUOyVMon/LQI/H06qad9SHBv/pK3Pc7Y?=
X-MS-Exchange-AntiSpam-MessageData-1: vw3l0vJFWvEgQr+qUsp1iwas1gv22Bazcos=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c88df0a-faa3-4ef5-790f-08df5cb7555c
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:30:59.1838
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vE4TvWNsvthwcH4i9YEPEZgAtv1IjYhdO1PqD4SWGP0oUvhXeZlakDlJQv8a1zDm2biMjOWX7V0AavSMwP25MVjfFShrFBLYDYvelcsPSN4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB9235

On 2026-12-17 10:13, Juri Lelli wrote:
> Right, I've reordered the branch that way [1]: the cpudl test now comes
> first and stands alone, and the rd->online tests come second and use it.
> The resulting file is the same. On top of 1-10, 42 and 43, Keisuke's
> patch and the cpudl test apply, and the rd->online tests apply on top
> when you get to that fix. So you can take the first commit as it is.

Thanks! I took the cpudl test as it is, on top of Keisuke's v2. I added
Cc: stable to Keisuke's patch, with a note.

On PREEMPT_RT, the test hangs the machine. hotplug_dl_isolated never
returns when the kernel is booted with isolcpus=domain,2. It hung in
2 of 2 runs in an 8-CPU guest. Without PREEMPT_RT, it does not hang.

hotplug_starved() keeps its SCHED_FIFO 50 spinner on hp_cpu while it
takes hp_cpu offline. The offline first waits for an RCU grace period,
before it moves any task off hp_cpu:

  _cpu_down()
    percpu_down_write()
      rcu_sync_enter()
        synchronize_rcu()

On PREEMPT_RT, that grace period needs the rcuc kthread of hp_cpu. By
default it runs at SCHED_FIFO priority 1, so the spinner starves it.
The stall report says "rcuc=... jiffies(starved)". The test kills the
spinner only after the offline returns, so nothing ends the wait.
Without PREEMPT_RT, RCU does this work in softirq, and the spinner does
not block it.

A spinner at SCHED_RR priority 1 still starves the fair tasks. It has
the priority of rcuc, so rcuc runs each time the time slice of the
spinner ends. This change fixes the hang:

--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -4713,7 +4713,7 @@ static int fifo_on(int cpu, int prio)
 	CPU_ZERO(&set);
 	CPU_SET(cpu, &set);
 	if (sched_setaffinity(0, sizeof(set), &set) ||
-	    sched_setscheduler(0, SCHED_FIFO, &sp))
+	    sched_setscheduler(0, SCHED_RR, &sp))
 		return -errno;
 	return 0;
 }
@@ -4749,7 +4749,7 @@ static int hotplug_starved(void)
 		pthread_t t;
 
 		if (pthread_create(&t, NULL, fair_spinner, NULL) ||
-		    fifo_on(hp_cpu, 50)) {
+		    fifo_on(hp_cpu, 1)) {
 			st[6] = -1;
 			_exit(KSFT_FAIL);
 		}

The changelog and the comments of fifo_on() and hotplug_starved() still
say SCHED_FIFO. So do the message "no SCHED_FIFO spinner" and the name
fifo_on().

I ran the whole deadline_bw_test with this change, in 8-CPU guests
booted with isolcpus=domain,2:

- With Keisuke's patch: it passed 2 of 2 runs with PREEMPT_RT, and
  1 run without.
- Without Keisuke's patch: hotplug_dl_isolated failed in 2 of 2 runs
  with PREEMPT_RT, and 2 of 2 without. It still reports "the deadline
  task of CPU 2 woke on CPU 7".

No run hung or printed a WARNING.

Could you update the commit in [1]? Or I can fold this change into
it, with a note in the message, if you prefer.

[1] https://github.com/jlelli/linux/commits/tests/dl-offline

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
