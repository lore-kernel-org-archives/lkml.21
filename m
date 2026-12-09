Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818298;
	b=EtXfFIogrLEb3igcizSkL5QrXZRz1ZGcXjtxxnAgnQjnMzc2phyIP45cS/3STS5GkUI6
	 cIhmWZ53k9hor7P4aGS5oYeJg+MP+7C5mHCEy/yyAlWjxBQxrev6ex3LTDFetLdFDPjz5
	 V7U0UEzcdidkWgASrT6ONnW4VUJIctexCTY2vZWgtyWF3wiNBsCilBNefhDTXIJ0ZKMXb
	 u7rMRf0KJBP21mCoT52/+itlZiohNRJAogVmQhJLW95tbNHk4DzdcGjZwkLprUxrrJakb
	 kjrspD6yz6CTPBuPgcGuKr8+UqrZd1dckzcASifX/FgVmjDT/SxR3FM3Ro5NLbjQn2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818298;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QlUljYM5W3tgtY5K3GQWZ83/mMji33yVW9i4hpEvXn0=;
	b=s3qf0Cnxtuef2obBS5Cag4XDuw/x+fPrrFNIgZMWmOTA3offz7HtzFlXhte4fzM8kyk0
	 hKkh/EXQKMfdm5B+FuQ1huQpZmRlBCnRssm8AqP8xCju3whayBJzMZEK4clY7cYLPjT41
	 C843G3VmgK9J+oHQZlA/XcCQ+Nq2C973Der516+7QuOjpTcipGIaTZcSTupBvCHEJYWya
	 gqu0/lX4Cxrvt64OraQ/L33mDgn4DLp0n6zDHJnJb9ZZv2QmjzSyf8q/dZdYWCJflzg26
	 53N+s5napD1auaBHgLfE/MyRrlfGZ0lwhNai3IoGzFjOEdT5mddfChPBBfoObVX4pwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Fd88yDMy;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zqLB20Dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F960606A33C;
	Wed,  9 Dec 2026 12:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F960606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Fd88yDMy;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zqLB20Dv
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATw9E2112125;
	Wed, 9 Dec 2026 07:11:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=QlUljYM5W3tgtY5K3GQWZ83/mMji33yVW9i4hpEvXn0=; b=Fd88yDM
	yTaw0fLWVafr/+aDOLC8UPUFyET+eW0tavGjaK/WjeH/1gmNzHnkeLL1JIfX/h7P
	ncQblBT4/Tj6S7VjysJV/0/jU+1aQz1QWvr/0CwJRIJCzExF/2WepFoOFxoRrT7J
	PRXgxa0x7t7PZhDbClZfj+1PguiD4tPuNfFoEjJyb0Wf1HGIsMOwNWk7/0/erORE
	K66Q+/zWpP+9VLnkUX1C37v430EeQ35Kkgbi5mLm5GahbqVjj3hvy008CfBqBZEZ
	V8PQ/Awe7++RcGp/94oneK9cTRfEtI5grachM4FTFNemSWLynjwjBMQCCbDheNrW
	jShnPiynlMTUB9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=QlUlj
	YM5W3tgtY5K3GQWZ83/mMji33yVW9i4hpEvXn0=; b=zqLB20DvHvtt+n4AlFvtp
	ZferaShO32XFP1V/eJnyVXl9MztXVJLwdB1Y9cYs9r/pXc6NsNRTpBq6Swti4AXU
	/TtAVJTQL/qWvX56wO4OQ00qxgUFbRd0NpYJVjSMBttZOcKLvZb7JKSLhkGeX8n2
	vC0smMTtPcL8CaKwfffWdO7wmBZ86U3l6jJ6A5/4KIq/kyKP85xtekVTxUZl30Nm
	CVvywCe7UVumhReCXzJnc5cGAHyqH3F+RN0MD2Z5ToGJYIsl3AYbF022TOuPU4xt
	iaEpzflh2s3gUFYoVieiL2v6f0LIggyaYHIk0OTFaMbqT/zn/P+evjxX4SbvIyJu
	A==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010029.outbound.protection.outlook.com [52.101.56.29])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6cgd1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 07:11:15 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nb1JUsoHbeJ8R7FESOMtxVtXFJ6OIRpRjeoDzAjY7nm+Hf5oOjCgc/WH19jHsTK6AhMZSwPmUjPvKdJ/F1jnIUvaxw1og9m4fidS6M8LImY0jOrXtDmpl1FYvwPKeyPgFpUt+1796dSYcakiShwxjD2nV15HfThPe1X32tFR9T8meIIlzHEDGDdA9PL0+67V0SPOVUaE5QIZ4AcQhuqIlo7+ov6YuOE7IFqg5kmYaRt4UvQjTK/2bCXbmAoxNltB1JsrxbmXSilb0taG/+BaZNo6VT6s56k4sR92lQJKexrbkixHwdnBcsgkl6JKWaat4vkReb7w5I2ynw2aK4hYzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QlUljYM5W3tgtY5K3GQWZ83/mMji33yVW9i4hpEvXn0=;
 b=tPItojPYC5J8UOkw6hBn2ZjUDpAd7Ob7W1RqvxmSIrpS7DwoVTycs3Z8iO2NMJPDnuICXR1st63AmEjbi47U102G9nOW+INKijkYjHUauZw5e4ZDoK/8tEXI3/ix6pMCfQDNdHfSzQOC0fPzw6bHC4r/z4CZefeyUP+r5Uj9bGYNNx6wC5abwgHnaVIPYdlWpv1EgnxGifZJ7ZjdWfMwpt024jS1YpXfPyzmnO9iddwqPBhObGiUUwdiMU3l1EiEZwjnkNjt1KtI4kQoQRdpQeUGZxTV6SnJhHxbbm6ZfCGEQeyseIBaWJ0kmwdpjMegEZKy9RnTneUBiix4+VsmsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DM4PR03MB6174.namprd03.prod.outlook.com (2603:10b6:5:399::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 12:11:12 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:11:12 +0000
Date: Wed, 9 Dec 2026 13:11:10 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Luiz Angelo Daros de Luca <luizluca@gmail.com>,
        Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
        Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, kernel@pengutronix.de
Subject: Re: [PATCH net-next v2 0/2] net: dsa: realtek: rtl8365mb: offload
 ETS strict priority
Message-ID: <axlFLfZxIhMIBjUw@analog.com>
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
X-ClientProxiedBy: AS4PR10CA0001.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::17) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DM4PR03MB6174:EE_
X-MS-Office365-Filtering-Correlation-Id: e670d469-b68d-4281-7e94-08df55ed8442
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|22082099003|261026140227099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Fn/LU567PUMqmYwiW80aV0rBJnWVREXe3ZOjxy8EIJ5aJvgUjI0y7RD19susYeB66TltZnyZQuxjZR/+3eKauKe1x3GLuFGLRVWErDxCyyskjKRvd4fr3i2OGRyLvO8/pHsZfOZ5pUe1OEboFZNHeLcCGshxvvQ/XN5IPrdxDTQhVHdhnBiswZLkRwDB1YyF2aXBBP+5bEYUGeajearWC6MlQSoNP0lwGDA1lAO8+esTjIjLhHtp2k7NFuZMRbBPi/R4S2ncrk3X1h4Bh0xNhGbT26Iott1Dvg4PdxafRRmlWO23pW8GlQWmEzil0eJ1RTBq+nK5IpMFkCuDHHEX8rYTfV3FvjRNjHjXIl0fI10oEOLyzQDhtsUWboAG/Qs6uIZNu10GjXjEEnZK5cZwVvIkRF9mURU/6mYrjRn47++4W9t5BPWNUHExiS8cGxhMz+Ui9x8d9+pwX9U/GpB8TPgX69doMYpy7HgU8tNAl39w2FvUv0rzN3WrwIMc1EGhLkuMgVhorf8xRxaHjVlSQA35BuC2mxIHT7H8ch6STcA4NVB/gSeZy7AZGMSChqawt4gfWQY2qPzS1ccvhtWDKDAXRgbtssxxP8QiEGeqXc1NLIwuGncWVlU/BY0GhedLZvsCRlPUdgwfAkzGKVNJDcdcS2NN6d2Jh/bYE/lBxs4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(22082099003)(261026140227099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eXpGY0ZmS2dYOWE0K2JmeHl1TDRtTnFITWt3VlpOeDl0US8yMlNWcU04Yjhm?=
 =?utf-8?B?dEQvYkc0SzVNTVh6bzVaeVFZODJwRk01b1hFT0hsZkJ2VVR6Yms3cVo1Nys5?=
 =?utf-8?B?bC9HTTdBYW1YRkFMZ0RyWXIrWDlvZ3JTdFM0SUNVUjd4WmttOW5FQWJFVFVu?=
 =?utf-8?B?OUpXZ2F0SkVzM1F2QzNkdUM4ZE96VDdhSmhNTXYvRkdOSVhYS2FlYjZMSHNv?=
 =?utf-8?B?QjVTenFTeG9CSWQ0VG1vNWVldks3aWM1WFNYblhCdURxK3BVTnNod2VkRU5Z?=
 =?utf-8?B?N3lWbTB0dTlzOUh4dGt4RitFOHp3NEwvS1ZScVA0WVFISXhFS1F0RVNWWnFY?=
 =?utf-8?B?WVlGVldXT2ZSdFlRbXA3SFNyOFIzU0ZTM2tXbEZOY0xNZGVyODVXcUNaY1pP?=
 =?utf-8?B?dU4yUGlQbFNqN09ITlBZZlFtb2NWSkFhMEhmZzRKQzR2Zm9uWXVrQ3dWUFZS?=
 =?utf-8?B?YzBISFVod0o0THV3cnFJS0VmeTgwbXgwOE9iSHVUMUQ0Zjd1dU9SVk9Oa1Iz?=
 =?utf-8?B?cXZxc0ViZVc1QThPVWYxUXJxUGVHSEdwOFVmT2E2RlZNWitvU24yTE9URDRN?=
 =?utf-8?B?RGF1QzV0WnZobFBlYVM5bkQvbFRKMFI0SWNRZDlqMElybytmWHM4YTMvbWtU?=
 =?utf-8?B?S0FKYjdqdmcvUHpSUjZscUNXa3Q4K241KzkzZ1UySHhoTnp2bUJtMU5GS2NH?=
 =?utf-8?B?SUw4RzJ1RVhvZ2hDdUgvcmZiVC92Qnk4RDdnZUFsM1NLcU5EU2x2T2t0YTBm?=
 =?utf-8?B?Y0NHMU13UDIrbDBiQk5DVllSbnRHRmVPK29aV1BOR3dIaElDSjZ4WXdPdmFu?=
 =?utf-8?B?ZVkraG94K1N3WkQ5TDJ6U0gvcDh2UGxJbXl4eFVLNVdQVldjbFZBZkV2MU9P?=
 =?utf-8?B?dmZlWnRBVTgxSzBtWDZ2R0wxR2NIS0NLSkVzUm9tNHRxUlF3V3djRVVBMlJR?=
 =?utf-8?B?UlpWNUhxWkQrc3gwRlpTc2VHb2R0d3JmR1B5UnBjSmRMRVdTcUxWaTkxRnZ0?=
 =?utf-8?B?QlJnUXlwdFFDMDRieDA0KzlhK0xER2dHbW04OXVaT2JQbXpsdzM1U2tQMmNp?=
 =?utf-8?B?ajdjUFBDdVZaOFJZYXhIclZDcGsvdG1EVWVpZmNqdVVjYWtha1RmanVHS3NX?=
 =?utf-8?B?M21oMmkwSVdoUkRjb2FYZDBTRUpLeVIwcU51M2ZmYXJkYjBHTThxV1crd0Nm?=
 =?utf-8?B?SGRyclVsRlhyV2wxUE5LbEhNbDhYUVorZ2c1QVI2NmZmZFVkelhnZG1GS2xl?=
 =?utf-8?B?MEpOcXM5QS9nakdMUERHcGtwa0NHL1VMR2xKYU03NlltNnlZRUM4M0cyMTUw?=
 =?utf-8?B?cTIxM2VxMXlzaXo3NW5ybmNrUTA1MHBHQU9XTm9KVDZ0c3lpaTJ4T3BzdHg1?=
 =?utf-8?B?NU1MVFV5cG44bnFMRTN2ZnpqL3MwY3RyeEhHcFU1aW9Rd2JLUGRwWFg4RkZ5?=
 =?utf-8?B?RjR5MlgxbC9BcnkwaFdZRStXV0k5Z1lnNHNyNVVlU1NNeUdDNWpZeUFaUmQz?=
 =?utf-8?B?MXcveEhFdG9JTU9iQUhkbGh3ZmVWbHNPQmhuWWVIVVA3NHVjZWRXbkYwMnhR?=
 =?utf-8?B?cEY0T3FPaFlhMFpFa2ZYVkVxdGIyWFhIYVpZN1dzQXorV09rRnlkMURFNzgw?=
 =?utf-8?B?TDBCWGVEdHc1dGRGS2t3SFNvQlFBTlpiM2pnRVcrYXpvdW5EKzYwK0E5Z2sw?=
 =?utf-8?B?dzRuZGp2Q3dTank1TmtsWVhuRm9TK01ReXZGUndBWUlRdEM3NjdkeTFDOWpB?=
 =?utf-8?B?d1V0WWh2MUFHNkJQc3hieE5kODJnWWNGTGFRQW9LY3JlZThuQmJjK29NSmth?=
 =?utf-8?B?Uk4xakErVkZvMjBLK0MzNW9KYVdxUEdLTWtqdEZTaHFEdmpUOThrTVJPTzhV?=
 =?utf-8?B?M0kzNlBmbkZNdFJuZ0pGMHZkYUlya2pzL1dUMk9EQ2hwUEpjV1BGVWRmUFNv?=
 =?utf-8?B?MkU0aldSbHAwUTMzTlFXU2hycFNoRlpBb1lNSEk0UEU2T24xNGpxZzE4TnR5?=
 =?utf-8?B?a1dQTGFmSVBiTEdWdVhENEN6N1krY3JZVzVmOUc5SDJCcFU5L2w0bGh3RU9p?=
 =?utf-8?B?OFQwSXBWM2U5bUREaHVhaUxHc0QyZlpOUVJqWXhkU012VDNVTEFKQlFFRWNI?=
 =?utf-8?B?cmJ1dk5WMzNvNWV5aENqL3h6THN3VkNWZzdaY2RLNCtOaS9tUDQ4RGNmWk1S?=
 =?utf-8?B?OVpvMW9Cb3dPaXdOTmFxU0ZLVisxdi9zNmk4WVlmbTFtdjFJclIrVk1NN2c0?=
 =?utf-8?B?NnBpWXlqV216Q0RrcTFubzVsNmxEUjMwYjZmWHdTWDhZWWpUZCsrMUQxaEhk?=
 =?utf-8?B?VUd2aWpERFNSVEZucFF5Z3pkM3VzRjI0eEd3a21TSFVseVVSZUkzZz09?=
X-Exchange-RoutingPolicyChecked:
	mth1TWfFusFneWp4z8eP9GybjlAOBkgoaZnvbRLuokVud3W4iqwV5GzB5JBglIxfB2tO2sLWig/DvRmz/sXg1zaHem43rYxI4RZx2IWx3EJyp3FtwiDCJe57x6dWpKLZfir0bYDfLnURNFHh66bx6Vp2Xrxaw8QNkFefs2oahvLlBjs1Qdq0eQ64eo+mUek+PgXzkGnUL2TGXxF1CLYlr3ym5JCvq3sdn4Z7o0P1E2Q3QB5IiTwo48ykbwNwoiv+UDAkM6/Du/N33GWhGg7Z3xMoMTFvGNqRa37rh0z/e2I9d47PBmQ8OlyEvGmifSE6VGA/dLPutIgvsizW9M5VEw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e670d469-b68d-4281-7e94-08df55ed8442
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:11:12.6113
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b6SyDpdJTRMzL2YEua0kzW24CbVLR9Wo8Hisy+HoDZDRfiAJwO4MfHuM70P/ISG4CcUab/9oGroKncfbfSgEhClg39icbS49QNSmv649hSA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6174
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NSBTYWx0ZWRfX9piUHav9/Zbl
 7bdmlYwRREbBgKIdnYPm44SaNZUXFp7qwZFctQS+48PDSzv8EbjfTlvzOQ4SFKnzv6gz86xDzDe
 i9mOMhrSi/cdymlOfUweQEPd/3RjvGe4eFfY+jOsi7C9kGxavCS77ScZ9QdafKVU5XvjbKixZ+A
 A1q2vv0YXXez602hri8qWTNpJ4daVBeq2reAeF86Mc2/uh2ywSsLPaZlnjxV7O6Qnw/+7Mb8AaN
 3k/egRvDIoqbGqGs3tjBWP83Yvkat0EzFQVfnpR6qpTAh1EgTHhWwcCoTv7ouMA1E33C7ZW30Zg
 AGjDbwxpKq++iUZSDgxLNeqRlBiX59H3UciHYKRgNpbxsZYT/2uwf0nGEYGkuThNhfgse/6SL0N
 Fcm84Aasou31bPlLVm/C9VtxPLC0cBxQgQUi0cjbPf4lFp4yhpRwMtONILp6tQimrB00FNVuO/g
 JhqXKeqhwGHKF+bPbQg==
X-Proofpoint-ORIG-GUID: gfQDG2fU1GhOacZ5IoVATvIjG8Yhv3nd
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b194563 cx=c_pps
 a=cIeYbKhGSB7Na0nkMajj9Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=0zVvAcxrLnr4gYaBRSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NSBTYWx0ZWRfX4q5n+6HQ5Nt+
 hl02DsJB+fzsP2VY+X8rmqt6FP4dM9RwX4uOZBDNoP1YGsAHx9eNDahnbdQL1txs8nSfMXY9ypR
 VrFD0JP7lKohr0wUKRpAMwVDGvkhu+WIuH7EZfl5Zx0mkX5UtkB4
X-Proofpoint-GUID: gfQDG2fU1GhOacZ5IoVATvIjG8Yhv3nd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090045

On Mon, Nov 30, 2026 at 02:23:13PM +0100, Oleksij Rempel wrote:
> This series adds strict priority egress scheduling to the rtl8365mb
> switch ports.
> 
> It uses the ETS qdisc interface, as ksz9477 does for the same setup.
> When ets was chosen there, the priomap problem described below was not
> clear. ksz8 uses ets the same way. Solving the priomap problem in
> sch_ets later is likely simpler than moving these drivers to another
> interface.

[...]

> ---
> Oleksij Rempel (2):
>       net: dsa: realtek: rtl8365mb: default the egress scheduler to WFQ
>       net: dsa: realtek: rtl8365mb: offload ETS strict priority scheduling

For the series:

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> 
>  drivers/net/dsa/realtek/realtek.h        |  14 ++++
>  drivers/net/dsa/realtek/rtl8365mb_main.c |   8 +++
>  drivers/net/dsa/realtek/rtl8365mb_qos.c  | 107 ++++++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/rtl8365mb_qos.h  |   3 +
>  drivers/net/dsa/realtek/rtl83xx-qos.c    | 108 +++++++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/rtl83xx-qos.h    |   2 +
>  6 files changed, 242 insertions(+)
> ---
> base-commit: 81159a672c331993566a12ad8e07532b38355cba
> change-id: 20261123-rtl8365mb-ets-strict-113214ad321a
> 
> Best regards,
> -- 
> Oleksij Rempel <o.rempel@pengutronix.de>
> 
