Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313553;
	b=F2/Ury5BPj4KEbrniZeWigfOcaBNVcUZmpAyBoGckW0RrfHGxQrr7+3oBpPM5giArqY+
	 3djqoaUvZsSstLjZ7VS1pvMXsibWflG3DG5dbFzIqHirMdYEASH0mVtZ+9EzNBbi3gd0d
	 0GvsPdkTcp6MUCmwnPVV0ZBik8stee5nm90QwZJGsokpkKL6DlEWBwWAtff3h0XKjVBae
	 uJPjwzI/+2SwJJ5fVXQbZgeiaSUnnvf99jjlmH0dNCDflh2f2sln9KgyBXvLTPXvAzznV
	 TLiomTQod2Kz/usfSaZ/zahekqn1m+5nHcKNw1oDplhxprZkt/cvoFI6LrqWqKZY56w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313553;
	h=DMARC-Filter:Received:X-TM-MAIL-RECEIVED-TIME:X-TM-MAIL-UUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-TM-AS-ERS:
	 X-TMASE-Version:X-TMASE-Result:X-TMASE-MatchedRID:X-TMASE-XGENCLOUD:
	 X-TM-Addin-Auth:X-TM-Addin-ProductCode:X-TM-Deliver-Signature;
	bh=NOPmMl1UEytfhHGZGxROKri2b92ojSv62YHhhrcrLuw=;
	b=SwEbUCk1xcdEC7yYr71f0GtnGvCBG7DTu2XOgvSKXE9Uy4XYq1aAwJ/5EXCfr7y8UIKr
	 sB+t5L3wXqJ3T3E42grKiv8pOeN9oo75+uTGjLFWJopDgofBf4z/F8fVrW/nFDNhodN2f
	 vJfIPA96GbMHd2N569RyuMEZ6M1VQZw84eMhTZ2YbmCzRb+62RG13M8zmwtN5/ptMot7D
	 wNLAcGAnYIAIodf0YVuBpQVK+SAcpSI/JXCa+7u4YDnAwVclDLFKQ2ZhdZce64qvipAy/
	 VP/TOtSSM8v1MQlQ2DBk1NV0Z19rxJ5E5TUKY/zQMt4p54kIaQFzqTyQvIpTxrRE4Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.178
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53562606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53562606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 40.107.51.130_.trendmicro.com (unknown [172.26.73.106])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 892FEC0000A0;
	Tue, 15 Dec 2026 05:45:43 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1797313538.771000
X-TM-MAIL-UUID: b23526b7-f484-4abd-879e-af97c54ead8e
Received: from PNZPR01CU001.outbound.protection.outlook.com (unknown [40.107.51.130])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id BC8A0C000428;
	Tue, 15 Dec 2026 05:45:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NNyY1DHYzpdUubWrFkyb0ap4rWDg2EPQ9MY3rgDDMxHOeQ0P9UaWpM5XH102EzuA871gD8qY0d0VpEgVt81khg4uSBijIgQtC/uql2cpaIkEPE5pp7F4CTa1D7tIaGIik7XtZSA2bRiWPwnNM8BLeRtW4n6983s7mQLpHxBrUK4YtaaqZm4ykVcDuK9pDnWzUr11DbCv95jDCLd2UQSZt1D/vpCJlzGWYS2aC7kB9bHmnoMbz4Kqh7OxvGs4hcf9HUD0N92cl6EmtspPoA5F7rUpEwOHKsP4HkikUeHPpRh28KbE4cf2BswNtm7nHLgPYyKcREk0181lfS7sYxKY4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NOPmMl1UEytfhHGZGxROKri2b92ojSv62YHhhrcrLuw=;
 b=J+JnuHvOY8f25NepCKTDXKPC0TC9IgxXmL4jx41eYe0Tpf2Rlq66i4zjp/EJqlrebUMasrR9HJcA9fn18/Tb1RLo6NQAwnLxjJdSRj2v5edV7uM/8gG2w0/6qmFr30qXAj9qRIBM3HU8XA8Up0PeczzNovVKG8MR473fzQ1TfoGVN5whtml8/lodw1cjN/jQP4WFNmH38w2r2G2rQ4UJBeR77IVLlXyD2cda/YDT1kMnOqhBuo3+R0sywjG4I89EomVAf17dXBja95N3YDPZw3CcfoQFXW8x2lHjSkBZYZe9EO9fvOOKSJuTf2QgpZvhOxWwdQxCiidAhY3eqgmSnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNXPR01MB7339.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:a2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 05:45:35 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 05:45:35 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Teddy Astie <teddy.astie@vates.tech>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Juergen Gross <jgross@suse.com>, Boris Ostrovsky
	<boris.ostrovsky@oracle.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, David Woodhouse
	<dwmw2@infradead.org>, George Dunlap <gwd@xenproject.org>, "x86@kernel.org"
	<x86@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 7/8] x86/xen/time: Use
 VCPUOP_register_{runstate,vcpu_time}_phys_area when available
Thread-Topic: [PATCH v2 7/8] x86/xen/time: Use
 VCPUOP_register_{runstate,vcpu_time}_phys_area when available
Thread-Index: AQHdjFZpdr7apBZA90Gw/ME31phBUw==
Date: Tue, 15 Dec 2026 05:45:35 +0000
Message-ID:
 <MA0PR01MB9217FB1CF9BCE046436BF75AFD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNXPR01MB7339:EE_
x-ms-office365-filtering-correlation-id: b09df46f-7cde-45e1-19c0-08df5a6ea3f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|56012099006|38070700021|18002099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 n7v5N/4kiE6eTMcHks9VatYGIYXZXr7NI7prDblXooT58DGtv4VzcuiRXsQtAaxMyIJQcTnJUcod+16j7Ze5GnWfzBt82UQnHCRbAYt6QO+aBMSR2HZDWzbEYfg84AFkHhyHAy3yLOeVTt1hs5rtHb+AJhiCuKtPSoqd7c83j23+YArjo+2THCQxqTPdvrbWUJlsNumeFCOQwfNmb4lETzWAnn/Zr52Z+t5exQeqZ7C/A4ftzs77LBwymhBuYoFAZqBzDj044cHr8/ISXQYe2pvYKoBSwvuf8UYOY0NKXb/Fi0h9VTkkjnHz5QeO3kdM5yhgWBwOYduPV1TQkQ65bsT7kZjT9Bm1oLdAciwszXBLLibG3ixAEtDk8Q3rl1NazIjf3Cel/8gJ01NT5Jr5Ukc70Wy/AgdgFtVqVaCYWZexICwZseXcN9vlpzx7UtAkJJ+18Lo1lEa/WP5VCrA04uUEU0VL1E7shp2v5DczNuuDHu/G+0wfdcbNmUzFhlvQjRLdYYCceNc07WCeratwnXMX8rLfB0T/OE7+h0SCtfzdCMg+G2zPqtwrD9anJ0jHBoxkHT9rDea3nnFkeOCfhzpaNixVdT59EZDJtYqgOh1xwJFucf0TL0VccGrM56jCwdBrZvlqfzGeBWHiAW0lAkmUoftAlggXoC5JLxyJBD0epM81Nt6UYFsednfj62mxJl3fc5GNSkTYtS7YwP928HYC3ljTy7YMNwRLyTIqs5A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(38070700021)(18002099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?bE34/+yyQJS7hgD02M8zjYHGcNZGTji1chf8/DDjgUp5uh9CI/muDKougT?=
 =?iso-8859-1?Q?OotDa/bT2U6wufaBwsPHTjCULF81M+wXMwx8bRQXFycBwaYZU1I+7t9leC?=
 =?iso-8859-1?Q?nu7lx9LqJrMXanRbWZtGDfq0wuGKHBKybMvFRi6Cfnc6FTlJQdSVCtta07?=
 =?iso-8859-1?Q?JAd7DySyTq8+1HuNVhgycrIrbhpbBx04BSteWQGRR7ZRwsgfF+gpcldzA4?=
 =?iso-8859-1?Q?RS5SQeuw0229Wiv/Gs/gJJo9keIMZ7lF/VpEGyi6/8zA/tMBasrhIioXBn?=
 =?iso-8859-1?Q?n2XKuYMESR7/7QfFYkSPlegi3zJzyJQp4dAG/6mTQwRy5ezSH/HJYbXwjf?=
 =?iso-8859-1?Q?vZP7xyzO0eQIrO8k3NsjjKbtFM7c3oDOcUonjwJNT16Pda7dT4wf7T45W/?=
 =?iso-8859-1?Q?cQrrVK489MpyVqVUsT2nb0BbmV5mNCFMxJFRLxjFDvct9C+IpZw7jAA8ET?=
 =?iso-8859-1?Q?DdoGb90PcZIm6JAnTiGCURIJt4y2TZeOow1itkq1lmYQO4E3Xjhxqr/A7E?=
 =?iso-8859-1?Q?HwFEr8/QLelupCo299l8q5GlDj43yuTNZukZG0JWSspVZxjNxoAnmgHsue?=
 =?iso-8859-1?Q?RSnqzN5NauvYXq7BEDu43vJYh+s5gIoAUcunapBPS7OyLFSEfXm49KPexK?=
 =?iso-8859-1?Q?9a7DZq5DYPu2bGW1iYodDdGJA9Nzgsgl4NHz0MMLXHtxh6lg8p2YDXqHx1?=
 =?iso-8859-1?Q?51unhxl4RTbFVEciGPe13Cdccmlq0s+U3exhHKea8s38RfVzixrYm8Rb70?=
 =?iso-8859-1?Q?SVKkc9AjyW+sTEKyxM/UXkIKloabmhCslQaTQgj7zeUnHCrO4H4uzy1aXd?=
 =?iso-8859-1?Q?Wufea1SuvkK6ZS+TJSizWQqW09O3VBaW1hZqViKyKhLSH0SiMmrEzsLBgy?=
 =?iso-8859-1?Q?RIPTYvd5rhr69SvRZzr8TQJ18nUaE5fF88uXkRogvAzLUGU4+vptLaZ28M?=
 =?iso-8859-1?Q?0WVqj7GIH9lrpIyA/abMdu3HXuk9H8hH695LBWCWsnCeY50vs+Q8fAI5oU?=
 =?iso-8859-1?Q?Pb2c4zd1mudhkQSvVMadIQNNH7IqZxctCtn3FvBR23Ys5iVHYEIBow9UHU?=
 =?iso-8859-1?Q?Ej1ntix1BNpGNZBm3TCoINGwKXiCQFKDAd93VN7tjDBKOZiD8127Prrdhf?=
 =?iso-8859-1?Q?+tHTKOv5dCKvBR0LZeL1GgpmQVz7Yd0RnrVdzDZIgzRNf4Hd/w7D3n/leG?=
 =?iso-8859-1?Q?a+nxQHSKIruF7CGY3YMmHrFdDYawW9HxaYua+8AlMpeE+6mNUrlhsO+RJn?=
 =?iso-8859-1?Q?9gWgB0IHh2rkV/mSgdiglY4wkCFxfCrkQuR/16L+BoIo5yI2a2nw01YkBJ?=
 =?iso-8859-1?Q?Wq0ILvdiI/flVAsKazkh6G8hzQ/okpECAdCWl++wYbEdl156SM42+m1gHR?=
 =?iso-8859-1?Q?VZ51mAI1NX/gqiaaC+eJ+I3cxdBbWuQliw8WvEGRKknjUSG7GWVjjEmUi3?=
 =?iso-8859-1?Q?nvP6NgAo44q3bxlT2y6fwCUlpVeB7UVIRoic90sC0k1ADFHmUGArRtIcxE?=
 =?iso-8859-1?Q?/Rx/8Jxe1YRsVve690Gbc6oJLniXCCvuhlnuDeymPwYYu1QayB0GM/zAf5?=
 =?iso-8859-1?Q?ufBzz66oNxPTBnmim2+1C8U95j+WipGlL7ZPvUCMr2XxlS3u9lkkE8K8fK?=
 =?iso-8859-1?Q?2Cb6i3j0aozy+kdconGBZkUeVawWgXE8RaKKtA5P0P0hrAm5NCNfTbgblf?=
 =?iso-8859-1?Q?Jie+pRHI5PLDxAklocsqaWg1UcRdNYwQmyejQxiFfkHZj+UQg149qnCp1c?=
 =?iso-8859-1?Q?MC8xiGWL6TtBysNFp7VuG5nkluUHab2OB61YpR/y+Q4cJ7tJG9tMDHYxT0?=
 =?iso-8859-1?Q?HDLy+jNoE5NA8SQr+XHEQzB16bpKVjTNucc+YRU2Cu+X89Tu1yHN?=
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
	Hqmk7b/r4fH3ot9x1OWuvCyW0msDGgkt4qzEDTCfPfobbRIt461exlfw23wIVWtXty+neFQbMc5KKZsedNO0L/N7W3Uy/aTNKUoykvQ2T9Uo6/DzYsh8/lcR+TEDHBekBfm8twBFTIadSikLTkm8/NU1E0Ixm04jukUBCtmFAR+DIM2RRVXrGbfRQLqwHkoabKrQ5yO9cY+lk2pfiXj6175YjtS4FHFosccliLYHqfTNdKs8/eEqWzCpFHOfQFvcKqewYQf6T0SEjmaI1304nugSe2uFqbBfBCEcSaXkMKvMofUSJBihyau9k+Bi8on9x+cjH3kuzhrYTpQc485HNQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	EuxWY5zHXc5lWuXG7BFN9EVQawpVB1uzz3sEdQztbKGPySgHtUG1SUv6Hw39Qe9RUR6ZKnFB81vYDaBftzJItLuOYIlyzqAvNozxtMzzg4b3k40c7Zzwm8AtCjg0D59Yy5OlHGsI30WHXh4kEMRovFPlx9IvySnWJyHnDp+eJtp281+erSIuXqErIuuJqZUkRk/BNuBmbBP5qga1yqcPqToNvGn7KxLGDft2SJCC0/uLucsnId0nHPc/74MEjZCdH178UHxSzZuVXQVh0RkYfsrrd+gSC4ZbugqfOe/NevM2BqQdE09u88+T01QmgTLTCbgcJOAKpvTyt63RXf3hqX7E2Mc7eJhXhf4bnFS20mKsBMV2BZqg9kUEgxZblI+5XCdCme5ouNR7CRcJs+SiGxgL43/oM3R1P3gc8S9HIDUCC+XEsZGOd4l7JwQbkyVd2fOo8hO2nVbt4KDmreaQlrdU3akV5ZV4J9IHRo6YWuP9JmrjPlda37GyHOUQiGsnCPdNxU3a3hW1imrFybOOz2KryvpOZ+CuIsKgAI8ZMz49eOlx9JF4y5BdWNhgIRwJqspbYNubXX8QdP8UoUlULXemrBm/c1yieytIM7X82mg=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b09df46f-7cde-45e1-19c0-08df5a6ea3f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:45:35.3460
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nYGtbm4WDmgrMB89jIWhK61OTPx/wo0+Rw8Em9ZBGvO5rhHUHfQe91dKmVnCl0vWCXLhs8ME5CAK1qsHwfubXnSQZHfCU/luk6wOJi5uR90=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNXPR01MB7339
X-TM-AS-ERS: 40.107.51.130-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.005
X-TMASE-Result: 10--9.122900-7.000000
X-TMASE-MatchedRID: QW5G6BKkLTqtNGTl6wdhopebF50LnN6Wh5luNxzebBm0ErHmx4qgLKyA
	s+m+gejL283pHXOjxEopRR+Yv49dD3UEZMy/KyS13Zys1HyaJNQcqqBhuk/aHMoB3RiQz1pvEzj
	h1p5vwpVZ6WTmi5uH0vb8ek253frCmTRxlLoBHLM70BtMXRaQwjRjb3sxK+TUeKnzndt922UbUy
	MHypcMbUFWSWl5hgwLE7x20TMkiXUCngKphxwWrzmoMBkrmuf/mCYM4MaoFU8SCDdzAMeX/fq/n
	ZD50miiXtGxdqmkO+LYYkR7NtuPh6JYuGaIjh0/EXXdqJ+iIE/GNmc3TBDc6felx74HWa8W1KXx
	ceyOvsHVD53WY1/ALcSWNhD7EeKY
X-TMASE-XGENCLOUD: e1e06986-523a-44da-9b71-5d92d3b96db0-0-0-200-0
X-TM-Addin-Auth: 7kMq4b43vMKQ1Ex2GrHa3z8uhJm78Cx7EFz50ecO4chzYRieLIW19XQqAYD
	qj4PlefcRKjZvjPqafmBWgdS2eoesXLrBcgzNxTAizpXTsm4JyoSvBh8QPZLCIRFQ33JDeKSX52
	cHfQz/w+vAXr4uSnWMeVMmk2P4r0RLFhWnu745BJ08Q4tJBoEXP95V/AzlNfuyGVG90jVybKOHt
	yAfHFVRjKXbrGQRHlye6ieCi8mnZilokhQ3j5XdNoJ42j79qnXwnWdA39LuqWipHduBN3Vqzmeg
	DZYUItSYcxfBgkTIUPYJV6qGCoL1xbfLeeTZ/xjjajWuF7w1kC4K2ujPTQ==.laC0KknS501y8Y
	TZiEzR4AvvUwFGrqGQeG/QHzS9FziTJvH0CTPxMPOmZnBhdK+fWw29c40pPjTpr6iGCIsOnZWUn
	NSfil6ud8RAWzpwK9sijSe0t/93mDONhdybiYjxv6UNv6CB1hklCKvl5++KFywbAEJAM4QgqUBA
	+Ct0KVUima/KF3qb1kfXfEbgXnxyxWn+BvKNBtD5I/B+6p9nngeaxLl8F7hUtjHBqVdyDXW7qXT
	iWQOrUK4eInIX3Zlp+BD47T12pvOOmu/2SuHqexVgZ5UNktuNRXNlvAclEA62sJv88E1ocIep5t
	TZ0QzSOSok7zRVNuW281IRqfXf5g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 4C78D20F1E778E2BA566DBF0F67FF639

On 16/10/2026 19:06, Teddy Astie wrote:=0A=
> +	if (xen_feature(XENFEAT_runstate_phys_area)) {=0A=
> +		op =3D VCPUOP_register_runstate_phys_area;=0A=
[...]=0A=
> +	if (HYPERVISOR_vcpu_op(op, xen_vcpu_nr(cpu), &area))=0A=
>  		BUG();=0A=
=0A=
On Arm this hits the BUG(). Xen advertises XENFEAT_runstate_phys_area=0A=
on Arm too, but Arm's do_vcpu_op() doesn't allow=0A=
VCPUOP_register_runstate_phys_area, so the call returns -EINVAL.=0A=
=0A=
I see it in QEMU and on an i.MX 8M Plus board (as a domU with default=0A=
settings), with Xen staging and Linux b3b75d4f18c4 plus this series:=0A=
=0A=
  kernel BUG at drivers/xen/time.c:172!=0A=
  pc : xen_setup_runstate_info+0xbc/0xdc=0A=
  x0 : ffffffffffffffea=0A=
=0A=
In QEMU (Cortex-A57), a dom0 only shows it with "nokaslr", as KASLR=0A=
forces KPTI there and xen_late_init() then skips the runstate setup.=0A=
With a Xen that allows the op on Arm, the series boots fine.=0A=
=0A=
Could the registration fall back to VCPUOP_register_runstate_memory_area=0A=
when the new op fails, instead of BUG()? I can also send a Xen patch to=0A=
allow the op on Arm, if that's the preferred fix there.=0A=
=0A=
Anandu=0A=
