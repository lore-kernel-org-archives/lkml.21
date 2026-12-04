Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381770;
	b=MRTK0fEj9nlGbJBqqAtkBnVxEr/vs/fJ+c0GrhZleju06srpzn0OKA70h+Fi+YV8yHuU
	 NojCxSJDMrukF3rn7weVI+f8opo8zSeC4NTDh4DoYMhnikhvoqHPgx75aBtSHClVME0Fn
	 MZXPYelRDOkUhXbyAin+lQHBYyFuBCcEfeldEqiytYK9En0sDy+cowP5y4pc2IPV/Bq26
	 UY9qpJwWJ3ngz8S+9yhNZufDQDxX3oR4Wslj1WrZJGDkySXGIh2ZP2Zu0gZLyLsX4J3Oi
	 Gyu9I4kAFlzgdOFbWqVIBMEyrz4MVqlShHSt7tDRa1yVuKXWYYyaYEWDgemZjW7w8ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=nh/FN5D9Zp5sP5lms5ovyuevLo5aoSU5ZFsAghmYOEA=;
	b=sGlB2UhSS8++TbMcof35dDrc2MwZLjJe+Ts/ZeUCDyeOJNpHT4MO5spHMJ1Y89R8HU8P
	 XRWZbtQZM7dsviYOoHNhwVwepAKYx9fT5C1EzjdB/gusqw8s8KpX3iLJhywktboXiBjh/
	 pctUTS3Uz8MYpALziEkfueaYW6TgzPe64IrPyOaKXdOcMktbOStn7ssrXYESlwEkSyk8I
	 QnM2Pt/jRhrhr4rjyYs2/TdP8ph2rTTCJbsaArCTwmcm6yR6fFnW5vvTodbJuNy3htk5Q
	 2QxYapeMm/PREIy8Uj2a1UHYqkDISfWXYj1HbB17U3Pfq9gNKfMzD5yjataWVolw4Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfvision.net;
	spf=pass smtp.mailfrom=wolfvision.net;
	dkim=pass header.d=wolfvision.net header.i=@wolfvision.net header.a=rsa-sha256 header.s=selector2 header.b=vLCE7POW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.128
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023128.outbound.protection.outlook.com [52.101.83.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B925606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B925606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wolfvision.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfvision.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=wolfvision.net header.i=@wolfvision.net header.a=rsa-sha256 header.s=selector2 header.b=vLCE7POW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V0juqbVtJqiwNb8QFVB7q96YcgoX2W8qQJsgqPAj5CcN0sFWqL+l1YIxxb4tOgjxW+or2IgIXsz/nJK+BMB4iRiEY7gKRTuciRCz6FscqM8/FGCS/WgTm86fRDRKilTr+eDpMbyXMpDCT5AcpptLsZOMUYZMj8IdaacxQ4U2oVhJJCGS0u72EQIv5aZg1N4mhnzZDxEkT2m/roeE8h30sY1p2+XK5rroUAWq619SlUCPQqoNyJcNMVuRdbKVegIgp/CaBQ5/18ObvwbJCBrXGSn59GRNW+aOFmiI0bxmfGCL/ZnyKgk+s3cYF8+GCYieGNGv3IU6UiqegUiQv6EtzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nh/FN5D9Zp5sP5lms5ovyuevLo5aoSU5ZFsAghmYOEA=;
 b=vze/cwOf+6zwgxfZSP0jCHkl3/0Ek22v8T7b5RtG93qOts1vm02ADUViJ2I+MTf3HYsWmvb5neVGvVdd/7TGBHNPT8dm5Z6EsqLetg16pzQYCQGDXPOLuezAm3U6cXA7h+zwpgBhZrFjMb9YjgaJmtCHdd4+VMmkJYcdOwsueDQa7Qj6Nt52Zy+Z4aNrLKqIlNZgvq8Uk9+Q5gk1b+UspMzhocqXyjWKIq+hzzM/Icg5XBu62zXFKb9ElW4NF4K1mDkojRUQz9Zp9KpUXmysAFiLPkvGtOsSFoEuopnIiwAyrRadFJU7B8l00/MA9c9QfVjE5N9F/j/oeHPTOdRQpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wolfvision.net; dmarc=pass action=none
 header.from=wolfvision.net; dkim=pass header.d=wolfvision.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wolfvision.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nh/FN5D9Zp5sP5lms5ovyuevLo5aoSU5ZFsAghmYOEA=;
 b=vLCE7POWjpUSml/iSw2gvu7mEvBBoT0rZYoL/BTDm4ZZ2mbQokcRmGbFIC0V4+Q1AcnvzT6EICKQdvSIsjiWdZ0AnhlUsjcZ9j80ezP8uaEVV32H52SCSaYlFJVXO1vxVMJRmWKyHU19SWNgLpazP4sCWgLhBmpb92WJlGwdovc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wolfvision.net;
Received: from GVXPR08MB11763.eurprd08.prod.outlook.com
 (2603:10a6:150:313::16) by AS2PR08MB10227.eurprd08.prod.outlook.com
 (2603:10a6:20b:647::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:56:05 +0000
Received: from GVXPR08MB11763.eurprd08.prod.outlook.com
 ([fe80::8790:5e3:beb2:5bc6]) by GVXPR08MB11763.eurprd08.prod.outlook.com
 ([fe80::8790:5e3:beb2:5bc6%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:56:04 +0000
From: Gerald Loacker <gerald.loacker@wolfvision.net>
Date: Fri, 04 Dec 2026 11:55:50 +0100
Subject: [PATCH] MAINTAINERS: Update email address
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-feature-update-email-v1-1-edeaa6bddd3c@wolfvision.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSQqAMBAF0atIr22IQZyuIi6i+WqDE4kRQby7w
 eVbVD3k4QSemuQhh0u87FtEliY0zGabwGKjSStdZFrlPMKcwYHDYc0Jxmpk4R5lYXWl6jKvKaa
 Hwyj3v2279/0AEujX02YAAAA=
X-Change-ID: 20261204-feature-update-email-be76d2809749
To: linux-kernel@vger.kernel.org
Cc: Gerald Loacker <gerald.loacker@wolfvision.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796381764; l=772;
 i=gerald.loacker@wolfvision.net; s=20230502; h=from:subject:message-id;
 bh=K/rjjEiKcqDzdGwudt4hsqbi0LisZyI9AqGhL+18Rqs=;
 b=FkvDy4aJAHNUkTjR9yLDLu2THvWQCilUIG6S5RAonLf+h0977lUPId5XjT+u2QsSaAWgE++q1
 YFVTDNk7uT7D1Z55n7/GoaU5BZK6GMJXEWlCVGyelY+yRaLWkPmUc2p
X-Developer-Key: i=gerald.loacker@wolfvision.net; a=ed25519;
 pk=UXhp+obGMUOjknszonesnb29P6a2Kk/K5eBuz62ggVE=
X-ClientProxiedBy: VI4PEPF000001C8.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::849) To GVXPR08MB11763.eurprd08.prod.outlook.com
 (2603:10a6:150:313::16)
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
X-MS-TrafficTypeDiagnostic: GVXPR08MB11763:EE_|AS2PR08MB10227:EE_
X-MS-Office365-Filtering-Correlation-Id: 1af03f5d-8d4a-4475-6e9d-08df51f53158
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|52116014|38350700014|10067099003|56012099006|261102123227099003|261022115727099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wASnZol48OXjPYfR7mH/ksXoXgjaanhh88JaiJEwo7HxAoD+i61vvcZELMvRJhijQvAQ7/getys24TzBH4rBMiAxLSJVrB24ZXKv7TZ0xGOukgCvg2oXF8FqqNFdpfMvk3eYL42+X/YY29Ddkt6mu95dHqKBEWk5LYqUYEyiiBAPZae20v/LWVMmvSTCYxCk9UDhcveyJk9k14kesTOgMDLGcuwXL3CPDTWo3HHvze+W0uhYjlA2GMGaGX/jiHYPhERxs4S8B7ilRcN+p8Qi0Eb//9w1UUFC9ZaVo3+bffo4JXzxolg0Lj9rtfp1UTc99CZPCPh5uyK/O7XGBiuEQAPsT7E8mmka8tP1DfvrLxYVj+jzqwDKCGCX8GTL2UdlXRcRG3fdi3/hu/rJAFJsMZqtCvf2km2aVUIJUJbA4+K/A8RmsJE3mnpcigIEURBsICPBjS8yVL+M6q55R3zW7AmHG308+rrJWIm3/jwA1vegy3EgHCyt1xlcAdmdw11wgSpHNeuD1/XsSwTps2apIvuXLQ6nOecOLwjIH9JXroCB9xfEGScHgAtUiw/qGdjsM0SXs74a2MhUczJZ8R9duXSqIiQQ8ij7nqJvHi3tYerozMAoVIZsC+zJlWnsp+kSQKH+gBGdieP8en2Tf3l4rAp0g3+xHGF5rTCReoSV01i6aH/uZzIhzVJSCGQBPFkjtskmrWUvhIDYMAuHCQJ50qn3eMefGvMZi6Nai06ojec=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR08MB11763.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(52116014)(38350700014)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eklrc3RjUUVLNnRQMXc2eWdRWDZsWDdYTmR3eTdsa0FiRWR3OFBIMlBpaG5N?=
 =?utf-8?B?VnpZNUI4N1NlcjRyejhzRHF1L084ZTRtb2V5RVhuSGxVZVRIdjFNdCtEU3BL?=
 =?utf-8?B?QXVFdW5CQ1RLRjM0bmRZeDFGUzBRQkI3dDlYVkl6YU9jeW1LK08vVEJpWnMr?=
 =?utf-8?B?NDl4WVFhRHo1Sm14M28rUE1mNUI1eEovajNZRVgvZnBIdzFUMVQzL1BSN2p2?=
 =?utf-8?B?TEhhSm1RUUNtVnZDTDJiQXYwNnBCY0pqOFpONE5uQjBCTnBlK0hTNno3dDBP?=
 =?utf-8?B?cGdLenBpWWQ4dEtrQitQa1FjR3VRVDM0SS9CczBudFEvK3ZnTlRqdlE4YjlS?=
 =?utf-8?B?dUlzaGQzU3huZkJXWnRCTDBLekcxZjBEWitzM3dNWVZZQmJTdVN6N2JvbExW?=
 =?utf-8?B?d1FYeEJjbXJXcjVjcnlrbU5RTkdhZlBUNnhqQ3dFQWZaMURwR3l0QkZneWQ5?=
 =?utf-8?B?UWQydlZodXF4TmtPVjVPS2tzV1NZM0hUeGg0UDBhZkJYRWcwRFN6TTYrckQv?=
 =?utf-8?B?R0pUUjJ4eVNxUGZtYWpXWVZaM1pnSjQwem14L3VtRnU2aEo0UFhreFJoMHVM?=
 =?utf-8?B?a3p1RGhENGZIV1ZYa3R0MGdjTlVpbVpFajBPSEZ2YWJtTDFUZjcyT3JSYzRI?=
 =?utf-8?B?TUFhai9TUHU4SXp6NFNKQm9GdXNUWmxDbVpoQkJBQVc3UmtRQ25VNk01MHBR?=
 =?utf-8?B?NFMxV2FtblBjYUx5SFlBK2hrUGR3SUtuc1UrZGNiMnNDSk5La1pPbldFaUFY?=
 =?utf-8?B?d09iNzJObEdKL1hMNXlKSWJlMFNKNFJWbGVLdVVPV0JCcVovWmJhQytrY2No?=
 =?utf-8?B?WkJMTGovK1NSTngrVU5qZGdNTjhLa0lOVmUyODFRZFE1SGpLRjFKUFpZZ1BB?=
 =?utf-8?B?MTZtZmdkU2lCT3VXZlE4cWpCckxmRHc5L1lOajF0VEJJS015MXZ3MytPcFpD?=
 =?utf-8?B?VVM4UDVGQ0hvaUhMMlQ4VjRid2FYNjlERi9PblJsREFIYy8xdmpzeVRNSXlv?=
 =?utf-8?B?SUk2R0E0SGtNRnF0eFFZR3BGOWR0V0xxdDNwVEt4dGUvazU2Yjd5OU44Q0dm?=
 =?utf-8?B?ZTNOMk9BcWdoZXV5bWJVSjNxM3JBeHFKRjMwUjBYSHZZWUpnWko0aHVEOGRk?=
 =?utf-8?B?WjljU2tQVm54OCtHZmpWZkp0RVhmOElDbGN6YWYrbWxhOERpTHFCaEthV0Nr?=
 =?utf-8?B?MTFRSE5QK09LeVBFS0F1U2x4L2U3SzZjclROU3c0QnlBYzl6Ym1xN0JPRHZk?=
 =?utf-8?B?WlZYaVBCd2pCMW9lMGR6Ukh4R1N2VGZ4WS9XQWFrZTVLd3M5SllWOTFqMm0z?=
 =?utf-8?B?b3FhN2lxbDZ6bzJCSTVXMW5DaTI4WGpudkY5bERyTy9VdGFUd1FxZVdkYTdX?=
 =?utf-8?B?aGg5YVRzUjdaSUtVcjI3V3FmOUFycEFBMTkxYVVrNlFVenFFUi9VUnFkZysx?=
 =?utf-8?B?cGdhT3FvSUZpeldhYXpXanRpU3Q0UVZFKzRUYTlVclB4VW1wTFJzbHVwV1Q2?=
 =?utf-8?B?dmFSNTNOSlhJeTQ4SFdBRlk1Um1kdXJqUE0xdXo2OHROZmgybDhKZ2NBeHph?=
 =?utf-8?B?SVgranFXRGQ3M1praUxlcWFvVmZCWTdPQittNytzU3p4N255cGthRUZsaFBh?=
 =?utf-8?B?SFlLRnpMbUNVejc4TzIvVnE3TjhjL3FJN3RBNXYveE1HU1NMUDZvT0hlNUNV?=
 =?utf-8?B?U293SFVWRytJbEd2QVY2RERxMVBaZXJ4cGRzMXNKRGZjQithUjdnOWZNc0sy?=
 =?utf-8?B?Q3AyQkJMcmVVdmYvSUFBeWlITVI1VUVvbmFLRnhqRnU4dmNJNnljSDdQYlNM?=
 =?utf-8?B?KzVrNW03NjVWNC9UZFNXejlrTmNEemZaTU9QQUx3Q3lacTB5QXJ3Rlprblht?=
 =?utf-8?B?UFFOM3lValo1RzFnWkZRbTB4L0V4ZGlPYkZGL3JJZXhvdy8xL1B4d3Fldjk2?=
 =?utf-8?B?NHVMa2ZKNjFyaVhMNFk5NjNxVk1Qckg5YnRLNzh3WVQ5Qi9DZ1BpS2xsR1Rs?=
 =?utf-8?B?NmRTdk5NK1l2Z1JNSkhtL3pwbHpPTFBrS1Vnb0ZOeUY4TWNua0dsY2t4dDRC?=
 =?utf-8?B?aE1uVlFFWHcrVG1zSFJFZjNqZi9CSGptMU90Nk13NWhvQzRsRVVPSUpoSkI0?=
 =?utf-8?B?VFhvRDN2a2hyWVZUQ2ZaWXE2K3lQZWkzZUQrSDNGRlBhTjloZWtSdzVuNWY2?=
 =?utf-8?B?QWlRa25MaVBOYzkyTW1udTdCKzNmdldTZlJFMEhBcHpydkR0RHlXKzAxUG9a?=
 =?utf-8?B?L0ZSYmZHbUsrc1AwQmlpbWo0YzVJKzYzeUFnaGNkbU1lMWFMZ2dhMW5TZlcz?=
 =?utf-8?B?Z0FmU25NRjBIVFpqSWp5RmhSN0ZOQjZJcEFFNndmYTJERjYzL2syaERKcDNm?=
 =?utf-8?Q?XoXvmFDQgu0SEobE=3D?=
X-OriginatorOrg: wolfvision.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 1af03f5d-8d4a-4475-6e9d-08df51f53158
X-MS-Exchange-CrossTenant-AuthSource: GVXPR08MB11763.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:04.7638
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e94ec9da-9183-471e-83b3-51baa8eb804f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KKVDJfR2AelZw/BuJGt2kupsMyNe7vs1cES4nJ8Z0UiV5XwW6CtBSIpbaMwe/+5+SKuD+WdueAi1rWoXwu9zgbZndXOVRxhmk/TFbz0BgVY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10227

Signed-off-by: Gerald Loacker <gerald.loacker@wolfvision.net>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..d4619f51a3a98 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28182,7 +28182,7 @@ S:	Odd Fixes
 F:	sound/soc/codecs/tas571x*
 
 TI TMAG5273 MAGNETOMETER DRIVER
-M:	Gerald Loacker <gerald.loacker@wolfvision.net>
+M:	Gerald Loacker <gerald.loacker@gmail.com>
 L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/ti,tmag5273.yaml

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261204-feature-update-email-be76d2809749

Best regards,
-- 
Gerald Loacker <gerald.loacker@wolfvision.net>

