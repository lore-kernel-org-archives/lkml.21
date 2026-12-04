Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376466;
	b=QRC8a+Ft0Sqa1NlH5KkRHXzH77WehKaXyaLb76lbg+8pHp7r3vulUyXBAAqTsh2LmeY0
	 5DOb7eKpO9U5htx7MJG4ptgNnQ9iaQnodOSGMim06DfOXtYychdI/Mv4JJfFUONnSguXu
	 xEX/+ouTsc2TOCU44RZwSD7h9F/A7Owh/QhJHSYfTKPT4CDjjh2nPvfVCB/D8XjyXZBBl
	 feEyAJXrjojem2uQhcWWQZ2K+iT3hoywf3BhSzoYSdseGmD8i3S7ZK2ThZo4q8VOH8Mj2
	 w0oby30B0ZDKgyl90efC71T3nVBf6eRco5pPj3lMpturuoc1Thz+Kv7rgXgdqkoEXsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376466;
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
	bh=q1i6QBqYgXTJmk91H4H6U7te/Ns9cjm5UOIEB4etxcU=;
	b=yVG9Cw122dPB2YpEJJswK7V77cop1wAoNCU9QoluGLEe+q6K6/KkJielyVni1bGDNkKP
	 SpmkQwQof4GV0iWoNN31nlB2puf2q+wW2n08RnKRHAd2vEZOz+ZAz/gWleKgK4FAUz7LZ
	 uG555iLbRhGRusSw6e2imqLA7wUbVOWVGs/uSPb0r4cFn2+qzBZJ4AxqzgHAxHeHQVScW
	 bjsU9KBXKKKj2jJlwyakEq/3GMSJQKXjaZdXm1D3EJToEuRO3oQS0D4IGC9zhWheXY3ej
	 EYdKq8qQUTDdTeK7NPavnWtSXuab9+lV9uS6QcgwxgYikrgTozfHxPg5UOmC3ump1Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i7hDek0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.63
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011063.outbound.protection.outlook.com [52.101.57.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC988606A336;
	Fri,  4 Dec 2026 09:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC988606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i7hDek0L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZIKbXide/Shy8LdEp54vgkAInpzmgz6YQbiEvxDEsIKO5kl4k2i8yWKP6u95aZfnhPjuU9bBh1DCoApY/zf5c5R9DfGs9dIylGuSXcRj4J4CxtaW61rKPJy2py4ZLJiD1S2Cd4vc8TOQZPBYJNQKGUK/2s29WEeTS2KXWsRZfDom9kLKUfFFe3p6unXRnp0fypBDLe9VBvx6um/6sf7CkePo1Ggl07K4vy4+mjelSeSzatELw4zsfpzdVUR/3ZO49B4X9h0VpgmjLFdFHH0jQQ5hLZwpznH7TZZ+6y0UPRWwveanwMboeYkykON9v/LrXU64Smy0NyZWTdml8yXgLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q1i6QBqYgXTJmk91H4H6U7te/Ns9cjm5UOIEB4etxcU=;
 b=TtcudH6usFe0jjyn78DruCkg48Tm8+yiDDcoeVFsCuAqsa+VjW//3z7st6hoJGmQ+0OQVzh8xcM6drwHjJhMwpkzPAqGm21MvjsNcH6J4vbWEzZI2X673h/3+IR1TLBwcLmWUsAtL/nDvR4zAm34mDkcSYjC8G7c3K/vn1CsIU8PPGFKGf5GPqhfInVk6LUi9ujh6H2PHUjvLUozAy70kyAFglLaPVyn4cW58BKfBw0Nq4pjjH4MiJ9u3oV6WZdFuSyllTcmApvISukm/QgfwpRS37qkS8kVtlsBZIOdmm/SGueF3A8lGtHDV+IsB1ozehvn/ugOsrm2749ExkjVLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q1i6QBqYgXTJmk91H4H6U7te/Ns9cjm5UOIEB4etxcU=;
 b=i7hDek0LrcbY+fr4zsvHwq559L/MYR7RLRXp7vvFmYV0J+ts3+lPEZ0+VxpjvzAUik2598cIHgR9+uCRGG97uQqc2HwKj5Wu8qJ3m10K84y/u+lVtgJOnHNebWGJFzQ7EfInUT3F+M1LQUfAqGuM7wSJOWFIHbMxge+iWxkwUm8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by BL3PR12MB9050.namprd12.prod.outlook.com (2603:10b6:208:3b9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:27:34 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:27:32 +0000
Message-ID: <e0a7b6c7-655b-4b72-b44c-6c096e5f6080@amd.com>
Date: Fri, 4 Dec 2026 10:27:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: versal-net: Remove cdns,is-dma property
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com, amitrkcian2002@gmail.com
References: <20261204052605.1707151-1-amit.kumar-mahapatra@amd.com>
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
In-Reply-To: <20261204052605.1707151-1-amit.kumar-mahapatra@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1P195CA0052.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::41) To DS5PR12MB052986.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|BL3PR12MB9050:EE_
X-MS-Office365-Filtering-Correlation-Id: 5aa2219f-fab8-4067-7c98-08df51e8d2ed
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261009223027099003|261021123027099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	qnSLJ/+olIary2SgOKK7GuICqSY/N2uUHYtuj0b4OlmvkYOMKTaJ5fRILtUchwtKJ0/wTgXmZyZbREA9GDKXwRvT0o7Vk3Bxzqi/k1SKXAdiK6ByQrgtXGQH36QH83PpAUZttxrTDJvKGqWgNEPc5b6LDkTtJtrPqCInsLC2ERQMq8FUp5IwM3jAIsrOU8sN2ehhMFlNfk2U8Dq6zZfUV6Ue+2frBnUwYt15z4uZBGncQApCqD6mPqSoDA9fNr5NR/0x02iGqgfjWlqdkNHjpIfdBUB+bfccuu+TWdNRWI5La6Qyw+lQb1BIY+Uef6YYTBqp0g4pagVPme9ka3/BfBEpBR3jN6REME13BDIIVLEFZCWo9YrMJu3miObifrazueaq3clA/S8CLzs+Clz4wY35fylhCSFNSK/Xttrx0ZMWdthRxMftxndzWozgC+KohJi3r7vb01O/dQYYdgPWMTb/nF2oG3RIKSeUFPJL/ep9YCZXLObxatDp1aE7HfqFu9lKzubGmBFLkEk1yqft8bR4lrtzobc4tnOGPZV5JBm9wksUfdysKe0heluSzfMgpzq+ghuweSwFDL4EaL7vvAj2oinzR+1iz8fTbUHfhLnuVUMkQHdc0RvE4x+2JdIjV7ZjvM4kI05UEJGEnwmwXZ/jdsq3IialuYda66W3aVI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WjMyRU95c3Jnc3gxWXhld1Y5QW53SDRKNUNuQTZFOWR2RzYxU2hBZVViaytt?=
 =?utf-8?B?bHhMNnlUMnJiRXlHdnJhM0Nrc1JUKzVYWDNMMzhQUnZOcHFvTjBSOS9TV0hu?=
 =?utf-8?B?NDhjaXlESW4vZ2xMTXp1eUs3RkN6Q29FKzczSWdtemVPbXJSRTFTbGRYbkxM?=
 =?utf-8?B?Q0NaZko2VDMwRVY2NXh6OHk5T1JCN3luWE9JZ2t5eU1RQ0hFRVZQSVNMUHVu?=
 =?utf-8?B?bU1GSTdjbnBjU29aY1Z0dFJsbzRrVmFUQzgvVXV3b1k0MWxoUkJ6UFRlYjJp?=
 =?utf-8?B?QzY4WnpLb004clBaRGV1N3ByNVZGRGZkN09OYjhuVVZibGtyUEVRRy8xVG1H?=
 =?utf-8?B?N1lsZTIxaFZnQjdwdjBvYmY5bGRKVjF4WWNnL3ZDeXVwclF6NWloN1haVFRz?=
 =?utf-8?B?eHZYMVVFQmQ2dDRiREtkejAyWjl3VWpyZ29lVUhkOTFrd2dIQVYxMUgrSjQ5?=
 =?utf-8?B?VFRkMkRkcFF2bUpaSG0zamYxWS82M09hZVQvRTJXYjRkREt6TkNLNTkzcEg1?=
 =?utf-8?B?ZzN1QTdqcUdzbHhkV1lzb2JEdklvOFZadllrWHRYVVV0QkVvOExXbTVnbHdG?=
 =?utf-8?B?UmsrQkRPdzJtSWRoYTFCeDFVZmxISWJXeFRBYy9yNEhpeVFNaVZQWkljSldZ?=
 =?utf-8?B?NEtTc3ViZ1J4aElETmFUb1hqY2xleWdwLzlyRm5LdW5XU3IwbHNNaDNVSVYv?=
 =?utf-8?B?cjViaEJZNmhpMjYrUnNBdTZsaTZqUnQwK0Y0LzU3akFvNHVtWVQxd2IvZFRR?=
 =?utf-8?B?c3JTcjIwN0E4Uy85ZXV6L0dIQTZwajNsZ0psbnJKb0swR1VJQmw0eFV6S25H?=
 =?utf-8?B?WVUzS29LWTBXQ1J0blB5M2EzZ2JiNjRTbUdTdENVbG96RGh6SlYyWFlUOE1j?=
 =?utf-8?B?Smsxc3JZS1gzeXJVdkdta1UrRDVDUHVXMXpYb3hBam50ZDNGeGlQQlFnaFo2?=
 =?utf-8?B?dWh3UjFvSW9vY3RFa1BFY3NrTmJxbEpwZVlXdTRqR3R4anc5SHU0dlllVU9o?=
 =?utf-8?B?WkVmMUZpQXhHdDdUTS9mMmQ2RGdFTEFBV2xZa01kdzFyc015WWZBOFdEY051?=
 =?utf-8?B?WVJsL3pRTHF5Z2pEZ0NsVzgzR3hjeVFqU0V0V1VEa2JFTE04Vy9Rd0hxUUpv?=
 =?utf-8?B?L3RMZkVZR0pROVRDRFp2VjJIWlVFd3NReTJ3S0RuLzYvY3ZYckhsbnpWcytX?=
 =?utf-8?B?ek5LSlFvb3BRUm9sWS9Mb1lrTHhReFBFUGc2STFuR0dqazNTcmFMU24yRUxo?=
 =?utf-8?B?VTFSaUxIZHFwY2h5OGkwTFlzNituRTNlejFIVU5Lb0JyYWtibWRNNUpkZHht?=
 =?utf-8?B?ZnUvTUg0Wkllc3pJbnNvUUxXaGlrK1J0ZzhxZUtjNGVCTlUrODdWZmo0YklZ?=
 =?utf-8?B?NVBhL2NDNWpnZklDU3dLWEpUYkdYZDJ2OGhiWkM1UWs3U2pIVmZQV2dJVUU4?=
 =?utf-8?B?MmhTdmV0ZHUwOWo1ZWZETGpoUGc5VzV5Qm01OThkMU9oSXUwTjJUVEVBd05u?=
 =?utf-8?B?cG44MGRUYnVHV3Z2TG5lU0dLbDZFakY5OU5KWVJyOWx2cEtVN25SaS9OZXZ4?=
 =?utf-8?B?RUdGRnZjVW1PSTVpamJKSzNwSGYzeUV5c3c4WmpsbzYwbVdQUmxFaHBIY1NJ?=
 =?utf-8?B?WHVxSXVhMmZqeVBxRXR5OHMzSDV5R2tuUDlOOVlDMGpZQ0daOUYyVTNuTk1u?=
 =?utf-8?B?YWhBZGpnN1JwRXdXZ2NVT0hsNlZwN2cxd2FaUGpLWDdsZEF6ZlBjbVdrWm9T?=
 =?utf-8?B?aFlkZWxpVHB3REhmb3lDVmp5VmwyRzZkd3RmOEJqSDJMS3JBRnplY2xmWEZ2?=
 =?utf-8?B?YTVIZW9oQmdDdjRHQndicnFhcnBoalkyb3BHUDFXVDdzNXVNeVI2cjFhZVNi?=
 =?utf-8?B?MERidGJQeEFYUC84Y2tZb3F6SW94c2tMWlJ2T3lHWENjZ0xUeFgrc1JmUGQ2?=
 =?utf-8?B?c3I1NDA4VEdOc2NIWE1QZTdHdWRvZlZSSUNaYzNoeS9IQWZRQVVVa0N6TlFC?=
 =?utf-8?B?OW5aYUxxMGRyYTNWTjlsdmtVd3l0NnVnUWhzd0dqamJLUFl6dlRqNWVZcTk5?=
 =?utf-8?B?M3BZSDFoTUxmQ1pFZFlpazl5M083VlRMYlBETVNHWk14RkV2WVU1QmxpakU3?=
 =?utf-8?B?cURPOEdpTXBYS1k5ZTJsRHJmZjluTUxUY2pCRDh5STFzVWhDWXpXZldOY0t3?=
 =?utf-8?B?anJlUWtSL0c5VEtVamxyRVR3aXgvVkNMRkZYdkI0Y3greHRqTzVEQUw2N1RL?=
 =?utf-8?B?YWZkcWdSRHF2YWxRazlubUZleXpUcDhxSG9KM2hqaCtTTXZpVkl3VkdMcDFY?=
 =?utf-8?Q?V8jq/1kZP/4+RPe3Z0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aa2219f-fab8-4067-7c98-08df51e8d2ed
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:27:32.3962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SKIVMLYd877mR+vVn8mXkL5nj5jui/Mf7RrSVNGBm600cF/UoAmC9y8P34zX6zRT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB9050



On 12/4/26 06:26, Amit Kumar Mahapatra wrote:
> cdns,is-dma is not documented in the Cadence QSPI binding. dt-validate
> cannot determine its type, and a board that enables the OSPI controller
> fails dtbs_check with "'cdns,is-dma' was unexpected".
> 
> The property was only ever read by U-Boot, and U-Boot commit
> 55e097ec88af ("spi: cadence: Remove cdns,is-dma DT property") replaced it
> with a check of the compatible string. No Linux driver reads it. Remove
> it.
> 
> Fixes: 99adc5299f7a ("arm64: versal-net: Add description for b2197-00 revA board")
> Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
> ---
>   arch/arm64/boot/dts/xilinx/versal-net.dtsi | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
> index 21bb917bcba1..1a6b415bb72b 100644
> --- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
> +++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
> @@ -946,7 +946,6 @@
>   			interrupts = <0 182 4>;
>   			cdns,fifo-depth = <256>;
>   			cdns,fifo-width = <4>;
> -			cdns,is-dma = <1>; /* u-boot specific */
>   			cdns,trigger-address = <0xc0000000>;
>   		};
>   

Applied.
M
