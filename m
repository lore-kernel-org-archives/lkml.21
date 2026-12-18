Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634423;
	b=VTLq1644S2iuMnnKycFDP4JPJbwPUjOIqC40hNmmtXOq+w3giCaMYyRq+bXymtW3z9aS
	 Th6gVe5YOZPWx1AWjIEozgiSZDkyZpWaO3jEnSZf04Al1mUUl5z9NLfeKOM9PT/WEOcnw
	 v/a+/yxElJ4cKm3ZlwTkxtFLF2bN4kOHrXK3/cWfZWwkEq+1C2gjcoF6SBp5Ic3YFYCBl
	 WuE+fjbqEuklZI0x7uE60wObiaTI1QWxOanHf1KSb3TnUJdj4jrPDgwBYE2/QGHsXW4bE
	 wd4de1LV8Dg0+NHFprdvQxuz3BZ7JMqMZGbGMHJs7o/TV5/Su/v3K8bq1PHyXjEzEFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634423;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=JPZ60yPAyzUQjhe4QtEq1BCiiZpX3JzA9Cnofn9IW88=;
	b=0ipKDbbRqbfnxfX0fj8nDYsgP8XY5XeXot8q3quSXzKDgqA8mhjwvqpTSyBnKxMGaP2I
	 7g8dGaGf5FUNITTIQlOm/Af3O1J9NyGOhVmlJJq/NAMBsYpDzGJ1C+E+dwGqvJsniLx8k
	 B9FAA9fIEsrzYUxZFnEYYPpvXfE1MjsZ21WnHv6KW2ZJnTSlj0HJo/DTsVyVJwPS0cSTU
	 By27VW3n66ApXE2xhK/CqvStiJNc7xjPCGx5mKQcFbkDVhtgFxwY/mZfGtSnDdBbOxYsK
	 VSwS1p76+GPRFWiTVzhkTNTyk9RXiOOztt7rL/k7K+orChNxXfk6k98oKojcSVjlm3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="hJb1/FDw";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Yg4l5cdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C4C606A688;
	Fri, 18 Dec 2026 22:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C4C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hJb1/FDw;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Yg4l5cdS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=JPZ60yPAyzUQjhe4QtEq1BCiiZpX3JzA9Cnofn9IW88=;
 b=hJb1/FDwARGsAAyximhhtxusBUG0jvO1ZO0dARfx9XXu0QhhvAnBE2Wcuyaik1XyHi6emlHua9+pPr19V7Y9BHibRZ+wPbNaxfpyCYW4DgRddXTz5dfG1QujbFYoqDuOXgKWk62YqPUN20fOVghccgzzCv4Sc5Rq39kOHg8xq8B/gJYwDmF/Z8dPnzl7suHqbI1LyJxGdgmQr0elj87yKNS34a90LKZ5SZRNOImOiaqrTkWGWYGr5wBwCs+B2jtVBcKWwEo0PqK4Dz/282D/RU4aizjanSDXFXvcoONC7YG0dRRA7UWvx73HpznU9ImZOoWgubHE0C7OtYIfnmdnVA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11021108.outbound.protection.outlook.com [52.101.62.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 8E9D7280068;
	Fri, 18 Dec 2026 22:53:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LVDhRUk5Laet1tyyYbM4aEl1nLHu04dJNJm6vKb2Ta3r1UkRF8jnzZHzPUY0cTbqPCTtfkrNGgVYU25456mDcK1RytCKWALTDUvMjqu8DEYjHKGgG4qyOgIm1iW2pGhoWJED5hsaDw0hSv730//qaaXlfpRJsQFcZ7TgHKlIbY+7eeIyqA5oeMwAqXg4MpxMPMRTBuJY3oR2QqyxXALJZdXuFtWiIdf0zzkvG43sqq0tMyGcXb+4NppCR5BnaAR8swpeTOfJbFEf3dz1mfyKTXHRcCvIf17Zv+WV8xFz0+QVHHqAJvh5vQm5vjj8rjwpat9nZIyvh2r+j5gJRzn8MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JPZ60yPAyzUQjhe4QtEq1BCiiZpX3JzA9Cnofn9IW88=;
 b=GC5vE63wvHrI7Tgo0t4nGKS8mixnG0tijQjMa1FVSIHEHSy+YUWsPIt3MT2uGiV2k9YByuNwyg8K0yxNgkKrD36tO0eJDUlMAsgdGZ67U0O/fG1HtouVxPs0vRa/ImwoQkHni68TcPYlI68qQV+ITXdWmtWIwtqHCeobhiEwHjJQDRqwJVnKu0d+CVbzOnmP1P49S+wxyJwiSBPus89hAsbez4qgDS4mVPUYTrH5HFkT3TFNLol9g4P+TEVDB3z+Ig6I9mzYbC/pbV/lM0F0VLdwavPecDnMtIkju6tyhr0lpKmxs7Px/1u2zVy57AGfkboc1uVIc5pnDoAAC8CSdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JPZ60yPAyzUQjhe4QtEq1BCiiZpX3JzA9Cnofn9IW88=;
 b=Yg4l5cdSdeNeGQJEd1KXs7w/7FFQTEyLeQ0E0dcLkfr6FVXmgpLTdpLhEdUbDMUPUR1K8OPjr3IJwdiwK6ZS0/CSIvSd/lCVV9MjwZSqTEbAwWXzK7dYDFbnx7lTqvOP9asT5QyphiShagDwSbhMIjgSmwC+TUba+noAa6pzxgzRBA7S2grK8I4+oHF4bcuEA0Yq+n0uE0R7ZyAzdsp93SQD4pQ8Vg4nTUTJWGJP/s1U/EAZ3rshn4UyItKLxQ9XKCpN66ImSxEtZxif1qj84dEjQqgLoh4ZZwNFf2psHsaIiL5+H9w+IWr+q3ZFXWg5PyNKklv+yEHxAAxFdfeqUw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:31 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:30 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v18 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
Thread-Topic: [PATCH net-next v18 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Thread-Index: AQHdicHGnDKbaYndgke+8P5C7fueSrdaKguAgAlHmoA=
Date: Fri, 18 Dec 2026 22:53:30 +0000
Message-ID: <20261218225328.60623-2-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-4-arouhi@sitime.com>
 <179712424542.3136.15866972597974054388@kernel.org>
In-Reply-To: <179712424542.3136.15866972597974054388@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 829aa9d9-15b4-4946-c2df-08df5d59bcb6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|261009223327099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 M3J1RVV1+xHhiIUAyKd9NGwD/ga5DvYKQniKmt3Npd3yiru85YHhUee6YbFon66H2Y0l18jkraXi1Y+0EDz/VnQMgRVsFPgQNYRxIzIsQu4Ndt8kjUXkq0DgFgNOypBTwnDHIiXUakvRP7pCCzu5eUa7WRitHoCYoJx+qi5mWISUZtDJTlc+qFQi2E5ULqYO7C+btDSdPnMeG6++xAf4LJRiDoKiSjg+0602C1vK0lVyuqDvxX5PDguzRsO6VRojj2af+7OHhxT9S9lopQH0D8HKY63KzyDWz2l/5gOfbYjoAw3kn5JhLofk33SrOLGKiZoIq8fN2seHAbKsygI0J5upzxm86i5kphQYOFU9XNPqnrxvHkMAH+jrAdLVwZZO5Onep9gbv9FsorOfcM4UlkTmq+wA4OcsPxRlepqCvicmsGDOF+iGmBNlFzrVOqrbtEH3WlFis39FAfFs+L9UNLmzeaEgXMH8Ke+hNbrAZzrHCFBAcYSwqz41s5clOlSUUMRDVL0MLzqcuFsDmOD51H5UUR0YeeyznLxe9tGZd8fsEmkUsucJNqT72RUAKJERueR9jNkVo+iFNIRCVpnjK5wbXXl4mOcrFQMYMk6xEgBZpTzQEMhoHjUJuQ//XL7kO+q7YWB9b5Q5q6cNgzWEkWkA9ki0DcbQpNNiU594ai/ezNMwEPxObpiIlrmVhNCIxhGklMO8X5c0cghjNa9h/xZlp7axNxSYSZHlaZvFY8I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009223327099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?gJLzh5OtOnh3BbL4dk5tvoCfjun/kxWbw9pmaJTHvlU0r2UgUhZxz1Ac+1?=
 =?iso-8859-1?Q?nA753Es8y0TkUMm+apA8488pypQoZ+qAfK57MXXEVSK286aOmzyyFCcVEI?=
 =?iso-8859-1?Q?zLQh3z0Blf4mONZ1fnqE0wbhsEBVb5pDvacu9FlnWUoEJ7C09P7J/KFMoR?=
 =?iso-8859-1?Q?AXHSGe5YVXtJLwmb5SAjt9SN5cpOsWKJiqa6QfGPeEcj7iJH8BaXEbQuTr?=
 =?iso-8859-1?Q?GvS+IKU/Ejm/oMvQzooyMPGwwctNXOiYMHWJdwKxs6SU0+BjQGhe7m39K4?=
 =?iso-8859-1?Q?sSYaz3SoWb2TdrITVHS0j/R+ixTuIx49jKsMVdIrsiPdBqSNs7SCPift1S?=
 =?iso-8859-1?Q?ub4nfAdbC+nCg3nNokdRbUc2q/ksFcpc3xw44lSErCwPSO+Tl6MPe79Jeq?=
 =?iso-8859-1?Q?nYJi7ZE8/vLMGoW9MP15QmUcRJm93mwKkjd7+VqrcOD/DmU5vcFBCYbUg/?=
 =?iso-8859-1?Q?Joq6D97UOBvOp50lub2pDN3w/QhoNpVbmRLW5benZ2j3zlxARPJkq+dTgq?=
 =?iso-8859-1?Q?x3hBLzfGXiVhZL6BM9lbCr3slZDDAQfIG3rIREE4ji3NMEw3Sv1XlYmdMQ?=
 =?iso-8859-1?Q?QOqrzbg35pIuKCqMLTr6YKsaKk698wY0XlkAASOsLoXHVqGCtehOgJlDd3?=
 =?iso-8859-1?Q?hL1JqFYqixq9OzYG88X5rITolpHALKPrXWqPPM8oan8qd3jU4ny3L9kgWi?=
 =?iso-8859-1?Q?Jx7d8EBxZW/mfLFqlPxT+ZFF0Z+Sgt4i+TvfpM3gbwYlgHydIKH7intK3J?=
 =?iso-8859-1?Q?XpppMpNcOK7pc0MCTsw+WJnpKZNuF1KbtigW0HXOWvMii5eXMIB5wy5S5T?=
 =?iso-8859-1?Q?4IqWWpUDn2vVrdTABerVTxsMCutsZ41AIz/yBYvX99igqcUoT1up7KhSnh?=
 =?iso-8859-1?Q?9lALToBW3RO/gQ8DMLY9RksEmqCZB144px80tlTLeBt04Clvh9j5ntLosk?=
 =?iso-8859-1?Q?uEQWIHNhOxHCgravsK1ouxPwkiB9DFyi8Y7NCowrdQG1a0bWj9wHHCOaey?=
 =?iso-8859-1?Q?99QECmqqjIiMgarHSqzovTKfiCQJqziu63P9wqXxEdWlBUJOHE+oHtVnlQ?=
 =?iso-8859-1?Q?3lQVpWDiDHk/YBvtEH3V2LSSsNqQ0lRIdsoekuhH30ct/TtxqSoH0tNUs6?=
 =?iso-8859-1?Q?fdNTcLmEWPIhwhyT4S3VrnnrlsrRFHLcfYQ52I819myAtC69ymhJlokCQF?=
 =?iso-8859-1?Q?5DVVlL5GcP2cRgx3D2CoeNkWjr6qrBUIcX2jkBvi+0+CIyoELP43x/lJlR?=
 =?iso-8859-1?Q?617oSXb0op3xTD1lqqyOUHyeQ10HvQFWt63wzm2ySz3am6UC3LD2n40shJ?=
 =?iso-8859-1?Q?0pcCvDl2eAnhSl+IrbH0S2qTt1c1DPt04oSAEV0MZnOokAXP+CCEXHHY3k?=
 =?iso-8859-1?Q?JYDSrxtowg/7rHoj65HeP26M/PuuzaVarMTZm6qjCE2v2Wm5Xk7K7yrrts?=
 =?iso-8859-1?Q?/PsgeN+zix86O/t5V3REwF/yuMt6r9BUMKdLJq23Llan8qf6PEz1GTsR13?=
 =?iso-8859-1?Q?g1wOTH/3XkyRE9yK6fJDkG7GGEPCjaDMe1R4P2jF5qIIdPZfAi+lGaSt/b?=
 =?iso-8859-1?Q?riqIjkq/JZedQFsKbqOF2RWI4VpLCNF7QlkA2v4aq7FQloFYEgaGAbxtpg?=
 =?iso-8859-1?Q?U5Be3+IpzSbMmv5jLPNK7OBZEUUf3Y5U1GelZMBR/KvHWjZNHqdvqTDfeg?=
 =?iso-8859-1?Q?QW6P14s04RN/lFFTvJFIKc68Nnsmm2utNooVfDPUdjvRuSpfV2+3DsyEvB?=
 =?iso-8859-1?Q?RTLuvfFhSTJKIAbTsANweDPdCM4h17LiQMbuClQWviuV0+?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	QR+2Eqldw2BaFAcrbffgSy2wGr6imVk2J4X6yC3ifEarsmGuM37L+H22JG6/L3i6+tZQp6E0K3gCm5r1dFywPDOyR6H5yltgMpNQQwj/Q3R/l8gWZOypzrZbRqvjzRYUKcgfueiAKABFH+FNm6FU7KgAlO+uLna3iyrItZRgGOxTuyrx8EqqyNDezTiFwvwbNDv++XUbuKQcu5HdgWgUGTu51TpNuoU41zkjWiLTroqG4LfKkNGIP0vpHrG3Qq8w0xyGLRkCB28LJ4+T48gZ5B9hUoiy+GgveI9SYB5a7bq2ux3Sha2hLEyTRxBFhLCA1zrL4ZVOi+g5nfPlOGqV5Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 829aa9d9-15b4-4946-c2df-08df5d59bcb6
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:30.9383
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6jxLzUy9lFAzVJoONjeY6M46uSaGaPkDRyhYNcUjxNihDRaypxOX1MbFLQhEFImpNv+hJqL2wJVJ6TgcqDAMIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634416-FtamAAlKrBSl
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634416;FtamAAlKrBSl;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:45 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +            items:=0A=
> > +              minimum: 1=0A=
> > +            description:=0A=
> > +              The rates the output may be set to, in Hz, one 32-bit ce=
ll=0A=
> > +              each.  No rate is 0 Hz, so a list in 64-bit cells, which=
=0A=
> > +              puts a zero cell ahead of each rate, does not validate.=
=0A=
>=0A=
> [Severity: Medium]=0A=
> Does this give the generic DPLL pin property supported-frequencies-hz a=
=0A=
> second encoding that conflicts with the one already in the tree?=0A=
>=0A=
> The shared schema in dpll-pin.yaml has only a description for this=0A=
> property and no $ref type, so it never sets the cell width:=0A=
>=0A=
> Documentation/devicetree/bindings/dpll/dpll-pin.yaml:=0A=
>   supported-frequencies-hz:=0A=
>     description: List of supported frequencies for this pin, expressed in=
 Hz.=0A=
>=0A=
> The existing peer binding microchip,zl30731.yaml writes it in 64-bit cell=
s=0A=
> in all of its examples:=0A=
>=0A=
>     supported-frequencies-hz =3D /bits/ 64 <1>;=0A=
>=0A=
> and zl3073x_pin_props_get() in drivers/dpll/zl3073x/prop.c reads it as=0A=
> u64:=0A=
>=0A=
>     num_freqs =3D fwnode_property_count_u64(props->fwnode,=0A=
>                                           "supported-frequencies-hz");=0A=
>=0A=
> This binding requires one 32-bit cell per rate. Input pins get=0A=
> maxItems: 1, and output pins get items: minimum: 1, which is there to=0A=
> reject the 64-bit form. The driver later in this series follows the=0A=
> binding: it reads the property with fwnode_property_count_u32() and=0A=
> fwnode_property_read_u32_array() in drivers/dpll/sit9531x/prop.c, and=0A=
> fails any zero cell as "malformed supported-frequencies-hz ... 0 Hz".=0A=
>=0A=
> So a board DT that follows the zl30731 style, for example=0A=
> /bits/ 64 <10000000> (cells <0 10000000>), fails dt_binding_check on a=0A=
> SiT node, and at runtime the SiT driver rejects the pin.=0A=
>=0A=
> The other direction breaks too. A 32-bit SiT-style value read with the=0A=
> u64 helpers counts as 0 entries, and two 32-bit rates merge into one=0A=
> wrong 64-bit value. That means a shared DPLL-core fwnode helper could not=
=0A=
> serve both bindings.=0A=
>=0A=
> The commit message does not mention this split. Would it be better to=0A=
> give the property a single type in dpll-pin.yaml and have the device=0A=
> bindings follow it?=0A=
=0A=
The binding keeps one 32-bit cell per rate, the type that dtschema's=0A=
property-units.yaml gives every -hz property except opp-hz. A 64-bit=0A=
type would be a change to dpll-pin.yaml and to the bindings that use it.=0A=
The v19 commit message says so.=0A=
