Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961001;
	b=Jzh8STHIzJ01OhZ2P7Vf9GtxPGy2ysiDPRXwkwu7sPqGz9zeFuarf2DCLaq5dTGBtMz9
	 j4dlmJfZtYY0+FkBnMnRff0LLE0MrV6Iuvh1C6Sh11+x69m5K9p7TqHXzIwYx1G66U8bY
	 iMWJbLo6zC1CEBnxpqK/53nrfqVFTNlL9jmg1qJ0CiBnEt2h1WQv41TGRvVvBZHvAy+tO
	 GAEmiiJo8kW/4wW4RkaNkt7j2fiyliaO/6E/TUy5mYamhLnT5nzrswBaNFETafZeOoMa9
	 z2R8a7f1uQjXAfDd4f5+S3YNJQ5GqjUbBttVhzfpbjJZgWKsJzUbyu9chzd+5fZEPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961001;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=RB/q8UrbGA58bCovqdLvHODLHdqz7hMGh4YcW06FkS4=;
	b=mJoqgI6nVjXq8Sbdxh56wNv/NtLR6mWFM53LfOZY4xRtob9awQNBzLizbNW2U9Wz8GXL
	 kXsr/fMH8Lp1mmPc/2naQo6QGtORr+4TezDu8O7CruOByCKD527ihR7yq/W/5c2PyQ38b
	 RA7W1MhmpEDjEj3wWVv2WHnxQkGFKFWFQYwszhTX8ysCD4HCK7H9dPpxNT9LAEOsDxiQX
	 wY7QyFLQ1Rct4trNjVPwksP5SwxOnVMkfB17PfhFDO0fBCuPDtYaL8fe4lg7KfR6g+6Hb
	 uIep0+f1gfsd/zJH8qAmYmZCrJjtVcuVpaR6wLJU5WGCpAPgrfkj+re5N5RaOcKa1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=aA2k1BlM;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2C0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=aA2k1BlM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796960994;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RB/q8UrbGA58bCovqdLvHODLHdqz7hMGh4YcW06FkS4=;
	b=aA2k1BlMyTXlaKZEOGcgUPTcXu6TIadKCuP+beF6zrTDdJr4bQdaJy1/kenQoHLBtmnNH0
	1/dtaugZMON3rx/c2umJLfm4SWDLVx6opzUF1CTT3mehCFQq1L6RueD9BBTYX3FOmODTVB
	+ZW2I8RCHb2IWSPrIRkePpKw5bsGRw7kq5uehGrH8VFoiGTHjOAY1P43evAiT6DYn2mEaD
	833h82ZYqEffgBFuhw+mjs+hY8ZZqSdL4QEuVqlcR1MLxX1G4q6fhScBrFMRP8yxs0n02K
	DWSpOScHCjCGhqZCeJ5RZ+een/rRx8emsZbMUJDbL8c/rvVG8hRix8AFMF4VfA==
X-MC-Rep: binary re single
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012055.outbound.protection.outlook.com
 [40.107.200.55]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 usb-mta-65-Y33PX2RfO_6hNZfn5fOraA-1; Fri, 11 Dec 2026 03:49:49 +0000
X-MC-Unique: Y33PX2RfO_6hNZfn5fOraA-1
X-Mimecast-MFC-AGG-ID: Y33PX2RfO_6hNZfn5fOraA_1796960982
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by LY0PR02MB680239.namprd02.prod.outlook.com (2603:10b6:404:20b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:49:39 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 03:49:39 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: Willem de Bruijn <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "parthiban.veerasooran@microchip.com"
	<parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>,
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "rdunlap@infradead.org" <rdunlap@infradead.org>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch"
	<andrew@lunn.ch>, "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "piergiorgio.beruto@gmail.com"
	<piergiorgio.beruto@gmail.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "jerry.ray@microchip.com"
	<jerry.ray@microchip.com>, "ciprian.regus@analog.com"
	<ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Topic: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Index: AQHdgoQaQcLkysLe2kauY9RP+IGCgbdLl22AgAAOg2CAC4GDgIAAB9pA
Date: Fri, 11 Dec 2026 03:49:39 +0000
Message-ID: <CH0PR02MB786708FDC414D5309D9F175383532@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261202-s2500-mac-phy-support-v13-7-a2908fad2693@onsemi.com>
 <179631999173.3146.3476539071105534145@kernel.org>
 <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
 <willemb.175d27d088f61@google.com>
In-Reply-To: <willemb.175d27d088f61@google.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|LY0PR02MB680239:EE_
x-ms-office365-filtering-correlation-id: d9204f88-33ec-4051-44c1-08df5739c829
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021135927099003|18002099003|22082099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|38070700021|10067099003
x-microsoft-antispam-message-info: Gu0aJDTF0V/Y6zBED4XXBLB+zOdN17uKPyL6QZZWzI/F2FdrjynTxR5LVsPVASX7PCzYirgZWjjp41atx6Glxch15dhRnLiLreQOSeCW3nXPcKgH/8m95TkVTVf7aioAUDpcoZgez7iniBBM6jkNd6UDv6Y4ra4bGtF+UJjbr7xGe8Ce67dElDidMigjfPMrsiJDWsuCR08m6ZNFN3+jVWGu4I/gDB7PtQ50wx75iNZN0pOfLqIVZHV9aF3mgPUWhE588JFvoLXa3c68dIjjk+4fWT/HVsFlEplfGpNAwVRTAjudjaKSazQQA+SEINu3ZATXQwCA6K78CZShdz9BrL5XpFXS/eW7QVsEhn4A0cZ9FwO+PnmVCfSqUn5CLfa9IPFWsm153wkBZST5pv9EsJeTLl2csan+0cPRpjahd3JPYWPQlpui6Eec57wg551zs/WP5PwaSjd/uXMX5F8y0zihzsgfAxxAmNMZ7LTgwprhCFjhKcdbQShIxTErzFyT7MeMKsbhKRzmBxMwhSWM5V3v5ZsmwTY+CGHXW3VJ0n8DLZ2ux+2RYiQhw9aZWExiMfAymbGs7GCqL5fU9Rcr7peF4qs5RajyWXMLUwc9r9JTrPIuimmv/5ec6QJ2/2Kh4hyt0KRKOwmNhmUrRKU8o7CRmd3Yq82krvYLUwT/8wmVJQXQ2hxbNdUg0P7Cw3c70gHPfege5fyNX1AKGLP3vKmJYaXz85jfiMn54nKAE0A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021135927099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y2pBU1VCaWRTVUVvb1l0T2NuREQxT25rZllpRTA0N2tIZ1F5cHpJbG5NcE9r?=
 =?utf-8?B?ZWZjTE5WZjNEc3dVbEZDNkNoNnhGNWRIbUFFZFJWSElwWXkrcnRldFNqNVdU?=
 =?utf-8?B?Vno0SXMzS0VmSFlQR0U5RVVvOTgvQTZ6dlBVMURXZStRUzMzV0hIWVJrMGJR?=
 =?utf-8?B?ZGpYcGErMTlhbkVSUzBrQ3VMeGZSZWtTbFVUMnhDeXpGVFJjbm9XUEhwMm4x?=
 =?utf-8?B?MU9FdU8xZytiSWRGQUx0ZSsrU1crV0VRQ0ZnS0ZpMGJ0VmVJS3NydTlVRUR0?=
 =?utf-8?B?U1lxUDJVbzZQS21VZ3FmcEF2OGM1V3dWTnk3TlVyMzdWVzdoTCt4TDg4ZmZP?=
 =?utf-8?B?QlpYbGlweWc3SkgrVk9heWZVM0lXTlBSUmFOYTZRV1AwMXlHWlcrY3g2dXFH?=
 =?utf-8?B?M25MVnVhS25XSVc0TFpXRHg1YVdlT0VtdUFiQWpKaVMwRGtpVURLbmhWSkNL?=
 =?utf-8?B?cEdBL0c5YlRuYkVtN3RRVmxEenZ5RWR3TmFCenV1OEI5Sm1BSlJZc0ZiZWZT?=
 =?utf-8?B?aHk2aXhpVDNRc1AraFV4L0Q5ZWxya2JwOG16Zy9hUEtSaU1YM2h4cmhNTUpz?=
 =?utf-8?B?TVpIR1c0WVhRWVcyTzZzQitMNUxySk5CcHRQeXJkM3pFOW43L1BlUUswNE1a?=
 =?utf-8?B?UktRMUk3ajZwbGNlUDVpKzJyY1diakFTZjVUWDM4N1lyWHFZUi9aNkFuT1hG?=
 =?utf-8?B?YjdsVnRISmQ4QjZSdXRuZkZLYmFZNUtOOFNPRGJ4SFgxTHcva0lDWktYSlFI?=
 =?utf-8?B?L3JvVFY0WE9IemVnUVlYb0QvMVlKRy91bzNDQ21iRkpFcEtBS0Z0WUdWeUJx?=
 =?utf-8?B?UW9CVHZFdjAya1hWTHNQOTJvdE5Ua1VSb3pxcFdZMEF0RWM5Um91NUhRa040?=
 =?utf-8?B?UHVhZGI5blNTcGsvM0VIQ1BqL0FhN2lSNzlGUTRqYTdwR3ppaGE5TVVaTjMy?=
 =?utf-8?B?TDc0a254ZGVxL3Q1NlVESlY2U1lWeUFRTU84dXVFcFQzS0ErbEJKVUViM3I2?=
 =?utf-8?B?OWZKRHp1QW1sRm1SbGFzelZjNkNXSmhxZFRGbW1BTDVscitsWFN5d3NQZEph?=
 =?utf-8?B?NkRkQSsrZkJNZXVHeU1uL2lVcEQxZEFlS3J2dnBnZWdIOHNKSFdOSzdIOE92?=
 =?utf-8?B?ZlJCaWNMaFlFeWFtVnM2WCtvSjIxajdvTHlidVBhN2xiZkZZL3JFazZSVXo5?=
 =?utf-8?B?QWdJeWQwQTQwa0NRazUyQ2xqSzZWUy9UZVg1dGpEU1hIdVRXeEtDQktCbkRK?=
 =?utf-8?B?MjMweGlMQVFkRDRaL01GMncydlhMSlpJempGcjcrQno5bElXbnlHWmMxdmJl?=
 =?utf-8?B?L1QxeWVZN2lSUHlDR3RWZ0ZWYURQaDhxeGt1dWUzb3phT0NGakk2aEx0VDM5?=
 =?utf-8?B?SUxtM2I4YTE4cTJIanNGdDlkZDNVMUU4QXJkTk16ZnBZQ0NPSDRUdEtXTjd3?=
 =?utf-8?B?ejRaejNMRzVIRUlub1NXdDBxd0ZWTkkxcUxFa3RyZ0MvS2EreE9MU0hvOW5q?=
 =?utf-8?B?NEdsbU1wSUdmQ1ArbU8xcEk5bXpoSmZ3TG80VTR3dHJzd3VtQ1hBaXhKU1A5?=
 =?utf-8?B?UG1ON2tHeGdrVUVPSXZ1Nzl2WE9FOWZKblhVOFpFM2hHOGhnT2cycWtwSXZ0?=
 =?utf-8?B?Y3pmTXd3TXppNFBwVWZvZW9aejBVNTdUeTdXODBJTjhYanQrLytVcjRRTVk2?=
 =?utf-8?B?UGRid09FSkROOWo0WTNJeTdhQ2daWmd2ZnAxVVh1ZTZPdWNwV2tMOERFWTEw?=
 =?utf-8?B?dzlWOEtveTB1RzViSjB6dExZU1lVdmF2WDlEUzlORHN5ZzlDSEpqRkdMN1gw?=
 =?utf-8?B?enBoVzRKYWg5R2FFY1FycXNVa2lSOHcxcW9pZ09SYWFOODNSNEdNL1cwdlcz?=
 =?utf-8?B?TFluL1lkaU9vcmlqWUZSTTF4MTZEZE1TU2JhZVFlVGFPbE9tK2RqUHFHUFVz?=
 =?utf-8?B?ZGpKdEljdnB6QW80TVhUSHA1QmxSdnkwazVMcm4vbnFnS0RHUXh0SU44bzZV?=
 =?utf-8?B?VldxajRMK3NVY0I2MW1wUmlndUV3bllGb2k2T2c2OVBzWkhac3YwWnVyZDQz?=
 =?utf-8?B?MFBuK2VhUFBIOU44UTJRYlJPL1RBcThnR1c4WmUyczdQSStVMFVid1o2Sjk5?=
 =?utf-8?B?R2hBc0M4NzdhM3VGbDF5ZU5kNmJDQ21xakxYbXZvSThoKytVNFpIckVuaFZi?=
 =?utf-8?B?a0E4VVB2RWM5ZmhnNTFXMUhjeEhlTEk5a0FVVDBlSHRSQWQydW0zZzRrREVl?=
 =?utf-8?B?K3FTaDhTb0JDMFMyTFZEeGs0NU1iK2QwNUQ3MTZhc080RTlvSDkxTjJSWkVX?=
 =?utf-8?B?Vlh6LzlPanoxR0JpeU1sVFBuTVV3a0kxTWdxQWxSUUwvV21sU1NkeHJtd2kv?=
 =?utf-8?Q?ZTrv4GMt4uBStLzw=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: S6qMFIUQ6WhuGwN7lzWOmhXiI0UrH9eeP4Y65R3aIauSALQHO3IhJ3Tz+40P5amvLDWfiDpIDKf0PomNVjyWdtlErTA4Cdg3+qlBHbtY0gdyDn8x0aUct04+loWHVSVgIf4cDlq0eyHHVF84sCRkqta0Vsei1/pUeiH02GD2qkiooGs1j81c4MX/DKOEhxxzrLgbuACi/QENz/7fuIU/m4VTrjl7oDARHSZxN1UJ/TnqPVDvflV/ijH7U7myDwUg0tacLG7yS0i4zzR6c4phypU9QVRjGRD38Git8hSJ4/mKUvN6n/3iQyF6lMImunhO0mkxNugFnt9kgAOn8YGBFQ==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9204f88-33ec-4051-44c1-08df5739c829
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:49:39.2437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KMzlAYyGzMgkQ6QaHBTMUtxxcpvguL2naB2MndlXo9+2VFb6dt64pAAKasDuR5edrKuJMet1yklr2vct3m94ICTaQWsorw8MkGmYB/ZDOsw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR02MB680239
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5WIENPGWaExxyaBBajtzCQ9zkOGTfNcdSt7OY7XiXJM_1796960982
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

V2lsbGVtLA0KDQpUaGFuayB5b3UgdmVyeSBtdWNoIGZvciB5b3VyIHJldmlldy4gR2l2ZW4gbXkg
cmVzcG9uc2UgYmVsb3cuDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTog
V2lsbGVtIGRlIEJydWlqbiA8d2lsbGVtYkBnb29nbGUuY29tPg0KPiBTZW50OiBUaHVyc2RheSwg
RGVjZW1iZXIgMTAsIDIwMjYgNjoyMSBQTQ0KPiBUbzogU2VsdmFtYW5pIFJhamFnb3BhbCA8U2Vs
dmFtYW5pLlJhamFnb3BhbEBvbnNlbWkuY29tPjsgbmV0ZGV2LQ0KPiBib3Qrc2FzaGlrb0BrZXJu
ZWwub3JnDQo+IFN1YmplY3Q6IFJFOiBbUEFUQ0ggbmV0LW5leHQgdjEzIDA3LzE1XSBuZXQ6IGV0
aGVybmV0OiBvYV90YzY6IFN1cHBvcnQgZm9yIGhhcmR3YXJlDQo+IHRpbWVzdGFtcA0KPiANCj4g
DQo+ID4gPg0KPiA+ID4gW1NldmVyaXR5OiBNZWRpdW1dDQo+ID4gPiBXaGF0IGZyZWVzIGEgY2Fw
dHVyZSByZWdpc3RlciBpZiB0aGUgTUFDLVBIWSBuZXZlciByZXBvcnRzIHRoZSBUVFNDQXgNCj4g
PiA+IGV2ZW50IGZvciBpdD8NCj4gPiA+DQo+ID4gPiBPbmx5IG9hX3RjNl9ldmVudHNfaGFuZGxl
KCkgY2xlYXJzIHR0c2NfaGVsZCwgYW5kIG9ubHkgd2hlbiBhIFBUUCBjbG9jaw0KPiA+ID4gaXMg
cmVnaXN0ZXJlZCBhbmQgU1RBVFVTMCBoYXMgdGhlIG1hdGNoaW5nIGJpdCBzZXQuIE9uIGlmZG93
biwNCj4gPiA+IG9hX3RjNl9uZXRkZXZfZXZlbnQoKS0+b2FfdGM2X2NsZWFudXBfdHhfdHN0YW1w
X3NrYnModGM2LCB0cnVlKSBkb2VzOg0KPiA+ID4NCj4gPg0KPiA+DQo+ID4gSGVsZCBiaXRzIHBy
ZXZlbnQgYSBsYXRlIGNhcHR1cmUgZXZlbnQgZnJvbSBiZWluZyBhdHRyaWJ1dGVkIHRvIHRoZSB3
cm9uZyBza2IuDQo+ID4gV2UgY29uZmlybWVkIHRoYXQgdGhpcyBoYXBwZW5lZC4gVGhhdCdzIHdo
eSBoZWxkIGJpdCBtZWNoYW5pc20gd2FzIGludHJvZHVjZWQuDQo+ID4NCj4gPiBBcGFydCBmcm9t
IFNQSSBmYWlsdXJlcywgd2hpY2ggd291bGQgaGF2ZSBicm9hZGVyIGNvbnNlcXVlbmNlcywgd2Ug
aGF2ZSBub3Qgc2Vlbg0KPiA+IGFueSBkcml2ZXIgaXNzdWUgdGhhdCB3b3VsZCBjYXVzZSBhIG1p
c3NpbmcgZXZlbnQuIFRlY2huaWNhbGx5IGhhcmR3YXJlIGlzc3VlIGNvdWxkDQo+ID4gY2F1c2Ug
dGhpcywgYnV0IHdlIGhhdmUgbm8gZXZpZGVuY2Ugb2Ygb25lLiBXZSB3b3VsZCBwcmVmZXIgdG8g
cHJvY2VlZCB3aXRoIHRoZQ0KPiBjdXJyZW50DQo+ID4gaW1wbGVtZW50YXRpb24uDQo+IA0KPiBJ
cyB0aGF0IGNvbXBsZXRlPw0KDQpJIGNvdWxkIGhhdmUgYmVlbiBtb3JlIGVsYWJvcmF0ZSBpbiBt
eSByZXNwb25zZS4gSSBhZ3JlZSB3aXRoIHlvdXIgcG9pbnRzLiANClRoZXJlIGFyZSBjZXJ0YWlu
IHNpdHVhdGlvbnMgZXZlbnQgbWF5IGJlIHN0dWNrIGluIGhhcmR3YXJlIFBhcnRpY3VsYXJseSBp
ZiBUWF9FTiANCmlzIHR1cm5lZCBvZmYuIEl0IHdpbGwgY29tZSBiYWNrIHdoZW4gaXQgaXMgdHVy
bmVkIG9uLiBVbnRpbCB0aGVuLCBpdCB3b3VsZCBiZSBsb2NrZWQuIFRoYXQncyANCndoYXQgd2Ug
bm90aWNlZC4NCg0KV2UgaW50ZW50aW9uYWxseSBsZWZ0IG91dCB0aW1lb3V0IHJlY292ZXJ5IGZv
ciB0aGVzZSBUVFNDeCBldmVudHMgbWFpbmx5IGJlY2F1c2UNCmFzIGxvbmcgYXMgVFRTQ3ggZXZl
bnQgc2hvd3MgdXAgaW4gc3RhdHVzMCByZWdpc3RlciAoaXQgY2FuIGFycml2ZSBsYXRlKSwgaXQg
d291bGQgYmUgDQpyZWNvdmVyZWQuICBCdXQgSSBtdXN0IGFkbWl0IHRoYXQgd2UgbWF5IGhhdmUg
cm9vbSB0byBpbXByb3ZlIG91ciB0ZXN0aW5nLCANCnBhcnRpY3VsYXJseSBvbiBuZWdhdGl2ZSAg
dGVzdCBjYXNlcy4gDQoNCj4gDQo+IE1pc3NpbmcgVFRTQ0F4IGV2ZW50cyBkbyBub3QgcmVxdWly
ZSBhbiBTUEkgZmFpbHVyZSBvciBoYXJkd2FyZQ0KPiBkZWZlY3QuIFRoaXMgc2VyaWVzIHRhcmdl
dHMgYSBoYWxmLWR1cGxleCAxMEJBU0UtVDFTIE1BQy1QSFkgKFMyNTAwDQo+IGV4cGxpY2l0bHkg
dHJhY2tzIEZyYW1lc0Fib3J0ZWREdWVUb1hTQ29sbHMgYW5kDQo+IEZyYW1lc0xvc3REdWVUb0lu
dE1BQ1htaXRFcnJvcik6IGFueSBUU0MtdGFnZ2VkIGZyYW1lIGFib3J0ZWQgYnkgdGhlIE1BQw0K
DQogDQo+IFNlY29uZCwgYSBzaW5nbGUgbWlzc2VkIGNhcHR1cmUgY2F1c2VzIHRocmVlIGNvbXBv
dW5kaW5nIGZhaWx1cmVzIHdpdGggbm8NCj4gcmVjb3Zlcnkgc2hvcnQgb2YgdW5iaW5kaW5nIHRo
ZSBkZXZpY2U6DQoNCj4gMikgb2FfdGM2X3JlcV90eF9od3RzdGFtcCgpIHJldHVybnMgd2l0aG91
dCBhZHZhbmNpbmcgdGM2LT50dHNjX2N1cnJlbnRfaWQNCj4gd2hlbiB0aGUgY3VycmVudCBzbG90
IGlzIGJ1c3ksIHNvIG9uZSBzdHVjayByZWdpc3RlciBwZXJtYW5lbnRseSBibG9ja3MNCj4gYWxs
IHN1YnNlcXVlbnQgVFggdGltZXN0YW1wIHJlcXVlc3RzIGV2ZW4gd2hpbGUgdGhlIG90aGVyIHR3
byByZWdpc3RlcnMNCj4gYXJlIGZyZWUuDQoNClByaW9yIHZlcnNpb25zIGhhZCB0aGUgY29kZSB0
aGF0IHdhbGtlZCB0aHJvdWdoIHRoZSBsaXN0IGFuZCBmcmVlIHRoZSBvbmUgDQpyZWNlaXZlZCB0
aGUgZXZlbnQuIEJ1dCB3aGVuIHdlIGNoYW5nZWQgdGhlIGNvZGUgdG8gZml4IHRoZSBpc3N1ZSBv
ZiANCiJBdHRyaWJ1dGluZyB0aGUgZXZlbnQgdG8gdGhlIHdyb25nIHNrYiIsIHdlIHRpZ2h0ZW5l
ZCB0aGUgY29kZSB0byBub3QgdG8gDQpwcm9jZWVkICgvd2FpdCkgdW50aWwgdGhlIGV4cGVjdGVk
IGV2ZW50IGFycml2ZXMuIFRoaXMgZ2F2ZSB1cyBjbGVhbmVyDQp0ZXN0IHJlc3VsdHMuIFdlIHRo
b3VnaHQgdGhpcyBpcyBiZXR0ZXIgYW5kIHdpbGwgaGF2ZSBhIGJldHRlciBjaGFuZ2Ugb2YgY2Fw
dHVyaW5nDQp0aGUgVFRTQ3ggZXZlbnQgbG9ja3VwIGlzc3VlIGltbWVkaWF0ZWx5IGlmIHRoZXJl
IGlzIGFueSBidWcgcmVsYXRlZCB0byByZWxlYXNpbmcgb3IgDQpsYXRlIGFycml2YWwgb2YgZXZl
bnRzLiANCg0KDQo+IDMpIE9uIGlmZG93biwgb2FfdGM2X2NsZWFudXBfdHhfdHN0YW1wX3NrYnMo
dGM2LCB0cnVlKSBwcm9tb3Rlcw0KPiB0dHNjX3BlbmRpbmcgaW50byB0dHNjX2hlbGQsIGFuZCBv
bmx5IG9hX3RjNl9ldmVudHNfaGFuZGxlKCkgcmVjZWl2aW5nDQo+IHRoZSBtaXNzaW5nIFNUQVRV
UzAgYml0IGV2ZXIgY2xlYXJzIHR0c2NfaGVsZC4gVGh1cyBkb3duL3VwIGNhbm5vdA0KPiByZWNv
dmVyIGEgc3R1Y2sgc2xvdCwgYW5kIG9hX3RjNl9od3RzdGFtcF9yZXFfcHJvY2VzcygpIGJsb2Nr
cw0KPiBIV1RTVEFNUF9UWF9PRkYgZm9yZXZlciAoLUVUSU1FRE9VVCBmcm9tIG9hX3RjNl9od3Rz
dGFtcF9wb3N0KCkpLg0KDQoNCkFncmVlIHRoYXQgaWYgZG93bi91cCBkb2VzIG5vdCByZXNldCBh
IGhlbGQgdGltZXN0YW1wIHNsb3QuIFRoZSB0aHJlYWRlZCBJUlEgcmVtYWlucyANCmFjdGl2ZSB3
aGlsZSB0aGUgaW50ZXJmYWNlIGdvZXMgdGhyb3VnaCB1cC9kb3duLCBzbyBhIGxhdGUgY2FwdHVy
ZSBjYW4gc3RpbGwgYmUgcHJvY2Vzc2VkIA0KYW5kIHJlbGVhc2UgdGhlIHNsb3QuIFVubGVzcyBl
dmVudCBpdHNlbGYgZG9lc24ndCBzaG93IHVwIGluIFNUQVRVUzAsIGhlbGQgd291bGQgYmUgcmVs
ZWFzZWQuDQpUaGF0J3Mgd2hhdCB3ZSBvYnNlcnZlZC4gT25seSB0aW1lb3V0IG1lY2hhbmlzbSBj
YW4gcmVjb3ZlciBmcm9tIGxvc3QgYml0IGluIFNUQVRVUzAgcmVnaXN0ZXIuDQoNCj4gDQo+IE9w
dGlvbmFsbHkgaW4gYSBzZXBhcmF0ZSBmb2xsb3ctdXAgcGF0Y2guIFRoaXMgc2VyaWVzIGlzIHJh
dGhlcg0KPiBjb21wbGV0ZSBvdGhlcndpc2UuIEJ1dCB0aGlzIGlzIGltcG9ydGFudCBlbm91Z2gg
dG8gYXQgbGVhc3QgcmV2aWV3Lg0KDQpDZXJ0YWlubHkuIFRpbWVvdXQgbWVjaGFuaXNtIHdvdWxk
IHJlY292ZXIgYW55IHN0dWNrIGJpdHMgd2hlbiBoYXJkd2FyZSBkb2Vzbid0IA0KaW5kaWNhdGUg
dGhlIFRUU0N4IGV2ZW50IGluIHN0YXR1czAgcmVnaXN0ZXIuIFdlIHdpbGwgd29yayBvbiB0aGF0
IHdoaWxlIHRyeWluZyB0byANCnJlcHJvZHVjZSB0aGlzIGNvcm5lciBjYXNlIGluIG91ciB0ZXN0
aW5nLg0K
