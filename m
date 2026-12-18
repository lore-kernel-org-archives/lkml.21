Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604126;
	b=uuqDOhfrrMGmfOMP+lN4TsJ2N+atRIXqbg95itLwFH3iQRs7InUovuD38vaMowi35N5D
	 u5JxhAW5XU9Exr1z+xYzpS9ps6QL3sLppSZ2DFk3E8uukh6kiBcdgdv8U5M1f+KVJ0/NR
	 w74hJbbq/jUiLR4KgRJ+pTIkh0XQxoczh7tn+HboiqmXHl/NwxM35ZFzigwN28BvISRc2
	 5r7GlYUDUQdUafrcy/NfRjDSXaCJQScCc2k3cfyus+6b8g/L0HfDrrn0RXA/xC96rd0+F
	 xqJ6Dtg7ONXsbs5mUCdr8iJgh2qGhTt0SbV6HRH8H/rQH73w/VJ74JQZ4zxJwc9Qhxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604126;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:In-Reply-To:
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
	bh=ugrhNpwCiKzvCkKyulXl8QuIt+8+llpmWJ2BESkclYw=;
	b=gnKpy6jsRsljEPQpC+mw5baBLbDdWXlzmEjUG+MYWjeOWQV69O+XzX+ThwBeqZ7hNlfN
	 xMBTAYs31B48a3DgGypEla3uHvR4C2PsdMH6kgjwEzpSIPJzsOW9RkCWFXyKtIzHzxZYR
	 uH9oVAT+06Pn4/aRAL9QzzvUBU9F7iVd36q0tSDphehsezVpZ1vlgVPvYP0v+kYzNM3tu
	 TYCtGDakcUjW1DmQhx19QB0SEDUF3/N2DIA08HoQOXzBFBQfXH9S2YKAUKrW362FCrzjH
	 w7kUvKSv/OdyYjKV2Hqrxt12d+21fqCHGbiaqkJR5JIISzSzngiabUWn/3oGym4M8Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=BlHmCSVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.126
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022126.outbound.protection.outlook.com [40.107.193.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FA4606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FA4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=BlHmCSVY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=twxpFR6UkuQVKHlrIO7syCCCpcKuENZwZZ1gv7eREcHKIYa9n+N8PRjlC93hqK2Gtzv9s9I4UomJO+jSQbpYH6aEwVqRTbrElNVhax/PivAPwOFTzCM9ZMSsFPaQG2IrE8E5p2vF8LGD8rpHVHtE2RcD4YJdPmeFwLGc+Akhax0GrcpU+8RIhFOhpGobRys3ShO21+tum4WQ9kN7bJ3OjN0DiFaSi8RGOATlEwwuwRNx7SuESAP5XDkUxUXIXmHDYHxRwFtcLoeBgrSkk1UuR3lhj9GnS4pmL4eVlByjwlxVYi/4NciTMjwgboevGS8jgtpa58QDzswnYhAAfUcqKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugrhNpwCiKzvCkKyulXl8QuIt+8+llpmWJ2BESkclYw=;
 b=UqBOxmZUpkE6BMx2Hkkdlngx1QlybnUllVjUc0l+6Tu7IIDhn7Zuon/UIMX8ZxMKuUZBY1BJqilJomtbb+sr9Hq1IpGP67flIcbDkfY+oxj8BbXYn+CKnZF1AbBlL4febtpZh7o7mzHo/2E1MpHhy3ZnQWdqamwqCmBUiaOiEpp90ldQ4nCXH3LizIUTcFuXekJpZzaWGWyV7e521GFsOz3EiSP5ASgKnU8JtsRLR/+Ed8KYWRf6AY8cugZJa7xAsAeJxAwSjtI6iix6n05qe16zoEHj2tye9tN/j01SlXY5zdd7Y29LrN8pvttig27aYgpDXVJQOkJBwOuiDHyh/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ugrhNpwCiKzvCkKyulXl8QuIt+8+llpmWJ2BESkclYw=;
 b=BlHmCSVY3w6XAidJ9J8vZA0hUZX++Wel5Q6hlPQKkrH+d+H2buMmxRHrMNEiERE+GUOhiD6qi4D6YYrp2OgXAYkZ8o3JIfyDUeXEwuKnnEl/ZTDIi0JHYYUVo4+6soMmDKFxIOWiuPA3sJdKhwGJWVgL0BT0MTGT7ZyABS/zdNzFBE0702KyaW5d+jgzbqKaiGFVX0Fae8H8lLP8hAIwk3XJPX5QfNPs+VkbjJEt4nHMQbG4oTRYXnI2XG1w1wfE9RXW1uO0wauGTsmumKfaGHNTO1YgjO619KdU7RVIIaHJRQfYi8ohkn0cOwo+KXNI7kWqB8uxmmUnbcxHZxLVRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT5PR01MB386018.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:19b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 14:28:42 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:28:42 +0000
Message-ID: <1fd8659d-7b3f-4da6-9f51-19748c84d7de@efficios.com>
Date: Fri, 18 Dec 2026 09:28:39 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] sched/deadline: Use active CPUs of root domain for DL
 affinity checks
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261218002631.799257-1-keisuke.nishimura@inria.fr>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261218002631.799257-1-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0163.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::6) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT5PR01MB386018:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c2381ac-2f36-433d-d956-08df5d13370e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|921020|10067099003;
X-Microsoft-Antispam-Message-Info:
	knQqXP/1pCQNIfUb6RXYG6PjQE9PSkQ1zG0pKmbizpjG0qXRNF1IRTpvefKBhzrAqafpPmdRGoijItvIJ//MYIEfRMHVaaTYLt6DweODQFAzSwjRgh68tRqkXGcxXcq6NEvfA0xsLLnpM45xpo+9ADSeGE1/Bw79rXyMTKlKTz7AnyulHSzCXRzMHa1QeHZ/wr96o78EohOUHTTSLY9bXSA0viIXkzERuiomvUI7YBgXW8tmzek5HLLi7/9X0dcxL8xw8pBZXrdQeQ1LSbHUWFiL0QFavXpAVTc+RVSZ/Ucn8aCgTh/FcFPzigIjvzG8X95W1uIzviH38p7Gez1NwaV2OB7Neqqt57Be0UXYeRRkBy0FcdlAALDdrmhEef4Hfn1LVEhuGmN5K4A1hiIY/Z8NkNrTFIJVWF5ZRECpDY96LtbqLLefdjiuwPy4ldU/mYZr6aljP9T9lhsz7nRuvz3LtQZIBVss5apIdg7q2QRFxT3l8JJU+Q/m0OrP42tQjQc9s7pGhy+LtnlyPTphCHLIuOZjO0KGR72bbaO9XarL1gOFhnxctjv7Eil1HbSHW3KHom0jRjKH82WMqltSKOGcCEgMVLloX6cHjgQhLYu1UB302UbQrcRgLCIvuK7mf9C31pKo564QJ54zkkFwm5H4sc2DW2kIGBPdgVYSWEQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(921020)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFUrMndFTkpoVnBTR1BHU1pNaWV5L0cwaVVZMEkwWjZKekFNV3ZGd3NLRWRW?=
 =?utf-8?B?SlZYN2dMVHJQUTlNWU1XU0JmVWt3VFoxWTBJMHhaOWNGMmhENXUydFBHcFZG?=
 =?utf-8?B?MEtxaFBvVXhSZy9lQy94eFI0WUJ3T3VOVTRsWS80ek1MSStpVlc0YVZqdmtz?=
 =?utf-8?B?Rm4zSE5sT2NKRWV2NFd0UUdaZzlvUHhoWGFKOXpIWmVqdm9aek5rMEpPT0Z6?=
 =?utf-8?B?b25qOHRMczdOSjZlRllSNURyNUlNNlR0aGphemxhNEl5RlcweHg1Vm55Qk53?=
 =?utf-8?B?aEZaaHpGTU4vRDJFOHpOUS9vcGgwK2o2RzZqR0NoV0kxeWFjQk5uaEhnTUdu?=
 =?utf-8?B?OUVUN2lhTzVUZjIwOGNFZmNyQ3pRRUxjSTJEbWlmTG9ZK09PV3drbFp6M2ZH?=
 =?utf-8?B?NFY3SW5GM0JNR2xTeU81dnFha0paM2VSTDI1N3UxenNZekJJd1NwcU04cnox?=
 =?utf-8?B?NllhZ3JzdVhqTDBBWCs5eGgxWUhYNnN1emp6U01ranRGeDhxbWcyZWdnWEU2?=
 =?utf-8?B?L24rYTFOeEY0V2p2Y0NmMklBaGdFVGxWV0xKb0IvL3NReFdLY3RYb3RnMjRH?=
 =?utf-8?B?OVZmNnEwcGVqRng4NHpoQWdIV0h0QW1laG9qbm83ZXhRaU8vNS91Ump4M1ZZ?=
 =?utf-8?B?Mlo3SXd2SE9jcFN2bi9iU3R0a1NOR2I5K3FueEpubDNKOWl2ZGl1YitPTGE1?=
 =?utf-8?B?T2xic1FjUHFHNjlaUmRneC9FUVl5YmxrS3hNSVFMbHV5N3VUTzRpNmw5Y3RV?=
 =?utf-8?B?VTdnQXV2UzRUM2dHeEQ0WmJnRkJVeG11Um04U2dxbXROcXZyc2c2M1lHOWJy?=
 =?utf-8?B?dm1RblN5dFAxNm5OWVJwM0hWczNieGFZRk5RU3lnOFJUVDQrYXdUanpoaFFl?=
 =?utf-8?B?dmtSYmxHNFRuOFNhMHVieEhiaWQrNHZzOFBHaVl0UjYxT2NsQXgzR0lSVnRV?=
 =?utf-8?B?THh5N1paa2g3emxSSnQwaG5naCtacEtyaU9PdXJqUXFlTU4rU2R0R2J3SjJu?=
 =?utf-8?B?c09xQzlSSURPMGZoVmhKUXdVWXRNS1JsKzBsMWJOS3NncGRERUVleW9OQW4y?=
 =?utf-8?B?OHpIVDlZQVBnb0VoQzQzNFVHeHp2N21KZnNrZEdDUDA2RDdwK1o0U0w5Ny9w?=
 =?utf-8?B?dFp0SHdURExBMkhlRG0wVVoxallqa0g0NDJOeWN4aVRweDFQMEkrT2d6dWp0?=
 =?utf-8?B?YVE2em9oLys3S21WbE9nZXVVZVJSYituY3hiTy9yV296ZXNjNytpUEVhZTR1?=
 =?utf-8?B?R2pRMFFTRldreUFFMTB3YWU3NGY1bkJGL2dtc20wb2czcElHd0pFZEx0Z2ZH?=
 =?utf-8?B?QmFNcHZvbzA5SkRoZittSlZieW1vSHVFa0MxcURFU0l2dkFnS0w1RHdiSm90?=
 =?utf-8?B?RFI1Nnk1UUlmL0RqZzQ5YXZsdFNyMVBSK29EUGExYzNZaVNzSzBIUzlyZU5W?=
 =?utf-8?B?OFJHYU4xRXc5U3J6NU45d2JOblhVTTlqVUlQZFZEZlJ2VWdkS2JCUlQ5M0Fr?=
 =?utf-8?B?emZ5MWVFRTQ3Q3ppcnJkQ01sWkp0NTJlQTZRUkc1ZnpleHAwY05JT3ZQRnFZ?=
 =?utf-8?B?N1hwaU85am01cEVzak5XMkE3WUYvSVYxcS9lQWtYZUtqS25qdVRmRFRJazMv?=
 =?utf-8?B?dDNub2R2NEowb0pCZHVURWJocTkrVmZGOHd4N3B4WVNnRFFIcDhVV0VzSkh5?=
 =?utf-8?B?U3F6ZE9wb1dqcWdvRmdyaTNhRUpSbU5DQ3dQK2dkeUtaMUk3ZWM5YUlpY1dp?=
 =?utf-8?B?UUdwVnUzT1ZXam1QQStOVWlUeFNHRXIvWHIwNC9XVmw4UUFBcDZTd01HUUt5?=
 =?utf-8?B?NzJHWWpMb3ZMQW1kY3l5Z2hSR2ZyOEVYeXJMZnRkeW1xTGJuNmFscndQNGsz?=
 =?utf-8?B?clRjY3FaajhDVUZUM3V3aGNKSWhNcUc4ZENQWEEwcHZTTmxzQmRoYWQ0aTZJ?=
 =?utf-8?B?QjJMQjRxVHQzMERnV3ZGd3p6U2xwOXd2RVpTOGFHMmREWi9zQlRMbktZRUhZ?=
 =?utf-8?B?SGFwYy9ZTVN4eVloWU5UMlR0bXNaOGlNRGYxeFBlQXRxVit4THYyUmxrZTYx?=
 =?utf-8?B?c3pIUzFGOHgzNHZ0K1IzMUhBUmdsZ3VCMmduRkNwKzRnQVlOUTV6a281Q2Uw?=
 =?utf-8?B?TCt2NkpaanFtYVZQSmdaQzZ0RjM2TnBmbjV4Sy8vK2tNR2plc0MyM1BhTVBG?=
 =?utf-8?B?eWMzR3VFSzNsenpVWUczOG5aanI5SDNGcW5SKzNUNXlNRWxnQyt4cVR3QVc3?=
 =?utf-8?B?aVhkOC85cnFTTkpDRytKQ3MvT0NPc2JPWCs2d0cxZVk1Ujg2ek8vS0NEMzNY?=
 =?utf-8?B?dkYwVEhrZTNhcVo3bEh5aGs2N1FwS1RwaUsxVytPdDc0NDg5czJuSm5xN1Vl?=
 =?utf-8?Q?PZ0HlUnfDF+mlP+fOasYTL0UXaB5kwP1z0Rp7lx8SCpJs?=
X-MS-Exchange-AntiSpam-MessageData-1: PrtExD9KIdoSXT3YP+smePDQ99DiPya6scg=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c2381ac-2f36-433d-d956-08df5d13370e
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:28:42.0236
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2uezPxQrEQyaVi/45v7rpuSLfjQCikRj05wczWd9PLsB5J0XiGbAg1s5BNHPSVBtjQHv5pgx+b2/UusCxRFDPP5iIY6mqChvOdXl4FjLgxI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT5PR01MB386018

On 2026-12-17 19:26, Keisuke Nishimura wrote:
> Check the active CPUs of a root domain, over which its DL bandwidth is
> accounted, instead of its span. The same applies to the affinity check
> of an existing DL task. Fail the check if there are no such CPUs, e.g.,
> for a DL task asleep on an offline CPU.

Hi Keisuke,

The span of def_root_domain holds two kinds of offline CPUs. An offline
housekeeping CPU goes back to the housekeeping root domain when it
comes online. An offline isolated CPU comes back to def_root_domain.
Your patch leaves out both. For an isolated CPU, the check then accepts
a mask which does not cover the root domain once that CPU is back.

A later offline can then move the task to the housekeeping root domain,
which never admitted it. I reproduced this on tip sched/core with your
patch, in a guest with 4 CPUs booted with isolcpus=domain,1,2.

In the diagram below, CPUs 1 and 2 are isolated and stay in
def_root_domain. CPUs 0 and 3 form the housekeeping root domain. Thread
M does every step. It hotplugs the CPUs through sysfs, and makes the
system calls on threads A, B and C. Each deadline task runs 90ms every
100ms.

M                             def_root_domain {1, 2}        housekeeping {0, 3}
----------------------------  ----------------------------  -------------------
offline CPU 2                 active CPUs: {1}
sched_setaffinity(A, {1})     A runs on CPU 1
sched_setattr(A, DEADLINE)    {1} covers {1}: admitted
                              (EPERM without your patch)
                              total_bw += 0.90
online CPU 2                  active CPUs: {1, 2}
sched_setaffinity(A, {1})     {1} misses CPU 2: EBUSY
sched_setaffinity(B, {0, 3})
sched_setaffinity(C, {0, 3})
sched_setattr(B, DEADLINE)
sched_setattr(C, DEADLINE)                                  total_bw: 1.90
offline CPU 1                 A: no active CPU in mask
                              select_fallback_rq() gives A
                              its cpuset: {0, 2, 3}
                              A runs on CPU 3 ------------>  total_bw: 2.80

The 1.90 is B, C and the 2 fair servers. The housekeeping root domain
then holds 2.80 for 2 CPUs. B and C would miss their deadlines.

One way to fix this is to keep the offline isolated CPUs in the test:

--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -518,8 +518,10 @@ static bool fair_params_changed(struct task_struct *p,
 }
 
 /*
- * Return true if @mask covers the active CPUs of @rd, and false if
- * there are none.
+ * Return true if @mask covers the active CPUs of @rd and its offline
+ * isolated CPUs. Return false if @rd has no active CPU. An offline
+ * isolated CPU comes back to @rd when it goes online. An offline
+ * housekeeping CPU goes back to another root domain.
  */
 static bool dl_rd_active_subset(struct root_domain *rd,
 				const struct cpumask *mask)
@@ -527,10 +529,12 @@ static bool dl_rd_active_subset(struct root_domain *rd,
 	bool any = false;
 	int cpu;
 
-	for_each_cpu_and(cpu, rd->span, cpu_active_mask) {
+	for_each_cpu(cpu, rd->span) {
+		if (!cpu_active(cpu) && !cpu_is_isolated(cpu))
+			continue;
 		if (!cpumask_test_cpu(cpu, mask))
 			return false;
-		any = true;
+		any |= cpu_active(cpu);
 	}
 
 	return any;

With this change, sched_setattr() on A fails with EPERM, as without
your patch. The comments at the two callers would need the same
update. Juri's tests hotplug_isolated and hotplug_sleeper_pinned [1]
pass with your patch, with and without my change. I tested my change
with isolcpus=domain only, not with isolated cpuset partitions.

[1] https://github.com/jlelli/linux/commits/tests/dl-offline

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
