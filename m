Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069427;
	b=bXnKJnEAcwfRWXQ2CbVvTEGXHdaxhiehZSM9UFGmVe1JdxNHk6J8SbwNgg9cq4xdHTQ7
	 xA+OJQk3ythBTlHg+vDKo/HHzfAqsq/hU9LcgfQ+bEVErvGjvVRvwJfmWMW4a14HFf9cO
	 Uhp6eTlvKaqJGs4qVQ/ixt761nXKTnGd/Q1YSKqY9vV+4vpi5jRyog+jfcZlEGPcKYy/n
	 rnIdOiQc2BQkqfKJYMZkdyg60oI1+AtvkSBhqHoYXXyOOLcBpkzNj5Hs7IOBHbtvCM5Zf
	 SsPd8Myva3jhP5ov1eQhxbgXiiSNyu2Fn5EiV/EY+HdSQlg0/AwKEjnqIxH829DihOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069427;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=9lYcdhNFNYpU2TBBijaFIoMB9YjcYwa1jTkUDeKr6TE=;
	b=tFBt6Po2ch0EC2xvyilJc3PQdaPzeTYQ+qjMAYOFCTdTy8H49wXZFH6UNKEItCznT4EN
	 C/bXSgQfAD1PUJxlkAET4BsZ4gItaWTKhAb73VT67sgT0ZDepKVWAWSMqp8aJliyDuTdJ
	 FRI5Yo/tM/i/8nHL9sHRYZsAVOyVNYXYHrf4cvbTM/9dPopz/5OwzeMD8c+9c5B1903wP
	 amUqEJ0ls1dsPbpil33XLHtqUXzR0HWn4HBtInjAad6XgTZ8Dye2utE9m2z/uUkFPLMCF
	 qRKFLfwdJLWbwLYNDZqWVEu3XrcV/okTmUF2BdL2kFWE+x3Cww8J7CikQtxC/VepJvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=FPwOIWc0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.103
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020103.outbound.protection.outlook.com [52.101.189.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57066606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=FPwOIWc0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jkJwzS0xL9817fygDge9Mbp8d31DN++dSgT7MMZ0nfXHD1Kbq2IBXJBQHrBpk/FT7Sn+RJQw97Ab2U5rErP/iJXvXnKxTmkNUXscET2LtqZkuKVI7f0L67ZJdChXBcz/xGZyamhyXiSHz1oXFRgm2DmEq47Az01zMcL/D0ouGAZh8M+p1mypvvqpfc4pPtgXlHsMb2OOmz5duaKbJFZH05b2qHKsBDFmGSqY76Lxti4GB1K2sIhe84O0zJofq908kQum5QIEr399y9qkurPMeSNJZCe1P6vCU5ec16ZRZLsAgfxk2S037GOEM0gj/517eZW8oOwBOSV7yLloqutzgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lYcdhNFNYpU2TBBijaFIoMB9YjcYwa1jTkUDeKr6TE=;
 b=smFyYr5r3PUhctZj3M/OC1dXcUzmcVFCaYSLAmGoCUbmmx9K8RpAzzI1xgzRMzTe015H60vrs3Y/56WyO0Jyx1nuIo3P9j3QpYQpY0MFcjrM0f5l3g+Mq6Mx+RGj79ONWtNVSDoQX9brsp9RUSuYcoX4tf+LuJPUSh1UL1YRJAYpPeOqY2k2S6k9PJ0RiCc0rbZcwN2zJrMqDGF+OjCZHNsbxdDN5WCDQU1nKR11u+2KNmmezGf9rQ7W2oVRrMpKb8Oho3+PYlCVBA4NxSAOas8f2zyuXmyr60HfP4UzLJOS8mvF0dJGCFuhF4Ogezz5qhu6YiKQP+mYKc+8rQsUkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lYcdhNFNYpU2TBBijaFIoMB9YjcYwa1jTkUDeKr6TE=;
 b=FPwOIWc02o8OjNQAMbXbZ77U6rpGd9CkFNVK8QESxQbqT7D+EXmO5YNvdE1rPqZIBWtOTE0bUNSV3Jap4ROi7dtm8nCBnx0IyrPPoB3cz87zvJP8XrDs5LV5Oi1/2+6QiZmWHK3U4ugg2TP23v1lbyhRX2k7GXK99QHUABq2TwnAXVC+HGN/wuffESfvwEbzvkDvrGZpphacp588dQd01S8IBq2FX8BvIVlN+02GhMyiHRGGZW52rhKlYwn3/+hw0eQlNz0dF1GTvPi0nDTCd+6oM5A6aqN/HP2lvZl0tbs/+cjUAvRhStYTBt+vtt0V+SwNjwwj7EltIg+pVJYttg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB5810.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:5c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:10:23 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:10:23 +0000
Message-ID: <629cb1c3-f8a3-4d00-a280-6fd085aa5938@efficios.com>
Date: Mon, 30 Nov 2026 15:10:21 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
Content-Language: en-US
In-Reply-To: <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0175.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8b::21) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB5810:EE_
X-MS-Office365-Filtering-Correlation-Id: ec9da0a7-4406-4996-5ac9-08df4f1df72d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	czCTssZyn9mQ7xRBYIGJnnkzIjwNar4/8CioHT10NALE7nUVjweoed68IXy4elSg0YQ2/lFDZVPUvqCI5HOKBmGC2HUaLxOno21menA+rxHiEmdO6dCoQK2QExNRRkiyTazfMFx6TyZwOoBEwD0CoQNdknIXzX8z/fDDAf3MdkljeKu9IiK7DW6j1HzDUlJcC1Ya70D4bGZujdj9aSWSIzmVdWb6xSx2FijljPjsDV8K9Tl+XKe/6S+MywulGj2Up9dez+2l23suB5C3jpO5ymbAH6rV7t31VI49yG8hNYUVxAcPZ+l2Qxa1PTZwGDTjLJfGsYeTfCSffecmiQOOT3ByVmhP9KMnl7PueVng5yaJK0AKAJyHazug7XGqitihSk/8d9k0xv0jQStvk0GfZ1TNhg10QTzRu4i8uBveWg01nvgrpH9Tby4pzsFGBipZl1d2fbKAEATBKVG+ZeQPeIyfbcf7XrMm2e/sA3XvgWfkZObhBHyP1tbJ6BKF4hiMNnDfIT6Qh08agHklZd2+j5wYob4LtMdcQNhFz+dk5IZaCmLOT1tSMsiPPaohFFoIANLpR2RaMhSCnHurm5g5anm1NUjKdZ4DVx2whqGyLQw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzY5RFVRKzZMZE95MlJFTUFWM1hEaDM4S2p2RTFVcXhwc2xFMUFHNVhPTlpW?=
 =?utf-8?B?MysyOXhQL2VjcnpyTnhRTUtWMlUweHRycmpiLzdycHFYMzZxYk5PNTd0eWd6?=
 =?utf-8?B?SWpuaW0yZ3BjbXhINzR2RWJJL0ZOTjFWQkZ1SjNibVV5c2tqTGFHcTk0UVNV?=
 =?utf-8?B?WHlra0N3U1JSNE92R2FSeUNMamd1TmUraU1veklxZnRnZklpSDFtbERnR3Ay?=
 =?utf-8?B?a21BWW5VVDNqbjYrZHNGVTdQTmxQeWYwVDFmMlMyTkVqZkFWNzB0WFJkbUFa?=
 =?utf-8?B?Yk43V2txYjVSVDhqZmRLaFJtTWtFdDN6dnhUVUFTbUI0elJ4YWRvTDNINjRz?=
 =?utf-8?B?RytEZHU5T2I1TmtLLzZBYlowWmFLUTZpQ1VQWFBvZW4yUHc2NE53dEdWcklW?=
 =?utf-8?B?TVU2dzZRMzlqS3VWTU5yV3I5NlZRVWFxMkN2WlgzUk1tMnV1Qy84VFVRY2di?=
 =?utf-8?B?UnNLZ0JKVmd1WjhyWUZKQkhMMjhnZHpLSWFKUWxMR2dWb1ZYVmtkWE9uUERX?=
 =?utf-8?B?UXFrQkptOXNpdmNKclhGTXN6NUlPbkxwQVlDM3k3UVU2MERaN2N6YktsRXU5?=
 =?utf-8?B?YzFJUnBUbzBMa3d0UkYvVGN1eXp2b28zeU5lcXBPeG1SY2pieXlpM1pBS0lQ?=
 =?utf-8?B?S1pFVUJySDVDbjNVU2tZQ2NVVUFrd2V5Ny9tTWRlNnJMQzhPaHRiRjBzTXFp?=
 =?utf-8?B?TE5CbmNENjIzMmh2SGgvRldBeTlObko1WkVtZlNVTmgyT09Zc25Vd016aUJK?=
 =?utf-8?B?Qnl6TDQ2dGNXeGdNWVB0MGU4TmxTNzdMRHRvY1ROT3JlbmxnNXlyM0xTaG1I?=
 =?utf-8?B?Z05nRDRhMWdaZGNTMWtha0RWTzZpOHJJM3pUcXRoUk1rR1hlNGVaODhCUXFj?=
 =?utf-8?B?VytBWmpUV0NZU1FyZFhjcFpCNndDcU5QYlQ3Q29QNUgxeUZTczl1bVBqV0d2?=
 =?utf-8?B?NHRrNTJXNDJFN054ckh3YmQrUDArMUlleklUaTF1ZkErS2tnRTlUMFEwZ0JG?=
 =?utf-8?B?aHdmMGhQaDMrZHhrbzZScHppS2ptTnFwNTVYNHBkbGwzOGhLK29WNm1KQktN?=
 =?utf-8?B?YUkrTE1wZnJYUHZZZE42VUhGZHRrZTVZbFFmbC8vek9ybUQ1dUNiWjRGNHI0?=
 =?utf-8?B?ek92c3dOSXdEajNXeklWZnpiTEtrdEs2R05HRDVNZGQ2UmZ6b3lIOE9rbERz?=
 =?utf-8?B?WEt6V0lzK1RpSENXeW16T2VzQ1FUQWRBZENvZzFkTldxUzZKaTA5WURoZFpC?=
 =?utf-8?B?ckJYYTM0YytLVitPdzBZU1Z1ZXFJTDgwM1FBUTlScUw2Z2M3OWVDRlhxYXdw?=
 =?utf-8?B?WDlXRW9yLzZ1eHVIZGJuQlhiTVdXRzJTUkQ5TGlPeldVZEw0Vmx4cEY4dEtY?=
 =?utf-8?B?UlN1MkRNTVJXYVhnZ0JPNmVkSks2TFBWNU9GcDJQcDVsYWxWclZFejFvY3RY?=
 =?utf-8?B?K0NSVitZMVRoSm5lMU5YM1ZpaWlsR2RBMDlmK1hCSjJzODZ0ZURDbHF2TzlS?=
 =?utf-8?B?bWlOSHk4bjFYaXZYNnFWRmtBd2ZTRDZQWi82SWhJV3c3MHdHYlVBS2VvNFlN?=
 =?utf-8?B?UzRUem9zRHRxdHlTTFBEM3RkQitBSkU4czNnTWhsU2x2blpOaHVoOEpja1lz?=
 =?utf-8?B?QjE0SG0zZllwdk5NYlRjL09mL3d6c1B3ZFBGMXlUZzEwaU96cy9NOGhPZitp?=
 =?utf-8?B?V1lmTEw4ODdNQzYxS0ZVNnpFR2JwbHB6dDc5MnFtOWFoU3o2c3lhK1Z4cTdj?=
 =?utf-8?B?ZlVRZ2NTd3h4aHdvZ1JERHJsT1NGZVFJWDNhZm5PNm04VGFCZHROTTlzN2Yr?=
 =?utf-8?B?d1c1TC9idjM3azg2RHFZN29JU2tUaGY3V09yZ2RTOGtsM0Q2VW1SWm5aTDh5?=
 =?utf-8?B?ZjFwaHZzT3QrRUZnVWx1WlhFelVPck9HYlR5TXFiZ2w5b2Y5cHNpZndmc3lM?=
 =?utf-8?B?SjlkV09QeEEzdDg1SXRwZS9uMFZkbGg5VGxMRXg5eVB0Z0xuQU5HY2tXaHNs?=
 =?utf-8?B?UzdRbHNvS0VBQ2xmb0xEQW1BVVRDOGNlSjRzQkoxaU82amI5VEk3NUVRRUNa?=
 =?utf-8?B?ekRTRyt0VnRuMnFvNEpnOFJiT2I1SUJBck55cjNBVWdnK2pFVkZkcG9KTDRp?=
 =?utf-8?B?eTJhVVRmRmlUWGZhM3l1czUwbWVSM3p4WXJTM2lQR0lXVmNHUXJ0VUpiOVNS?=
 =?utf-8?B?NTZTSFFFVWFlcUY4Ly9sWjZTOW1lc1VQcHpCUHdNVncwK0pNMXJLK0o2MGhV?=
 =?utf-8?B?aFJ3VWdBOHl2R0p1cnRiOSt3c00zcVBQUXZjY3ZjM2ExcDYvLysvc2VhVjhJ?=
 =?utf-8?B?L3NFc2kyTTUvMlFLZHVlenJLbGNSYTlRQmZXTnFxcDRxVVpMRkZiaFUzVENu?=
 =?utf-8?Q?ARNCgt5BuKe37vjA=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec9da0a7-4406-4996-5ac9-08df4f1df72d
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:10:23.0688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i2yX9szOUTzmxDvvE0qC97dPzDZsxTouYZxHpY8fj9NWZ/ELsGZsVwxsqNMq7yfIFdgQfZSQAZrvyXkPWMJqOPEYDouBdAuXKRp+G+de88c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB5810

On 2026-11-30 14:31, Mathieu Desnoyers wrote:
[...]
> 
> 
> How about the following idea:
> 
> Introduce a new vDSO which can be called periodically from NO_HZ userspace
> to note kernel quiescence for that CPU. It would do so by incrementing a
> counter in the rseq per-thread area from userspace. Observing this counter
> increment would allow the kernel to detect that this CPU was running in
> userspace at some point between the two loads of that field from the kernel.
> Those loads from the kernel would happen from remote CPUs. The running thread
> on the NO_HZ CPU would be guaranteed stable by the rq lock.
> 
> Let me know if this may work, or if I'm missing the point entirely.

Except my idea is kind of dumb, and Valentin's approach is much better:
let the kernel keep track of this on return to userspace/kernel entry.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
