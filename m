Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919426;
	b=YdQX/lk+nNSGjT0IUs60GxiujUfQzDxPnevPqHyEryTIUoM5KV16YuKMv18dehDhyCWK
	 ETSP+V4GeLWS/m0j9YPhT2NZZ6aU4S48hzHVvm3B+YtvkJ3B3c/YwEWnQG/9ROxMxS9pe
	 6M4/e4nv7Qi5DGMSDvoDh6uevn2eCHdeX1wiVLW/Ix+mrZQhasrEnEfPvVlnOa3XTdaQb
	 X8XcNfi+UqUdgSDnw+oKqq29Qd21BuYkk5KOalgJJgDpmffwI8GFrrsd861aYF6wX/yUA
	 SWZVeG+Eli54EfGM8fJDXbyM2FtDpJDQE53D52F5qXyOyYg3W6AXx5l77rYUQbHiBjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919426;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PU9GdXt+gsX1xpaoLOKBNdKId748yzlXaUjspSurx9Q=;
	b=Co1FPXCuJ9SKSCnCUl5/MjSKWfprJKsbP4OLlz/kJjWkbTBtVU3YYOj5iA0+OfD+/GON
	 RR1vokRTh50+xKaqxIuOiYbpy6Fpl7Lq3+oKRiFEJhLnuxBm5guPPaj8ndDuog/IseeOM
	 7xTaixyLNBuqn61oIYb6+zQ0Eem2E+At6XW7wbaMxyXvMyyBRLXbvye9KdDH7G/U9pFHf
	 5vtrcGmazSTBuI4K3vdwFr8gklUd1v4adDqwMQ6Z44PPywvKE/qHItRk4Eo082xD/UIs0
	 Lpuq76vM6CZRCYXLDBznQWadsNEQ+jfLQmW2w5Y54eO6dZ9/52UJLFqGl/9Ytr7tkSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RAn8XBMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.80
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013080.outbound.protection.outlook.com [52.103.14.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE6606A31A;
	Thu, 10 Dec 2026 16:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RAn8XBMY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aTuVxoqbTVRSJ5/jxm27DKYfwgEBrmeVF0tUgrg8+5lbUp90d9r26zvscnNGuxcj0sgd0M9j5xlQJ9W8ZAoBPjQjHyfwNoZwMz7KgseOL6p91GRLFvR67AJy/L/C70Mq+DxZHDpPA8Va59dEd9LYi9ST4DrOT74tVcUHMk7IToHEzXSlJ9cu1ckiwWz682kua9e7ir277/1pFClY0Z2+4CLd5HY84G5BL317QDzl8TOcRDWZxKT/1iLWbTSJUgEshgIYJOIejudSWMzDeOlsN5A56em9NAe4Gyhwye5R/TV8vFiT1uKzaZCqaAU4GvaDvvHzkrUyqqCGfui/59X5dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PU9GdXt+gsX1xpaoLOKBNdKId748yzlXaUjspSurx9Q=;
 b=GJBIvh8hjxlo2cz35aSCMIoW5nzAB3Laecdt+iomeHaehbjKQG3hjSK3Fda2UX/7uLnkSZh5ApkAma4WMdZdjGJuDppAMDCd7U4T0OkFdJhi3vAhq9jUfXiqK9q+SJpOzGRiqELtO05eFaNmtE8m9JhjMsEnl9l3JiSp7JKJqlK6KKNx3/uZ2yQjdW++ktBVncgk4GKNvUYAme7mwtJX6B2HZhezIYCW68V+eSGASJn0eq/pD87crVAlFhwzMXb6qjiL89X2yL4m3HEg6uLct6dJ2sf3IpA6FSO3hwqN6Bai6pw7+7bJbB11CCcX8dye4VF5yPZQsColJlIh1b+IYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PU9GdXt+gsX1xpaoLOKBNdKId748yzlXaUjspSurx9Q=;
 b=RAn8XBMYa2BXD0LahSxhXvt51T5wkZxMyQsZsQcvkrPyyzDBukl5HeGbfj1lMyYinuOPtQId3eJuYMAHp1YHio982GnjsWDJ9mKDK9rOK+ue92+GLR0J/2EPiuDDQ0egEajrfeq7Q6j3nl4p4Oi+SRnwk8dpr1GleC8hhGC07iICjYefOJ8+UWBX3LPFKHN0XxPTlMPu92YITUVW2I1Uab2MxmzNo9QaO2QXDCozfyZVK4ndyAikntUOLICPEba/Ss8IjL2VI1mtetFFGgLqOVhAcBKtY+z5k9lNC75ywj9orI8KXpvKE4KopPwck79aXagOLnnnMuQCqGmZ0VpiwQ==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 LV2PR20MB559130.namprd20.prod.outlook.com (2603:10b6:408:416::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:17:02 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:17:02 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: Andrew Lunn <andrew@lunn.ch>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, Heiner
 Kallweit <hkallweit1@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Icenowy Zheng <uwu@icenowy.me>, Russell King
	<linux@armlinux.org.uk>
Subject: Re: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
Thread-Topic: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
Thread-Index: AQHdiGpgJk6R64zsp0SHVSse9RX6UrdWWnyAgAAX+Ns=
Date: Thu, 10 Dec 2026 16:17:02 +0000
Message-ID:
 <DM5PR20MB2134D02D45BCD0128F15DEFAD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References:
 <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
 <c5232c6e-8024-4b0f-8653-bcf1365a1ed0@lunn.ch>
In-Reply-To: <c5232c6e-8024-4b0f-8653-bcf1365a1ed0@lunn.ch>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|LV2PR20MB559130:EE_
x-ms-office365-filtering-correlation-id: 03d08b17-f4d8-4367-ac72-08df56d9067f
x-ms-exchange-slblob-mailprops:
 5fu/r660v9Mj6U6kz+12O9pZy2TuKGHDc1iR/su15n+8qPEphOOvMxaFNDRZF30CLweLGpZDD6NoFebyxi7gUNaxQCd3y5iz6KNgt3cqTkBvqoWGorIrDHvB5OyoZDhnLBacHaVh8tOEAOOFaH3xebfWArkJPs/df9Ixu1yQfznrV4RJ3+yQryT0ku2R1YDcAHC+IwSE0QjTlJgrTFTwFyFhrE8U0dZ9kWgnASknmb//yLB2wookyAmeaybuRm6HBDrXUuMckdLDmwWHJOiQsFD0h3woMeRAn0iT17/tTI0Xo78elvljJv9gAieiBZrgz3qtPGQDfUl+/lbSG0+t2QIzuqyib5dQXc8RrzhtvC2PRV3H48pIlnwGzp0ZIoGPg48jQZFGfBA2G+aaQdxhP6HekVy3BULQXEcgqcsbE22EroodcGWfOKfW//GEwjHUSOZ3+Sh7G0FgoNjanveLrcXsR5fbJj4FYoZqCQ5ZAeHJDQDorOGjwX0hqBql4+MLJi2/0t9SBYxzNtY8kcNmJQP4/UJnELEOGaX865dt11Dy0kfWTWWe30z3juE2IZxErGBlRC6Ph17Iuuv/CYD9omEz07cMf3pNYAQH6jPVULet3gnkonsDW44wCkU7XGJvULCmW5GWmDL1U7PyjKAkxKUfoVAtgHCeYeXkKLo0UCezhpVmhgC5pXfRsKpc7Ri/d1X8LqvkstJ38C+I+Yfr1TJ1YvlCldibTBpMZM+YkzM=
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|22091999003|31061999003|24121999003|15080799012|15030799006|19101099003|8062599012|19110799012|8060799015|6140399003|440099028|3412199025|102099032|26121999007|3430499035|260806224601699006|40105399003;
x-microsoft-antispam-message-info:
 =?gb2312?B?YVYwdDJvWW1PS0VrUmFUSGRXc3E3WlhZRFo0WUFCRm1FaWc4b09NVVJQWjFP?=
 =?gb2312?B?cEVpRWQwdFg3MjZZekkreEE0SW5SNXQ3eXF0Ump0SjFQcUtOZ3pMZ2Jsdi9m?=
 =?gb2312?B?YnZLbXhJQ2JKZ2dRb2ZhcnMwT3Uzd3NRbytRMUJNQnVJQWNxQUpVQlhMakdm?=
 =?gb2312?B?SUFmU1lZVXBKaWhmWm9PWGU4dVhHYm1tTHlTM3FaOXRCQUttYklOY2cxTUZY?=
 =?gb2312?B?QjA2WHIyelkrSDdKbGdqbW82ZVlQT0F5VFREU21kQ0UwTGlhQkttNkhvVGJm?=
 =?gb2312?B?dCthWC9BUWY0S1R5SXk2b1JYRWlpUGQzQzg3UklEWjFPcHBJaThLWHFLNlpL?=
 =?gb2312?B?M0g2dWJwQjZjMkM3dUlyTVZJZzNROXpYSy8yWVg1ZmhnZHBuWnk5VzByVUdo?=
 =?gb2312?B?NFdoKzRYQVR2bDVPSERrVkh3WnZiRk54SGU0TTNrck4vaCtTUUhQNGl3R1FD?=
 =?gb2312?B?YTNkOEZtNHZzamZjRU5SZUdGZmN4QmZzNEtRazBERVpFTk1EYUY0azRVZWND?=
 =?gb2312?B?d3pKVnJIRmR4QWlzVjNJN1ZiTTN4bWFYZjRzN1NyemhHdlB5YU9ZVHc2S1Uz?=
 =?gb2312?B?KzN2ZHQyZjc5MjBKV2EvcDdvbHZXOHMvdzhhdHlsWmRyZkNnODBaQUxpcXhW?=
 =?gb2312?B?M0pvRGxWK3lNbk51MkJ5QVI5cDB2Q3NlQVlZZHdiY2l0WThDSFg5T0JtY3p4?=
 =?gb2312?B?M0NMdVF6VFdtVW9janBEQWFGeDZFTGx0VUFyQngrMUd3dU9TRDVaQnJaQ01O?=
 =?gb2312?B?aEVSQ2grNFVRc1RrTTd4V2p1WVlzUGhiOHRhV0hhWVNWa2djeU13STBYeWVz?=
 =?gb2312?B?NXdQcDA5eWdoVHdQN1YwMkFJTU50WGNZU1JEQzdQcHBzOEFvWUhaOXZZOG9X?=
 =?gb2312?B?OGFrVmhleEVtY2xGYmtJdjVuREpmTU80Sm9qMVNZZVh5eHY4QmZYYVRZdWhH?=
 =?gb2312?B?WUw2dDFYWlhiMUU1U2I1RnphOTY2NUJuV0JnWnpDajNINCtLejJpd0Y1OERI?=
 =?gb2312?B?RFQ5eklJWjVYNVRGRkFWY3E2azAzVENkc2xmWUhMaUgxalNEelJzWTF2Ukha?=
 =?gb2312?B?aG45UVEyQTdXK3dZYzJrdWhmSEJaYmJ1ZEduMHRxVlczc1B5Z29sRHpLVnlp?=
 =?gb2312?B?Z3RIZDRBSFdKWStNbzNaSzBEUDhpbjVseTZIMDg1eWVjNDR6QjdXd1psY2dP?=
 =?gb2312?B?ZGt2c0hVbW9XWWc4ZTNFbkh0VzMwb0FRSHIwN0NXaWp0Q0xZdzRJNzB0WlU4?=
 =?gb2312?B?bHA3R2NkNE9LUnViNFIzcWYxNit0Z3VoWGZNdUZ0UGJRV2FPTVR5M1czN3c1?=
 =?gb2312?B?alVaRVFOSGFkVEQwS3Avcit4VTNxSG1OcWVUNVRTR0V3bW1UblFycXNpTitO?=
 =?gb2312?B?aGtWWUg0U1lFcnEvMG9wWnVic2RNZm9JMGZNeDhyclgrRjBDOXVMb3Q1Tytk?=
 =?gb2312?B?eGt5dkRvQWFTTmpJTi9jNEVVeEtkMURkY3hIUmNYOWNENjNQZWdVdXZyMURr?=
 =?gb2312?Q?dwL048=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?QkxaRmhLR0tBSDVXeGlLSFpTeWhXTy9TT3lnRG14MjhxdEtuMWIwSGNHeDJm?=
 =?gb2312?B?amV2VkE1Kyt3MTVTN1hBQ0piUnQxYkt1aEhHckxLNnBTN0pJS2ZqM3ozalhI?=
 =?gb2312?B?S0V1QVhwT1ZaRmpwOVVJaUFLa2s2SEdjQmo1cTM1SFRDeVB2THV0ODYvNmpn?=
 =?gb2312?B?TGs4UUtKc3RFRGtrUjBHUEEzMjhSNDZPQmlZME8xamhTVlA5dVJ6YlFiQXll?=
 =?gb2312?B?dU95VlZWSGVBcHBnWlBvQTZnblNPTWFqbjdtVS9zQW5nR2VseHNwcVlkeGkx?=
 =?gb2312?B?SXNScHpOajhNallPUkh4aVRoZ3Y1KzNYOW10NVhocFhJdHAyRFc4OGRhRGIy?=
 =?gb2312?B?S0N1TWxUdkRmWXBvWDBjazk1UlFLTE9zMjRGWi9lM3VtMW81Z0hxOW5ha0dL?=
 =?gb2312?B?NUg0UG1lc0pLU2FLUGQwc2xjWWk2V29PU0xYdUthRHgxQmhIS0RrRWRTL3NC?=
 =?gb2312?B?WXl4QUFHelh2QWFubmQyTW9vQ2J1dXVhdVFUNDM0bGZUdlNWVnRqWXpLVzFQ?=
 =?gb2312?B?SS9RaWQycU1jRFgyMjg3Z0QzQ04rQ1BzblJFTmt3SURDUDFLbkhUMUVKaHVy?=
 =?gb2312?B?S2RqMXdZQ2U4MEhkb1dtOUo2MG9rMEd6eVVtVlBjbHBaZFJOWWQwenNKZzRV?=
 =?gb2312?B?YWtiUTBOQzNHbTMxSFY5NTBrdDc3ZHo5VFpmdGo4K0lBQkVwSzdGK21YWmEr?=
 =?gb2312?B?MCs2citKNm9xT0JGSDlFL3J5Q1NhNW00bHNTZlV0ZVM2ZU1FL2FYNUZIRVlQ?=
 =?gb2312?B?WkhiWVdra21zam5rUHo4dU1EVmd1cjhXMkdWTE85U2g0QzEwZ0NNMmdhSkI1?=
 =?gb2312?B?aVd5ZUZMcTRIbXVvQkNCWnRoQnJ3b0Q0V0dNOTdvbzRrci94WGxGL3o4TElH?=
 =?gb2312?B?dU9kRGd6K3dTSm44RVVsdmhOYTlXanc3Uy81Z0FaeU9Xc0RZZ2FiVG1BYjdr?=
 =?gb2312?B?Vkc3WW5IZjZlZVpHY1dWZDNTbDNxR1dmRWtoclc5aDVBTEZnWmFoUTRVL2hR?=
 =?gb2312?B?dFBDRlduUk11YWRhcytaOXRWWWVwSDQ4a29ick5Jc0J1UmgrMGd6aXNUYVd6?=
 =?gb2312?B?ZWU5Ty9WbjUrQUdTcVVsdzRQQjZUTVdiRWJWWkgzL0VJa0VkbS9jaXczZmVK?=
 =?gb2312?B?WkFSNU9BK1JzTVd5UE1FQzFVNHFISHZEQVdaZmo2T1NVK053YVBjbXNnSVA2?=
 =?gb2312?B?WXYrTHFneU5YQmxMbHRlSlpObmVlMDE4TDdZVG1kRXFhVUtQUkRJbHZpeEhD?=
 =?gb2312?B?Q3ZxUHhnMys2WFp4VUlWb1F2c0Z3ZXRtRmduZHBJbzE1QlYwUEs4TVF6d2NK?=
 =?gb2312?B?RDdEc3NVUTNudlZVMU4rR3V1SEwvU2dPYjArRXJDUjR4SGhHd3lVcDB0UFNQ?=
 =?gb2312?B?bWRqcGtmUEozdUszSXBLSGZSVXJFbitNbzI4T0hBWEsxZlplWGFnSWZTUG5k?=
 =?gb2312?B?WDlPZ2pwVGp6Zkx2elNqUE1KUnlBOUpkMU9xemFEOHpMU0dQaHVBODJpcHUx?=
 =?gb2312?B?ZmxwMkgxNVV2cjY3Z3hQS0pwamViM1JuMmxPS0ZPV0dUNCtBUTBjMnhjV2Qy?=
 =?gb2312?B?Z0pGbUY3eGtrclF2S2Y5amxXNWRSZkpJVElKZmNEdElkTUxFeE9HT3lzR002?=
 =?gb2312?B?RW5FRlUrZUhFUHB2ZUpGV1ZYVEUrMFBNSVFtSlBlL1AyeFgvcWFwc1ozNlZl?=
 =?gb2312?B?cG4zeUVsRVVyWHRCV1lZVDNFSGRFTGdkbEZEc1hvbERoV2IwMWZmZjRUQnBy?=
 =?gb2312?B?eTlXQ3d3S05qbElocU9LT2VqVmF3MFdCbTJQUUVKTlNoanZDT08remxzTmRN?=
 =?gb2312?B?N3FSTWlobVhCWjlxenduZk55L1A2WlI5OUNKTGlHUUdQMWkybkVPQ2ZQOE5Y?=
 =?gb2312?Q?iKR6l0eHL2L5Y?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 03d08b17-f4d8-4367-ac72-08df56d9067f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:17:02.6706
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR20MB559130

T24gVGh1LCAxMCBEZWMgMjAyNiAxNTo0OToyOSArMDEwMCwgQW5kcmV3IEx1bm4gd3JvdGU6Cj4g
QXMgeW91IGhhdmUgc2VlbiBmcm9tIHRoZSBvdGhlciB0aHJlYWQsIHRoZSBmaXggaXMgbm90IG9i
dmlvdXMuIEkKPiBhY3R1YWxseSB0aGluayBpdCB3b3VsZCBiZSBnb29kIHRvIGFkZCBhIGNvbW1l
bnQgaGVyZSBleHBsYWluIHdoeSB0aGUKPiBjdXJyZW50IGNvZGUgaXMgY29ycmVjdCwgYW5kIHRo
YXQgdGhlIE1BQyBkcml2ZXIgbmVlZHMgdG8gcHJvYmUKPiBzeW5jaHJvbm91c2x5LiBUaGF0IHNo
b3VsZCBhdm9pZCBkZXZlbG9wZXJzIHRyeWluZyB0byBmaXggdGhlIHdyb25nCj4gdGhpbmcuCgpI
aSBBbmRyZXcsCgpUaGF0IG1ha2VzIHNlbnNlLiBFeHBhbmRpbmcgdGhlIGNvbW1lbnQgaW4gcGh5
X2RldmljZV9jcmVhdGUoKSAvCnBoeV9yZXF1ZXN0X2RyaXZlcl9tb2R1bGUoKSB0byBleHBsYWlu
IHdoeSBzeW5jaHJvbm91cyByZXF1ZXN0X21vZHVsZSgpCmlzIHJlcXVpcmVkIGFuZCB3aHkgTUFD
IC8gTURJTyBjYWxsZXJzIG5lZWQgdG8gcHJvYmUgc3luY2hyb25vdXNseQp3b3VsZCBtYWtlIHRo
aXMgY2xlYXIgcmlnaHQgYXQgdGhlIGNhbGwgc2l0ZS4KCkkgYW0gaGFwcHkgdG8gc2VuZCBhIHNt
YWxsIGNvbW1lbnQgcGF0Y2ggZm9yIG5ldC1uZXh0IGlmIHRoYXQgc291bmRzCmdvb2QgdG8geW91
LCBvciB3YWl0IHVudGlsIEhhbnMncyBzZXJpZXMgc2V0dGxlcyBpZiB5b3UgcHJlZmVyLgoKUmVn
YXJkcywKbHVuYSBsaXRl
