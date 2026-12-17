Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518873;
	b=bMOaEo4/Y25snGvjJ1k7IMCUxf7L143NTh7ktSCMm8EaYVx4oozGaToQSOLxHmp6I3KS
	 tnIlLegZERZP+AvR3y4jjqxSEbqh8zX5eYKyvksdzBm2YH5N473TJDFH2+ckJpZcTlO26
	 CIVD/W0zyJdkL0tj4KdLvRxIBaNPy8qi6yiV26I9peQQAlRJ+jYxBaRb0rviZbjXRZfD7
	 ivgHFIb65FBB4yGmurIaHNftCJLTJw6xViBMWJKiA0O8xrM8RQ+ZSrC5af226Sav4ZlnI
	 i9Vi/vMhbCrQC0xbrWcBp4GvZI4VfSLvWdBoH/ET3yB/yXP0iEK8CqJ4STpj9utwjEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518873;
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
	bh=pfOhZLa6bDkP0yLdPx3mqbePFAgsGB7G4BUdFR5ZAOY=;
	b=C2OWhbGqHNV5BXQWDE0ggl2kl1h66N2fItBmKE8vfFXETWfEC2TUrZWCMa+4QTRGAMb4
	 w3SLq/va7BCnrgwd5zC2Bfk/VXk0UK2YtFe0vuU1ZFYvVPJBbaISDBW2cBzc5koFeB/km
	 VFJQCj6HoMkEU4kdOQavE6jb26AjcCi5pAWPiLG1R9N/Ahim/U9l1HK2wtCPxIjGIsNCJ
	 k5Uefug70oXdPuyryrKZLPwi82DX1Ji5mLJl5WWurabw0bQSA0IvaAP9V2orgastMVIJm
	 d+ASsYp2bMiz/viGdeRAFi4U+ZHm00Amlug2r1XNyYbJI8KWRMBcliWUMSmEvg4nHHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Y5BTzTb6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.119
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020119.outbound.protection.outlook.com [52.101.191.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8489B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8489B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Y5BTzTb6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cWBDua3RWG5mvr5JCzd96ypLSjQ4wMwXbhfWDMj/UJzmEJ/0s94Ce5QhZtShS8X0B5iWU8c9qd8Tima1u812z8uhDcU+gq/LIwGhrrEZRkz0BX7GLaOykr7nyKp83TZntgx8L7wyIRzGwj6MgqkwRp/Do1U2TynwV8fS37m5a5uYeeiyAdjBrllJ8JYGbYaIKb4YUXYtA2Y5v4TXS8BmHJMpx8I18bzLg7gCxwFzl/9JKuVUY5/+6bs5b5PF0781dBBNDqvJ9TqQ2JC7Pco1PnBJT+msu+Ktnk52XZlH8u2oeEEVPRCUp4ROYAPvGCi1fW8Erx2bSG3Oh3u+HWwu9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfOhZLa6bDkP0yLdPx3mqbePFAgsGB7G4BUdFR5ZAOY=;
 b=PONoo1wkiYpZBADdRdhrKQTr+Q+xjgyhwt+EV6NrwGACwGspBU3phqgelgGB4b/da6K2KCRVjnu/Q3fY2yhKqodsUlbQci5luKEdYihhAdcJuY46DNLhdeX/LjPzWqLndHmE13Gm0LXoJwVXuMVJN3/TfnKtKuzZCcLtxygz5/XmKJwG7XDk2NsOwiMbHupV+qIV8SKuvTb9DneoXSoRP2/RT/fGNWzBrjShgRL6R4H1a47M91ZrcXRGLcZwJlxHFEBdYSWr5zIqqB2Xovgc2v2piaCxWNxjyOuQN6WrUDZeH4ivwY5Cz0jruaSq9ytzOF1HCGRMWgaH1HdR9tbLMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pfOhZLa6bDkP0yLdPx3mqbePFAgsGB7G4BUdFR5ZAOY=;
 b=Y5BTzTb659WAQbP1uM/GchthUWljybDufnwJXqAup1tv7GUU9WnSCbQpA0l40AW1cb7otBAZGQTNUxZsC0guQbXd13fmxT+Dbgkj8vLh9X/ZzyMuMrA3oaOght/cFL9FrV3vbmX6S+Wt60f88omgjE4bfBluGnmaf8fJVQp9k6E8wQkceGa4hAFw5FP2tPdSXmRWNzc1qmA4wmxp1CpCcU3iy36IjQAMJTyKdAhEe5ywILiOZ49ScXvHKJlN8gSOp7cFBQDLEmI8wypXE6KyzWJsZFTHhMf9ApU6KNomy60KEmG/Z06W49QxKSomELcG82W9ksRDhvEliDIs8ltowg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB11221.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:12c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:47:47 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 14:47:47 +0000
Message-ID: <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>
Date: Thu, 17 Dec 2026 09:47:46 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
To: Juri Lelli <juri.lelli@redhat.com>,
 Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
 <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
In-Reply-To: <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0052.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:82::34) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB11221:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ed2f577-7d26-4616-f240-08df5c4cb744
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	AOHxaI1CCYs/4v1vVZ66OZsavs58LjcVKy+fBQyPu8U10qquw4HeGynyZPXmyIMWLKzgRFlmilQNfpkXpdYaJRdJ3T+EC3JG6mORFsgSDMceIqjCMFUD5F7lwlKN45el0JCnItyFGpYlPqU9YsnhloyCPfgYngc3aBBKLeii15zlgust90ZcE57kTc1qgC8pXKtHPltFN3W1HjDDivjFAuMPfEWH1K1PAm/uC/VHDIw7HIflFo1InnhV8N7KeW4MfCOn+u9UAxoqND5bTLcmyWYd/yOLhthBp+WsJUNkNGYBo53lUzHZBp2PIrUAlerDx0tPt+CQU2EOKT2HO4QnJcPWTEzvWineax5sjCzcJkLwpYczuK9MhyEJlgPvwu0AUMLKA61vL4umfXzwBH6Ll5WnnuUO/jXjENKFC5oVDtxGBorY/Mo3+bCyhrRCv0gD052by7rzWoCf0BSGrz8wkf/zQJwEKzgrpYVjRr0cvp/icfK7PszHSzblnZKliaZ15GHlRHdovX14Th1HVNiISyqdk5XDaF1fQDjUsUUiykmx5fBJ99uKIKbIkeWj5jKCn8bq9aswfYSRM92RqbqRRwBhm9aoJ2ccGe1S1uKywf8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2Q4UWd1KzRkblNkOWJLUFBvcG5tc1NOeVF0dWN0ZjVCNnZ4VXg4VHdueXlq?=
 =?utf-8?B?TW5NbGFOWFdGSTZhTEZiMjh6TVkvYkRsbGxsZmxXaUdEWXhTUFFDbGRxeC9n?=
 =?utf-8?B?dWtxdTZUdGE5OEdLTXRVK083Q0h2S0VQWDRkQlVhN2haSkprVit4dm1OKytr?=
 =?utf-8?B?WER4b0JMT1o2M25JaUhDeGVaSUlmaGxqMTBjWTkrV1RNeTIvQ0Zwd3RiMVdn?=
 =?utf-8?B?Q21VN21QMkJoOHZiMkYwczZCVjZJUnRSTk9sZ080TDVLdnlSTFpuY2lub25x?=
 =?utf-8?B?dlg0V3BCN2U4aDNwUXNuRHR1OEFKYXAwWUs4bXVFWHJNamEzZnFNRGcvd1VH?=
 =?utf-8?B?VW51NTgxRGI4aStNRC9IbExtNFJ6eUoyTFZqMlZudlZ2QlZsZGlXbHF2VFdi?=
 =?utf-8?B?WEcvYmdxeUFYT29aK1lOc3BmcVJyMXRIYVc0Z3l0RTZkNmdXbHMxR0F4UXcz?=
 =?utf-8?B?eFlZcWNSbUdnWmIrQmFkNFlYa1FseHBlKzBveXhwK2gwNFpNQ0VxeFpMcE4v?=
 =?utf-8?B?NGJsVE5zNThBSUd0eWhTTkdtWXp4Tlh6U2tJeURyaWVvUGliSEJYNWhFMjdV?=
 =?utf-8?B?QzlMeGJTZzNCL0hJOWZPRTYzSkREaTBJV2ZxTnk5YlBodU9ENU81VTFDdTVV?=
 =?utf-8?B?cnowZ2xSbzZwcXprNDBDSkN2ZXp5bzRBMFZmTmVOYWwzeXpYQ3p3K3pIZVdv?=
 =?utf-8?B?QlpueUx1N1BSalBFVFAyalo2VVhmOXg5Y0Vjck9uTTMxWjFOQ2doczlZN2pC?=
 =?utf-8?B?eXVDR1dpRVdmTnhtQWZtbWlqeDVjSmN1SVVobnFWajRPRWY0WmlUVkNFcTRp?=
 =?utf-8?B?Y2JxTzhtbGN5djdTRXZqNCthNEExZkpwWEdWMXJyZFdIdHVsNUNOdityc05h?=
 =?utf-8?B?clhqdit6TXdKSUNhRzVtU3lncGVNVzNsZ1p1eTFwckVkTlJzYWpHazZJNlU5?=
 =?utf-8?B?T0NFL1EzcGpBSzhETnZOSkJ2U3lkUlpqa0NMY0tTWjVHRmluM0hZRUtVL0tG?=
 =?utf-8?B?MUM5RjNQc2ZIVFhnV2ZiMDJzRisyL0VLeVhCZU5GYkJlWUd5UHRQTlVDZm5t?=
 =?utf-8?B?eFZXeHEwdHhmcThPeksrcEFiMlBqOG5Da3loWHRkZWRmbGhtUGNxL3RZRE1k?=
 =?utf-8?B?ZE5GZmt1dEtBand1eWs2NlNPczJHaUlJWXlCbFZhL0JaRE44TjZzcnVJT0dh?=
 =?utf-8?B?UHljc0RyUHo1YzZhd0FHdzByaXMrVkRCOENCQkhQY1JwVDRpaTRDZ0xpYmYr?=
 =?utf-8?B?NDcxeTBJTG11YkZrbURzbW9JNW1BNnJSNFRXSnJ3SGVEbGZhRW15ZjNmV1Av?=
 =?utf-8?B?cTFrTml1VkJaTFV2ckxvdEVGNGdNRTJNTnEwQVcvZFdnaEx5SW5ZR1owWURl?=
 =?utf-8?B?N0JKdnJjMzFRbzJDR3pNOVV3cTBJVXE5VzB5WnVyOWNxQzYxdGE0djN2VzVt?=
 =?utf-8?B?ZWp1dGNacU56SXRiek5jTW1iRUhTR2FiM1JScEovOUI4YWRNaW5YVG1Hc24z?=
 =?utf-8?B?dW4yUnRtTTF1SWFsdGpuMmRra3FUc0lKek4yYWxKeVBQdXA2VDZ5SVR1TXow?=
 =?utf-8?B?RVJOek83VEhtL0ZGeGZVeXErWXJuQ0NOZ002cUpUeEltdC9Ea1E3VUU4ZmVw?=
 =?utf-8?B?cDJsMldaNXdYVmxBMnh3d3gwSFNrOWdaSmFVUmJocGNCMWFhVWY0NnFINDh4?=
 =?utf-8?B?RVNNRWNqbGhCOFBHSW15ZDBFeUFVaDdLellZNmtLU1JGd1dHY2o1NEYvMDdF?=
 =?utf-8?B?WVNBWmtvTHB5Ylp2NGNwakZUM28rZEtvTGREcDhYWE9qbFVpRk5HWVlLWjN1?=
 =?utf-8?B?SWVXcXM4WkM2MVpqU1F3eUVieXloUG9tWXZmK0QzUzFwR2NiSUZCWWFwek1u?=
 =?utf-8?B?dDJjcjFZWkViL3dHekYvaDlMdnVaRVMrUk02bGd2VkdyN2VuMUlHREpSUTJC?=
 =?utf-8?B?S0lYNlg0K2h3a3JsQ3FwT2hMcEoweklOV0RVaG5PUmdxYWl3d3ZreG9NQnNy?=
 =?utf-8?B?V2FTazNRUElMTFhBL3MvV0RCVzBERVAxRVdFU3lSVHJFUGtlNkFKN0R5OG1n?=
 =?utf-8?B?V2k4OEw2SytmR042S2RRMUdqMXhPSWxuc2lGT0JKZDlQK3g5RVpEVGUyNkww?=
 =?utf-8?B?ZGdiQUtWUldoT2ZaelRPWmJrdlI2SmU0M2dPbFVreVp2cVhFS2hBa2JlN0NM?=
 =?utf-8?B?dE9ub1lWcHpNSUhRZFJaWS9KUmdFclRRSjVvckw2YkpwL1hUTkgxSFo3bDI4?=
 =?utf-8?B?RkRJQmtFZUY5Wi9WOVozZTNyV3hwWEJJbFhyZmVTWSs2d3IzaW01eGlUWHh5?=
 =?utf-8?B?NW01S2pJamRad3pZOWczNjBOWlJMbEtkSE9JU09PMTBZb1d0cjlEWEZkSm1t?=
 =?utf-8?Q?QWK8hu9p0zFPBmlXa0Xl5Awkxzaw1lJLt2nfh?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ed2f577-7d26-4616-f240-08df5c4cb744
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:47:47.2858
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUdzD/GSzfqE3qU/G9UIV+8oLFjfvIj7rJF90iH3oGdWf0TBYDaNUtdMxMLc9UqHudjuBMiMi9q+MnPur0j9Ektbj72sdU/myYxPQK8W/Rc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB11221

Hi Juri, Keisuke,

> Mathieu (Cc-ed), this one is small and does not depend on the root
> domain rework: would you be up for carrying it, with the cpudl test
> (the second commit in [2]), in the first part I proposed to split out
> (1-10 plus 42 and 43)? It applies on top of it. The first commit tests
> the rd->online fix, so it would go with that one, on top of your 16.
> Keisuke, would that work for you, keeping your authorship? Both patches
> need a v2 with the changes above first, of course.
>
> 2 - https://github.com/jlelli/linux/commits/tests/dl-offline

Yes, I can carry it in that first part, after 1-10, 42 and 43.
Keisuke, if you agree, I will take your v2 unchanged. You stay its
author.

The cpudl test does not apply on that series by itself. It uses
HP_STATE and the forward declaration of read_online(), from the first
commit of [2]. Can I move them into the cpudl test? Then it applies
without the first commit, and the first commit uses them from there.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
