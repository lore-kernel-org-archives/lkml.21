Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329868;
	b=2CzlfawsmDYv6RM9uFZ47R5yNe9FnAybEAKj0OGjcltODgXOqLuFmjSIBwYgRoXX0ZxN
	 2lAeEHKDxaARsTxsUvSJ+raIPchK9/jIohUPNTVKa02PAtK0WXA+GU6K+YMEwPAlyZz77
	 KvgZeVG6goXk0A2CDZ4rIH+/XFwa8Hi0qCC8WDx3VLn8Ej6DAgTDPCln7UDKTkVOz3lQs
	 WXUFLNYMMBLWaA5NF66kV18i7WG+ik6wfBFbZqrLiyk+OfyNELl2DbYgTrd/EP6vu1lne
	 O4+zMA+V8uXX6WLv4k6UPQBGLEL4rrdHbp3BF3eMoMZoKa93zJhHc311qJIbOjOZNRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329868;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Cc:Subject:To:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=ebjtklehmvw/PaKTdrmLwtqHezQxSnh2KKsz7YzvcQ4=;
	b=b067Rw9ohBe11A0EJ2IduKNMikMuKES6GPHjBhw8yuXPqx39c1Tn8oPp1ej0hfZSX8WJ
	 K4QeoANJ4k9c0xi9+5vQcMnq7BnPIgUJ1hRQNEbBlikHVvdXstEVxjLTQ9PCt9JERArCA
	 oCTs3cjP7Bz1cFq+XSeOMMsfOh91QDnKHCb43UNDQQSzZJsQMoB9haQz4+TLYP0bA0LJR
	 ySePQU5n+f6lsrFBqVwE38G4nezXVgR0l97BR88l+PM8iiTeKZ+U38sgFF5mHkAi8SgmB
	 nVSS5nC0Rhab8hjLoqzXAPefMpezPiyvoATwReMa4y5ELdGbiZdwq3xfaVopt8J3McA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b="VOZYF8s/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.53
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010053.outbound.protection.outlook.com [52.101.56.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6BB606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=VOZYF8s/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J3R7GhVi8Gwd4JRbWPUl6YdyGZlgtvwLXufPqMA/2OlqhyQsjgME/eAgvn8vVha1J2Te3hh36Fc5Thgeh6WGrx0rLrEkGh6Tq1SJ4e7La6f9JN9GrgzcvnyjpkgIKdyeJfksYK60XubPZa6Pp/rGpKDvm7MO2awLIdwr01oC9zZwfyNOltp+JbABJe8JsKN1qEjaBpiizW+rkeWUPg0+dFayqrUTFEepOt+tiw3QRR2abeH2QILz+6E27A2AlmirNS/d/SjtLIwZfbOOsR9d/CSV7LtKVW4hboiFWL2KcV50T8el+HNANQ497sbva7LhuRcMjMmn7xI8qjELL0fgIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ebjtklehmvw/PaKTdrmLwtqHezQxSnh2KKsz7YzvcQ4=;
 b=xOVklEbZZyGZ1ELNPF1WEFrmAxyQ598okCuI/Y+jAFkCQjpPwOED/GktyhOY2qLp0l3g5qNv24hXyaMONExyylhkTFwsFyTmlej6J94jbz5zm1XIQOJZ9MULVqXzB+O3hCjYQJFIGfxgXGX7nTUeiwGucoG8LWncLOkqcrATjiU0X9SyV69sNgmJA/eIuhc4qCbBKhOCGGppR5dvmUV+thWFOqcNPhg4Kwza1IU7WB3lPTXPlvVCmdpD/BbNOCgyJUsFY3JbjP8Z8aJHadWlqgK18sNSEUG2CjsfvbgQUFs3uNuxEyv2qZAd1IyH2aXrx/3VXW0KnXeA4oqr2bglhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ebjtklehmvw/PaKTdrmLwtqHezQxSnh2KKsz7YzvcQ4=;
 b=VOZYF8s/gYAzFDRFPLd641gS+O0GvvKTCa+FFX0D4CMb06HxX0swZMswAw69KXhemk1+0ORsQ9OEcayYKiw0YxAj+BiJAP11UyjGcBpvHm7441NPv8qdJ2GJNCS1dAugQkopj0hMxcZ8AhWPu0mgorAjz4fz6Y0fHCz8FyWy2JA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by LV8PR03MB7446.namprd03.prod.outlook.com (2603:10b6:408:186::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:17:44 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:17:44 +0000
Message-ID: <4ad73dde-e3a8-45b8-8912-e5d92d320500@citrix.com>
Date: Tue, 15 Dec 2026 10:17:34 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Juergen Gross
 <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 David Woodhouse <dwmw2@infradead.org>, George Dunlap <gwd@xenproject.org>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 7/8] x86/xen/time: Use
 VCPUOP_register_{runstate,vcpu_time}_phys_area when available
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <MA0PR01MB9217FB1CF9BCE046436BF75AFD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <MA0PR01MB9217FB1CF9BCE046436BF75AFD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CW1P265CA0002.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:29e::9) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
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
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|LV8PR03MB7446:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cef3f1-2b2a-4000-f4e9-08df5a94a8ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WkPIpC7ba1DV0mVVdgpvFFgDF8SWYf2nlN0LQuhSLOqnsirSLoYKd7+fE9/rB3MUTMRrJEPQhIp6WJEXWETJW2M6mEqn03RtHmAGVMGN/aP3KHNQ4+YUHSpORyEcow7CUgNZ+8f4c7raTO8S4UvAnOaYNJwQ5pFpvZGlTJDsp0g3yGRykGAplrYE+6ErnMnl6a/EB8eAQ099U8ix970aCaRiBw2y0tAVk+eYKQDjaE1MulqXEeAi2rt7CPLnGqPqjw/tIG8Eof/zr1Uw+fYT6AaabrHRkqwGnsEceTzPlaD8/35WNJ4RrlYef3esTV0Uc2V7i6nAsEmOUG0BrHzfMa1XK3keiGMIGY9gy/1h9UkrY60H3oWx7psMEUu53zvoxrf83jzq6BoY9YBErfiC0TH9Frp2Lua7aP0XfAp1k/KQF0/NwAcSve0yFv2G75kwWs+HDNzV6pSgf44x0Js3izvOJkFRyFz5UhUaKD2KpBgU31JFA+6Wed9EQR+oBv3KGmDTF3RSTqAEj0Yh0FUjKGhaZjyRN40VMOWJJH/pAGRx1oy1xdtXzhKKBD7wG4W+bRZuKx0YxJsTo2PKn03Om4DWwf3xzGyZZvfoCrG0wJYhdro0a3uWSrs8YSk27BD4XMCWnT8gm1D1GVImMYWktp9o8AT11mtVvYG03jtrttw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1NmMDBZWTVPa0QyTHNBbm92Y1J5bDZsMzRaUnhsTE1kN1gwcDlOZzJuVWZi?=
 =?utf-8?B?ZjllZFFWTEt6bG1kdFBMdThmZmlIZ3dsR1R1aFhMZzdxUkJBaWNyNGRIakpo?=
 =?utf-8?B?MERRNXNVL2x5NzlkOTFSK29YNXRDbGpnenFCRittLzJ0UU5melR4WXh1WEU2?=
 =?utf-8?B?eSsvYlBuYThmaGZsUHo2WjlDdUVVVmx0MnJJYnQ4UHFZUzVVMzdhRmNYcC8x?=
 =?utf-8?B?c1hxWG80cWRwSStaUkRqUjVlVWFrTjJoaFdVZ0hUZXR3cWdzOVY4Z0FuQUhD?=
 =?utf-8?B?SDdIWElqTldqS3NNQVM1THNnU0NmNDBIWkdDcDlhMjJTQVp6b1dCYSszdXpS?=
 =?utf-8?B?YUpJRzJEc2cyOHEvbkIwT3YyWFMyZWx4dzFKaU9pMzFnUmxjQmpUL2x0Q0o0?=
 =?utf-8?B?SExFOWVpNW5RNlhRbDlCL0tZQlZSSUdDMGpIWllFRnRoMmYzR0R2cEVJS2JK?=
 =?utf-8?B?NEdDYmZET0EzbjEzZ1RjKytOTGM2ZlRBK2E2MWIyUlkvSGlpeGVBUVFMdVh3?=
 =?utf-8?B?WEQwZitobHlpRmhSZVM4RFJqRHRHZTNYZFk3VFVjOUF1M00xV2IxZkNlcmpP?=
 =?utf-8?B?djRjOFNpbTZtQi8vT0U1MFhIcmZlbzVZV25FQzBpajlPd1ErQjV0Q1NFZTlF?=
 =?utf-8?B?WVUzVExmM0kwdHBQbStmQ3BiVXhpcVozOHdSbCtUQ1RwQllqUTgzazhkSXI2?=
 =?utf-8?B?cVVEYWhoQjg4TjQ1TjdvdVlBNWFZeGJXcGFwNGFSRW1HWWlzamFxSXlzZlVU?=
 =?utf-8?B?ZHN2RUlRYkM5Kzh0UGl4cUx1ZThjYzJZZ1JRN2xUZi9wOXFheld0QllFa3JI?=
 =?utf-8?B?U05mR041WER1MTlBVW5wMkdvQzhXRkJySVJDTFE1NjFtcE5iU3N3UXFiemwr?=
 =?utf-8?B?eC9Hb3ZUWDE1V3h2YlRLREZTUHJpazF0bUZLNHp2MHVidjZJaXZNNVQwSkVt?=
 =?utf-8?B?cnlwZU1HZy9DU2hhS1hSdHZKL0l3aFlZU1JZOVhMdDFqY0tLbnY0NUh1WHow?=
 =?utf-8?B?b3JFK3VwK1FEUk9ZQVVjNGNIaFdRWjIzN1FhUHBsOWZZT1YxSzlwV0p3UUdR?=
 =?utf-8?B?VW05dTJ0SHZZWXlyVDJnbmNXMnpaUk5YVTJqMGdzZ3NaWGdsWkcwZjBIbUZN?=
 =?utf-8?B?V2hESFM4VHBWVmVyaTVjdWVHR3FKelFQVXBRWllYTk03UnBIaERtTkxLVklS?=
 =?utf-8?B?UkNJOU9rTjVhZXZzVmIvUUtzS3hBWWQ0TGIwcW9YQm1LTmZraDJjZ3BZWUIz?=
 =?utf-8?B?WU9TUEZjMkl4OGdBUVdnK20xbmgrblRyK2htK2FSZU9GV0wyMlhwV2VEU0Ir?=
 =?utf-8?B?cmpvam5sZ2xkZHBqS0lpYjlkTlU1RU9uUEdCVkF2MkZIbFZTb3hzZERYMStU?=
 =?utf-8?B?bGJLajJWVDdheXhvR0svQ1BSaVk0Sy8yVStmYlBtUGZYa3RvUEh3c3k3MmNV?=
 =?utf-8?B?NFZPd1R3bytJNGIrM3gzSzhMK0JUUHlnSDh6dHZSemwrWGF3YzVNYXpaOUtj?=
 =?utf-8?B?dUs0Qi9VNmhuTnpwUGkvamNxWlNSdlpJQTViLy90alJrcXFkYkp5TDhZTkRR?=
 =?utf-8?B?NllzQUEzM1VOTjJISXEvK0dRUFJDM0N0U2xuVjcyN3pSbitaSFEwYy9NVVh5?=
 =?utf-8?B?QzFKMEEvR1BCKzVrR0JzVDZhR0JXSW40dy8zb1Q4U3RNb0lkcVNxWmZCeXp2?=
 =?utf-8?B?Y2dDVXBkV3NvR2VIeXljZ2dZQXVlYjUrMDZqa0Q4SWlHanpoQ1NDRXRjSHdn?=
 =?utf-8?B?TjFhOXNaV0V4UWplZzRNOWxlZGRLSDlCZHh2MnNvazhmb0RMNVJxM3p4MFRn?=
 =?utf-8?B?citDU3BuaGlYVk0vRjBWUDZDR2RyN0hnRmxEQjUrR3BnQlY0VDlFUjcwcHo3?=
 =?utf-8?B?d3FkSWg0UFdqQkxKWGozcnowWTJ1MlhmVXBKSjd1M3ZFRVdKZDhHL2drWk8v?=
 =?utf-8?B?TVdpT2p2U1h5WnFWcjdoL1JMMEdnOE9JZGZUVTZPYnJMK3BrR1ZXakt0cWFG?=
 =?utf-8?B?VmNKbFlMOGIwaUppRG5UNy90Q01VZG1GVHN2MVRZSm50OTArTW13WmFyUjZY?=
 =?utf-8?B?VFM5aUxyTG9qNHkyM0NrZExJSWNQS3FRTmFnZ0RZYmdaK3NYUWxMb1podTAv?=
 =?utf-8?B?YWlwek9jSGF1ZWNkUVlOMFpYRzhLMHBNMUdsYWtFWXVTc2JBRHdYSGJqM0pr?=
 =?utf-8?B?M3EwdkFxd0JXTitIOHd6M0xLT1hMZngwYS9CV1MvUHBadE16OEZMc0s4NGFH?=
 =?utf-8?B?QklrdXhKKyt0WXYxNU4yeVdTd1dGbDF0WEwwQTd3N01NTFhpVWllQ0Yrd1dW?=
 =?utf-8?B?c0FZRk9Xa0hxWkZFVEpvTUViT2VkUjNzSzFjK0xkc2czdDdhTUFyRFZ1MS9U?=
 =?utf-8?Q?9JU/81ekpxRPoz2M=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cef3f1-2b2a-4000-f4e9-08df5a94a8ac
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:17:44.3321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 91EozVxgt47qV53GjL9plGntzIUsTBaW4P28UYU8i2LR3J1CQlwCy8L3K2vcQi3eptj0hfmJ/KW241Wd6JyZTLzpXXm19E83gyUjBY4neWA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR03MB7446

On 15/12/2026 5:45 am, Anandu Padinhare wrote:
> On 16/10/2026 19:06, Teddy Astie wrote:
>> +	if (xen_feature(XENFEAT_runstate_phys_area)) {
>> +		op = VCPUOP_register_runstate_phys_area;
> [...]
>> +	if (HYPERVISOR_vcpu_op(op, xen_vcpu_nr(cpu), &area))
>>  		BUG();
> On Arm this hits the BUG(). Xen advertises XENFEAT_runstate_phys_area
> on Arm too, but Arm's do_vcpu_op() doesn't allow
> VCPUOP_register_runstate_phys_area, so the call returns -EINVAL.
>
> I see it in QEMU and on an i.MX 8M Plus board (as a domU with default
> settings), with Xen staging and Linux b3b75d4f18c4 plus this series:
>
>   kernel BUG at drivers/xen/time.c:172!
>   pc : xen_setup_runstate_info+0xbc/0xdc
>   x0 : ffffffffffffffea
>
> In QEMU (Cortex-A57), a dom0 only shows it with "nokaslr", as KASLR
> forces KPTI there and xen_late_init() then skips the runstate setup.
> With a Xen that allows the op on Arm, the series boots fine.
>
> Could the registration fall back to VCPUOP_register_runstate_memory_area
> when the new op fails, instead of BUG()? I can also send a Xen patch to
> allow the op on Arm, if that's the preferred fix there.

That is a substantial blunder.  We need to fix that in Xen.  I'll do a
patch.

~Andrew
