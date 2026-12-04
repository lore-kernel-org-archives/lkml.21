Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378930;
	b=Rke1tkqN8KcH9gLUhpCCwaX6wL0f86FMgEWYJYfgxonoTyM1GttLHcqiOO7JJIz5IapD
	 fAEccvkA9+Rjteo3FHSZd1lb5SlwgmDhVNsYhPLAw7aRNAvEI6TkaIkntp5CApKZs7ovu
	 TpIL06MBS9Lhg4/U7C4b8zhmhVQbKZk8tg1j19O4DPX9XrRHxBqbD9ULZSiZ+QDOZbQYt
	 dngNKzbH6V+2FVWJnpvE4XlLzwd+lru+ExmJkfvxI2yOW0PMSesWrjBsUzPGLhWd891kI
	 G+ImDB3VWu3n43Jh+yQcj7LkNykUdk4+hKHXMtxbQ/WAhOB7p9AuLsd4BSZfL6+Nlig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378930;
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
	bh=Koj2J2wSkVyOW91kh1qgk0OmygM5tTiPSX3uv6Zgis8=;
	b=EUviRiFBsaZqc6+1KstbqFQK9lgvHjxFNOXt5lMNXSXOH9LLROV0Udtf6wkSv82ARLdY
	 UUoiiJfAvCy0XOM/dgiKTXXgLwHZ8nq7O6CMLRo+I3g+XhAlyfyFtEKexR7bpjkz0jxth
	 Kn0HI36ml8XC6cT/8nVhw1CcdJ4v/EQLoQ2h/zLXRJcyLADR/DrmzZNatHu3eHBHZ5Ndg
	 fyPOb2nOynBvtMdyHXIantbzx9RiMOo9Q5yFbp0EyvxHDroilod1ib0aTuBfKTXN24rUG
	 UaVT35G35nP9v8KpGn2Lq+P8pJfFm62ySeeQki3ZDrI1hbKzVqzKaYGOtRbD1RCmEdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=vsslAAQc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.30
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012030.outbound.protection.outlook.com [52.101.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8B8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=vsslAAQc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tXcaJfMi+oFemUN2uJnpYJQMkNSZHRuqrprWBH3HPJ3jP4Xq/89Guji2WVuL2ucJcAYjimGTq/X0wozMMVEvEQhs3ehPA6cVCdJ3l/Bbe3UH4iChQyLLxMgGCeXyvadRaWsFqXzL981K+5tzAJGNx0n+3X/D2puyxuaMYgbPJtC4mNijN1IUNixlFreCybLobyfBAFbSiqYiZeKBuO7kxhXivXnNTXSJeI5dFdQ+QaniCKbotA3ieC2cnkvC4fyLakKuIC8/kYUxRo3j6WiabCu2uDwBCwqkvs7HbNPndTwsdQZKsywpVCR4/BB146MvTMMzxZpQd91tJXSSqfYTKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Koj2J2wSkVyOW91kh1qgk0OmygM5tTiPSX3uv6Zgis8=;
 b=pF1whW0QwpZv+ZXeR6l1ghhU/sI5Pog19cFGjuIFdSJJVZKg4YsPdddtY5e2AZ+nRG34AcxGr5O+QfWHrZEtxsUNT732NjaoxOzYnImB8iE9s/1PiRNL45yPZSD3IU5xB0nm4jReYxlRzBK4A2HpHhF6KOh0T8emdEHshPxsKzk0bkvkAJvT0w1LO/DX0BaTHWVXNyyYnVjvdCSV/rwplcqMP8p9vfyfa8olNfkif/sUchWxyaCcXKsJ9MPeJ4my66muO+DG7qCmpAmhyoC67tgDQN6UMDnZBWpETTenXFnLzniNXL+rmvZYLTiBKCJsYAPeWAPrPbCTypV0Q/Domg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Koj2J2wSkVyOW91kh1qgk0OmygM5tTiPSX3uv6Zgis8=;
 b=vsslAAQcKVefkwkmQj/VK0ngZw0+pJQCIAGEdK5mTZjqvgfZuQEbX2MtgSLwc98GgQ3JaITCEjD0cy15JiUNdtSvYPUOkgQE2vtBQ2QHszjR9DX0VZclUoGgcfdp/vk11vwLAA38/oyVGSyRD131PrgJFtz7jA8Vz4n4K6nj9GDZzRjPJst9+4MpQ8uFXHS68iJ/yDfr2TxELUpzBA4oNRLC7jxSqZEXcL92PneuHdpX25wU0rJ9P1w+6fTOhWqtobe/yE1Nv8Few0go4QjX7uzLMckj4G3N6A7dK5pEkdY6UFwCdsjMOtnWHowhV5TVIpQJWKXBnnfLNzCEfeVIeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com (2603:10a6:803:57::26)
 by VI2PR04MB10595.eurprd04.prod.outlook.com (2603:10a6:800:273::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:08:45 +0000
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012]) by VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 10:08:45 +0000
Message-ID: <ada89757-ab88-4753-a880-4e31b48797e5@criteo.com>
Date: Fri, 4 Dec 2026 11:08:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/microcode/AMD: Warn when a patch is skipped because
 of the Entrysign cutoff
To: Borislav Petkov <bp@alien8.de>
Cc: Erwan Velu <erwanaliasr1@gmail.com>, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin"
 <hpa@zytor.com>, linux-kernel@vger.kernel.org
References: <20261125175203.1003294-1-e.velu@criteo.com>
 <20261126004429.GCaweA7XoIaa5k_ZBh@fat_crate.local>
 <CAL2JzuyqD-2Ka-D4hhURtn892tDvHacz2C6V7a-wFMxQkEe_qg@mail.gmail.com>
 <20261127013138.GAawjdekyHPeTYi5_C@fat_crate.local>
 <4b338256-e3e9-4be6-be0b-1c3284a0195e@criteo.com>
 <20261203234753.GIaxH_qS6JsxIIGCil@fat_crate.local>
Content-Language: en-US
From: Erwan Velu <e.velu@criteo.com>
In-Reply-To: <20261203234753.GIaxH_qS6JsxIIGCil@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR1P264CA0101.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cf::9) To VI1PR04MB5310.eurprd04.prod.outlook.com
 (2603:10a6:803:57::26)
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
X-MS-TrafficTypeDiagnostic: VI1PR04MB5310:EE_|VI2PR04MB10595:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e634495-cb70-44b4-3d89-08df51ee94b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	wYieSoBVwUCbbLuE2Bdewok3uJE6Fh33HIBWDog0gCs5YW9aZ/TlxysneY0jjJxV2bAdRDzgu3vUJjmg164RQvQKCWMlFP+P4yFKSHGYhLPkIWsIS+V4H+ovgY9jlK3Lzjrp7isa4q0fLFa1U9NFoCwHgRpaleKFT4GiRhQ/VDeJpNoemo3JgLGTowuH9Io1vquzk6cbuOOrt324Vt2Ak3B9H+EzgzG0EIpZvTJN2fTQ3fBm5yoAWPx6iiVTHFmnQUZ21OLFghhkvcFWO/OIeMS+rBSJx91gyFKapSIeDV+2Ne5jXF7yv+Vt9Ejld93zcwA5D9CY9nV5l/xel2ILAzNxxAzIV2vGl3J7xKBSPjKmyYLkHJ6DUKyB//Iz5USiL5cUWM+qqH2ZUealH38TJkwvygKw6zbW/8LhlJuPEdbpgd4IJanj0NEUiavOTH8KlywccztRbuQiLH6j++0fUa0OexCrLzJYwZeeqdG6TWt2J6u67dtiXgEiWWgLkoV/QeMluehkmUQSaP6eqbFzt22XGy/KfHSas6M7eN1P4U90Gi817r/ztbVhMUqaAjyo3az2mFzlJpw+9OdEM7jMfOQcxCdFzGvnSrUtP56TLEWgXWxDLKmKbhegWsGRGUcdkccgn1JR9BJNn9dnAPjaNZQH2krwzu+wvrv23ADZHrw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI1PR04MB5310.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm10U29pTzBVMWJoajF6YXVuaURoeHRVRjd4YTdQYW9CVnpoQ2h0azhKYzRu?=
 =?utf-8?B?blljZjNkY3NmSndNYXFPeE9XV3NhcGZiajlCTUh6dDZpc1A3cTVOaUoyQUFE?=
 =?utf-8?B?UEpxMVNnRTdtRmU4OGl0aGdSbURxbi9rRlZNZXZqRkUraEtpVmwwTWxoS3VP?=
 =?utf-8?B?c2k4UzZpMUJWU3lWakhrcXBtOExXUHFmdHVMN2RrWXlIL3JPWUNRdnNVdExU?=
 =?utf-8?B?dzlhSjU3YkNwazFNWk1xM09UTkt3V1U0OE9Hbm1GUEdyanJNZ1dVbFM1WWVx?=
 =?utf-8?B?dVhHeXArR3c1OTJwSG1VbjlEYytTQ2NTZHREQkdqSktVL0EwUm1URlJuaDF3?=
 =?utf-8?B?cmZZRHdCNFd5V2hhYVV6UjV5N0R0T3pzWEVaSExuME1aTVhVQnJORS9QRmxv?=
 =?utf-8?B?c1hrSlI5NXRsaHMzQlRYcDhEck55UDFqQnlxY2lOR0g3Z0JCYTJWc3IzNTJm?=
 =?utf-8?B?QndwK1dnblBVWXVOak9nU0c1cjRjcWRQcnNvYlljMWtPenMrQ2ZJU1dDeFk5?=
 =?utf-8?B?QllGK3pqUUhUS3dQaGhHWEkvM2lkM0xRaFo4bXdNN1BuamV2aHJBTXEySmlE?=
 =?utf-8?B?c1ZrbW1tLzU0U1dUdUsvZlRXYU0rMUViaVBwdTgxdTJWVHJ5dldLZGlUdXRV?=
 =?utf-8?B?K3hrMHladDZEVzhSQXA3MVVXdGVwRUxZRnJvU3lzMWFQeHVYZTY2VnJDZXRF?=
 =?utf-8?B?Vy94bmRuemo5QWJoTEl2NFVQT0V2RHlCdFhoNDRDTlVSNmR0N2dvVThrUVRh?=
 =?utf-8?B?T2xYNjJCSzlRYmlGZzhqc0svL05CeW41MGVkeHMyNU5ZYVF1cVFUYUpVR20y?=
 =?utf-8?B?SCtOQnYzUzFlclJobm1PMzR1WmJxeklIWTRPV0FvWGU2L0dLaGN0T29tVk13?=
 =?utf-8?B?V3ZWaUNXYVNvdVNYS2NiUEJZUmEwWGZCOUp2d1ZZQmRIZFF5ZG8vcTVsMStr?=
 =?utf-8?B?NG9qRi8wQTJCUW5BMjV5TmFYTVNYc0pxZitYWmZJYzNRMHFPaHR2NnR6eGl0?=
 =?utf-8?B?TTNzVDVnOXZMRFo3ZUo3MUM4bmh1eVJheFNGTEU5NmtlRXFZRk9UNkZBalJm?=
 =?utf-8?B?ZlBhZUt2RWFnK3BySUptQVJzbWpZNHRKdU9CY0FIeWc4Wk5XcG1PMlM0MERt?=
 =?utf-8?B?VDMySG1oVy9jbWhpbWl4K29HZXNyWVQ1S0RYTis4b2ZXSXc0QzIvUFlBWXJw?=
 =?utf-8?B?L1VRRzg0bzhrRFovSjY5MnBUR2FLeG5MTEw4VXc4V01FeEZFdW9LdzRtQTNx?=
 =?utf-8?B?NXVIWElXVU9BeUtScUcxb3BmQjZHZlhXUE0wUXBZbWtaNkpjUWpudCtROStP?=
 =?utf-8?B?V21NME5CakRYeUxnNUFLazBzNklCRHdVM3R1RjBDSUFBT3VSbmVqNGZwQ1Uz?=
 =?utf-8?B?RHZuNm95VkNJU2NvMS9ZTU10NVcvaWQ3ekZodFFTTVhhU09MVXBqVzFvU3Ra?=
 =?utf-8?B?ZkVET2pSczNLQzMrS2VLZDI4VlB5WEdLLzV3bE9wWHBZaWZCWmhOeW9ibHZK?=
 =?utf-8?B?aFlQRjJHUUx4TzkvVzF4TGRjK0RwSkQ5NFVHbkdqc0d2dXBUWlRIZmdUbGZj?=
 =?utf-8?B?azZrUmxtWkt5Z0hDVzJIWkFpMG56d2d1WnArZkcwK1NmeGgySjhjN2pHZCs1?=
 =?utf-8?B?RzZFTjBwVHRXVFlZQXJicDBEM3hJamlJaEFWZlB5S2JURHE4QnZwTHFxbTdr?=
 =?utf-8?B?OHN3RlFFTk1xUDgrOW00T3BCRkdtNklSSnVUNkhrMzJBTFJueEREaDVSNnBG?=
 =?utf-8?B?c0hJa0pLcFpybzRpR205azhYdXBrM2Q5QWZ5Q0RlM2NUUG1MWTJNWE5xL0tm?=
 =?utf-8?B?T0N1QVRZZUVqbFRDRkZtVHFkZW55c3V3aVZrbThHdjQ2VllXZExpcjVmYmhL?=
 =?utf-8?B?UUNQQXFVVlgvZDhlemFQMHp6SmFUT21tays0RzdEMHZ4Q0ZkTlU4eEJUNTFV?=
 =?utf-8?B?MUxwZGczSis4ZlVLbHp6NlJXWDNadGhiRFlhelJVbEtjUk1qVmduZVlFcnJp?=
 =?utf-8?B?dCtTQlQrRWtmQlV5YUhoZTNQRzYza29ENlZBeUFubWlUQTEvb0VCSnhiZHhh?=
 =?utf-8?B?Ty9tWWxMbTExcUg1ZTY3MFh0eXQrSFZFVW5nL3VXRUtzRVh1MzlxazQ2b2VQ?=
 =?utf-8?B?eEJlcTBqTCtOWnBqMDJoRXJlS0xkV1hESjdYOUcxMCtFKzRMcUUvMUZTRzBQ?=
 =?utf-8?B?ZmNNcHF3UnBRc3JmYWZvUlNzQnZYNlU4V01tbEpaNGxqN2l2SU1uaXQ5bzRi?=
 =?utf-8?B?bENVOHR6eENKTHJlMkJ2RGFqSVE5aGZSV3dNUHR6cWNITEd1V2gveFY5ejVI?=
 =?utf-8?B?UWRGYW1LMU45czNmd01PY2twMmwvV25DUXBZQ0RFaXhYQ2VQV0M2QT09?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e634495-cb70-44b4-3d89-08df51ee94b2
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5310.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:08:45.0099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a1XQLofdqmprnGvs7w4CU+TEMhVtV1lE2CNuRS/1DhOnqsNrDOtDtdMLUCGpAwmWN2ELuQvTaaq9thc6yNs6GQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10595


On 12/4/26 00:47, Borislav Petkov wrote:
> [Vous ne recevez pas souvent de courriers de bp@alien8.de. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
>
> On Thu, Dec 03, 2026 at 03:29:14PM +0100, Erwan Velu wrote:
>> I'm not sure what you want me to show here since the current code isn't
>> showing anything.
> I wanna see what server system is that, what microcode and BIOS it is using
> in order to figure out why you're even raising this as an issue.
>
> Usually, server machines should simply update BIOS because they do get BIOS
> for waaay longer than client and stuff should JustWork(tm).
>
>> But one thing is sure, we cannot silence the fact the microcode is not
>> loaded on purpose.
> Microcode is not loaded because no one updated the BIOS, most likely. But my
> crystal ball doesn't have batteries today so I can only guess.
>
> :-)
>
>> WDYT of having a single line reporting the microcode isn't loaded because of
>> the cutoff and point to a document where we expose in detail the _why_ ?
> Maybe. That's what I meant with
>
> "Perhaps I can document it in Documentation/arch/x86/microcode.rst."
>
> But I would like to be absolutely sure what I am documenting in the first
> place and is there even a justification for that.

So let me clarify my case and why I'm pushing that patch / request.

I'm operating a large fleet of identical servers and internal users 
reported a performance delta between subset of them.

Same kernel / same OS / same application _but_ a noticeable 9% 
perf/price delta.

It appear the BIOS difference explains this as the top liners are 
running the older bios and the bottom liners the new bios.

In our case, the BIOS update exists _but_ is deployed in a progressive 
and controlled way to ensure new firmware release do not break systems.

When they reported the issue, the microcode/mitigations where clearly 
the first items we checked : and so that's why I was wondering why the 
newest microcode embedded in the ramfs was not loaded properly.

In such configuration, when diffing servers, having a line indicating a 
decision of not loading the microcode on purpose because of the cutoff 
would have ease the debug.

So something like "Patch 0x%08x skipped: current revision 0x%08x is at 
or below the Entrysign cutoff 0x%08x, see 
Documentation/arch/x86/microcode.rst" would help a lot.

If you're fine with this, I'll push a v2.

Erwan,


