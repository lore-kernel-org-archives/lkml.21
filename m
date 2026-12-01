Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109280;
	b=FpCJDSOqaFqQYaYRbNXa2DouPUW8gASJG7ND7ULeDPQ6ZpLzQai8iak81PysqTxaNU45
	 lMlXhvwDsghIlQ3NcDdF2o2s014pEpJpYQEPFNFgrRBDfhMo4Mg4w90dj1f9jKLcXtRyg
	 oC3toFXevWNkg22IeEBbqcBlQt5kZ+bLkJYjaNlDj0t5WEzLNH5yrksJC0MBMuB8YngYf
	 PcVzHTSaBkqCW8hdu/GjjIDpjdiRogapTQgrR/nLEZ1/rYqTPpOL2b9uyLO6+YqyGHnJ/
	 tOAMtr2Y3vjEqR8SDZh09W3M0Mbp2UMz6xiUaNOeYrQ+sgFS+riSeobJi4sUVRr/5GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109280;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9yDUzbCWyLRaVbaWpjUcs28VGIOe6w8YSiGu1Krq6T8=;
	b=WX19q4Kzvadzh8RvFOf6RPmy3cVxpzewdK+r4xceLItPUipHsizV4rT7Ch86Kwr+XEoh
	 AU/KHCfns+iKH6J16qwJzK1cBToqNNMoEbCfndWXZnTZ2IpsFHpb3CYQXAQnIG4oC17gc
	 iN7xyqCDm8yddoOG1sdh0AdxMmlgEyOUCNbRJjgvWqkZ9NQYNOHm30+4tq8qB6gyjms8L
	 LZpl8T9U/EWF0zsaiWr+tPjoPIC3cHuFiwzgYPr7BJywJPKfcT91CMSDBgB+QqBbi/lGK
	 QICleZlTQi8J8IKt4tDQKWdQCKinmNfDrOvozjFW8q+cf6Bf4ea/G4PGYBZrSEX9Wcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AvqzLB3e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.52
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011052.outbound.protection.outlook.com [52.101.52.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8E1606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8E1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AvqzLB3e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uj1m+3x8P2qzUOIouQ0bX77sCzLi3Ad+doQy5lBJqM6k7kWSoy1I3FPl7uQxTnO1grbORb3Fs3vwjy4Vq7Vvx4R5iPupa8nZ2Ymxu0dQ276/U9y0VsPC3qM4H7dKSU5gLdalQ+TKVgG+M6i3C0CjQFnXSWyD2hjM+G6jU+1JP1r+6PSCORgjP3OWPFVR1bXtsIanUDzfr3h6plxefFmBNYQehoEOngsqY6eNSHhNaj2ylTtIxTJ/0eyzLd56d4wpBmqFqmYRf0Brdj/WlLBENhUVKXEX2Z0qyb4i0o6zBjZcNEVVuwsXzKSQR2wwJdcj5ZXtvmQT9Nr9sD3Zb/ZlKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9yDUzbCWyLRaVbaWpjUcs28VGIOe6w8YSiGu1Krq6T8=;
 b=L5TezMQ58wfJl0L/KlUnXwi3GPDj/LrFT75tZLDhl+pAI0TPpEgJb4PiJGzTlU1D7rEzZbvJ21J4vare18rwRq3lJ1JqEITFdNHvkVAu6YIbOUFKAfxrDAk1HS1SqNAYoOjRhz7F+VzapMxzT59d/V0C1Ebk6AGcHZEAUSDQ+Eoo14OWzGGIHq+NRBOSkisw4bZZguxf5SEzk+JzZ9b9k/02JeIjPbj0UAp94/zfIgDzIs10+ntljD1dI6Pwjd/z3Q6t4i1orMTOlgwyWFnNZh2WjTi5gOuuXVmF74M6ER4aoJj0rdpIHt2iWoYxh4awrKDatxKRJB9edpCcwEQTFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9yDUzbCWyLRaVbaWpjUcs28VGIOe6w8YSiGu1Krq6T8=;
 b=AvqzLB3eka2v5TIu63dSZ6N8pYqM6hXXv0vfGmuwiA1MDjSOlc0UvKTZOW9Ix1jQjoyxbyq/xN0rUt9Wpb6Xv0qhoNIXlIdqkNWF0rB/yhZf8/9CEidYRTKuST/yje1Y3ptUiukAb1l7ACQpf31AC60LcATci+u6Ssma7bLqsV0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:14:22 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:14:21 +0000
Message-ID: <4bb3b858-985f-424a-94ab-441f94da21ea@amd.com>
Date: Tue, 1 Dec 2026 08:14:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: Add AMD Versal2 UFS firmware files
To: Jay Buddhabhatti <jay.buddhabhatti@amd.com>, ajay.neeli@amd.com,
 sai.krishna.potthuri@amd.com, git@amd.com, linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
References: <20261126112754.907756-1-jay.buddhabhatti@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 xsFNBFFuvDEBEAC9Amu3nk79+J+4xBOuM5XmDmljuukOc6mKB5bBYOa4SrWJZTjeGRf52VMc
 howHe8Y9nSbG92obZMqsdt+d/hmRu3fgwRYiiU97YJjUkCN5paHXyBb+3IdrLNGt8I7C9RMy
 svSoH4WcApYNqvB3rcMtJIna+HUhx8xOk+XCfyKJDnrSuKgx0Svj446qgM5fe7RyFOlGX/wF
 Ae63Hs0RkFo3I/+hLLJP6kwPnOEo3lkvzm3FMMy0D9VxT9e6Y3afe1UTQuhkg8PbABxhowzj
 SEnl0ICoqpBqqROV/w1fOlPrm4WSNlZJunYV4gTEustZf8j9FWncn3QzRhnQOSuzTPFbsbH5
 WVxwDvgHLRTmBuMw1sqvCc7CofjsD1XM9bP3HOBwCxKaTyOxbPJh3D4AdD1u+cF/lj9Fj255
 Es9aATHPvoDQmOzyyRNTQzupN8UtZ+/tB4mhgxWzorpbdItaSXWgdDPDtssJIC+d5+hskys8
 B3jbv86lyM+4jh2URpnL1gqOPwnaf1zm/7sqoN3r64cml94q68jfY4lNTwjA/SnaS1DE9XXa
 XQlkhHgjSLyRjjsMsz+2A4otRLrBbumEUtSMlPfhTi8xUsj9ZfPIUz3fji8vmxZG/Da6jx/c
 a0UQdFFCL4Ay/EMSoGbQouzhC69OQLWNH3rMQbBvrRbiMJbEZwARAQABzSlNaWNoYWwgU2lt
 ZWsgKEFNRCkgPG1pY2hhbC5zaW1la0BhbWQuY29tPsLBlAQTAQgAPgIbAwULCQgHAgYVCgkI
 CwIEFgIDAQIeAQIXgBYhBGc1DJv1zO6bU2Q1ajd8fyH+PR+RBQJn8lwDBQkaRgbLAAoJEDd8
 fyH+PR+RCNAP/iHkKbpP0XXfgfWqf8yyrFHjGPJSknERzxw0glxPztfC3UqeusQ0CPnbI85n
 uQdm5/zRgWr7wi8H2UMqFlfMW8/NH5Da7GOPc26NMTPA2ZG5S2SG2SGZj1Smq8mL4iueePiN
 x1qfWhVm7TfkDHUEmMAYq70sjFcvygyqHUCumpw36CMQSMyrxyEkbYm1NKORlnySAFHy2pOx
 nmXKSaL1yfof3JJLwNwtaBj76GKQILnlYx9QNnt6adCtrZLIhB3HGh4IRJyuiiM0aZi1G8ei
 2ILx2n2LxUw7X6aAD0sYHtNKUCQMCBGQHzJLDYjEyy0kfYoLXV2P6K+7WYnRP+uV8g77Gl9a
 IuGvxgEUITjMakX3e8RjyZ5jmc5ZAsegfJ669oZJOzQouw/W9Qneb820rhA2CKK8BnmlkHP+
 WB5yDks3gSHE/GlOWqRkVZ05sUjVmq/tZ1JEdOapWQovRQsueDjxXcMjgNo5e8ttCyMo44u1
 pKXRJpR5l7/hBYWeMlcKvLwByep+FOGtKsv0xadMKr1M6wPZXkV83jMKxxRE9HlqWJLLUE1Q
 0pDvn1EvlpDj9eED73iMBsrHu9cIk8aweTEbQ4bcKRGfGkXrCwle6xRiKSjXCdzWpOglNhjq
 1g8Ak+G+ZR6r7QarL01BkdE2/WUOLHdGHB1hJxARbP2E3l46zsFNBFFuvDEBEACXqiX5h4IA
 03fJOwh+82aQWeHVAEDpjDzK5hSSJZDE55KP8br1FZrgrjvQ9Ma7thSu1mbr+ydeIqoO1/iM
 fZA+DDPpvo6kscjep11bNhVa0JpHhwnMfHNTSHDMq9OXL9ZZpku/+OXtapISzIH336p4ZUUB
 5asad8Ux70g4gmI92eLWBzFFdlyR4g1Vis511Nn481lsDO9LZhKyWelbif7FKKv4p3FRPSbB
 vEgh71V3NDCPlJJoiHiYaS8IN3uasV/S1+cxVbwz2WcUEZCpeHcY2qsQAEqp4GM7PF2G6gtz
 IOBUMk7fjku1mzlx4zP7uj87LGJTOAxQUJ1HHlx3Li+xu2oF9Vv101/fsCmptAAUMo7KiJgP
 Lu8TsP1migoOoSbGUMR0jQpUcKF2L2jaNVS6updvNjbRmFojK2y6A/Bc6WAKhtdv8/e0/Zby
 iVA7/EN5phZ1GugMJxOLHJ1eqw7DQ5CHcSQ5bOx0Yjmhg4PT6pbW3mB1w+ClAnxhAbyMsfBn
 XxvvcjWIPnBVlB2Z0YH/gizMDdM0Sa/HIz+q7JR7XkGL4MYeAM15m6O7hkCJcoFV7LMzkNKk
 OiCZ3E0JYDsMXvmh3S4EVWAG+buA+9beElCmXDcXPI4PinMPqpwmLNcEhPVMQfvAYRqQp2fg
 1vTEyK58Ms+0a9L1k5MvvbFg9QARAQABwsF8BBgBCAAmAhsMFiEEZzUMm/XM7ptTZDVqN3x/
 If49H5EFAmfyXCkFCRpGBvgACgkQN3x/If49H5GY5xAAoKWHRO/OlI7eMA8VaUgFInmphBAj
 fAgQbW6Zxl9ULaCcNSoJc2D0zYWXftDOJeXyVk5Gb8cMbLA1tIMSM/BgSAnT7As2KfcZDTXQ
 DJSZYWgYKc/YywLgUlpv4slFv5tjmoUvHK9w2DuFLW254pnUuhrdyTEaknEM+qOmPscWOs0R
 dR6mMTN0vBjnLUeYdy0xbaoefjT+tWBybXkVwLDd3d/+mOa9ZiAB7ynuVWu2ow/uGJx0hnRI
 LGfLsiPu47YQrQXu79r7RtVeAYwRh3ul7wx5LABWI6n31oEHxDH+1czVjKsiozRstEaUxuDZ
 jWRHq+AEIq79BTTopj2dnW+sZAsnVpQmc+nod6xR907pzt/HZL0WoWwRVkbg7hqtzKOBoju3
 hftqVr0nx77oBZD6mSJsxM/QuJoaXaTX/a/QiB4Nwrja2jlM0lMUA/bGeM1tQwS7rJLaT3cT
 RBGSlJgyWtR8IQvX3rqHd6QrFi1poQ1/wpLummWO0adWes2U6I3GtD9vxO/cazWrWBDoQ8Da
 otYa9+7v0j0WOBTJaj16LFxdSRq/jZ1y/EIHs3Ysd85mUWXOB8xZ6h+WEMzqAvOt02oWJVbr
 ZLqxG/3ScDXZEUJ6EDJVoLAK50zMk87ece2+4GWGOKfFsiDfh7fnEMXQcykxuowBYUD0tMd2
 mpwx1d8=
In-Reply-To: <20261126112754.907756-1-jay.buddhabhatti@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0388.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::33) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|SJ0PR12MB5673:EE_
X-MS-Office365-Filtering-Correlation-Id: 45a2d291-3acb-4bf4-9c4b-08df4f7ab8ca
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	5eRshjvaECv+/As9dXEnnNY3+3+Rdw1KhEKJDH733tz8qdl1WvaOUBezBvVZbKqvSzJ0LhheZX0WQwF6/h8BK4CiS4scdO6Kr5pVBxkFy6U9jkwThKIm59rh57RxigR0ydX3C7W9e/QnIsnCEUO84pY3pk3MQpIe3ub+m4wvd0g2a50rh09aA9TRo0ETFVmyI9htH9p9uB+QWsS3KmW3IFnSE7IuoaFVspi8mmyy/crA0XLfOL8eRCeyZ8op2kT8/4mKSr4rq53Ovci98b+G8+yxMrIpUYdlF9WpXPQ6QEo079x2l7NE92pWDKypmSbe+E8vEuN4U0QS/6jaxdTKJa4hKhaWw8NH/yeQHDpQ3Etcqfbi95hLrXmAFwiX2dugusU7/pco6xKXXeFFk8IhBFgsz4eSxvwDJAGzKjhvcL5BQtV+B8BTTnlucYFTDBhrGFAtXPYyXAMHvsbD6Jcl1wW71kkU0z3Ee3d6Yzh9gmLf2HuhjiWbRxak2fTr2zfz4l62XtsgOjk7RWxtF4F4AbZuoVr/SOn3EITzZRWPEo+x1IUSy8ge7OL1z1vSqSmMSb7OP5z03Fa7blYEag0LRHV75Gcw2sdvoRib22DiWNHzzlE4nB0rsWQunlKtny959wyVZMa3W5NbeAm0NyLY80ulbT33c8i2n4RDMhgWNaw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TzNreFZmNXloWThVNm1VUHRSNlhKOGgybmJ3YUc0QyszbGlUbURHK0JQVlBr?=
 =?utf-8?B?cmMvS3ZrZ01JN2svZXR5WWg0bzFidldiRFo4bG9tTGlHV2plK1lOSGJ0VDZO?=
 =?utf-8?B?T3dWT1JtUzgwek1HRjVCU0wra0U1UEs3NWx1ZDRtY3lEdWpxSEdxdDVnZWx0?=
 =?utf-8?B?NGo2WnFnNjlOcFhscGk1L0pOa3ZEMUxGekpjdDNFWVdySkh0cFhqWDdsOVEz?=
 =?utf-8?B?cEtjT1VlR0Fib0prbTJSTUpWemMrZEwrTC9qc1lyM1RuVFZMV1l3Ulljb0Rr?=
 =?utf-8?B?RlUrREZCNk9EdHhXLytjK2xFdDh4RE9ocmFsaUx3TForejd5clpkYU8vaGd6?=
 =?utf-8?B?czlKQnJTTTBXT0ltc0hRSzUvMFRyZWFzUkZxV2g2enlLRTYzK29PUlEvQytn?=
 =?utf-8?B?SkhmcDBocG9CQ2IyWEs2ZmRNTEk5dUp4VjB1aEVFZlVCVUJBZmVmVXc1UTFj?=
 =?utf-8?B?WE5McnVDWFg2V2hKWnlPdXkwVE9KZXJpTUNuSUYrZzROMEdCbVFtMnFPY2lR?=
 =?utf-8?B?eHg2VUk1STIyYjlSditEUW9ZT0Y4WjNxRGFGMDRHTmlBMjF0Y3FHNnhvYTNT?=
 =?utf-8?B?Y2NwakVmYzBMY2JmSTlhTlRXUGRuWEo4SXhTVENVWktlRGRYNHZBUjUwby94?=
 =?utf-8?B?M0RZRGdySTlHRXc3RHYyV1dLYUorV2RjczBZMlNiL0I4RkpyejVZbTVSZWJZ?=
 =?utf-8?B?a3hLcEllTVRaOHVwT2xLMWI5U1IzNUkyYzlaTkQxSHpVdXBDa3VPM1hmRWlE?=
 =?utf-8?B?aHMxSjd3bjBjbjZSVlN3S0FFd3pDYUJLSWZNN3lEOGsya0dUd2czc0pOV1hI?=
 =?utf-8?B?Q253UUNpR25kNVVZMVFkb3FDbUZxRHRndysreGI2dW1YUmN3NmxpcHZ6OWRL?=
 =?utf-8?B?Q0Y2KzFmWjRDalAvT21lUTE2UkFCRFhUSjd1UFlVTW9Wd1J3VHlwSGVybUY5?=
 =?utf-8?B?eXhYOCsxWHUwRXZBN1hQSmhJa1hieWFlSjdVaVpacnYzT0U5UlgyLzVMZ0U3?=
 =?utf-8?B?dlI0ekpvL1haVzZjeDhuVG1HdHVCVWJSdGl5VUp5NXRxVGJ2S0lNUXpiVTVp?=
 =?utf-8?B?cktzNExQd1g1dW54UVJ5NUZJTnkwMFExK0lCZVFQN0RyM1h6dTBEMkhaV1dM?=
 =?utf-8?B?RStCbzMrc0JvSFNiQnAzK1M5Tm1CMnV1NGFqRmVsYlJWYjBlajJwM3NIR1dh?=
 =?utf-8?B?Q2gzM0ErU0krU1dGdXFCYTdhOE4rcEl4a1cvMzRZRkEvWHBVM20wQ3orTmpn?=
 =?utf-8?B?K2ZaZGQ4Mm4zR1VTL1JpV1RYVUt3SDFOR0dvcjUxOStnQlEvM1U1UWFTWWo3?=
 =?utf-8?B?c3lrSmdjOWdOU1hIbThUbGlIUzh1TTRXU05iVUNWNVovWGRPemxCSVpKamlx?=
 =?utf-8?B?T0lzTm1UMjI2Wkx2Z3l1RTA1aVd3SUZqNm1MK2RDV284VGRGQ1prZ3JCRFBk?=
 =?utf-8?B?RmlrU096ZEljWXBLYzlaWGw5RUhkMkxxS25oRlkweXZiZTF0UzFncjg5d2dx?=
 =?utf-8?B?bUFXZ0t6RHRleVVOZnlleElpWCtZeVlQem5Lb0QyVXhvRTE2bk04UzgxeHhL?=
 =?utf-8?B?bG0yQkJITEZwZUZMOEM1VzNLVmYxaHBwY01vNFpvSjVnWkQwVk4rV1hFendu?=
 =?utf-8?B?bjFuRUt6MDgzdFd4VmhSSjQ0UUY4eGZzMFBub0NoQ3QzYWNIUjI2SkxoRSt2?=
 =?utf-8?B?NXFVZ3ZXcXI5ajhObHJ4UFpzRDBtOHd4UDFzSlF6YW55WlI0aW1qMTUySEtr?=
 =?utf-8?B?czZ5ZFB1N3hSYmI2ZlRqRDdBWHkwYWdtS2I5R2pEVmIvRnpqZ1F3bzYxUDBE?=
 =?utf-8?B?L241eEMvN3labzNNWDMwMkZ3SlJiUHpqOGxXTW0xUFpDZkZoV2RPRFVtZnBC?=
 =?utf-8?B?aDJrV2h0RmhVYk9mWTZHZ0pyT1l4bmpGMVUxL1J5OVZiSGFBclVjY3JSS0Va?=
 =?utf-8?B?UElFY1luTlNONmZTRjdMU3VNR1NLdVlJOHp1VEpabEVPQ2xRTWhvTjI3ZnFj?=
 =?utf-8?B?WXhrTWc5VnRnNnRMVmJSL2gxbndzMmdHUTVYTXl0SWZONnBZaCtjRHVKV0RY?=
 =?utf-8?B?UVdudEVBMnJ2L05Ic0g0OUd3U0FYYmlvWkpEOEFxS0tmcWwzRnJZUGRwY3BP?=
 =?utf-8?B?NlJZcW9HVzJVSlpnaFNaLytjb1VPdndnWk1mb3g5QldONHNDakRpQXBibmxF?=
 =?utf-8?B?cUJEdEpWNWxlV3NnSjZ3cTZBMFlWQStPYXFORnFTTjJiS1FuMldVaGdWSzlR?=
 =?utf-8?B?VGl0UkNlZmdKSFhpcmZRQWFFNkd0ZXhzWUVaUnVic1RXREFsSFBON1FQVXJz?=
 =?utf-8?B?R2VTQXRUOHA5cWpnN1F1bmhMMVkxRkU5aHJWVmR5K0lIbC9GM3p2UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45a2d291-3acb-4bf4-9c4b-08df4f7ab8ca
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:14:21.5981
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XkujvPjQk9mvuoitUFpeI/qac4pEhjxgF2uok7Fjbv+8OjqzPkB4cpRyGaFMjsZq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB5673



On 11/26/26 12:27, Jay Buddhabhatti wrote:
> Add the AMD Versal2 UFS firmware files to the existing AMD Versal2 UFS
> host controller entry.
> 
> Signed-off-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
> ---
>   MAINTAINERS | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 742c4e6b291f..3c0dcd9feb94 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28818,7 +28818,9 @@ M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
>   M:	Ajay Neeli <ajay.neeli@amd.com>
>   S:	Maintained
>   F:	Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
> +F:	drivers/firmware/xilinx/zynqmp-ufs.c
>   F:	drivers/ufs/host/ufs-amd-versal2.c
> +F:	include/linux/firmware/xlnx-zynqmp-ufs.h
>   
>   UNIVERSAL FLASH STORAGE HOST CONTROLLER DRIVER DWC HOOKS
>   M:	Pedro Sousa <pedrom.sousa@synopsys.com>

It is related to xilinx firmware files and I will take it via my tree.

Applied.
M
