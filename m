Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098580;
	b=MwnoZ0tUeOIm4KXLvKzo66eVpWehIcB2B93zBP6PQTLNv69dSSBX5+ME/sc0AJsjDkFQ
	 qSPzKdZUKV9pALtB8af6MWnUv0fRxX/lh/B6mVNv1XMxrY4wVWlQD7vpx+FTQdyFk+p++
	 1JQWuKNZ1xM5w8a66hjiiIZybyRxJPdfyR/2Be2p3BXkwoah5roAxc1inYUpPqr0iG6XF
	 MI81bXnbgEWORtIX+pr8DsMZaQjZUo7SEhFz6GeZ3n8k5ESq8koBlmhYypto6ckde/0o+
	 lcQCIElI6ac9pP0On00neOFbus54uxTGE6jGE1fem4a/m82nlzd+f8DGfh0CN/YwEeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098580;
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
	bh=W42FXtSmTWsgkHcty/LqE1EDHJJi7TtB9FK/8RQzQFE=;
	b=lCly8fr0f0N/E3/IuHryYHC6JOjBSsTWRJBWzd8BOu3aQ5i+CIZXByT35H3LMHrthsmj
	 xKmrX1FSwJvOu/mIxGIdMhOm0YRRErIZN0SWdpUmxaC+wFoPufK6PI6KwUpUrXyYowCH2
	 p01bqPs3trrF3f/y0zBnYRo8ciUbBnaONARvRZ7p5UXY4ocEtaFOte6o+gcXMcFZpzSIw
	 CLBzk80eKiCJw1HIhvFwXzCnYFp35EEbMZMt6+PqSwZgW8LaWjkTKsg8HrOf3Rb21WPdU
	 WVsZJaZg1LcbREMTdh1X0w+bimFS+oZUyCM7KSbSpJDwCRitV4HIppBsjbx9M1Hg+9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Imb2P6ga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.120
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022120.outbound.protection.outlook.com [52.101.43.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D655606A320;
	Thu, 24 Dec 2026 07:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D655606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=Imb2P6ga
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KsGadVemAUdwUue59zR06XG+QSS88uSZ3ia43LpNiPa9bAsnXWCd+nCG1GxRabrsD4XQPnNhRSvloR7UdJ/RppuoWQML4Ro2njkgYmLw7V6vaMBR1qJfJuSuwr5cLFWEznhcUlmNVQOpvpvhQdaLSTF047GcARv7AOvhtC3F6My5vw1EHcuRY4ArLExHb3uv676Cvs1f1UfQlRDkK96DsTJcYuO1nc2cT7AgZzvbR/cd2ba4WrK5f2W/YDY9gpvnjDWwUq5R10ky5hKcVkPJ8I8UExMngRcUnFxiyYAtdIboUM60PJJ8nFlJWk9z2VZ9pDy3GpPwZJ4OzCwylC0azw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W42FXtSmTWsgkHcty/LqE1EDHJJi7TtB9FK/8RQzQFE=;
 b=onTs4p8bwojW6KeWHSao/GoxGTvWjj+kbOVBD/jXM580WbC05zlN79v3Vj7mUVb1U6KOWq5ljldZd2NmkZfgP92222yAa3GanI3lmAImLEy+p8JV8Cr/SvZjj/ndZt+TjOXkSwUhh5/c7gXTlkwpdrxGm6rx43bNGD6A7wornTuXpa/RUFxvgaYNdCu7xyMGVGVBgkjgeWRbdw/VZTWf88rMT05NjbnI0KhhHFPPZHtgi7seKa72sPr5aQCRhOFLUU0zBzS2q4lUI3fGlwdBeYvCLIGpCJcUryWAXlSL6qAJuBXBQpesPM3Nyxvw0z6dRUbWivr6qGh7Du2IgZt8lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W42FXtSmTWsgkHcty/LqE1EDHJJi7TtB9FK/8RQzQFE=;
 b=Imb2P6gaLFS0nogvZ6zxciPMouZwR3AmAf1D+hHqhmN7luXkch6AbuJJXj/PdxtW/8Zz+8Zb4dT5O8vzybDUSZNIs2Qc7fs5CX8bA4BPi7KvAUNtQ8BvlxngAnYuGmjdHjcRh9W5/pS9LgnU+yGZ0XNke4ir2gveWMcI6qdxsXD1Oat31+qBhi3pvp4ipIS6LSdqC4Vmq5Cbc7vPHwmdt4ezaaQ+yXXFbeerSBP/L0GtuREQwYoPkEZ0bIcJmQvawkl9xVCiZA33MjMylGsdXGkKsBWLS9AKcaelMn+wo6XwB3ZQBysqD2xMzxn+KEaDSg5W3MXyUPupPh0HP+t+NA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received: from SA3PR18MB5675.namprd18.prod.outlook.com (2603:10b6:806:398::7)
 by BN9PR18MB4234.namprd18.prod.outlook.com (2603:10b6:408:118::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 07:49:36 +0000
Received: from SA3PR18MB5675.namprd18.prod.outlook.com
 ([fe80::c7fa:77b5:8f3c:4348]) by SA3PR18MB5675.namprd18.prod.outlook.com
 ([fe80::c7fa:77b5:8f3c:4348%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 07:49:36 +0000
Message-ID: <25d645af-6bb6-44b4-b25d-6d2efee5bc9a@axiado.com>
Date: Thu, 24 Dec 2026 13:19:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/2] net: mctp: Add MCTP transport for the Axiado
 AX3005 IRoT
From: Akhila Kavi <akavi@axiado.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
 Sammai Chakravarthy <schakravarthy@axiado.com>,
 Prasad Bolisetty <pbolisetty@axiado.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Tzu-Hao Wei <twei@axiado.com>,
 Karthikeyan Mitran <kmitran@axiado.com>,
 Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 openbmc@lists.ozlabs.org, Adam Young <admiyo@amperemail.onmicrosoft.com>
References: <20261101-mctp-transport-irot-ax3005-v1-0-36ceb822f01e@axiado.com>
 <4102c20ece135c4d94e94af4441a01425ad159fc.camel@codeconstruct.com.au>
 <f752d203-8239-4203-aa04-884b4d7e5d80@axiado.com>
 <63b0ab24f2ec4f83ac87add03f2aa9517f7f73dd.camel@codeconstruct.com.au>
 <38800531-df70-4c8f-bca6-b385e017cc52@axiado.com>
Content-Language: en-US
In-Reply-To: <38800531-df70-4c8f-bca6-b385e017cc52@axiado.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0112.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::15) To SA3PR18MB5675.namprd18.prod.outlook.com
 (2603:10b6:806:398::7)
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
X-MS-TrafficTypeDiagnostic: SA3PR18MB5675:EE_|BN9PR18MB4234:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f9898f8-efff-4dd2-7a8e-08df61927448
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|1800799024|376014|7416014|23010399003|56012099006|4143699003|22082099003|921020|18002099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vEVxk9ykf9vc4Slao64PSiD0S4G86r138JhnjCHwBhrUN9nFI6FlTSTQMxkw7mox1DaGMW/PKvbuAFdfuEbrDXJQts1Ke47TNwhGawtL1Dpy0xaPcBTUSLGHGvDYiMLtmCRtDfhOPhYCccCFbO2OeyJ61u4xAmxH7A1kGM/+Rn2CrR/BN2jMYupA3iAjnj42yKGcg0tZvHrOp8eg3aw0WtGT8uaBhcPUj9C+7N2Ts/k+mFR8IdQYZHnu+5jEbAs6Cg03DFogxr+CYR9Pxwi8ZXfdvzCwAt7WSNld0t+PTOn/pbX86LCmTazx5uiNO9tnwxEpyP8svcUZxwqSPNOuGbc0kanDJA+3LZxpYwmoXG1WKsuh3gTn5vHeLBV0GBySdVTScXiIlUelP2ykQBCk4yYi74XUSwVanM8u3MuqChU/a6h9hF4pD7thbYXYu5CcY3//aZETNj5sMBLefXwAycbHV1k/YtcSlFvlL1YjG52y0YaCa9E24MYDc6Gv4O7RU9b7RYCWlzYVexDW0I7IrFixsdLGEkzY+hiqYBwsIvco+TL34t3Bw4p72XjplpadBIEcwgmrP+zMY8TnMuSF/a4BGH4od/DqHrCCwD5IEmhuvoPDxF2xXWyE2bqdC5qQjDBhioKEGcemt9qJBEINRM5zrqVZL0K+10tBeXqu8ZlBe0tdb2p4wPTygOFA7rcmfxanPy88wNtlrXCQqz/Liw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR18MB5675.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(1800799024)(376014)(7416014)(23010399003)(56012099006)(4143699003)(22082099003)(921020)(18002099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0RrZEVCVXVmTkIxN2tXbGwrQ3VGVTJ1TncxZ0tzNU5rMDdCK2xPTmtzNHgr?=
 =?utf-8?B?cUFhc01BaytMS2g3MThOMklqWWJvWUVwZjdiQnpnajhoRXFtSFRIYUMwelZU?=
 =?utf-8?B?eFVPZ2R5SmpmT1p5WlppWnc4OFFtanFVOEdSb0EwbkVkR0dmRTFhSWF3N1Rt?=
 =?utf-8?B?amgzUzN6S2JySHR2cTJ2M1IxUXJ6UXcrQm85MFJ0UThIVzhVM282emU4UmFs?=
 =?utf-8?B?dVZGNWV4NU9ZemhPMGJUaEtCVCs1ci9ibWVhZTRGRVRpaDBUYUxqbDRidmx5?=
 =?utf-8?B?UldPSTNVN2FtQXZ4RE1YWnN4L2p4dUs3YXpNY2hCdEFING5DazJVTkFIS3hZ?=
 =?utf-8?B?emhUQVNtRHFMWldQZit6b211MkZYVndndFpuZndWQmZBNnZEL1VOeHlhdWxD?=
 =?utf-8?B?WnhwSjRwdCtjTS9YLzRhSWRVM2FEaFZaSEI2RjArSGhjUTVyMisyUXN1S3dH?=
 =?utf-8?B?dkxGMS81RzVxekpGZHJtWGoxOXdNRUZXUVBTOVlqNTlGbzdNOFJxZmx2M24r?=
 =?utf-8?B?RmswOERtbHJMcDAyY1lXNTdhMmN4VXg3Y1hQd1ZKZEpDWVF4aDduWm8wbldp?=
 =?utf-8?B?Q1FNb0h2M2dYK3hlNXRidStxdUVqaTJwQTNHNXZzSzR2Z28wdk03TW1ZMFcw?=
 =?utf-8?B?a0FyZVJhdlpSRnpRbFQ1dkp2ZzdCalFJV1hLNGRITDFGdGJkWTIzNnpDUmVQ?=
 =?utf-8?B?QlNlYWNiN2wvWGt1bDZUVG40VU1tZ1JEbVcxZTM5bjZwRzltK090TXFoWjVL?=
 =?utf-8?B?dHhpZENEakRKNEY3RzFCS0JvTHJMcnNpSVo0LzA3aVpuYk1MTzZGaTVXYWNl?=
 =?utf-8?B?N0VOR0tRWUFYRVRUOUkwVVhHdzY2cEtsSlJDR3lPUXEzQ2VKZFMzQkZncVNY?=
 =?utf-8?B?UStJa201ekFDSTVVYmNKY3hnT2N2SGcwaUFHQ2JiaUhQMldOSkNaS2VYTHly?=
 =?utf-8?B?NXhsb1NMWTFyOTRkQ1NqS0xhclRVZ204aUJDZ3RUclduYXVLTEFBRWRWQUwv?=
 =?utf-8?B?V3pUN0hPQzhQWS8vdy9ZQmc4ZXZ1Mzl0OXRsbmFBZ1hKNXZLVk5nRXNCNDdD?=
 =?utf-8?B?WUVoMmc4OUpiYUpxeEREYzdmNU5zWUcwcTJlZmMvR3pnNW5DUW04cGhPY0FP?=
 =?utf-8?B?dkRpUVBKM1dFNXJtZ2tCY0NlclN2bjhyR2tRRlYzRk5VTTZxUUpaa2NRT1pn?=
 =?utf-8?B?SnpleHVSWmhDWDZLZFpSZHIrMnBsUEN5NWo1blc2TFZJYkJZQXRwaEpwRktF?=
 =?utf-8?B?aUhJUUxkRTZ6bjlGdE93QlUvdkdhQTNrR3VJbVB6YVQ4SVdERXVic3dKQWsy?=
 =?utf-8?B?U0M5RFRvTStsYjZaekNUSlJJeCswSXFIWFlTUjlWYXl1RHRTMGY5UHkwcSsw?=
 =?utf-8?B?TGJ2bTNuWnB1cEYyK2wvOEsvUksyalRoVERXdEtZRUhLYjBxZnUwL25Odllx?=
 =?utf-8?B?VFl4MHdoWkRnL0lmTS9zUjg3MWF5aDMyYUFFdUtCY2VmaHFwb1VqR3ZQN0tl?=
 =?utf-8?B?dkM0ci9CNm9LdEhLZG0yL0ZYM0pzdm9UMDZRbmVNTFVIcDdIejlFbGN1OHdo?=
 =?utf-8?B?T1pWZDQ3Yy9Yd0JmY1J2MzRFU3FpTXduNWo1dkQySmpVdDVhbjlPTVlPQlRG?=
 =?utf-8?B?NDN1Rnk0T0dJNUNKVjRLdlpDckhvV01oSkpFNkZIN1JKVERYZUF4Rm54dXp6?=
 =?utf-8?B?Q2JYNmdkWXdudFR2ZllvKytMdUJHSEdtWFdWMWZVRk1qUHJBMURrbW9WZ21F?=
 =?utf-8?B?N1pJZE1MVVVCYUNqUGpNcHB2ckc1Qi9yNmZLd2ZIdEk3eTZCMmFmWk5oM1lM?=
 =?utf-8?B?S3FEN0ppSjhPMEFabFRIMWFManNvb2crU2ZjSWlXb3NmOGRVZDlLVzJWTkp0?=
 =?utf-8?B?UFFOQUhiUExTQ2xERDBZQ2x1S2lmckNZWHVYb0k5TXJwWjZ1UHZvajJOVXM2?=
 =?utf-8?B?K3RlTGI2eDFWV0dHL1h3Ym8yY3I3RnZRUmlaN2J4UWRJeWFzSE5KZmtkRUZS?=
 =?utf-8?B?NnlJU2N4R29UZWdFNW1YSlNUTHRxa2ppVVpoQ2xaVVZvZlZVdGJERUtOYUdN?=
 =?utf-8?B?bFBUVGR1YmE2VDRLYUdqUXcwSHFTcG5qZ2tVeStadFcxQ01oWXV0QVFPUnlY?=
 =?utf-8?B?ODdvaGVFbm44eEN5OE15QnFySE9CcHg1RjkvT1YwVk92bDZUY3lHaWFENVhP?=
 =?utf-8?B?cWZBZ0JZbTA2TnVlZG8ySXY2RjNCQ0wrSVFtQS9kM3l6N0lNTVNGMVRHM1Yy?=
 =?utf-8?B?ck8zaHEzY1N2OXhYYkt5VE4vdmF0UEpEYjFLeHdqQm1pTkIrckxGQVNmRnhv?=
 =?utf-8?B?MVVUK3ZoVTFqRHpuTzJlbFBJR1lVMDd1SEQxRFBxc2tnSFFCT2swQT09?=
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f9898f8-efff-4dd2-7a8e-08df61927448
X-MS-Exchange-CrossTenant-AuthSource: SA3PR18MB5675.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 07:49:36.1234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fPOjHvH2YBCgGLWjq9nZ+aEdPR/EkkPLo0y2ezeZ35YsUrL8MpLGQ5hokyWUhfoz6mNqS/CL1p+TMuzsXtq3jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR18MB4234

Hi Jeremy,

>
>>
>>> Please send the implementation comments when you're ready; I'll fold
>>> them into v2.
>> OK, shall do.
>
> Thank you, will wait.


Whenever you have time, could you please send the implementation
comments? I'd like to fold them into v2.

There's no rush over the holidays. Just a friendly reminder!

>
>
>>
>> Cheers,
>>
>>
>> Jeremy
>
> Regards,
> Akhila Kavi

Regards,

Akhila Kavi

