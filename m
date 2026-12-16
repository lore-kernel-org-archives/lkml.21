Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420400;
	b=KTiwHS0InNU3rgHGyUUwF+Nq8K35xNTNeUvmzcHSi+tqg0kEM9EzGXEbaciBgVr68znG
	 KqdUXz0155VcCMB+dsKd+0mAHf3+KudzfrLnRq82gqP70jhgVc6O5Bzl3JnHThuGt2lny
	 NirS3zDQpU6WmS09cAUO6s+xIRO4kOQgBKQvK4aG23mWlR14GknHKe5ocm80OGTEgh0eb
	 ZGTeyjjUlxLgkpWR8lAvjZb6oWF7X7fx53fQqLjcl39FzsN7Hk4eyDCNk27sbJwgRczHy
	 Xtz3v582wOrDMvPr6MQ6XTnYV4XzDjCeh35vbq98YyMAExjKrwdDxAjelPY+4xUf0WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420400;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=Q7WBMDwoxjnW/v8WnVmE+Qj5bgu0xidRnp75V8Fcg04=;
	b=HbRnRY3n7zvM1O2Xfkfx/WlflslkS+5hnNaLX86de1DdabMW7MMzpDN1Q9Nj3CuQVu9N
	 +ccKvFf29TqSjXY2iJzZIkzfAh8WiDCRnPuPcf10mymh2gJLQsCWyjbGVB58WwA/A2mrA
	 kOlkcwMDQw6aSU1Sj2HJJZZbQZUviBnPB15w9yqUdzRNEE8Y6hMnENNpFRVbQ+S2tYSqH
	 NPDlNNLcRrhpzma8QD8sSD2/PwZuy+5X2xnDSWFi/qUEfErAhTqSZmyNaX9p1SRutsUnZ
	 Xrm7L3v583KL6mAUtUQuc7eTNaDK6eyk0hltS1tjYy7X59RBpNTLIDOD5PoABB2A5UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fsLfVrlA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.16
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012016.outbound.protection.outlook.com [52.103.11.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F67606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fsLfVrlA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAn6pv5J2Gw+UH+LzkLHCrhiyU/wgh3sJlt5KMePIoEqhZXXi2bWoiETS6YePuikBktmEEwbjNJTW7OntnpjmIdA19umyMujIaJH2OgW8phbSCd0rRiwHBBtX8mATT8OJWAWZR8jATAZaCHVwHV040rSOBqKT/Jj/ux49vrk6ojB9vYHc42WylpBjxrgkSumqv3UEECfh3ht1NpkeWhgbBVMJ0SY/ZV9ct9csiimsyE6xus7dkBW/IFSsI7I7f54xMMCEhxeNzTHQ5OLL5Kwe4ri63Ew9pbUzASE8tXVAEKHxRRw9u9ulw3fiUEyv5+L8jA/wo5fkqkMc+QZr2QHcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q7WBMDwoxjnW/v8WnVmE+Qj5bgu0xidRnp75V8Fcg04=;
 b=sw6OgBLQ1JTWWndDJM8JBS+D0NO4JMTTBsgQQzPX3bbrpnlOUlHiCD827s3XSNKciB6+HJr9g1OSznBsJvRXrWNFVd426wo4K45jhnkWybepjD2OjX0ghaRX1KLl2ERoDTcB2yTdOAUCOEghja8D3mGpLN4LGk72Emdy7JEsIGobiGYUSWUqxNF8nj5/qh+ry3/zy5ChXpaxwdDIgk6q8oNLMX+sm/QAZxEakZpHuWhHXt4wfzr27CHZl/jdrLSnSGm5I/LT9paRLHbXfsPZaZHAhcPwlgO+4JQrHyjxHziv8LHDmjNAa+anR1omnexOzNOG/HMnXG/MFEU9H4Hk/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q7WBMDwoxjnW/v8WnVmE+Qj5bgu0xidRnp75V8Fcg04=;
 b=fsLfVrlA1F/Y7dN+GHMGhSeXKJXeSxXes3lfIcmlW/rzH9d/T/J+u1kFoNm9tfEFbPFSi5YqgEIkz3h7DhVdB3lDGD2zAjkinobaE7uZ6V6Tpr4IiMjowYH+hLbfu+d1x9taLOZlq0ytVFeNsUEk4UUu54nP+j7n2droMkFEQeSkZOu7hGLKThK7xJUUhmkz2hqrtF+aX+vyzSc//60AUmETYhYqGkttzpnpyakufT+2NJqy5jUbXP3cScUE8s06KoACdGuNocLnhJ6W9iyihB7lLC4DexChksVmX/+cMgLiyv1Om7RUIUEZfUl2Tt4RCA0q+fvXQLzHj4H6ECnCuw==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 SA1PR20MB6103.namprd20.prod.outlook.com (2603:10b6:806:336::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:26:37 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:26:37 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"david@kernel.org" <david@kernel.org>, "liam@infradead.org"
	<liam@infradead.org>, "vbabka@kernel.org" <vbabka@kernel.org>,
	"rppt@kernel.org" <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>
CC: "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2] mm/cma_debug: use debugfs_create_u32() for order_per_bit
Thread-Topic: [PATCH v2] mm/cma_debug: use debugfs_create_u32() for
 order_per_bit
Thread-Index: AQHdjU+ZeZygqnLfck+kEsRLRVMAcg==
Date: Wed, 16 Dec 2026 11:26:37 +0000
Message-ID:
 <DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|SA1PR20MB6103:EE_
x-ms-office365-filtering-correlation-id: 2df798d7-8159-48e7-1c62-08df5b677282
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|8060799015|8062599012|31061999003|22091999003|15080799012|15030799006|19110799012|25010399006|19101099003|4140399003|26121999007|440099028|3412199025|102099032|12091999003|40105399003|52005399003|260806224601699006;
x-microsoft-antispam-message-info:
 =?gb2312?B?QnJrRkVVS2UycHpQMUdLYXh1RzJRMlliSHFCRlRncUJWdk0rOTNtOTRXb2FP?=
 =?gb2312?B?WlNJTFJ1d01zNERxR2NrVkpFb0ZML0dwOUJ5K3UwSTc1YTk4eFk3RGczbUJW?=
 =?gb2312?B?Tms5aEtaZjFYZ2hxVXpvRmdBVnVLa2I0ZS9PUHBZNllKN0lMejBWUTVRMWRK?=
 =?gb2312?B?SmNRejZIMzA1dGVWSlVlY3ZBTXlyTTMzVkxhbGI5RmdRUldHSUFYYW9xT0N1?=
 =?gb2312?B?QmFkZTNoR0crSXVpQkpxZ3Ziek1Ua2ZCVDZYYTJmbHU4Zzl0c1h3SncyRDFj?=
 =?gb2312?B?SmRmTnN2Y3owK0FZUzhYQ0lkZW5TZXJHTW1KOEUzTTRCWVViTU5SOGd4K3JI?=
 =?gb2312?B?TWxWdVpoQUpqQXVBbUxZVCtvRFp0UVNsS0JIT201aG9YMUM3TERic2RXUFJC?=
 =?gb2312?B?VGdnanB0b1RyYlNhdXdTb25qd3V3WUdSQjZpNVl2dWl5TElMdDhmWE9tM0Fv?=
 =?gb2312?B?VWg4MnFKWWtFTWp6VU5DWWUyWTl3elVQMHlBeE0vK0pTK3kvUkdidzE3V2xU?=
 =?gb2312?B?RUxuOXp0UEE5NDBaUHBCbzRNY1pvWGZPTS81YmZLWkcxTmRPOENkZGxtNlM5?=
 =?gb2312?B?UnYwSDhlZ0xBam9KUG9lci9hSnpUWXdJUXI2dzlObDFzNXc1TU9OS1VqVVJH?=
 =?gb2312?B?S1o2VHlNUkJMQjRUb05yczhEYmVwRHczeXhrNm5qWUFNdHh1cUNSdTRwaWln?=
 =?gb2312?B?eWtWWm1YcWs2UGFkTi95RWxvTXhQTDA0VjVBTVdtTXdQWWhRWDE5NUZKcmpS?=
 =?gb2312?B?eklicjRmc3F5SVI1ZE55bDd5Z1dvSnR1NXNEODNIV1V4T1lnd29PZ2dmWDlM?=
 =?gb2312?B?TGpQMkloMXNURHZCT0VIYWI3RHk2T0ZwT2RsMTlVSmpSVDBhMGFPZ2hmOThv?=
 =?gb2312?B?VW15T0FzL1BPbW1XeDZ4Q1FVWkF5bUJJcFVmNGNHNEdia3U4UVA0MHI5RzJI?=
 =?gb2312?B?Q2IxWjJpNFVNT3ZVWVJSeWIyTk9LT2FEUlFJUDRTbExqUDhiaWJZRHVQcXNJ?=
 =?gb2312?B?eTVhV0tKR1FHbXNCR0NkRzltMHBVZkFRbEIzTUNCWWJjZ3lNazhQNEJHVmNC?=
 =?gb2312?B?bzV5d2toRkU0OVpOSUFJUjk2cUxPNktNWHlZRm4vajkrRThoeHUvYjVtRjNR?=
 =?gb2312?B?bmErekZRcU5kalRPRzZPTTRUR2VGdnQ2YWt0MVRVZUtMK1Nyb3FPdytUcmtT?=
 =?gb2312?B?R0JqdC9rOVZWQXREWHN4SDFzSVd4U2hNUHNLRHFRR2FLU1VYRWZyRjVXSGdt?=
 =?gb2312?B?NHB2aUFsK3NPQlJobnN2Wkcvd2w0Z3Fpb2d3aExvRG04dlZDNkNrWDh2WUxT?=
 =?gb2312?B?bzlKMmlmV1VrdlkwMHRoZGc3U2NpWWR4WGtWWUtuL3BsYURiSnVFaGREZUxn?=
 =?gb2312?B?ZTBtWkZITlNuZkJ5ZEwwYzFlSzN3OTV6MllJUG5IeGFZbVFGNFhhUXZnMFg4?=
 =?gb2312?B?bXVrYmNlam1mZDJBVTFnWVVlWHRzSUQ0a1JZS0Q2WUErMS9oeTl5b2RaWU9D?=
 =?gb2312?B?TnBXRHkra2lGci9IemlkdU9QNXFKWFA3UFVFNlVoMU00ZmVBQlc1dWUxSG5s?=
 =?gb2312?B?MDZ3UT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?RVZoRnB2REIrVHBkcGNSTXoyYXdQZDBNbXBjaUdQVVA5dWhQdWIxbTk0aUR1?=
 =?gb2312?B?bDRicFNnczdzWFlpQUREOSsyZ1BDMEZhc1daTXZpUzJYT0twWGVVTnNEMnJ6?=
 =?gb2312?B?REpBUUxBVmZ3OHpZSGk4SHllcXVpdzNLdGFSd0g2a0ZuOWkrWElkRTRxSnpV?=
 =?gb2312?B?SG9TUVZsSXIvd2orcGNodXFsOXhaU3dwNDNGZ2l3QmhLdGl0dE5BQ1NDbVlI?=
 =?gb2312?B?a0psZEdVczRsa2FISFUrUzZoUWRiV0hGR0NndDZJU2dyNCtXMjE4T2lEc1pP?=
 =?gb2312?B?SkxHK0x5cnUvQmp3RzFjNWhIcjRSVU5pbVIzMy9iOGZwaVlva29LV0ppaWw5?=
 =?gb2312?B?UFZTeTZXSmwzQ2gzNlJBaXVUY05DV04wcnk4RG9qcmZTSkw1aTdCK0tzaHB5?=
 =?gb2312?B?eVE3TE5mdm8zbmdGS3dPQUxLNlJpK0E3dmZhbGxYVXhUY3E0M1VnK2hiTHdm?=
 =?gb2312?B?cFloRDZGNy9LdTNCMEN6MTF6K2pVWmFsdks2UWpYNW80SnVIU0VCaWVpMzcw?=
 =?gb2312?B?cXFyd2drVHVaM2x0VnhkTHRzT1pBSVNCUmFEVVBOcUI5ZGYxeUw5VXRURVhj?=
 =?gb2312?B?YXdicTdKZFFQRDJmOEVtdzBGZUd1RGhWQ3VIUkFnd1Q2Z0RUVjBBU1ZHdGRr?=
 =?gb2312?B?K2IzY2VTMlZ2YUwzbEwvNVI1YWQreWpTTzdRUlk5eGhzYnJYUFZjcTEwajRE?=
 =?gb2312?B?MEt5TDRzOSsyZXRBTEdQLytnbzR0TXROTFdBWTdtS1FqZEFwMVFGTyt6NXRX?=
 =?gb2312?B?MlMxck41d3hCcVk3ZlIvN3B1MmI3TGtweVhlbU1nUVE3eVp0QTRkaDZXU0pa?=
 =?gb2312?B?b3J2SHIxUUNySzQzcTBwUUlOMnl6TkRwcnljTHdqN21qZit4Ymd2SnhxaUtn?=
 =?gb2312?B?QkFIV25wSDBhVUg2OUk0b2FSSHdCZnhHTzNXSk1QN1RIaWtQRGVnVExTdjVy?=
 =?gb2312?B?R1IzMjk5Q3BzRW80SFBCVkdDeFhHT25teCt1a0dtYmN2QkQ5TkYvZEx2KzlC?=
 =?gb2312?B?aFBwN293RmJpTURkWmNSMEZxUjcwMkg0c3pvbm9WOExXanJGajU3L1EwY0d1?=
 =?gb2312?B?eFBSdTM0SGd3MFdTOHRsbWllTW44R3FqTm1Hbnc1TFFYNFpKbytjcXFHWk9q?=
 =?gb2312?B?QTF0c1BUUXJFR0NpYVJ5RHY1emwzcDFQYkF0VlZYYTI2V3g1L0xFenJ3SWZI?=
 =?gb2312?B?NzhVTWhuY05CZDNMdGV6aFFIL1ZrVC9nWHVXMndBSk1rRWs4ZUxMcFM2SnVx?=
 =?gb2312?B?Ri92MURNeEdVdEp6a1dYWE0yamNONlBFblBSeFFWa3l6aThlU1diait4bzZN?=
 =?gb2312?B?bjJaUGN5QUhLUVdMbXI2YWdvVlV2QzJidWdmaFlMSk0xb1I1YU04aVJENDVk?=
 =?gb2312?B?L2djeFhYSmpXUmJzRzd6YkVKR05Hd2xoZC8wazJHMmJLeWhTcW14dGYzQ3V4?=
 =?gb2312?B?eXphc1E5cDNPRXQxOElqYkhPVWJSUWdFeGdtRVVsQ2h4UkpkajJSN0x0Ynl2?=
 =?gb2312?B?cUV2WGVUeFFxd1ZlZHJ0SXd4R0haTTBIclBOR1c5c3hUV1RwbVo0WmJoN3V5?=
 =?gb2312?B?cTR5dFEvOCtVTlpZZERyWGhoN1dkWlpzMFBwQ2oxeWgwZTRQZzUwdmw3Tzc4?=
 =?gb2312?B?N213SEo0SHM5NGxKdTBVRHY3TStvcDdEVWM3bjUrclhOVkg3YXc4cHdVSVFy?=
 =?gb2312?B?UnhsRmpVekVENit1Zzc2N0pmRmdyZ0ZjTkYzOTQ1ZTM0RnNtOHJJbjdOMkNn?=
 =?gb2312?B?YjExK0wwMngwbUVKQ2kyZ1VQQm9iZG82V2dXMm1ONU00TklkT2xHYVc1cG1Y?=
 =?gb2312?B?a0tVbGNXYnowY05sdTJYUGVROFQ2VW8rVTZrUmlZUW1iNmtvUnJEdEh2Zmdv?=
 =?gb2312?Q?FmsstbZQ93fRn?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2df798d7-8159-48e7-1c62-08df5b677282
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:26:37.0399
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR20MB6103

RnJvbTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKY21hX2RlYnVn
ZnNfYWRkX29uZSgpIHJlZ2lzdGVycyB0aGUgb3JkZXJfcGVyX2JpdCBkZWJ1Z2ZzIGZpbGUgd2l0
aApjbWFfZGVidWdmc19mb3BzIGFuZCBwYXNzZXMgJmNtYS0+b3JkZXJfcGVyX2JpdCBhcyBwcml2
YXRlIGRhdGEuCmNtYV9kZWJ1Z2ZzX2dldCgpIGNhc3RzIHRoYXQgcG9pbnRlciB0byB1bnNpZ25l
ZCBsb25nICogYW5kIHJlYWRzIGFuCnVuc2lnbmVkIGxvbmcsIHdoaWxlIHN0cnVjdCBjbWEgZGVm
aW5lcyBvcmRlcl9wZXJfYml0IGFzIHVuc2lnbmVkIGludC4KCk9uIDY0LWJpdCBhcmNoaXRlY3R1
cmVzLCByZWFkaW5nIG9yZGVyX3Blcl9iaXQgcGVyZm9ybXMgYW4gOC1ieXRlIGxvYWQKZnJvbSBh
IDQtYnl0ZSBmaWVsZCBhbmQgcmVhZHMgNCBieXRlcyBwYXN0IG9yZGVyX3Blcl9iaXQgaW50byB0
aGUKYWRqYWNlbnQgc3BpbmxvY2tfdCBsb2NrLiBVc2Vyc3BhY2Ugc2VlcyBjb3JydXB0ZWQgbm9u
LXplcm8gdmFsdWVzIHRoYXQKY2hhbmdlIGFmdGVyIGxvY2sgYWNxdWlzaXRpb25zIG9uIHRoYXQg
Q01BIGFyZWEuCgpVc2UgZGVidWdmc19jcmVhdGVfdTMyKCkgZm9yIG9yZGVyX3Blcl9iaXQgc28g
ZGVidWdmcyBwZXJmb3JtcyBhIDMyLWJpdApyZWFkIGFuZCBrZWVwcyB0aGUgc2FtZSBkZWNpbWFs
IG91dHB1dCBmb3JtYXQuCgpGaXhlczogMjhiMjRjMWZjOGMyICgibW06IGNtYTogZGVidWdmcyBp
bnRlcmZhY2UiKQpSZXZpZXdlZC1ieTogRGF2aWQgSGlsZGVuYnJhbmQgKEFybSkgPGRhdmlkQGtl
cm5lbC5vcmc+ClNpZ25lZC1vZmYtYnk6IGx1bmEgY2hhbiA8bmljb2xlYmFybmVzNjEwMkBvdXRs
b29rLmNvbT4KLS0tCkNoYW5nZXMgaW4gdjI6Ci0gVXBkYXRlIGF1dGhvciBhbmQgU2lnbmVkLW9m
Zi1ieSBuYW1lLgotIEFkZCBSZXZpZXdlZC1ieSBmcm9tIERhdmlkIEhpbGRlbmJyYW5kLgoKVGVz
dGVkIG9uIFJJU0MtViA2NC1iaXQgUUVNVSB2aXJ0IHdpdGggY21hPTE2TSwgQ09ORklHX0tBU0FO
PXksIGFuZApDT05GSUdfREVCVUdfU1BJTkxPQ0s9biBieSByZWFkaW5nIG9yZGVyX3Blcl9iaXQg
YWNyb3NzIENNQSBkZWJ1Z2ZzCnVzZWQsIG1heGNodW5rLCBhbGxvYywgYW5kIGZyZWUgb3BlcmF0
aW9ucy4KCiBtbS9jbWFfZGVidWcuYyB8IDMgKy0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvbW0vY21hX2RlYnVnLmMgYi9tbS9j
bWFfZGVidWcuYwppbmRleCA1MjNiYTRhMGYuLmMyNWVkNDk1YyAxMDA2NDQKLS0tIGEvbW0vY21h
X2RlYnVnLmMKKysrIGIvbW0vY21hX2RlYnVnLmMKQEAgLTE3MCw4ICsxNzAsNyBAQCBzdGF0aWMg
dm9pZCBjbWFfZGVidWdmc19hZGRfb25lKHN0cnVjdCBjbWEgKmNtYSwgc3RydWN0IGRlbnRyeSAq
cm9vdF9kZW50cnkpCiAJZGVidWdmc19jcmVhdGVfZmlsZSgiYWxsb2MiLCAwMjAwLCB0bXAsIGNt
YSwgJmNtYV9hbGxvY19mb3BzKTsKIAlkZWJ1Z2ZzX2NyZWF0ZV9maWxlKCJmcmVlIiwgMDIwMCwg
dG1wLCBjbWEsICZjbWFfZnJlZV9mb3BzKTsKIAlkZWJ1Z2ZzX2NyZWF0ZV9maWxlKCJjb3VudCIs
IDA0NDQsIHRtcCwgJmNtYS0+Y291bnQsICZjbWFfZGVidWdmc19mb3BzKTsKLQlkZWJ1Z2ZzX2Ny
ZWF0ZV9maWxlKCJvcmRlcl9wZXJfYml0IiwgMDQ0NCwgdG1wLAotCQkJICAgICZjbWEtPm9yZGVy
X3Blcl9iaXQsICZjbWFfZGVidWdmc19mb3BzKTsKKwlkZWJ1Z2ZzX2NyZWF0ZV91MzIoIm9yZGVy
X3Blcl9iaXQiLCAwNDQ0LCB0bXAsICZjbWEtPm9yZGVyX3Blcl9iaXQpOwogCWRlYnVnZnNfY3Jl
YXRlX2ZpbGUoInVzZWQiLCAwNDQ0LCB0bXAsIGNtYSwgJmNtYV91c2VkX2ZvcHMpOwogCWRlYnVn
ZnNfY3JlYXRlX2ZpbGUoIm1heGNodW5rIiwgMDQ0NCwgdG1wLCBjbWEsICZjbWFfbWF4Y2h1bmtf
Zm9wcyk7CiAKCmJhc2UtY29tbWl0OiAwYzJiYzdlNzdmOGE0NjEyNWQ2ZGEzN2EwNDg2MTJmZTdk
ZDRiZTI0Cg==
