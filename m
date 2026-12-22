Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901904;
	b=u3cQuMmLn4w/vvPNwep6eaZFdu3+Uk94hV0RO8WLvckLzg+FcdVKXhjHmCRsfPkh8XpH
	 YIbdEoDjxQp+TPwdMRE9wz5LfMiGP7jQg3NaRjCvqpU5LRWysMXX2YcpiSbJKyggeX0as
	 ueEo0vK0aNST3aDZnsYMSqESPBPCJC8hkyUEUsizvVF4ZkccW4Ux0sBuTS1J2stX+0aDg
	 7cUvpPSfh+waUgJjDCOLmnpkOu49161SNcnVzlRWOSW9+jc2vG7vD9Fa5dyl2XjDXXg6r
	 4AATgmcZCNCGCRC9tqVVRkiWQTmIexJ/NEQYxeKJCxBBn24AX8/vwIhtb/VIIZ2Bohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901904;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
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
	bh=80pzAbOYW1DaDZ4D4XFmxvHhwSjncaNJ31xcMRPtWsQ=;
	b=RyxjA2DtVL2moZ6EaJ/EDIP0aDrMeTb9w+XiwBqQfTGq6EO4t4a7jVp9HvSZ8ENRMU6C
	 YvFssKDpLI7icwGlA85c4VPqXqyNPkRagFUzgWC6sa5zSYiPgsV0JbuntRGqPAyKttGBk
	 pyqR+nkdkX1HagtTed9uKgBrCXdVg4KIZ5mXhAuZl07wvpagpmnOUYRLmJQ2PuzawgYic
	 GvZ7UK7/C+wy7VPaEa/ejyWO9DMLeBFEvvKRFzClTN6puQXEkvPx9xlxXHdAgtyL48ezv
	 bxArkXeY/DwDvvp9mHBDskcBBJIn+MaD/DuFEeoDQcqyUZyKJncA7sOuSxCGG2xWwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=Bb47waca;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24990606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24990606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=Bb47waca
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1797901897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=80pzAbOYW1DaDZ4D4XFmxvHhwSjncaNJ31xcMRPtWsQ=;
	b=Bb47wacaUR+aexl06nSW/bXnYH/AS8lMd9DFa96mucdkVuzQd8DgeEB9p/TZY3xNA3136H
	HiejgKOku1T8ETMLORCiJLeiE/8Z0W/sYN6kgrJFEMmvFOlci+4h/SzR0sW/qiqdHT1MVy
	a8MXd6vsH3X9F7wteOFWtwVI1+ZAKA+jYgVk90BSvyXx6c5wctqJR0g7bIL+rcXhPUIfFY
	HujwFaZdBbXKpfDPe6b3sJwkyHQpGkfIQNDtYoxMwggN5qcmf9/d8VZHDDySGB0lMPf96h
	eH/Ute/xHgdm/kMZf2nYAnSX1AfOAE/KwQGMw7nfcUSfMCVAfS8exRAhZ+eg8Q==
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 usb-mta-37-Ns7PGC6UOz20WexNXoz0dw-1; Tue, 22 Dec 2026 01:11:26 +0000
X-MC-Unique: Ns7PGC6UOz20WexNXoz0dw-1
X-Mimecast-MFC-AGG-ID: Ns7PGC6UOz20WexNXoz0dw_1797901880
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by SJ0PR02MB11799.namprd02.prod.outlook.com (2603:10b6:a03:403::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 22 Dec
 2026 01:11:17 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 01:11:17 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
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
	<piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>,
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v14 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Topic: [PATCH net-next v14 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Index: AQHdjCRLJZu8SaPri0egPmgyWadwhbdisG0AgAQg64A=
Date: Tue, 22 Dec 2026 01:11:16 +0000
Message-ID: <CH0PR02MB786757460F43A3ED08EB86408358A@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261214-s2500-mac-phy-support-v14-7-75475944266b@onsemi.com>
 <179759393221.3147.16142344910210251831@kernel.org>
In-Reply-To: <179759393221.3147.16142344910210251831@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|SJ0PR02MB11799:EE_
x-ms-office365-filtering-correlation-id: 77da910f-50a8-421c-eca4-08df5fc87af3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|366016|1800799024|261021123027099003|261009223027099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003
x-microsoft-antispam-message-info: RondZbVKn3r3nksWbuFv8cUste703baWqk4t1q0Jo3klt+n7PvgH4IPV+JG/0eqku/t46nQ2JpD0Ib6M10YYSl/dgDpKQRdNs1XVUoWszr7nW67JosWWFajxEte7d7WOTWRdH7kQpP60BZqgA7F6Xk/uolG49k4bWTHTnEyzMffgn9QMJGJt8hwUiI6iBN3NsWfVwrZYCwHzaWc5UeIqi1wEzsSqXryDrFdSvljbyu32SiOZk0Dc7JEzfWZGlXd6e2G0SilJMcX676OB5kQCa71TThO34xmYDW3EqMSb/YDl9bK4tu7dBO4Mz5N+j7SS3if6wtstFwaCbzrFul3BXG4WsfMYkYJzcAgzS8S+Zkr+RSf/Dg6EhPBE+3/rcd2iHlbVZzQnPIcHsdoytYefLCVBD28i2J8KOpNW09L9bGvjHj28K60LNOOmvKqO3o3gNoUHMGzuufOzKk4rI6XRVC7cmsUzWP4wp9Y+MfplyFaXirmh5XpkrweCwjVhB8At/Diwv8K/1KofWs8c0zcngzybX/8t1fox3y4PRXbN/rYOztZx/aAMhtB8aofXNplemO85++u7wG/mbNReKCqheEzc1dqLAlVmndJKaMs/4LIst3XRbaV1StVJgcunbarZY59bIenopQs43ysnR2mCVH6VvGngfB48A1545iTp3iE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(261021123027099003)(261009223027099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cHVUZmhMaFlXZWZqdzMrZHZENFEzVld5L0gzNHd2Sjc0WHNrKzhqVklmeVIv?=
 =?utf-8?B?bTExYnVTNlBPWG1URlJMVjU1THdPUkE0OTI5b3pFenVOQnBnYng0MllJdTVq?=
 =?utf-8?B?R3RURm5vWGpLK21NTDlSQkpIWHI1UVZPaUZHQUVYdUlGL1VLNi9tVStmNTI1?=
 =?utf-8?B?UThudTR4STFFYnFKL1FHTGQrTU9iTUJIRnJkY2ZBaEZ6Q2dZeXN3ZEpMUURu?=
 =?utf-8?B?eWtuOVRBU2s4OUQvU0ovd3pzU1JiQ2wyY0lBekdINkcxU2VGeDNZSUNJbGtx?=
 =?utf-8?B?QWtOVmR6RU83UVY3VlcxYWtUbXljWjIzYTMrT2JUTHF0OTArUXNwSld1THJ0?=
 =?utf-8?B?U2FHWWJkTXY4RnY0bzBTeW5rRXJNTFdJYWtQZFlvaWoxZ0ViZ1c3V1Q3WmdT?=
 =?utf-8?B?bm1hbXR2cFBrc1A5QmxnNWxXWXJYOXdFR3d1ZEN5UVhEQTJ4SUwyMTJvUUZy?=
 =?utf-8?B?WXNEdGpwTlRNREZwTm84ejBBeU90aVhlZGN2bWJYcCtBTUVLS08wdEZkalNm?=
 =?utf-8?B?SzFVZE16Mkw0cUkyMktMWnpMMEtET0ZweGhNYTRQNzVZQmtqNjE5anJPaGpH?=
 =?utf-8?B?UzF1THhLUG9qZzZma3lGblJaMTlaN2o4aHRIaFl2NDhHRnZTZy9mQXh1SG1Q?=
 =?utf-8?B?cmNucHlRbW12WGZOanFWYVZKYVVMZEJ3anRPeVpnN1ViSm96MEFLQUw3dStB?=
 =?utf-8?B?QTd6SjI5UG1VbzBpOVpFWXhHd1paQURJRkQ1Z2YxYWtMYmFWL1F6VlgrV2t5?=
 =?utf-8?B?TFlJczdERE9UaG9tWkovTStkam1jTDBQdUFVcUJlaTd4MUpKVUIrQmJvVnFk?=
 =?utf-8?B?Q2FvL3d0OGNQRkdSUDd0d2gwcENrM0RVdUpQVXRPdmQ3dWREVnRtV2NnNDRJ?=
 =?utf-8?B?U3lVNlZUYlFjbUhKekNZeXVneGptTTVRQW0zdXBETHdoRksxUms4OGtONWhK?=
 =?utf-8?B?U0taSzh5R2RQZlkzaW9NTCtIRk9zenhUdnpHVGUxQmFZUW41eUVJUTVoYXZQ?=
 =?utf-8?B?MGtVRFJGdTV0Qncrb0l6K1BkN2c3MTh6UjE2ZndGb3JkbWFwSExnaGhxWmky?=
 =?utf-8?B?UGdhZ0JSMEtFS3RYYVJrS1lwakZTUUdwanFxR1U1UG1PQ29RRzNhQWd4TmZL?=
 =?utf-8?B?Ym9Zc2ozcGpwMlNUUU85cmtuaFJVeWJFWm1QRVZ0bnBLaFJjRG0wWGdObnVO?=
 =?utf-8?B?S0RtSEF5SDBORmF5Z2JqaFV4c2FhT29LSE1aNHVhYzhyeTA1TSszUURjWU1N?=
 =?utf-8?B?dnRVaHROelF3Uis1NjgxRU5OYU5aWjdIQmFQck93TnhEZWx2SDJjNjV6NlV5?=
 =?utf-8?B?dFFKZjRUa1dGZ3N1bzkvOEpXeXUwY1VURVlnVTJ4d1prL0NPclVZRjRHbjl1?=
 =?utf-8?B?OExOYnFYRXNDZE5FdEpueHNFYk1IdjlZNU0rb3JkNU1NNXA1R3Ixby8xK1N5?=
 =?utf-8?B?cnU3LytNZFJCUE0wMWREK2JnMkVSaFhGLzY1a3dIUE94NWhIb2FQaTlhNmcw?=
 =?utf-8?B?aHhiOUZFSDlCR0traXFyaDY1Zm13MEdlNyt6dDUzdU5vc1QzWjVDU3NJWmdn?=
 =?utf-8?B?N1B3cUtlR1VFdGdyNzFubml0bGRFdFhyckNXLzU4UjBkUEFYMm5ObWF6a1R5?=
 =?utf-8?B?WGZteHh1SEVLZW5aeC9BV1FEWFVxVE00UExTWVVITURkZTczaFZYbElKaWFV?=
 =?utf-8?B?MWFBVkdxcEYzbEZ3RjhFbkoxVnhUVmJjcVNlK2lKOGU3eGFBN0xUL2d3enFF?=
 =?utf-8?B?bnlBb0pjcVNnRHpuVHVEQXpsSk1NU0RmdVNRMlBWak84K0dZTGJHTGFtY2tR?=
 =?utf-8?B?YmNwbm1lRWF3VndhVUgweTV4cFB3VU9mcGtMTHFCSFd4TU5WR2VLNVhpWVRW?=
 =?utf-8?B?dEsrOW1sb0UzRmZQNXNMeHRqU1FvbEhCS2Z4UzlvM3lCd1F3VzlJRWwxNEpn?=
 =?utf-8?B?aFp0dHlpdVJwSTBHSFJobGJHSWNxb3RVek5xaFZNWW1RZkRqYjlHQ2tjdjRF?=
 =?utf-8?B?andGQ25nOWxhdHlFejkzUTdjWk5adFZJbmorRmM5VnFUY2xGQ2tjanM0NStw?=
 =?utf-8?B?eThTMGNwRytFL3hTMzhKNk1qQ3A3RFBGNnNPZE90RHdnVjFMZWl5M085Y3Y3?=
 =?utf-8?B?U2ErS0FEWTJQd3RPK0M1UWRablpLamhMTlFzWk16SG5NMS8wNWl0SXo5YVpX?=
 =?utf-8?B?cTlYeUdSVWFmcjNnZjZoUlN2aEZUaysyK3hEZVBzQ1pudEtoWDVZd3Z5KzF5?=
 =?utf-8?B?QTh2dTc5KzE3dGVxME55Q0UxOW5vSFRVQ0owV2h1eVhGcFRTREFiKyt1aWw1?=
 =?utf-8?B?NVE5TXhscmE0WjBreXc1ZWtBeTZKOEZxaUxuQ0NpTXZyakE4aUlvQlZjZUZX?=
 =?utf-8?Q?IGynPWDcvcvAznys=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Wk839BhL7+vAS0/RlGm8YcixILVqKHJzKRAdgNqPmU6uXlGYAtG63peD7NoRHY2pMQ6yg2bWGWmaSUtu1fYLSo0B4KRuLBKZD5hhWd+n8/+b/6axMmf03HhvFJ/too6au2iw9N9gIEG4kFJkVoTDNpxCxOgPGOSDbplzNADjC42JmqYmRDlwWgqsPTl1qrLkg7gSCzjJeiZ4lzw/ymq5bRqQWcKoMN/remRenra9BorWndHzmeo/+rcnjA1xQRDMYKX41YFFpdO+huPm1yEZK5b8HGyK/L+LdSWlB8eYc/+aniXanSkfVI/9oHvIpearyul1chvQ7CoHFZ2hSwofBA==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77da910f-50a8-421c-eca4-08df5fc87af3
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:11:17.0103
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A0D5hQqBgQ//w4e+/LiFW3/yo+vWjl2WxL22h1oPfKWE/drt0fYc0fxvLEmd3Rq3LVX8rmtYIHsGtERT+upB9Kst6esTdVdVlHnAFOpEGSM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB11799
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gYJelVKpvNjnRgCe5MdJlOp4RLPPMfapU1-bPYYE1Rw_1797901880
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBuZXRkZXYtYm90K3Nhc2hpa29A
a2VybmVsLm9yZyA8bmV0ZGV2LWJvdCtzYXNoaWtvQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IEZyaWRh
eSwgRGVjZW1iZXIgMTgsIDIwMjYgMzozOSBBTQ0KPiBTdWJqZWN0OiBSZTogW1BBVENIIG5ldC1u
ZXh0IHYxNCAwNy8xNV0gbmV0OiBldGhlcm5ldDogb2FfdGM2OiBTdXBwb3J0IGZvciBoYXJkd2Fy
ZQ0KPiB0aW1lc3RhbXANCj4gDQo+IA0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IFdoYXQg
ZnJlZXMgYSBjYXB0dXJlIHJlZ2lzdGVyIGNsYWltIGlmIHRoZSBNQUMtUEhZIG5ldmVyIHJhaXNl
cyB0aGUgVFRTQw0KPiBldmVudCBmb3IgaXQ/DQoNCkFzIGRpc2N1c3NlZCBpbiB0aGUgcHJldmlv
dXMgcGF0Y2ggc3VibWlzc2lvbiwgaWYgaGFyZHdhcmUgZ2VuZXJhdGVzIA0KVFRTQyBldmVudHMg
d2l0aG91dCBtaXNzLCBpdCB3b24ndCBnZXQgc3R1Y2suIFdlIGhhdmVuJ3QgIHNlZW4gYW55IHNj
ZW5hcmlvIA0Kd2hlcmUgaGFyZHdhcmUgbWlzc2VkIHRvIGRlbGl2ZXIgVFRTQyBldmVudHMuIFNv
LCB3ZSB3b3VsZCBsaWtlIHRvIHByb2NlZWQgDQp3aXRoIGN1cnJlbnQgbG9naWMsIHdoaWxlIHdl
IGNvbnRpbnVlIG91ciB0ZXN0aW5nLg0KDQoNCj4gDQo+IEFzIGZhciBhcyBJIGNhbiB0ZWxsLCB0
aGUgb25seSBwbGFjZSBhIGJpdCBpbiB0dHNjX2hlbGQgZ2V0cyBjbGVhcmVkIGlzIGluDQo+IG9h
X3RjNl9ldmVudHNfaGFuZGxlKCk6DQo+IA0KPiB0YzYtPnR0c2NfaGVsZCAmPSB+dHRzY19oZWxk
Ow0KPiANCj4gVGhhdCBuZWVkcyBhIFRUU0Mgc3RhdHVzIGJpdCBmb3IgdGhhdCByZWdpc3Rlci4g
VGhlcmUgaXMgbm8gdGltZW91dCwgcmVzZXQNCj4gb3Igb3RoZXIgZmFsbGJhY2suIFRoZSBzYW1l
IGlzIHRydWUgZm9yIHR0c2NfcGVuZGluZyB3aGlsZSB0aGUgbGluayBpcyB1cC4NCj4gDQoNCg0K
DQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiANCj4gV291bGQgaXQgd29yayB0byBrZWVwIHRoZSBy
ZXN1bHQgaW4gYSBsb2NhbCB2YXJpYWJsZSwgcmV0dXJuIG9uDQo+IElTX0VSUigpIHdpdGhvdXQg
dG91Y2hpbmcgdGM2LT5wdHBfY2xvY2ssIGFuZCBwdWJsaXNoIHRoZSBjbG9jayB3aXRoDQo+IFdS
SVRFX09OQ0UoKSBvbmx5IG9uY2UgaXQgaXMgdmFsaWQsIHdpdGggUkVBRF9PTkNFKCkgb24gdGhl
IElSUSBzaWRlPw0KPiBDb3VsZCB0aGUga2VybmVsLWRvYyBhbHNvIHNheSB0aGlzIG11c3QgYmUg
Y2FsbGVkIGJlZm9yZQ0KPiByZWdpc3Rlcl9uZXRkZXYoKT8NCg0KDQoNClRoYW5rcyBmb3IgdGhl
IHJldmlldy4gVGhlIGNsb2NrIGlzIG5vdyBzdG9yZWQgb25seSBhZnRlciBzdWNjZXNzZnVsIHJl
Z2lzdHJhdGlvbi4gDQpUaGUgaW50ZXJydXB0IHBhdGggdXNlcyBhIHNlcGFyYXRlIHZhbHVlIGlu
c3RlYWQgb2YgdGhlIGNsb2NrIHBvaW50ZXIsIHNvIGxhdGUgdGltZXN0YW1wIA0KZXZlbnRzIGFy
ZSBzdGlsbCBoYW5kbGVkIGFmdGVyIHVucmVnaXN0cmF0aW9uLiBUaGUgb3JkZXIgaXMgbm93IGRv
Y3VtZW50ZWQuDQoNCg0KDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCg0KPiBXb3VsZCBpdCBi
ZSBiZXR0ZXIgdG8gZGV0YWNoIHRoZSBwb2ludGVyIGludG8gYSBsb2NhbCwgY2xlYXINCj4gdGM2
LT5wdHBfY2xvY2sgd2l0aCBXUklURV9PTkNFKCkgYmVmb3JlIGNhbGxpbmcNCj4gcHRwX2Nsb2Nr
X3VucmVnaXN0ZXIoKSwgYW5kIHVzZSBSRUFEX09OQ0UoKSBpbg0KPiBvYV90YzZfcHJvY2Vzc19l
eHRlbmRlZF9zdGF0dXMoKT8gT3Igc2hvdWxkIHRoZSBQSEMgb25seSBiZSB0b3JuIGRvd24NCj4g
YWZ0ZXIgb2FfdGM2X2V4aXQoKSBoYXMgZGlzYWJsZWQgdGhlIElSUT8gRWl0aGVyIHdheSwgY291
bGQgdGhlDQo+IHJlcXVpcmVkIG9yZGVyaW5nIGFnYWluc3QgdW5yZWdpc3Rlcl9uZXRkZXYoKSBh
bmQgb2FfdGM2X2V4aXQoKSBiZQ0KPiBkb2N1bWVudGVkIGhlcmU/DQoNCg0KVGhpcyBpcyBhbG1v
c3Qgc2FtZSBhcyB0aGUgcHJldmlvdXMgY29tbWVudCBvciByZWZlcnMgdG8gdGhlIGlzc3Vlcw0K
YWxyZWFkeSBhZGRyZXNzZWQgaW4gdGhlIGZpeCBmb3IgdGhlIHByZXZpb3VzIGNvbW1lbnQuDQoN
Cg0KPiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90
cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjE0LXMyNTAwLQ0KPiBtYWMtcGh5
LXN1cHBvcnQtdjE0LTAtNzU0NzU5NDQyNjZiJTQwb25zZW1pLmNvbQ0KPiA8aHR0cHM6Ly9uZXRk
ZXYtYWkuYm90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjE0LXMyNTAwLW1h
Yy1waHktc3VwcG9ydC12MTQtMC03NTQ3NTk0NDI2NmIlNDBvbnNlbWkuY29tDQo+ID1uZXRkZXYt
YWkuYm90cy5saW51eC5kZXY+DQoNCg==
