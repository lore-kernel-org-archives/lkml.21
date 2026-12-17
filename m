Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476382;
	b=bSbxUSZctFeb8198U7jGdOk4ve9iuLRgC5pmCCxxGnIxAy5pMGRhOjOlnbWmQSd2Sdam
	 wnq80RJjWrxCwYJZu8UOxHIiajEKHIQ3t1cYZ1sZWCwXutnC66RXbpk/xIxGp57IpOkPd
	 k5D4i+xyVQSPWG3eX1kLLccqlpd+99w19nnxTbhJRuv2m+SIuOxgzF+cAAzHfdmApUexz
	 E0vVSRr+s7hB+30Qu1im1JLpvW2YvnjoFTP80aCG+uBGopb5ZKKj3ffOeI4M0zp+XjhzK
	 6URpDc1qqQlmWf+8RFEusxSMDjoPj17kB44ZzJd/560voOz9aKLt+077XOzFYwRKgdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476382;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=Krq8W2uz29V5vrBDtYLkuYHjILgTltFXqz5KLehojlA=;
	b=o/AKscPvVtDUrCoOCODz/RJmKPU1phwNFKA9ioqrZS30IfRDMQ5ZFhB20B+vjhUxEZa7
	 IQn1KS1pZ/rdKA0wVHz0iaW6zaDH6m6xcle/5CGL/CZxJQgt+KSXb7oBtOoVnhEmbcbkD
	 AjFys0NqWZ7gc16fNVvz89zuo5u1IMmaqd7rmyhu8OXsFTcCjUNYQboku6UM8Fn562aW5
	 oHR4fB+OOvOZyGfdRWWlPVpuSHpcgIaru309dCyDWwbmjDIm5/rV9r9y90bUYy9XSRsFe
	 K95JB97LqI+f3nBqh5IKZ9UrHZOhQOkqTbXkPWWJkpZv1YkiuB8huRNGM3NyP3IKcjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=processmission.com;
	spf=pass smtp.mailfrom=processmission.com;
	dkim=pass header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=oqIRxnMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.74
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022074.outbound.protection.outlook.com [40.107.75.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E38B606A31D;
	Thu, 17 Dec 2026 02:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E38B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=processmission.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=processmission.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=oqIRxnMh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FP8OuX43agW28KEAGUeIJ+FK1eE4/9Bds3r0ilNmD5xpM1kcLomllKs0I2vXqY8+3S/E6feRAopvSxvCR/lbB69h0uAOs8RQJSS+4X82yQ69Rr7mnfKFb+UDFzA7aMmb7AdHjLAUq5YzvePT6ivu5BSSpV2y+bR07sPG3TtznW9E2dv9a8diCLxKpmCi8XsQV7jRL4gsysjhxzyIL35u1ag0gnM5nGa6i1m/mKkzg3ricKM9ZfUMWPdXnqwIcPSCdmVDYm4rLfDFVw1Lr4DiiENuIxnGPdPg8zPJz5GoJeGOlb2jkxl404xL1XEXnDUz7hEmr1cg84L3EHSeBUrRAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Krq8W2uz29V5vrBDtYLkuYHjILgTltFXqz5KLehojlA=;
 b=gOJN7P35aj+Dnigdq8JTkfLRXyq+icKrGOZ1EQMlg5PUU0+5AtQEx8V19Am4mwtF+xN9xzbmp7lue3T/q5C8U0woj8jcibwC/DBHkT2p+IHAZ/Rlb+5GPzGAozHTZil8AiBcFRv95bB0vvGIYbcBlK6UVZCnZWB8WJYAeR8tLH9LYcCT3MK1ZypLBAIIZuBM2qJk+RHZb7oIsWOcgJrP1d8/bUpCDwPO6gHJcasPhm+0jeqBUn8n1sS/agOpFixDdOEb7nCdmWRF3dBAVeQ/u84Q0kx+tOSY9Wpr6aEC3sObFVL4j06nDbi5evrGcHEY7kOy4b0llWmlZalcx151ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Krq8W2uz29V5vrBDtYLkuYHjILgTltFXqz5KLehojlA=;
 b=oqIRxnMhZVBVFGPKgEzUqA7DDfXeYHHr7OIVw//OHFRwKCI620QkB96GWqaVB+K2QC04m73mJXREaCSu8FNuggML1n0hIUqrZK/lg1QiowueohRRsJM5/s1z/4i6KD/vnefMP/LAiYsFYw2ihxywi/i3EqCsubzEa5A1G6z5BVmpSTBWWNyfkUHvM6T1unlpz4HrVEXYirr7+4nUQIks94FyTYWTi1+hE5XwvwS4SvkOWBZThlmq6aGNCld5pE/74GCZtUpJGLq0VKtsSopylBSKfbSrmvMBY54zcATX9oR7sV3nq4OPp0Ky2ckkKnKVLj2iBFHez3kwZedUQnWjnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SI6PR02MB7992.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:59:36 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 02:59:34 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: Chao Liu <chao.liu@processmission.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] docs/zh_CN: translate admin-guide/perf-security.rst
Date: Thu, 17 Dec 2026 10:59:11 +0800
Message-ID: <20261217025917.96759-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <tencent_332270864CCE67F063AF8027EEF5EAFE2D09@qq.com>
References:
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0087.namprd03.prod.outlook.com
 (2603:10b6:a03:331::32) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SI6PR02MB7992:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84b3fc5b-233b-42c2-9a5e-100d4ffa60af
request-id: 3929dd85-f786-4855-a876-08df5be9c786
X-MS-Office365-Filtering-Correlation-Id: 3929dd85-f786-4855-a876-08df5be9c786
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|6133799003|261022075727099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	/mJprPgyvwD1zpu+erDl5pnXiaUQ2AMDHQE9DEAn7wO9ZQbqxCyLFO+jmkZS/o0J+EjFKR4oP4hJheLTy4eOvVCZuQ5SWejD6NwsGHqbLGNhQhEoO9rlWHoDPnSUD7f4runv8SIvdXWfXsGGTZPd4AUDhaBrnFcDo5xrNjwwTkxGyGfiS6ByW7Hfl1sUyQeJ+5MzeMuJm7B4P9AT/xE9t319Py+aIef+TESiaLVzi8P7L6Ue22Rq0b66s6+MZ1mfrPJhQ36mrsi28tRCfLMQclu+5GKhnc8Q2RAjqeRCejFiKkm5CvpoVALlWg5yk0uadSToe6+kHBNd3Z+zf9CD1f9Ip8OUxGVkMs/mg2cRoyG0Gvu8bTXCefZv874afs20bZlLo/qdgwzwtqSKkJVjwfjCM/I2PdGZnWq2inJ754O33XdD9h95Bqxd0phlPgd6rNIyfJJlvefhBrxZhlP377nIXEsA08nnnsq8ly0grY4U9zSabj13OKj+LPBu/6/NA/L+LFpov9QSxA7t8MkXsJy1kiXZa6dLWFibqJCcn1bDHkN+iG6WGRSv0IDZAEfW28kpEjEXQiKv47g/EHbPhPTEFTtCDlymkrsHRCGtQMLw5NWcJs2hVH0HFVcay47pF7moGctwxfIlhDHjhFZakN874/7YQwly4k1Xf/BiSmk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(6133799003)(261022075727099003)(261021135927099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a0FqSjNqZUg2SlRhZ0IvN0k1ZkxQbEt5QXAzZlVqZFJZY05ZQnNTMlIxRmdh?=
 =?utf-8?B?cE5XNlkxc1hCbzVvK0hIVjg2emQ3Ri9OVzh0NHdqdE05c1hzei80QmRpMTFE?=
 =?utf-8?B?aEljZkNHYStnaFFaUTlxRGxhOU5pUE1RbVlPV0NEUEZSNFhSRmUzb0xrZ2Zw?=
 =?utf-8?B?MzhJelFzcG5MS0pBTzBxZDhDNG1EejRDS3pvL3c4bkJSc295cUs5OHZaaWJN?=
 =?utf-8?B?bFpFZE1lS3JvK2xzRnhiN1lGbDl3bm4vQW4vaFl2b0taT2Zhb1hzV0cweThU?=
 =?utf-8?B?YWE2T2ZFMzk2TnZ0UmM3K2pBMW45YkhBT0p1dG9TT0RpdHg3d2QvejIxYnM2?=
 =?utf-8?B?MHdlTC9Vc1g0RUVoY0tFL3R5bEhsZkovSHR4SVZ1Sjk2UlVSVlJ2V0pVQ0Fl?=
 =?utf-8?B?ZXEyVkxyV3dVMUJ4S2JRWXBTNExCbDF6dVB2eTZPVGlpTzh0Um10Y0FqbkFv?=
 =?utf-8?B?RW1GTzVocWZ4OCtwVm9OS29hdWR0Z3JTQkZBMUhtL1ZFQ3lId3VPSUhHa2xz?=
 =?utf-8?B?UElCYmtzSGNGOWJXaGY2V3VHa1BrTnZ3YXNSd2FqSGVlWWZjT3M2VzBQRXhO?=
 =?utf-8?B?WHRzd3ZXZmI5NWJraFYxd3pGTHJOY1k3NUFnd2hKMTBwQWswelJyb0NJV2Q2?=
 =?utf-8?B?RzUySkdxSFVyTDUwbGNjSnQvREgxWnpFNE5hRy9tRXl5UXh5WjZuS3ZSNk1p?=
 =?utf-8?B?Z2svcGpBOGlobDZsTWdwUVVlbGdUM3lXTlkxek5iVG5NUHRKR2VVZkdzVXFM?=
 =?utf-8?B?Y0tObWFHYi94SVlMOG1TTXVMSlYwRzBzSWdzRE5vYlU0VW9xejRLRXdSSVhh?=
 =?utf-8?B?bk5VVXViL2RFV1JoZFU1R05GdlZvZk5qOGNlV202dDFTYnhRSFJjczB4dHBk?=
 =?utf-8?B?M2hkTnhza2JBVkxBYk8yMDN0eEpXak9Hb1FxalN4RU1VRlViTkQ1UFhLN3hT?=
 =?utf-8?B?QUoxVmxnc21jd0xQSUtnWEhKTGREU1lUVllaa2dOM2tiekFTQnliN1JINUZ1?=
 =?utf-8?B?Z0xLUnFGcTUwb1RJcWxoQmtXZGJ5QUJKdTJtNHk3d1U2bnpXMGJ1MUlETUlq?=
 =?utf-8?B?UjdaVjFNaGpUakNYTzlDdzc5VCtSSW1hVER6RU1xdHN5MXcwV2djVVdNNWk1?=
 =?utf-8?B?cXlMdHFtcnlEZzZtQzdBUE9RSjF0c2pOZ0xSbElRWlhOVFhDYkdYMVVFQ2lt?=
 =?utf-8?B?N2ZmbXhNeGdVcW1jZWtxcmxxVEtwTVoyQTlVU3pnNFhDU2paWjd4c0ZNNkJG?=
 =?utf-8?B?MEsrc1hrRFZpOU9sSnR0MkJteVN1SnIrUUpjK3U3aHpqaGZ3Mm5JVlhmYXVx?=
 =?utf-8?B?WTB0Umh2RFFRRnZ4T2FYRjg4Ni84ZTEvcDArTHhSdzdFcW1NVHdvUzZMaVN5?=
 =?utf-8?B?WGRuYWdlZlpxRGJrem9xREF5QmNJMTBjQTNNME1DK05IZFdNMjFpcXQ0bnA1?=
 =?utf-8?B?bDhFNU85M1ZzRnVJNjhPSHE4VkdKRElzd2M0Z2VsVjZTdlBtNnhzWUp4TGpN?=
 =?utf-8?B?M2VjUmFTWkRGT0YrSzhhenE2eG14YlNlUHpFOEdBa2FxQ0VqS0tTU0ZYclZm?=
 =?utf-8?B?VFdLM05uem9iTm9ORUdZaVVJdDJES0JLOVZiMEFsOFF0NC9TcytrbGdMUEdt?=
 =?utf-8?B?WFZCZXo5RldYcHdDN3FSQkY0R1l0K2JIaFd3aGE0MXNpWEg1eXgrRUp6d2VC?=
 =?utf-8?B?Rk1BQ3NyZVpaaStqQ0hLb09HZFY5STlZcGQrOE9hZTBmYjdYc0lDTytiSGFW?=
 =?utf-8?B?b0lxcGdtYTFEM1lpMUJYeURKNnZLNnJSa1RtbHl6Y09PN3E1a0dCRGczQWhw?=
 =?utf-8?B?L1Y2K3FpL3JnbFFvUmF2Sk9PeDlsbExNZmV6RnlrZ0VDSldvN2NsZ1Vsb0tX?=
 =?utf-8?B?UmJwZWgwZGRhUFBadTF1dE9rV1BuNFB2UUhFSWRWcFdkRFZnS3UvNVhTaUNG?=
 =?utf-8?B?cXZhaEFtdXNQUlA2WDM2cGFCNUIwUVBqREMvR0pNWWJtdzB5M01BYTY3cno1?=
 =?utf-8?B?Z1cvdFJLNWZidktXV1JlQWxuZHRkeHNPL0N5bEJXWkNGTDc4UTJ4azhBSEx1?=
 =?utf-8?B?ek5QaG5YN1B2TGRyVmpkSXVxZG5GbXZXOVBJVnlzM2FYRTJKQWt3ZHdPdHFp?=
 =?utf-8?B?eWdBQnpkQWVVajdyUE5PM2lCZFdiOGdKUFBKaFVVN1BxZXpLOHlzNnRUa2xY?=
 =?utf-8?B?M2pnaDJUa0hUQ3h3bFNPbnNGcGJOSTlMYTN6a3Jicy9IQnVVV1R3WjlVUWlh?=
 =?utf-8?B?VzBDdjB5K1RMYWtrNHI3NVNMUmY2bzVzMkZwa1dmSFpCbTV6M0g3Wlg5cXM4?=
 =?utf-8?B?MGE1QUUzSVRmZFVyZXRQR28ra2R2Y2JtZ1M2N3JvS2NRZ085OHIzODBhWGJJ?=
 =?utf-8?Q?j+PMpUHXDPN6cvz0=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3929dd85-f786-4855-a876-08df5be9c786
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 02:59:34.5237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oNSjui/nF0eUMsH3iGezc/kE66SrT5OaPTniJ8Uyz0lgiWqHIEVbIn9DKUo1d57KqvbLi5eQ07qltWnjhYHrTzD295TgeLyoT4SkKWv/3PQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI6PR02MB7992

On Wed, 16 Dec 2026 01:23:36 +0800 Ronghan Yu <dDostalker@foxmail.com> wrote:

Hi Ronghan!

Thanks for your work, some comments below.

> Translate Documentation/admin-guide/perf-security.rst into Simplified
> Chinese and link it from the security section of the admin guide.
> 
> Translate through commit a15cb2c16584
> ("doc/admin-guide: fix spelling mistake: "perfomance" -> "performance"").
> 
> The author reviewed the draft. Codex helped format the documentation
> and check technical details. A partial Sphinx build was used to
> check the rendered pages.
> 
> Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
> ---
>  .../translations/zh_CN/admin-guide/index.rst  |   3 +-
>  .../zh_CN/admin-guide/perf-security.rst       | 299 ++++++++++++++++++
>  2 files changed, 301 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/admin-guide/perf-security.rst
> 
> diff --git a/Documentation/translations/zh_CN/admin-guide/index.rst b/Documentation/translations/zh_CN/admin-guide/index.rst
> index eac72ffa1784..6cc02cb0503d 100644
> --- a/Documentation/translations/zh_CN/admin-guide/index.rst
> +++ b/Documentation/translations/zh_CN/admin-guide/index.rst
> @@ -44,11 +44,12 @@ Todolist:
>  .. toctree::
>     :maxdepth: 1
>  
> +   perf-security
> +
>  Todolist:
>  
>  *   hw-vuln/index
>  *   LSM/index
> -*   perf-security
>  
>  
>  内核启动
> diff --git a/Documentation/translations/zh_CN/admin-guide/perf-security.rst b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> new file mode 100644
> index 000000000000..b63f5f51b2f8
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> @@ -0,0 +1,299 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/admin-guide/perf-security.rst
> +
Miss '翻译' filed, please add it.

   :翻译:

       Ronghan Yu <dDostalker@foxmail.com>

> +.. _cn_perf_security:
> +
> +Perf 事件与工具安全性
> +=====================
> +
> +概述
> +----
> +
> +使用 Linux 性能计数器（perf_events） [1]_ 、
> +[2]_ 、 [3]_ ，可能导致被监控进程所访问的敏感数据泄露，该操作风险较高。
> +无论是直接使用 perf_events 系统调用 API [2]_ ，
> +还是通过 Perf 用户态工具（Perf） [3]_ 、
> +[4]_ 生成的数据文件都可能导致此类数据泄露。具体取决于
> +perf_events 性能监控单元（PMU） [2]_ 和 Perf
> +为性能分析采集并提供的数据类型。采集到的系统和性能数据可分为以下几个类：
> +
> +1. 系统软硬件的配置信息，例如：CPU 型号及其缓存配置、
> +   可用内存及拓扑结构、内核和 Perf 版本，性能监控设置（实验时间、
> +   事件配置、Perf 命令行参数）等。
> +
> +2. 用户态模块和内核模块的路径、加载地址及大小，进程名、线程名及其
> +   PID 和 TID，以及捕获到的硬件和软件事件的时间戳。
> +
> +3. 内核软件计数器（例如上下文切换、缺页异常、CPU 迁移）、
> +   架构硬件性能计数器（PMC） [8]_ 和机器专用寄存器（MSR）
> +   [9]_ 的内容。它们用于提供系统中各个被监控组件的执行指标（例如
> +   内存控制器（IMC）、互连总线（QPI/UPI）或外设（PCIe）的
> +   uncore 计数器），这些指标与任何特定的执行上下文状态
> +   都没有直接的对应关系。
> +
> +4. 架构执行上下文寄存器（例如 x86_64 上的 RIP、
> +   RSP、RBP）的内容、进程的用户空间和内核空间内存地址及数据，
> +   以及捕获此类数据的各类架构 MSR 的内容。
> +
> +第四类数据可能包含进程的敏感数据。如果 PMU
> +在某些监控模式下捕获了执行上下文寄存器的值或进程内存中的数据，
> +就必须妥善控制监控模式对这些寄存器的访问。因此，perf_events
> +的性能监控和可观测性操作需要安全访问控制管理 [5]_ 的约束。
 This sentence is missing a verb; please use
   "需要接受安全访问控制管理 [5]_ 的约束".

> +
> +perf_events 访问控制
> +--------------------
> +
> +为了进行安全检查，Linux 将进程分为两类 [6]_ ：
> +特权进程（有效用户 ID 为 0， 即超级用户或 root），和
> +非特权进程（有效 UID 非零）。特权进程会绕过所有内
> +核安全权限检查因此，特权进程可以使用 perf_events
Missing comma before "因此": "内核安全权限检查，因此".

> +的全部性能监控功能，不受访问权限、监控范围和资源限制。
> +
> +非特权进程则需要基于进程凭证 [5]_ （通常包括：有效 UID、
> +有效 GID 和附加组列表）接受完整的安全权限检查。
> +
> +Linux 将传统上与属于超级用户关联的特权划分为若干独立单元，
"与属于" is duplicated; please use "Linux 将传统上与超级用户关联的特权...".

> +称为能力（capabilities） [6]_ ，
> +可以为非特权用户的进程和文件设置这些能力，并在线程级别独立启用或禁用各项能力。
> +
> +启用了 CAP_PERFMON 能力的非特权进程在执行 perf_events
> +性能监控和可观测性操作时，会被视作特权进程，从而跳过内核对 *监控范围*
> +的权限检查。CAP_PERFMON 为内核中的性能监控和可观测性
> +操作实现了最小权限原则 [13]_ （POSIX 1003.1e:
> +2.2.2.39），并为系统的性能监控与可观测性提供了一种安全的方法。
> +
> +为向后兼容，具有 CAP_SYS_ADMIN 的进程也可以执行
> +perf_events 监控和观测操作；但在注重安全的场景下，
> +相比于 CAP_PERFMON，不推荐使用 CAP_SYS_ADMIN。 如果某个进程使用
> +perf_events 系统调用 API 时，进程在系统审计记录 [14]_
> +中同时出现了拒绝 CAP_PERFMON 和 CAP_SYS_ADMIN的记录，
Please add a space before "的记录" ("CAP_SYS_ADMIN 的记录")

> +建议仅向该进程授予 CAP_PERFMON 能力，
> +这样可以安全的避免产生两条访问拒绝记录。
Use "安全地避免" instead of "安全的避免".



Please also check the extra spaces around Chinese punctuation.

The commit message mentions a partial Sphinx build; please run a full
"make cleandocs && make htmldocs" and confirm there are no new warnings
or errors.

Thanks,
Chao

 

Sent using hkml (https://github.com/sjp38/hackermail)
