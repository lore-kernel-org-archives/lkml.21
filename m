Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377391;
	b=0Sfj9gB4AAHjg9mAfO27OJfjmCgZOlmuhfD6MwaIVlR6pnacXUU5CJChWqctTmv4OcTo
	 kyrTEh+ZoAlh02cXMpheE0CnW1tQtogwIJKf0oUj/+Klwbg7W56lJQrajKGSSiqGvKI5S
	 jHLAwTatf7czld4O+b/MilX80TPDm8v2Heh5qkmlkaoeLY+/3/tHRqd6ZxKzXOYs2G8AV
	 +peIbeYuH3IiCAbd56AUilmx9rLSvCxXo2T7n9haVyRuoB2br22GtVeKEPFh/YYzZJZBM
	 cuzepUJ1MOHIB/3AAOZqZzIOf0Xx8L71dAPQuRrK3v5p7/kqyLYgwJF3w6RBsNvqDfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377391;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FjePjwKb62kLyYTLBuyDLYasnXodlXxUH2KBXXmpNP0=;
	b=v0XeioubR2aNiT6dx2g0/b369xqg7sKuFc13KGEE+QNFkFHGkvpBz7/yVtWXKKdEHhgo
	 MadqKhdbyvK7zdhGsl2emNNl8aSiUImgA/yF8vNYj85bM7k9itFIGfbAsCZ1UWyevoWk3
	 TJHPdwOBhyBECRO51DWrQ7Ly6xB5OTlyUn/8BlcvXLoZETfvhZ4B4gXAtbfSedgi/NW0v
	 eAEeYjV6jMurIUcVD29H2xRYqZe/BXkSAKaRBsOJacdnYajYUFsDOmXwoFfDJiY7SxjgA
	 MMtjDaepU5MU70DwCiayX1cV1SZ+eVVePmRxnOnE5hZW7S6UEBKYfaHiJa1mE4CQATg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=zCXshrEE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012046.outbound.protection.outlook.com [52.101.48.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A089606A31F;
	Tue, 15 Dec 2026 23:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A089606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=zCXshrEE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AFKxaV5u2/qtMsFIXoJEhWf5gRe78iqIL0NowsGwwpWlguFraSMseP8DcXuWv4Uo4y1Z2C33GQdXAeF7EjLxU8/UZDr/WsYc/9iMsvUy3tyZYIdtCOU0mVTv8aZJivLEdoZ78WKB/H8xBFOLM7Q7rlJmsqMkNVlHDc4bz2xlbaGde3b461rnvqCtWa2MkWzA1MyKu5DgFOWDEWgFtNAthvqEju+jCwTnVOJ7rz+OGAvO4WfnW6YEhO6yE4Kw/BSbki3q+AQ8k2h/YtKtes4+1WQAvOvRmZYV5CJOhN6Raq7M1TBKLZblGrwc+XW1KUv2MlIUhpCnnUXqQvV9PjlxvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FjePjwKb62kLyYTLBuyDLYasnXodlXxUH2KBXXmpNP0=;
 b=ccAfUfhiiwJWHLJe0OS7fgNZyPraAJ5HKw9tibCEtmySuzxWGiUuPTD7ZYgJVvWSbM8aZ2tspnWTuYfnD0N4RlFq7rtEqGtjDwTKndheF6lp9VfksxtTiJ5BNgEVvk4WhmJj7i2G5w60Et8r0wKLkHvCfMISqBn6g1N9rdKgw6XdhVjnJ/UKFlU82XATt7c66lDdfghgInpt0OXxI6qMFNR6VTafC4GVkfUI0seMVztc6Fr64fvE7qX6H/6sTIieKg9JejYeWGJPJ29y2Xcwg+XQ/ho/B17AiVDuhB6oTyRuD3MPDHSLpPsTuPpsXiMZOmkrWorQ1prWXLQY526iOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FjePjwKb62kLyYTLBuyDLYasnXodlXxUH2KBXXmpNP0=;
 b=zCXshrEEN5PypwlEGfrWdm2dUgUg6kOzybwcJtaXZTnbcyw6NjlTeDHjeGaDtgfSCgAKn7EcZCM4xU+vOVk5WTCHEknXDs8ZV7tyXu/Sydwe2vhKlrBGzue8vn+heX1yGllZpEiBpg5vb0DjTiUS8IuMOFVGv2Qj9/LSxhqU5dzjClHdnuw7862ATsvpII/x4lhVxISx96yoORhUoU6WhK6glCwP5XSC6IGjWpO2j2gWkyARVvixbcSw0+pYEhGCPTQ+MxhqGhjD83CHZZbMzltuLKC3O1sEhysJBOANwmV36uNhByCi1tWZ1NO40JC7YWdgrlL2rJvcVgiXvKOVQQ==
Received: from DM3PR11MB8736.namprd11.prod.outlook.com (2603:10b6:0:47::9) by
 CH0PR11MB5282.namprd11.prod.outlook.com (2603:10b6:610:bd::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 23:29:46 +0000
Received: from DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9]) by DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:29:46 +0000
From: <Tristram.Ha@microchip.com>
To: <nb@tipi-net.de>
CC: <Thangaraj.S@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <o.rempel@pengutronix.de>,
	<UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
Thread-Topic: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
Thread-Index: AQHdiRpgDn6uGywST0SDWIdCrJpsDLdXejkAgAdIwjA=
Date: Tue, 15 Dec 2026 23:29:45 +0000
Message-ID:
 <DM3PR11MB87363EE7E4C2A9012E9487CEEC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025146.12851-1-Tristram.Ha@microchip.com>
 <e9432012950127c8e2faaf0a3d6168ba@tipi-net.de>
In-Reply-To: <e9432012950127c8e2faaf0a3d6168ba@tipi-net.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PR11MB8736:EE_|CH0PR11MB5282:EE_
x-ms-office365-filtering-correlation-id: 0ffaa26c-41cf-43c6-5711-08df5b034dbf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261026130827099003|261022113327099003|6133799003|261022115727099003|261022075727099003|261022105027099003|261021130227099003|261021123027099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|38070700021|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 GGFkTo6GhQebJCGtUmIGkZPsgO6cn6TIr65uIjVw8VlHii/0sWIS0KerI8AkV3vAj2hbaUiZnTowKyrwFcJdGZ5yaD+bEajiPILwZT8+cogTt/P1vcWEsDfnOd2CuAHYfpa0RQ+Q+QN2HyD1jUMEmrcZSCk+sYk4DFouflc3iSLo8t9JplNoorpFOustHo7a0ZI6MHEW6uzTC4WvYKfTxu2w9M4HHkdiRGarcvSfWXF7mKdkUpH7MB3S0Z3E/WAUjCjirrBsxMu2Zffp5hed1P62tRwiI8PuY1Z5UiCx4MJMUJxyN1RS3x6Dw76G90z9RNM1roIive6/kWuK0ajvNsxfNHjMwCkDDJI3oPZbg0LYqqTjikHktfhq5zSCZJcx96107MS58i3zoRkMZwKMXYa6Te/fmepURbob4HT2BQ4GOaytKPphYO9PniQtNsNdi9+QlRJQZMH/+4FGlV8vszbYf7ay90LfywLQC/nRlX9PCq1XbYpAHWEzFbO89QJna+E1TcbYkSSs/oEIrR3S8JI09GdgC46WjO0jX3yGcOInbcdVPai81BuYShurYO9qHkyDt45CI+i7MF6W8rVHy8bbWMuuvg8cxq8ECU9/fQTDgnOxQS1QMhhZSqDzZtUTodOxWmT2uqbluI2JRy0+eDlbFfuIbMPk8doxYjiQNSGy8NJNKhMtFFuSAGEaDV+LGrsbLY8JYuSklRoYArM0ibINoxFfChyqC2+YA5LT5z8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PR11MB8736.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261026130827099003)(261022113327099003)(6133799003)(261022115727099003)(261022075727099003)(261022105027099003)(261021130227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(38070700021)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2U3DS4rrFUhzQMs0WQvlb2q1tULzFFO/MgEHXx7jG0DaK5JMPn16981pDuHR?=
 =?us-ascii?Q?XCWe3YUr57POPdHmAfmGLl13JJphhpnxnn7GPdl4P7CaueNiSyGI037X9Vcb?=
 =?us-ascii?Q?FM1B8c6qKSO7/t3inQEIaKBxIcbuaOqAQP7xl+X7dFwekHIcm1fWR3licHWj?=
 =?us-ascii?Q?D5knoF/adN9dxWt1zlb84h0pe0gqM7amqdEdiHLIzO5vr+oSEuSWteaMF737?=
 =?us-ascii?Q?nMn/HXOXUwcxMMRxzF6X0H7Nl5jQujb/KelnT8pvSfRbvufnfEldgAPYS/sr?=
 =?us-ascii?Q?5wFVpYrU2LT0N1TxLRlox647MG0VA5g8aC3FhJUn4YaFfffnKvFlSPnYhGpH?=
 =?us-ascii?Q?auN6XLUaysc9YMuJMM0nRS+ShqLWliR47oqhJzvtfeUy8MVSZ5VXohofWhZa?=
 =?us-ascii?Q?+wpxa85NWF7hUxprRSb0cmlvPZeIBPra3PReq4lqAiAw7niN3RJ5dXSMsPm4?=
 =?us-ascii?Q?JxXn15+WqN3f3BoCKkQbu7029u+GaUU6ReQ0G7XUco5D/JyKbs9uJ+V4WELM?=
 =?us-ascii?Q?OgkMzPD/QN18iId1rymSiS7WOAtBeEnyB49LKFrtDpaFIAlM2kkQYgmmrDoc?=
 =?us-ascii?Q?HK7fxN2jBvQyJiBUDdnF6/Vx7bVCAP+uLqmV+nL1tPCRfbjCamZY5N3ZVkob?=
 =?us-ascii?Q?Yb890yEA4tfoUYl70QNcSXP6N9iuiycFn/3iqdMMHa45QOpvW2txssy3A0zs?=
 =?us-ascii?Q?8jOPhP7zsHhi4j6TYkesU4yHFOcbrcZTNL6PJOmbTi+BqKDbX3EvquDL8iJ8?=
 =?us-ascii?Q?IsWeCK8cOjPe23wDI6BNurGkhDlW0tXJ12mfGxpq0nH3B/6zfglTH2dMyYmv?=
 =?us-ascii?Q?zMrA0nR3/AXQ33gHluKXw0t1p5p+Wo5KaDjaB5VPB6w+if67UVIL5fZcT0hI?=
 =?us-ascii?Q?7J7ULMLSKO6lLz/3g61gdTDV3TQa7/gNCWcrEL1ocYV40dRDkpbY4SjhQVQ0?=
 =?us-ascii?Q?G0uOe4tGTT2LprUq3JzXOkRje01MvUn4JoPi+VgPyQHls+DT5seSoGl6C8q6?=
 =?us-ascii?Q?1j9sp+bZWxazyhBSjU8Bis502s/peGTYFlVA2ut3BqEQLof+ccaHqOZiqaV0?=
 =?us-ascii?Q?c87CZcXS0oB4KrzaFC2uXMjZOlx/+Em04nxeIaDiTfLhJaleg5Kq7HcSXCBL?=
 =?us-ascii?Q?XIHo4xpPgMSjfUozo6gVq2lU6LDS5Wu2Hx5EjAisa2VvDJwrwl6kftF+yWcK?=
 =?us-ascii?Q?OInWK1+t43m4XpyerTJE+4Y8GVbBTuPAJZJDUbh5yBbz24my2GemQgV9s+5k?=
 =?us-ascii?Q?IyX7R0CFFN7BERrOv/YiXupGNfr3835nCZ5O/3PxI9X6rYDsAXoajdETX3sr?=
 =?us-ascii?Q?wPqnfC61jNEXTKEFmc7XRLZhiDxmV+ilbJa4GZC1oBTexITCRPZskIgL93Ho?=
 =?us-ascii?Q?RynCi4p0PF6kTqQUVnV1DmXOH+eHI+nraVdteeeCJxwX1BW6XUr87e7Owh4Z?=
 =?us-ascii?Q?UGWW6iLutSVvVc42giZXeJtK8gUjSXXB9epXakqhXC8w3zBXcxwASi8hvRih?=
 =?us-ascii?Q?SXBrK9kpUDkvH1gIgphP6X8BhW48C+WIZRDIyu2Fhh9rAX12TteGM0ig/m2L?=
 =?us-ascii?Q?5P0wbKZeTmEzXXFxdotOH0NkdVt+Q4LrT8PQhVXbt37os6jhAF+OLsCxoNW3?=
 =?us-ascii?Q?Qnh5jo4bXR03krZWwHQ94tEI4sMlLle1+BOqrNPd9m2b6Doe/Gdz8wagvDIJ?=
 =?us-ascii?Q?GTWQ+ayaNUTY78QNsZb2hDE5rql1oh3U2lJJDo6amwJNDKbutYs5dhUkH7MD?=
 =?us-ascii?Q?ucUkEb2rjQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PR11MB8736.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ffaa26c-41cf-43c6-5711-08df5b034dbf
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 23:29:45.6830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iUjbw6Oyx/IllLodZraJVqNitWfABOTXjY9SDJf543kNGT6fZrHXZAOvq7OYGPJbaEAQza7WySjCJRLQiLtQkZYOZ0DLZFvSMS8F4i0Upaw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5282

> Subject: Re: [PATCH net] net: usb: lan78xx: Skip VLAN table programming w=
hen
> fixed link is used
>=20
> EXTERNAL EMAIL: Do not click links or open attachments unless you know th=
e
> content is safe
>=20
> Hi Tristram
>=20
> On 11.12.2026 03:51, Tristram.Ha@microchip.com wrote:
> > From: Tristram Ha <tristram.ha@microchip.com>
> >
> > The driver needs to program the VLAN and multicast hash tables
> > everytime
> > the link is up after a link change.  However doing that takes a long
> > time
> > like up to 400 ms and will impact other driver operation when the
> > device
> > is connected to a switch and just acts as a conduit.  As that setup
> > does
> > not involve a PHY these programmings can be skipped.
>=20
> What operation is impacted? With a fixed link this only runs on open and
> resume?

The setup is LAN7801 paired with KSZ9897 switch, which is mentioned in the
driver.  The switch cannot be accessed through regular SPI/I2C access.
Now a new driver is introduced to access it through IBA, which uses
Network frames to retrieve register information.  Because of that when the
MAC is down the switch access is also stopped.

DSA expects the switch is ready after certain APIs are executed and
returned, like starting the DSA network device which also starts the MAC
which acts as a conduit, and returning from system suspend.  Before this
additional code the delay is negligible (although the phylink model still
takes longer than the previous phy model), but this long 400 ms delay
really affects the performance of switch access.  As the problem that was
fixed with this code likely will not happen as a PHY is not involved, I
think it is okay to skip it.  Furthermore the MAC is likely put into
promiscuous mode so VLAN and multicast filtering do not affect the
operation.

> > [...]
>=20
> > @@ -2547,6 +2548,16 @@ static void lan78xx_mac_link_up(struct
> > phylink_config *config,
> >       if (ret < 0)
> >               goto link_up_fail;
> >
> > +     /* Programming the VLAN table and hash table will take up to 400 =
ms.
> > +      * This can affect other driver operation when this device is
> > +      * connected to a switch and just acts as a conduit.  As a PHY is=
 not
> > +      * used the hardware problem fixed by below code likely does not
> > +      * happen.  Even if it exists it is not likely those functions ar=
e
> > +      * used as the device will be put in promiscuous mode.
> > +      */
> > +     if (dev->fixed_link)
> > +             goto done;
> > +
> >       /* The RFE clears the VLAN/DA hash filter (VHF) on a link down/up
> >        * cycle, so reprogram both tables from their shadow copies.
> >        */
> > @@ -2558,6 +2569,7 @@ static void lan78xx_mac_link_up(struct
> > phylink_config *config,
> >       if (ret < 0)
> >               goto link_up_fail;
> >
> > +done:
> >       netif_start_queue(net);
>=20
> Fixed link isn't always a DSA conduit though. Without promisc you'd lose
> the VLANs after reset_resume. Maybe just check the filter bits in
> rfe_ctl?

Fixed link obviously can be used while a PHY is present, but currently
lan78xx_set_fixed_link() is only called when a PHY is not found.  I am not
sure specifying fixed link directly can activate the skipping.

