Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953135;
	b=dz/O+0ZOzmYRIFaIOYtYLDTWv+yejDZl/9WubNnqzjjLA0Y2HFbraLQ811ZM/hD/NVv0
	 J8lAezNGHVlUCdVsYXnImXIKbjWLloKA4fN+IzpsT74GgyUSFxsH4l8umqI6YZ4GCtb2I
	 VwAgeri4B/nB82ou2mIRh7xdDjHOGz5CYk/LDn9nGiqWWPuJZ2xIyZlynEJidwdAJHcA+
	 +rKQWePkwgPBgADbN11MM9XyRbSfrEkNiMii3Gt/6ZDNY3E5bUTWz51Z1hdppAu9Tk3IM
	 raF8LmEJTwqD+z/siEohjGQHOhet87nvPPm5HDWlMC8VOBqx7CfXc2iaL7Z6FGIlcjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953135;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sRQZpMxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=;
	b=SL14A63E4EswIN7ecLlg/pjzUr8rSeIPOddVCFqdZeOMDXRJo3KoFH4Yh+bgvgCwAv/p
	 i3UlvZKW3cU2r3VsXZIeHR0s4pfAlOtL58E3W6tVmPOwzUtI1SFtOum2DXjupLDcOq8qe
	 PUOgZiyuOGLWC8hbNkroM8s+AbZ77teOyJge0LtiTsmEsMZbE+tYgkHWTG8xMwlYfjq+7
	 ayQIOr8o72IiMXy+R7P6+tKIhHXfsJ7xdPSUfpysMwWbuvZTmveXRVmc053WyqyV/Ld0t
	 f2FP6pSez/890q3dYSdg9OS9sY2qAiTjFs+1ICLwImtAjPhp+F5Q/RAENtWBYVTVwZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=axTjhNmH;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=BPVCCDjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9055A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9055A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=axTjhNmH;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=BPVCCDjk
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMENYLF046476;
	Tue, 22 Dec 2026 10:25:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=sRQZpMxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=; b=axTjhNm
	HYipQfDPB7LC6/DNRfouAmKXJpZKORY2thvOydnuOwfbzgzA2OrArknsuMZPuyWU
	mDbd8hHNQRvxt5ChvFgzcrjJLvfPbDnItn4M4BHYS2eEf/EMn6mb1rZdKbtQFA2f
	FCpGpItbYEehygh5/Np96MqJK0Fn2rSo9lfeFa/ePAp5HuXg4oXxtCNQSazpfpc/
	c/kLU64cg9jGuLv25bWVEK14p5P8DffVKVjfcfHC1eiAmzzXrCjYnx4gC57ldJSs
	DhSCU8HLA+kY+UmjeO1jL2bmF/9EOhXkps5EPF7Ggsk9Ska+Grd+gMkNbdeLdgs5
	/H2UYtFc7bWCgIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=sRQZp
	MxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=; b=BPVCCDjkzQovt3dSK+iv3
	VIugy30JmkSJ6WB2o56+Yr27Zd8kl6XyGfggqB2nw/2f3vl3k3UdzbXJQVORgWip
	z/R+0XXlfbZ3+DLwEWbH1KO7vn74rpR4VHlcnR8snlHtOSvpDj0cITM7YVTpBpnR
	19WhUNkWu6DkzAa7PHtenTsS+TGOkwnjulcYomzhygbYMCiYQ2D7pDhuG4Kb0yyp
	6aIj6sAAGySgIC2CM4GT/+yz+Gv8Zz6xKnG/U+JY6pjrQwcbqBSMCKPanem0xpO5
	ilFvR0VlZuWGywO4+ubBAMdk7q8Q2sd9QmtzEkHCQ68seHR8+OXOPZ1wHp2m1yC/
	w==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011004.outbound.protection.outlook.com [52.101.62.4])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mfqqs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:25:06 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C+vpYEtTdPM3KO/+3MvFxv6v0r6NGEKadwoSoO4ihGb4hHE9rOuU1zwjBNsk2PAd0inqETV26bnxgS8oPDE/1vkD0BgQwSb6T/yh2JmTVVWGYli3JlL+G7URtt817twUvqui4rLrXO7Cvabpj6h8bub0gCeRzjH8BxXgypc06bSDszEKx3sWUPnwyCSymphgPFDlaG4Cj95804V8RlRQZ1w9YjXOCKH3uR2IL/m+adzpoKTyZ2080STGYNG+f1H6sGuz7tgfhSteQQ7Msqwhszqf+7o3ZJX9865GL5nTA0/UHgCpOQBMmEspqaFoRTfE3RA6ptKOLkoGvq57pOK6ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRQZpMxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=;
 b=ia+Y8p5bXuc4iqPE48WIiRzSGsD3BtAbzr4vs3jMroO7b8RobxphiXHKE2fVxq0qe39stLU68LDJHnvfpI48/638HTL6Ugoao8YQTMftAfrEDPwowbC7UEgiY8d8gfEN86pgYYeK8yy5nkWl/muZQZ97zIu5X5iT+9nyiu+GzApOfJj+f6Z4GZy45M/LtE/HXLGRNJE4bUCtMjCis+HnMx7UJ5LDY4eRby6bIMAl6Cj6sZ0eLWwpph2rNvrBK0N4+B9izGWhsS/TizXN4IdXxmOSpnQoxcPg1z4EMGo6FW5MVhxMSmPywYUPps+NUVRduaYJbj1/60dsn6Fw8lB1qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB5054.namprd03.prod.outlook.com (2603:10b6:208:1ac::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:24:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:24:18 +0000
Date: Tue, 22 Dec 2026 15:24:13 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Palmer Dabbelt <palmerdabbelt@google.com>,
        Damien Le Moal <damien.lemoal@wdc.com>, alvin@pqrs.dk,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH] reset: k210: fix assert of resets with a nonzero ID
Message-ID: <20261222152413.782285ae786413f6@analog.com>
In-Reply-To: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
References: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA4P292CA0007.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::12) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB5054:EE_
X-MS-Office365-Filtering-Correlation-Id: 99afb2dc-a1d9-4fa3-7137-08df603fa517
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nOf4E2pBEc+nA4seQGqjAtnJriBG30aTEz6zuPdPsWpYCj93dWoVlaftjQQxAHdRSUY15FypO+1vubo09sqBT+xS0BSdnxdc2Y3tvAtlKYU5/ZMD4/cruHyubPwtvMFRbKBIveaVwZk5tu5EPeqHnDnjOFv6mycyZIDE04nJM2udKRLlDmSL+drRC/Bbh0g1xB3jdcBQCvJjUwH1pf10DBUdyBafxgY7qHLDVoI0p2oh1xUhNQ4B83kRAoEBh6IVDS8RXmaH/ev00tCHdeNgLbchwOHhyW/QlMSv2oZo1tDHrT6icM3vsAHEd603IaivNcU+b1nj+ZmLDjZgV22N16jZB+0KWx5THcHkh8oA1z0oMj/qFqDE6mKihHZlGUARwud/WFBJsKNyit1Zz6VaXRmNnQeymvQXKXCSrj76OSDpKLeshNntZgJsIG8x+7e3fAjwxLgSBt7OS/b/PBawW7m810T1ARpOeaXTZjJ5SXiVE50tKgivhc4Pf804omnSmCbChrQlz4mWuc39Wp4Vo5E1ODxLhjNDP4hdkf53B/k8E5w+AO5nbMr6h2WLQaMSsj330+dMQFfLnlncRqjQTicVWvVQEPvqYVsejtihaS9GbEv52HKr6vF7W7zw7noZjWkC+CA0jvQvhr4tMapbUdwsdgfTT/JXBhHI/0nJYWM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MzE4VU9tcDBESXdEb200YncxTjRNMG9senRSNXFOVFgrek1LbldRMEZnNkdt?=
 =?utf-8?B?MDB3NEkxV0ltNm1VUERtZ2dmbml5Z0FNMndaSkRLQnVaYjIwaDFiOFh0Sllj?=
 =?utf-8?B?NVZDc0NoWWx5REJGcGladkt0YmVyem84RjU4TXBxL05BVVdZRGNCbERkNHVW?=
 =?utf-8?B?WFRsbDl0Ujg0RzFmZW9wdS9nVU14dS9aQWlXZmRwTjdUcTlUbWFuNkZCcUQ4?=
 =?utf-8?B?YzZLR29RVVVjSUROaXRJZ0g0MzRDcytoRHh1K3BKeXQwSXFjUGpxSkNCR05Q?=
 =?utf-8?B?RHkrQnVLa1RoZzBobkk3ZXloSkJnQWUzeW4rcTZIT0pyQjlqVDFkeWptaHpB?=
 =?utf-8?B?RHBRWi9HeE83OGszdkUzSDYyNjRpZlFxeVBrcGFlcTJKS0NvMXlCTFl5Z1pH?=
 =?utf-8?B?L0JueHZpNTBBQjJkZGwyV3BuNmdZQSt4Mjh1QUFPdXZpSU1jYTNzNnppM3l2?=
 =?utf-8?B?SGt6OGJGYklmd0FzOVJRUWZjQ2k2d2swcklZMjFwemlUWmU1V1AyOUYvaVlZ?=
 =?utf-8?B?NHByYTBoNGdTcnJGUnZTTERRcDdiSU9IZE5oeTFsc0VGVEJORElOK3BpV1V6?=
 =?utf-8?B?WjdldXhIcWZ3a1cwQVo2SVl0L3R3SDlGbnZMWWNZanVqNloxc2lMb2tpd0Vp?=
 =?utf-8?B?eElhVnZlc0RvcjdMZ0ZvVENRZTlhMk1SV1NKTCs5dFplVVozMTFqVFlneE5y?=
 =?utf-8?B?eUV0QzdndzhWUkVlb3pGZ3N6UGxIWVk1QXYyZy9TSnBjeUdtdHhsVExiWjJO?=
 =?utf-8?B?NVU4Zmt1OEZrckVJNUtQbXFFK253MjBhNGpUVHBONGREaFlpNG9PY0ZidGpy?=
 =?utf-8?B?bDIvM3ZZYW9CSmlrb3BUWStnZURtNDlKY3I0YkF2c01uNzJPS1RXYkNycnNC?=
 =?utf-8?B?WEt0WEo1TWRyN0ltTDhzQ1lBcEdrOVpRcjlLcWQxaGt1K2VXdTN3WWZZZSto?=
 =?utf-8?B?YnBUYzRqQ1B1UkFHVjIvbXk0OVZOaEltTHJYYVZKcFBNM0F1S09HME43c0dO?=
 =?utf-8?B?SjMvRE13UVRwSG9TRWc4WlByV1hDS2xtcENOMVBpU3FHU25Ja3JsT3pEWU9I?=
 =?utf-8?B?NmZmSUN1S0Fsck15TU5LZHF6ejhuZDlzYVY2KzlpeUtuZS9FVm13ZVdrSzBQ?=
 =?utf-8?B?OVp3RWdhRitGUUIwOUpSdCtjM1RvdXVTeGhWQzd5QVp6WVdmS2dhak9zblN5?=
 =?utf-8?B?NVh4ZzE5TGRheXd0ZUlYb3JhVGo3eHBySG16aGZ3Z2VqWlRCWmppaEk5cG1G?=
 =?utf-8?B?bzBoRjFHeXdvbUoxNmxXR1MxNXZLMVU2VmxoVW5qc21vZDJCcjFvNzlaYitN?=
 =?utf-8?B?eE5TTndKY0tjeExEK2RhWjhXUzY4SVRCUUtoa0VFelBUK2VsUVl6NVBVYTQ1?=
 =?utf-8?B?anJTdnpWdDFua2c2cmQyNU9pTy9pQndIdFZsM0xvZ2xXcXc5WTVlM3p0amNR?=
 =?utf-8?B?cVhKaGxsN25vY2t2aDlDNndEMUpQcWFEeHJYOWdMOVlFUk11VHhGNzlIN2oz?=
 =?utf-8?B?KzAwSElpVGJOeG1JVkN5UDJ0VUkyaEMwTnJ2L1JMbTBrZ1VnZHVaaVRnYUEx?=
 =?utf-8?B?YVhzRHZ2bzUvTnRaVEVpU1B2alFoSElNZ3RVTUtKdFpTOWt0UkUvUEFkQkd1?=
 =?utf-8?B?VzF1WmpyUFNZeGoyN2QvOFRwWGxmTzU3Q0ZzdVA1S0NLYWRWOGJSQ3F2eXFk?=
 =?utf-8?B?T0xKbXpUWXNGTGNhdEJsRGdnNGJsWXRMNkEwdjl3OWkzaUtXRytNVW43T1V3?=
 =?utf-8?B?czNONEUrN1NDbW5ReE9RRGExYmJKN2xNZUtSbHAyVXM4c0NjY2ZMbCt4bEt0?=
 =?utf-8?B?SzdKQ1pkdXRkTWptUU9CYW1SNldwYWlINXZkQStDODNDU1ZpUUw2VXoxL2sw?=
 =?utf-8?B?OURISld0OFNzMnNOdEV6V2phejA5TUZLdnI4Y0lIcDR5TkxuTENwUkJwNzdH?=
 =?utf-8?B?d3lhWDVBVEdBVnNTcVhJRnVOcGZiZ0wrMUoxY2t2SW9aU3RtRTkremdaMTdY?=
 =?utf-8?B?RHJxMTZ1UVdpV3JWYnlqa1l2V0crUmFybEhxQ0dhMHA4blB4UmhmRVhnMmhh?=
 =?utf-8?B?Z2tQY2dvcTN2UmtXWUJMM3pDRHFhbVFPaENWdGlKNTVUNE9PVDZCRGVSSWJM?=
 =?utf-8?B?MXBHUjl4M3hxZXQ4Z0UxUWZncjRMT2lETEUxTTdONFZvRlZhUzhtam1aeVV2?=
 =?utf-8?B?M3dPSXMwT1lFYmRzRUdzWXB3ZVA1OW9LTkw3UTVSOEFFWUNvdnUweWo5SHg1?=
 =?utf-8?B?YVRVd0ZTMnBkWW4zZTRuaTNGUkM5bnorYWpWVzQvOUlWa0FTNGs2aTZkMDQr?=
 =?utf-8?B?enlFVkJDRXF5UWhsT09QMGpvRTM4cG1zZ3l1NFc4b3RMazcxS2FUSWF6UTdz?=
 =?utf-8?Q?vbHs+T9iNA1njMek1iWbsW+hzkZtkTpJXkShwZJ0YH9LG?=
X-MS-Exchange-AntiSpam-MessageData-1: fLlxC7yPvd6Kjw==
X-Exchange-RoutingPolicyChecked:
	SjPRGGYWtg9BtiVCEnG1Z6v3g7gwMaQUe6BWULMf+9Q8N/6VvcRa2tbWKpqCsihtAC+tXASRMYvA+gyNqBzsdmWXtuAm04nli2H7skKnB07yTigG9Bi6F1OlHKMKtuu7NGFPvmJtTQo81TfgysOc51/8x+MkDqaBsvHOmwlQB8jZX0p7PzfRZ6nqryubfFoxMrVUlDmJ0k3nd4ekH5+XBWUnIhcC+vuZNArfmujg9XMbVoXduUcjLLTnK0Zjiuv71D8L75X//qspjClsp7B0wKl5kurpQ30CulAXnEGZEO/Sh24gPdMLstjZdsLXur9TfJoHpcts2LmUiVZKwBeIUg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99afb2dc-a1d9-4fa3-7137-08df603fa517
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:24:18.2509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hdvbgkzyUc+QRsiBCxD5UPhcb2DXiSxW0IBHcFxcciz0PUvaBOZ1YO62qnmz1ZlDrg6lNO5cvzLCZqVTogAupg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5054
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX0L6sAqEM1i7F
 nuyxTp47vg2sKPA/a47VC8De+EEgaOHyIyAop+zXk68kIhTsndcRDZ9SxDqOFoSnK6xcbPqOpAq
 1tEWajssgDSEc7J260LMOODNxIdH/qc2fDTdxEU6JYqP4Q/pvRvnX5aholE0KsEfrmmhBlxWkxC
 uYipsQvjCLGN45F1bjtpTsVLgqnUVY7Mo+zvJQZjigF1ChQngmkNhIZHL0Cek6WPS78GagqIgxC
 do/ybDCwOz+m+M0RpC+nPHVf6PkWqqw+Rqc/xUkYWhuJJegVPu6Pw2esH7XOlGN3tXuQaMHPBsO
 EtI7dVRcMz4Ad4YXGrGNdvPsos7zFQfNZyn5ky/BcQ2ztAGIpUidFTD1hVxprXvBl7kYlUD+2Dz
 YuFpsOrs9DucdNJUbyWyga6T3sD2IXzar7YEb6i9wTVY1s2JSZujX+WpIKc5Qzbl5otSEN9ge+0
 NQd9LLWu6//cJvNuJeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX9IN9DaUGLqxq
 oNd3TMZefwAOBgg1/sINhFokqVKxTdbiiP4nU8L9LOhuzHS50Km802lksW5G4QgGNFXST+YK8xu
 SLArnBGoy8IU1xtddRuYQDflaALolWheGrbr894X3p+lvLijgeW+
X-Proofpoint-GUID: 1QGyND4UA25nXz_x20_T_RdMXiNgc-2N
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2a9652 cx=c_pps
 a=7APEvFnVlBjFtWv3F9ubqA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=gAnH3GRIAAAA:8 a=hFS70yMSibNrOIW5MU0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1QGyND4UA25nXz_x20_T_RdMXiNgc-2N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045

On Mon, 21 Dec 2026 17:14:01 +0100, Alvin Šipraga wrote:
> k210_rst_assert() calls regmap_update_bits() on K210_SYSCTL_PERI_RESET
> with mask=BIT(id) and val=1. But regmap_update_bits() only writes the
> value bits that are set in the mask, so for any ID other than 0 it
> clears the reset bit instead of setting it. For such IDs,
> k210_rst_assert() does the same as k210_rst_deassert() and nothing
> actually gets reset.
>
> k210_rst_reset() calls into k210_rst_assert() itself, so the logic is
> the same there.
>
> Fix this by using the more explicit regmap_set_bits() which will set
> only the bit specified in the mask. And for balance, change
> k210_rst_deassert() to use regmap_clear_bits() in the same manner.
>
> Fixes: 5a2308da9f60 ("riscv: Add Canaan Kendryte K210 reset controller")
> Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> ---
> An LLM flagged this to me while I was doing some unrelated auditing of
> reset controller drivers. The fix seems obvious to me, but without any

Yes, it does...

Acked-by: Nuno Sá <nuno.sa@analog.com>

> hardware I can't actually test.
>
> If somebody has the hardware though, try this:
>
> 1. k210.dtsi has a watchdog using this reset controller:
>
>    wdt0: watchdog@50400000 {
>    	compatible = "snps,dw-wdt";
>    	reg = <0x50400000 0x100>;
>    	interrupts = <21>;
>    	clocks = <&sysclk K210_CLK_WDT0>,
>    		 <&sysclk K210_CLK_APB1>;
>    	clock-names = "tclk", "pclk";
>    	resets = <&sysrst K210_RST_WDT0>;
>    };
>
>    and K210_RST_WDT is 24, not 0.
>
> 2. Per commit 1bfe88893808 ("watchdog: dw_wdt: add stop watchdog
>    operation"), dw_wdt.c can only stop the watchdog by resetting it,
>    which it does like this in its .stop op:
>
>    static int dw_wdt_stop(struct watchdog_device *wdd)
>    {
>    	...
>
>    	reset_control_assert(dw_wdt->rst);
>    	reset_control_deassert(dw_wdt->rst);
>
>    	return 0;
>    }
>
> 3. So without this patch I think you can make the system get
>    inadvertently reset by the watchdog even after disabling it from
>    userspace. And with this patch that should not happen.
>
> If the above holds, I guess this patch is correct. Or if somebody knows
> the hardware better, perhaps a devmem check is good enough.
> ---
>  drivers/reset/reset-k210.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/reset/reset-k210.c b/drivers/reset/reset-k210.c
> index 7ad462711af8..1b2253659869 100644
> --- a/drivers/reset/reset-k210.c
> +++ b/drivers/reset/reset-k210.c
> @@ -30,7 +30,7 @@ static inline int k210_rst_assert(struct reset_controller_dev *rcdev,
>  {
>  	struct k210_rst *ksr = to_k210_rst(rcdev);
>  
> -	return regmap_update_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id), 1);
> +	return regmap_set_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id));
>  }
>  
>  static inline int k210_rst_deassert(struct reset_controller_dev *rcdev,
> @@ -38,7 +38,7 @@ static inline int k210_rst_deassert(struct reset_controller_dev *rcdev,
>  {
>  	struct k210_rst *ksr = to_k210_rst(rcdev);
>  
> -	return regmap_update_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id), 0);
> +	return regmap_clear_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id));
>  }
>  
>  static int k210_rst_reset(struct reset_controller_dev *rcdev,
>
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261221-k210-bit-fix-047e6a47758a
>
> Best regards,
> --  
> Alvin Šipraga <alvin.sipraga@analog.com>

