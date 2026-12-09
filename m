Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796789277;
	b=eHllxmS6kdMqAbkOiL7OhNrPrflV3bWNINs5j71w0rwB93L8qhX/yi9ELtdZF0ZbmUgZ
	 8bPaqD4lx/aFT39r68LsjRw/Am2D1Ni9+MgqzakBsot7bOZI8224iiwO4erGd2WU+PY8l
	 sz8czDOw5blHz9G0YGSu+gIlhghFzZo7WuGVA5JyE9KbcKzMJdMxuKmc01spcn/xuMukA
	 TDSD2IU1ET+hVEAx+hfdeSi6UW8uNm6P0X2mJZvhskdB3I1KH0vkfl8W3T99KprIVIOjC
	 MXvzmPRoYlxvtPJADBIkP7xAxg/dCq3Jofrdna0+DDEQJV57PrLj33ANl/kxbhv5N6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=B0X47sSAy/lDDSWzEvcRUdKQ3auwyKn9j+wv/9j/J0g=;
	b=TUpZRTvVunFJYKD6ugipTDAjNQ8fSoofxYSHS1m44fTzoNjYFLjHo6rPaxAsPYLSGLy3
	 Vq6yjZO+CHuDwSUA8BMpfcIyy9fIBuXg5jzNeXfGxd2XC+JsH/SI8IdRp2jjpaXa4ksCF
	 7xBkrSOnesPBHJRrLef90bqgNxtMJWEIJSl2/4pG1miUpKzgATD1mCSR6lwqq5sPRtnUa
	 1mE47izkJZRo8q6uKwqIv/FbCkL8dGe5rk8vPAxrkn8IoSyRJVVDC0aZ7u4zzriZ1ChJt
	 8vqbuPIoW5dqtbbLDLL4a5Rvn2nSPLefgYZ2bI3PlCZkl9DxRszWGa/VRlEoBaY4r1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=in-advantage.com;
	spf=pass smtp.mailfrom=in-advantage.com;
	dkim=pass header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=WJLptV+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.104
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020104.outbound.protection.outlook.com [52.101.46.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341FA606A31D;
	Wed,  9 Dec 2026 04:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=WJLptV+x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ajcdc7BsMUkjPVsOFlf4QEDU0/2G/ixx/DTh3Men0xtYKmV27zFfBrXLUXC59QeXPQa0athzeH4AufPx8CqgoGGmqQVNcmDDZ/EHt67FVXRu32m43yIS8bGDMncYJv4J4vHJ8UxI5RcK7MPY2ub691OncMXNKwVxihQePyJKwu9APsYbBsvcU9nqC0xDXOuy/jddYJJMtG70rJcYVaczgrONoNID/l1EXdr2xErjGPuy6uniOqs7jSbePClbiY/3Q4LaLwBn/8eGqUJ+e+0+XS79Gj6JgE4K4RZ2/BdJtFU92GUCMqKdMjcdzeQpvytP5lq4wjdLTHIWcqli/POd+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B0X47sSAy/lDDSWzEvcRUdKQ3auwyKn9j+wv/9j/J0g=;
 b=r6/MyuiYRTpNfHqATiPS10uFgux/m5WsB7+P0CdrWj92U6EasIlbivKpvmjlTeUks0XoIWmlrwDCwjAtq4DA6t8+Dppcvm49k1aZew9YguaV5Rk9qoDf0govJiCR71ypBhUvJsMemy8xfjUqONlqcZ8Tf81F4f30SQn1aMsM7BhT1JXctRnNbFRF2tsfoktFH6c+A5UrDVmEQEdVl/H4Wo+5nHwT1OYJkve2RuBFpoeZ+NUkiJ6kPGn8TT4izHySXvjcAA4H+boFuUZ4NO7jGpU8nXYaJvOfEXTuJMKhJGW8nBo6dSUAm8jhnlMBa+gLhozPWmw+H59NJbqqnPgz/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in-advantage.com; dmarc=pass action=none
 header.from=in-advantage.com; dkim=pass header.d=in-advantage.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in-advantage.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B0X47sSAy/lDDSWzEvcRUdKQ3auwyKn9j+wv/9j/J0g=;
 b=WJLptV+xk2VG/3udqFZKFallCU7Zx/6fyHwqStQDE8tLwW7hJbK+V79SyYYM4SwtPK+NMU7jo9srqRNtXiXCn9qFxi67Y4oJNEYfZ5Q1UaTxAjPzALTh8FR9SqR3fNSYYJuEDOeoWVtWpu1K0RmnKdLvUWbs5VVnXdmbk61T0iGWEUYyEIsQ+i4zRxiFyFjfKTAJktzolqIAlbbbjxPru8Nmr/+ESGIGIXYCht+2HP9Z+gmSvB++WN7UtcfOpL3UMFg/p09UA3SDzJwGFn9JacmHieQgNiPiSkmjtXS8nKkLuzVV+DRpMQMM1jCmWdIqIlrMj2CKKp/y/13x/wDDAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in-advantage.com;
Received: from CH0PR10MB5290.namprd10.prod.outlook.com (2603:10b6:610:dc::14)
 by PH3PPF730141699.namprd10.prod.outlook.com (2603:10b6:518:1::7ab) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:07:52 +0000
Received: from CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5]) by CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:07:51 +0000
Date: Tue, 8 Dec 2026 22:07:48 -0600
From: Colin Foster <colin.foster@in-advantage.com>
To: Jens Emil Schulz =?utf-8?Q?=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/5] mfd: ocelot: Support the LAN9645x switch family
Message-ID: <axjUFHfkvVWa_Dcd@colin-ia-desktop>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
X-ClientProxiedBy: IA1P220CA0021.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:464::14) To CH0PR10MB5290.namprd10.prod.outlook.com
 (2603:10b6:610:dc::14)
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
X-MS-TrafficTypeDiagnostic: CH0PR10MB5290:EE_|PH3PPF730141699:EE_
X-MS-Office365-Filtering-Correlation-Id: 662e126b-b35b-447c-1b71-08df55a9fe4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	b5hMmMwsaUhexfK15L7ssz55Up+Dz3StCQbk48uqmZz7epYnsxbpaIFdySBdgHhFoAE1NbXYbXPwkio98MjQ/7T0K1fHPqJArdqrF/qCSEWM0GHeG5GBdZ4cZ9uumfcHVwDSU9s8srFM5QVr124ea33SvKv0ykxNd42PxrT3jkJkxtqi18Z1FWcfxS8KKCwajQcW5fFYfJKRK8xGFekoyXeWn0Zr/bHIMQ6/LrO6dc1RsJegltux0o0lIHvDJY7mClE2oq+yFyPJ4TeWGc1pdN0B1mPonLZrzTt3J/scpzHE7VqNkyeCiyuLDji2Ca6p/5s/Y7WELmWvEBh+ipnDRpONpMcVRy+W6iiteH4F6Mw+or+qKNRaPxGmoVQ0HhT0g2ApwT7xTgY2+1DxAJfZXik1O7wpbEK0nRI8zCJ+J26c3CKWjXXEDm1PiK41MNR1tUbDEuJ89FyicYNPhv75xFqOUr4dbBxJye+QC0nO55nwXUElnqBAJDh7areNkcyq1mlSD4Q90EDge1ZGoxAwrB5dOHC47GtpryRzDRWAcUg3yqvmiV4JrGaXxhJp/oBAxd3y5HFDvQfbgDXcA9MskRaaHL/8WF/QDiUuUrM2ezvGHvmUYkB6C83KovuZClNEhglu12A631/x+SAUyPvpRdTN0S9kl4/2M9dayFoK4/Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB5290.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TW9wc1RDWnAxOVFuK2liWUtwK3RvY1lzcDVKRDc3eXZ3Ym0yRGpsZVNKcEla?=
 =?utf-8?B?VXVnYTQ3QSt6UUVtZGQvbmdHT0pWUGtaSjNYTytQRWlicUxPMjhXeHJDWEpJ?=
 =?utf-8?B?cWdpKzdBQS9CNmFjbWZvUXV0K2VsSnZEQ2VncHA5L3ZDNk5ub0sxOFZrSUox?=
 =?utf-8?B?cVFJM0ZaaHNnZUh2aHd1c294M1NJUy80dG0yOXdTYWtnSGdqN1VJNEk0ejdv?=
 =?utf-8?B?L1NYU1gwVlJBd3JjWUJ3R0hqYW4veEg4OVpIT2ZQWW9XRzNZOUErYVNJYTJ6?=
 =?utf-8?B?NVNDNnNrbTQxcXRaeTFObFlMY1ZTbGJZZkRNUVNzV0VVRUlwWUVmUVp5WlFE?=
 =?utf-8?B?Q0RiNHozdklqMkNyZDVhYVNVVjNsNTNtdU1tQ1g1cVNDazRWY0NXbWNwb1VY?=
 =?utf-8?B?b2dtN3NrQWVFYVA4T1RWa1U1WG4zY0VSTmV4akJaY1ZBbzg4UE9GdjgzOVpt?=
 =?utf-8?B?OEk0WGpycEJnSlc0VjA1SlVvdzdOTEo3U0pMZEt6RDdqZGRYSTJqMkxNR01I?=
 =?utf-8?B?WU5nRVVnMDZwQm5acmxOVkI0eXVDNVN4aVpEK1ArY1hoRStMamp2amdxR1V1?=
 =?utf-8?B?d1F3blM4NEEybDQ4WDY0NGI5a0ZYN3B6N2c5WStiRE96WWRoYjIybElyZlVK?=
 =?utf-8?B?K09KSy81SlZuMWNjN3BwVjc3WG96Unp3eERveDUxKzlqL2QzcERJQUVSWnNi?=
 =?utf-8?B?cE14Z25hWGYzbVBHNmZ2anlwY3ZrcHhUSktac2tzVTVFNWxMbm82NUJ1VWFJ?=
 =?utf-8?B?VVJORUtMMXYzWmkvM25sUHVjNnNOai85dndsUlRtK0hLcVMwbmhmeEt2aHFH?=
 =?utf-8?B?QkVNTHN0TVBSUjYxUzhJVjhrYmV1dW96djRsRythSXViQ3cwVWhiVkI0Z3NH?=
 =?utf-8?B?ZlZjQkxNM0hVWUQ0OGcyU01CQjdoSTBZSXJqenA3WTQ2OGMwNUM2bEY5N3FL?=
 =?utf-8?B?SVRlTlhZdkpvNEFyeDYzL0Vlc2RpeGZEV3JzRU9DODZkRStiTWRlMmdlMXQx?=
 =?utf-8?B?b3F5MzYyYUVhQnE3V2JySEp2KzlvK1c0K0ZHNTJZalV2ZGUzMUNNUUtuS0Ey?=
 =?utf-8?B?ZllaSVh0T1NhdDVoV0VrT2FFQU9SRUlGWU9iTlphU2V0T1VUZlZpRHJlRS92?=
 =?utf-8?B?Wkh3NU9mcUtOQm5seVJ4K2YrMHNrS2VMU0dFaGhkN1ltNlpSL3R5L2MrSHk0?=
 =?utf-8?B?RGVPVDZobmV2OE9XSzdXUENocEZsdUFNYnZVblQ2MHd2RTE2Y2tWVGxZb1Vr?=
 =?utf-8?B?SGtJd2RwekhlaWpHaUpSZHNaNlc0QzAzeUo5azMvUHlaejJlZVA3eTc1Zldt?=
 =?utf-8?B?N3V1Sk9kWE5hQXBGck1HMnRTMG1EZlk0dm1aeHI3N2pYZUNyL3c1L1p1Mzdt?=
 =?utf-8?B?bVBNeml2RkpEbk5GWXZCR3Q4bDVvR2NseXJGQ3V1NFpEcTQzWWtObnp6eE9p?=
 =?utf-8?B?L0ZlOE5OVDhONlorU0ZQLzVkalJaRnRpaW9zNHROalhzRGk3T3lqd1RrRk5T?=
 =?utf-8?B?MSt3VDJwMlJvd213U0xreG1ZdHkxVXl1eVByMk5LazI5VGhyakU3RTArSktk?=
 =?utf-8?B?b3VVV3h4QnBXMmd5a0w4MWhKTGR4NldMdHNyTERoa0E5QUJ1WHNTR0piWTAw?=
 =?utf-8?B?YSt2Mkhtd1BvM0g2SjE2bnVTM0dMaDB6WUhHMGhjeTJQYTVtTTV5NjJoaEdP?=
 =?utf-8?B?N0RHQXFiOHJ3RGFaVSt4ZEVEdm81Tjg1eHc4dUVJS3orMjJyeWRwbGQ3MmJv?=
 =?utf-8?B?Mld0SzA5N1JYYjZlWEZLNC90Tk13cVRrUUxkcndoWllZcmxMUGhBTWhxdDdH?=
 =?utf-8?B?OEw4Q3FhTFJSVmlLT1pXaTFrY2pVd1BPVmVtek4zOE82TXNvcWExYWtLelpZ?=
 =?utf-8?B?UmtET2dEcWR5TzY0RytFNG42aERGdlBscDd3QkJOQnJtWHRxQnVhNEF2NFl4?=
 =?utf-8?B?V0xRb0JFZGNkQm04OElDc3h2bmJEeHlMTVQwMmp2c2NZT2tWNk5WdmNEbVoz?=
 =?utf-8?B?NkNETHplSzZrZXplaXhVMlE3WWZVUDU3bGlDSWR4V1F1ZFdxOGM5UU9ZdFVn?=
 =?utf-8?B?Rm5aK3E0eDZVckRlalBnWXVIY0JWcVZiRU03L3oxN09tdHNQOVJMVGNGdWpj?=
 =?utf-8?B?Y3c3c0Vtc1l6a0N4NXZBbStOcllsNUF3QTVpZW9OR0g2YURibGtGNXdramhH?=
 =?utf-8?B?M3MxQ0FLMGF1SUtsYkN3UDhPMU5KYjF4M0llWHU4Rm9rZjg3M0dsdUtOczhs?=
 =?utf-8?B?RlE1dXFENjN6WnVJWDdsc1laMnhzbGlXT1NBb1RlemltVTlwTmJpN1g4VWk0?=
 =?utf-8?B?NlVHTE5Ndndsb3VQWkNOSFp5Sm9FYjgwNjhHbkVqNDl1WU9lY1BhcTMrZmVY?=
 =?utf-8?Q?VjTvcpq0wfATdwsg=3D?=
X-OriginatorOrg: in-advantage.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 662e126b-b35b-447c-1b71-08df55a9fe4d
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB5290.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:07:51.7534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 48e842ca-fbd8-4633-a79d-0c955a7d3aae
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ru3hMi6AerZVTvOMaySREYurmqJcZEiBwjkTSaUU6IEiNjkBndX+3OS+q6WEptpVk2Y27bDjWc+ojVu4LYwgShHGtsJyTuG0iYMBAEdVzTs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF730141699

Hi Jens,

On Fri, Dec 04, 2026 at 01:02:35PM +0100, Jens Emil Schulz Østergaard wrote:
> The Microchip LAN9645x is a family of ethernet switch chips without an
> internal CPU. Like the VSC7512, the chips are controlled externally over
> SPI, and the register targets of the chip are distributed as named
> regmaps to child devices. This series extends the ocelot MFD driver to
> the LAN9645x family, with the pin controller, the two MDIO controllers
> and the switch as child devices, served by the existing pinctrl-ocelot,
> mdio-mscc-miim and lan9645x DSA drivers.
> 

Sorry I haven't gotten to this sooner, but I wanted to say I plan to
test this patch set on the 7512 board in the next day or two.

Colin Foster
