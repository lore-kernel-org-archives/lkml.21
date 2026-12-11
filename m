Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029313;
	b=IXpOutrOeLmpuWyVWbyD52R6emELSRmcLzjrhrO10dHHWOmB7DzmBG3DOncUjLVYRE1U
	 Gox7WoYSQgDW2rQxqitCFUPK5GRQuq4N8SesANZf4uWCyUCe9vLHUOIKBgHNATI+X5rm9
	 1eUqB0IOFySwt6a0kHmxbamk4SGAKHR616dpQbkbY1C6b1FHRMZacXRmKWv6qJsh/YOAi
	 6HNeR5yj4nk9rXgknLo10Ed/vqyJWf7d1XSMcw0wB0K7a3D4dW32if4uoQ0JfYdcwfGf9
	 syldE/xJUGQDwKFordPxttdfjD3q0s2GzPwdxI3BMM0sGF8DsIro6OFxY6ui9w0yuew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029313;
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
	bh=yejlPgs2bouN0IuPToXdjzawD5kS2aHt40hBEeUCOgk=;
	b=49+FW/1sTZ7hPssrH+1F3C/8NK7hhi4oGqM8J0L5dsgh6Q55mH6iAhJnqC64FPirkwdM
	 UZl86nD2rhgG/VgwThz/OVkFwmvMb6zp3cQm3z+L4nS787OO5jLaNmC+VX0/EQaMKpSQe
	 klsTpcbIOk2MTgeOCMZjsWMaigKswyD4mN6HsiLFB31pCfy/awmHTE3aOYYIEfOOriMbZ
	 ci73FtwrIzIbAKlIKsjaGPPYsFAK2cHtEh1JT0oocit8GlZKGxlcuSZ+ofoKUvol86jk+
	 KO3GB4YH7AN/LWIHsBEIEMBMiYOU5twM1oHRsCwcXRpgX4J8OsQwfNFN/Dn3OBT8YDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=Lt96L9Lj;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=RLkbfNXt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611D0606A327;
	Fri, 11 Dec 2026 22:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=Lt96L9Lj;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=RLkbfNXt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=yejlPgs2bouN0IuPToXdjzawD5kS2aHt40hBEeUCOgk=;
 b=Lt96L9Ljs9bgb3J4AMYsS84i8KXeybu8mm6ijPFZvzDmBOJmp/cELW/3SJu1Nh/5pQwadJsQn69khhq7CEFOoJ1lnt2h+9nBztAr3WafjIkRXuGG8PHPVTEV1GbiJXZiNh2pSqlYoIKv037KKlOz09W8Y9+qY8AjcnJOONiX07kYENel2bnYrQGLHqS374WtTTEYfJsRyA/e1i7Q3Q3/sZ6LoqJWdsV7OVU7EtA54Bw1pNn+DfAK6ne2VUhYFuMYB2ULyNFNqivU2UlKJWfJadGaPbsFgKmP7x2uUzpAIl9MkbJiKNk5Wv2qUjmRVwz7VX3Q/b8Mud/s8BwX4hQVkg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022087.outbound.protection.outlook.com [40.93.195.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id E2C48B80066;
	Fri, 11 Dec 2026 22:48:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tD+b0+kbEHapul0XlPtZ+/VemsOZG1UdlAGvKJ3I2q1TRiBIN3hprvW8o9u3blZRzfUymiO3od2ogeHyz9EFEepbP3uo/0f6CyNlRlEnoJU81FUQxz1wImLV/i4IF0SLGQICN59LKqt38vil/8/bUfrAFqIgA13QACU43JUl9DFtzHD80y+LGipNyXjKRikFDTukYcVNGBAg5OfpPE4YLfXfDYN8lCgJPfxSTkwXhVYM2DiMDG+9F6rUrv7dI5US5zmqwmMjNP6O5TF12iHCF18MfbLNlgmnsS2mR1o3L96xB3mqtAHsIwi8/rPuVK7mITQxd6KUKdf3uuZ15q4ZMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yejlPgs2bouN0IuPToXdjzawD5kS2aHt40hBEeUCOgk=;
 b=YMEERWACwvl/rXdJgaBgPy4Vg0vfTfRqefYtn3Tb+KLq7MVzmJZrYa02dNUob9v96WuHnqJ1Wh5r8GNUBgMeDNyGQrxWJaqwbWkXd7Vl/LzoFNgHJ/BraZEpIJ6JU4R6z8rQkfzP21CDW4kqcuCPtqSl2z/eKxeak63tPzgaNg/5Yuf/qY6vMz/xUGUylaORYjLwwdjZsL8n/FzEprPqnTpHRhEjpfZy9vzn3RgDG40BZGP9WkrV+y/hiUWj6F0sgl5xRhcb2z/0XCOXQjmCLhYIJ4fKl4QW6XhBbxhVT/pJ5epn82xFSRnPZH5hcBuGVA6lo8KUw4BJ7mhIwsueLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yejlPgs2bouN0IuPToXdjzawD5kS2aHt40hBEeUCOgk=;
 b=RLkbfNXt+r2X07OjTkHqj/LWky1jC6IhVzL59V3frugnT/y7ooJMA6VbOXTzemCRgZmD9dGH4shOrxT68/Rwen4C9WrF38+m/rh4j46MtdYetkbk0loGq2fky9ehznPGmXSlZ0sXEv6rWApbBNu+8dNsagJwhEP9GIAuiUxDyGQpl94Ho8De406ZAv0R9Q8FCHvLQ+lvdwSNtJ4dDrul6dKGFV0aaypvGakRr8i7TxM3PFUkCPqovrthNLhqV/mJIiMutf7yJ+nWnZWYYkpKtGpcp1xsg+F49Xb4XhUPH0HejBuaZB8nFQbvuw5k8YIuRSfRRiiyvebhVl0PnK+04g==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:26 +0000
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
Subject: Re: [PATCH net-next v17 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
Thread-Topic: [PATCH net-next v17 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Thread-Index: AQHdge73BzDzt2MV7EW+DHBwPcMnBLdKeYQAgA4GCIA=
Date: Fri, 11 Dec 2026 22:48:26 +0000
Message-ID: <20261211224825.7538-1-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-4-arouhi@sitime.com>
 <179625834248.3146.6082340905017013447@kernel.org>
In-Reply-To: <179625834248.3146.6082340905017013447@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 2e4c0c98-3e65-45a9-ae30-08df57d8de8b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261009221227099003|261009223327099003|261009220027099003|4143699003|10067099003|261009223027099003|261009221727099003|3023799007;
x-microsoft-antispam-message-info:
 7cCeId92J8vpdPRRODJwTAkhv9Fts0wSRRYzl0Eep/gi2fcPnCURHYWMw/5BNb1Qdz2cSv4lqMMxkMVxauRliy1hUbbNg7+bIYkCcZRWXmgVE9wkUvF1I8ezXJyUtUsOi5j9Of4iuiQHZiawGrgyKxun2Yx99iZQ49np7AOOpmfq3yT2hQQPsNRKTKyf58Y0IbkSUeWcPDF+MtmL78a9nIr5TcBpIiNNGWpEL9FweZ4MAL07bAma/mHAv3sxjM+kDwlkyy203M/05W6L06sOHwffdlRU56TUFcm1Fz4H3PYpTRqgH08UVd7Ws0iKAM3vB1PI7JC70z30SicYkeJj5aH+uuvLcuTV8U25xCjeFdiBOcUrU2uDRcdIuKNbWl39nrI6mlZc7JUWs+GFIHRlqkwtVEuldRbuSQAwwlzaKW6HjdF1TCnm1nMrrzsTJsQ870Q+QMrnK1RmqYq+Lt62YzGjAqDnr3DY0BCmy57FABLvWWb6N7/foRxaE24UsKNGefb0wotAe/A48FmtoFjASMmdsBDk5sNWiIYnv+12tywxUoDbpPzZZIjwgVMoVwNZ9Iza/zjnsOR0J10hNKdMqf11WgB+HfxrWQ0CR0bsWeuNdpKX8cHZE8pWQ7T8h+YEeNACd28KxFnO83p5eQ6ZDjJCIthSg29xzpLIroLr2lvMrWQkUtr0qcKD+JHSdw9TLyJEbjsn0W1GmAXpZz1iTsP4Fyx2DBT6DrDlcFvTmpY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009221227099003)(261009223327099003)(261009220027099003)(4143699003)(10067099003)(261009223027099003)(261009221727099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cFdQanNPeGVEcktmU1V1ZUZLRElRcGZaeklLRzZxVUJGc1lyeHFWdVp2Mmdp?=
 =?utf-8?B?Zk91VXIybXhZMmJVTmNtK1NjbE1Nb3lUTTl0OXVMOUhJMzA2WkRKZzlYeHF1?=
 =?utf-8?B?RmZCSU5iek5VTXlxQ3lUMDdqOHBCdVQvOURnT1lzMkNadnFleXRyT3B4MGxw?=
 =?utf-8?B?OWtNb2pjUHZNcWFJNlR4eTJHcWIxc0pPK0h1ZXkwd3hHc084S0N6QnV3cGpj?=
 =?utf-8?B?VDAzR1kzSnF2SXJ0QUl2bExnbnYzbk14NmNVY2J3cGJPWVVsV2w1Ti95WFNz?=
 =?utf-8?B?aERIaU1rQ3VIMDN3bE1obC8yWk5hRjJIVEtJOFhnOWJ4OHMrenB6YjZ6N1RL?=
 =?utf-8?B?aTBJVU04bVQwMU5MWWFUOHRuTEFzYW1yazY4Q3R4ZVM2bVlUbjBrdUxPYzZa?=
 =?utf-8?B?SzZDZlQvZ3VzbXVpZVJrd3FWTndkQnU1QVhQK2lhclZWM21DVjA2YUNjRlJ4?=
 =?utf-8?B?cDJGckpzYjg0TTh1Tmw4cFZqZmd5ZXFIOVNDRTU5cUU3czRaeWVOb3J5T1Vs?=
 =?utf-8?B?a04rZzVNQ0o3OFlNQUJGODNqK3BXSlhUa1A5b3p1OU9NVEdyeWZEbkdOZFo1?=
 =?utf-8?B?WGw4cVJlZ2NqVTI5YkgrOWtMRjJheHJDMFdLaFVNdWhSYmZGbWNTM0NkZlRG?=
 =?utf-8?B?V0YxYXZJQXZSbVNIbXZab0JKL2FET295YlBYUFZ1RUhwTTBxeVVwNUdHRWJ2?=
 =?utf-8?B?bW1NaDRBdzNTKzFGOCtjdWszV3QyU1dGQXo1bisxeDdNUnBiZWtoek05dW1J?=
 =?utf-8?B?UWZLYnFnL3d3SzNzRWxjdXNmdEpZNlhiSHE1dkRtZjFTNkNINStvU0sySm8r?=
 =?utf-8?B?UWN3LzQvR2RFNEp5RURtM0daRjYrKzhsTVZKTmpWK1ZiRnlMK0N1TzFuMndU?=
 =?utf-8?B?SDVzVDV2Z2lGZzJoRkU3NjZSenVPL3BiRGFUR1FNSUxLRzQxY0g1TFJBY3dq?=
 =?utf-8?B?NEs1dDJZemdDZzhFZTgrclB1R0IrVzFIclhSaEZiRm1DOUVOSTNxVlBXdXM2?=
 =?utf-8?B?Vmx1dURPcHJxOVNGTjljU3FYd0xKdFVzRmh6OVJOOGpQTmlwcDlZNzhZb2di?=
 =?utf-8?B?S2tzS1pMaVorTmRjYWw5WVIrUFNDVHFnY3cxc1lSTlh3K2NuaUYyTk15Yy9N?=
 =?utf-8?B?L01zUWUyNk5TM1VsZ1lueWhMOXlPaTRCSTVhN3lWVU5EVUFtSWQzSmVzSkhV?=
 =?utf-8?B?b3BTZE5tZUllK3lveURldXlkYWpaZzV5aGovRnJocmd4SjgwTGZwb0xRamFh?=
 =?utf-8?B?N09pdTFlY25FcExOS1FkK1BxY1VlM2VmaWpBeXFBR1Z4cEdsYVpHN3BVL2pq?=
 =?utf-8?B?QnZBQllYTmtKOG15ZW9NZEI3THMzQVFaTGVWSUxIazFTM2dKWFlncHI5QS9J?=
 =?utf-8?B?MkRoNTZMVmlPQTVKL3dWeW1qNFJPRGl3dHZOdVlDSS9rc2d6LzNST3F5ank0?=
 =?utf-8?B?V2xXbUVES0FxRU5KWEx0VFhQbDJtSFlBcWxoWUpEUmt3N3JPNXFzR2M1d2pX?=
 =?utf-8?B?NGd2VHNXY3hLazJKSXFwVC91Y2JoZWY2Yi9QTFNabnZoZ3JORVBpYTVWU0JR?=
 =?utf-8?B?SEczbDhuWmNwalJBbFRIK3Mxb0hKWFQrbDJFRkRzaFptKzdCVmllVFBqWW5y?=
 =?utf-8?B?b1FrMHVxL0UraFkySzRua0NqS3Z0V3JXSDhHemhGaGNiQlFxbDRCQTY0QUY5?=
 =?utf-8?B?Nzh0K3RMdXU4eE5iblNRd0I0aCsveXhKTGhmdnJhWUpnbUN4TURRWUR4R0l6?=
 =?utf-8?B?eUppMGdlM2dreWQxTTZvbjVrMkJKeGNaS2VQOHN6dk5adHhhYkpHT2Q0Q3ZL?=
 =?utf-8?B?U0FwdFVlWnVFT0FPQ1BWVi9WTXladzlWazhPZFJzYkk2MnZHMEg5Z2tMRlk1?=
 =?utf-8?B?dElCUVk2NmZydnVMUXJiUmZHSGE2T2xxQTVtK1R1Rjl0eGRFckJMa2F0UDR5?=
 =?utf-8?B?dEVlTVJWbEZHMjFnS2tDZG85M2x6TUhpWnVoTzRpanZkbTgyb0dHZ3NxdGlH?=
 =?utf-8?B?ZTl5T3dobWpDYzF3Sk41em9qa2tuZVFoUzBGeGtpZW9xYTIyMHNwTGF1VXA2?=
 =?utf-8?B?K3RNS2kvcWZpZmdySndBMHNxemFCcDVTVVpIMVdnUmhFaC9zdEhnbTdrS3pq?=
 =?utf-8?B?cUNIMkY5YURGMUtkeTFPemNXZHNWMEpML2FBcVIvM2FVR3JsWXROYUpBdzI0?=
 =?utf-8?B?Tk9kdVBQTjQvakJxTFR1bFN2VUt1ODlzbU0vTFNaZS9mVXVicFQya09MUkVx?=
 =?utf-8?B?Q3lnaEI1cmRRMitjR3dPM0QwdmtIWTlwbjJGZnZKdjFScWtwcVdGd0J2alNY?=
 =?utf-8?Q?hdu5Ra+P63rang1R5A?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked:
	QfoG79IYUfZteNlk8T+lvnTuk4F+V9cN0ShQurDN2aqieArqVyb2dtdFL/YVyLoTeAXiFQ+b8KYCL0/iTCAUSm6kKD041CMTXF2Uo5goVjsAGMf1AIjNtswRdBzYEMc84JZ++B50YncaS5T/maRMNto7YQeVlDOSS3M02oruPWH339p5bit1kcoOzsmPbIsF1u+KTO8U1nndDxv0gDZj5VslsAzZeTdDuA0K4iznMDoOUL0gM7hDx5srM2678tqmxjnGfD9gp7eaJBZ3DG5yUrdurhiexS0FnXEe21Y3tnp4GGVRVTHhCHR+A5RbobXzW9OsG6cshlZG+oYK6n4GLA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e4c0c98-3e65-45a9-ae30-08df57d8de8b
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:26.8139
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i0nf/cQIwLCthjvoeMT4vpQMaKgMIu6ugDZcxarMnqOnPhcrDlpgDmjBJCkCQVrEjyiwsi4fsXLtve4m/JgK0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029311-OnemqWJKeSPr
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797029311;OnemqWJKeSPr;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOTowMiArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKyAgICAgICAgICAgIGRlc2NyaXB0aW9uOgo+ID4gKyAgICAg
ICAgICAgICAgVGhlIHJhdGUgd2lyZWQgdG8gdGhlIGlucHV0LCBpbiBIeiwgYXMgYSBzaW5nbGUg
ZW50cnkuICBBbgo+ID4gKyAgICAgICAgICAgICAgaW5wdXQgcnVucyBhdCB0aGUgcmF0ZSB0aGUg
Ym9hcmQgZmVlZHMgaXQgYW5kIGhhcyBubwo+ID4gKyAgICAgICAgICAgICAgZnJlcXVlbmN5IHRv
IHNlbGVjdCwgc28gdGhhdCBlbnRyeSBpcyB3aGF0IHRoZSBwaW4gcmVwb3J0cwo+ID4gKyAgICAg
ICAgICAgICAgYXMgaXRzIGZyZXF1ZW5jeS4gIFRoZSByYXRlIGlzIG9uZSAzMi1iaXQgY2VsbCwg
YXMgaXMgZWFjaAo+ID4gKyAgICAgICAgICAgICAgcmF0ZSBhbiBvdXRwdXQgcGluIGxpc3RzLgo+
Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4KPiBEb2VzIHRoaXMgZ2l2ZSB0aGUgc2hhcmVkIHN1cHBv
cnRlZC1mcmVxdWVuY2llcy1oeiBwcm9wZXJ0eSBhIGRpZmZlcmVudAo+IGNlbGwgd2lkdGggZnJv
bSB0aGUgb25lIHRoZSB0cmVlIGFscmVhZHkgdXNlcz8KPgo+IFRoZSBwcm9wZXJ0eSBjb21lcyBm
cm9tIGRwbGwtcGluLnlhbWwsIHdoaWNoIGRvZXMgbm90IGZpeCBhIHdpZHRoOgo+Cj4gRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2RwbGwvZHBsbC1waW4ueWFtbDoKPiAgIHN1cHBv
cnRlZC1mcmVxdWVuY2llcy1oejoKPiAgICAgZGVzY3JpcHRpb246IExpc3Qgb2Ygc3VwcG9ydGVk
IGZyZXF1ZW5jaWVzIGZvciB0aGlzIHBpbiwgZXhwcmVzc2VkIGluIEh6Lgo+Cj4gVGhlIG9ubHkg
b3RoZXIgRFBMTCBkZXZpY2UgYmluZGluZyB3cml0ZXMgaXQgYXMgNjQtYml0IHZhbHVlcyBpbiBl
dmVyeQo+IGV4YW1wbGU6Cj4KPiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZHBs
bC9taWNyb2NoaXAsemwzMDczMS55YW1sOgo+ICAgICBzdXBwb3J0ZWQtZnJlcXVlbmNpZXMtaHog
PSAvYml0cy8gNjQgPDEwMDAwIDEwMDAwMDAwPjsKPgo+IEl0cyBjb25zdW1lciByZWFkcyB0aGUg
cHJvcGVydHkgYXMgdTY0Ogo+Cj4gZHJpdmVycy9kcGxsL3psMzA3M3gvcHJvcC5jOnpsMzA3M3hf
cGluX3Byb3BzX2dldCgpIHsKPiAgICAgLi4uCj4gCW51bV9mcmVxcyA9IGZ3bm9kZV9wcm9wZXJ0
eV9jb3VudF91NjQocHJvcHMtPmZ3bm9kZSwKPiAJCQkJCSAgICAgICJzdXBwb3J0ZWQtZnJlcXVl
bmNpZXMtaHoiKTsKPiAJaWYgKG51bV9mcmVxcyA8PSAwKSB7Cj4gCQludW1fZnJlcXMgPSAwOwo+
IAkJZ290byBza2lwX2Z3bm9kZV9wcm9wczsKPiAgICAgLi4uCj4gfQo+Cj4gVGhpcyBiaW5kaW5n
IHNheXMgZWFjaCByYXRlIGlzIG9uZSAzMi1iaXQgY2VsbC4gVGhlIGV4YW1wbGUgYmVsb3cgdXNl
cwo+IGJhcmUgMzItYml0IGNlbGxzIHN1Y2ggYXMgPDEwMDAwMDAwPiBhbmQgPDE1NjI1MDAwMD4u
Cj4KPiBUaGUgU2lUOTUzMXggZHJpdmVyIGFkZGVkIGxhdGVyIGluIHRoaXMgc2VyaWVzIGZvbGxv
d3MgdGhpcyBiaW5kaW5nLiBJdAo+IHJlYWRzIHRoZSBwcm9wZXJ0eSB3aXRoIGZ3bm9kZV9wcm9w
ZXJ0eV9jb3VudF91MzIoKSBhbmQKPiBmd25vZGVfcHJvcGVydHlfcmVhZF91MzJfYXJyYXkoKS4g
SXRzIGNvbW1lbnQgIkEgcmF0ZSB3cml0dGVuIGFzIGEgNjQtYml0Cj4gY2VsbCByZWFkcyBhcyAw
LCB0aGVuIHRoZSByYXRlIiBub3RlcyB0aGUgY29uZmxpY3QuCj4KPiBTdXBwb3NlIGEgYm9hcmQg
YXV0aG9yIGZvbGxvd3MgdGhlIHpsMzA3MzEgY29udmVudGlvbiBhbmQgd3JpdGVzCj4gL2JpdHMv
IDY0IG9uIGEgc2l0aW1lLHNpdDk1MzE2IG5vZGUuIFRoZSBTaVQgZHJpdmVyIHdvdWxkIHRoZW4g
cmVhZAo+IFswLCByYXRlXSBhbmQgZmFpbCB0aGUgcGluIHdpdGggLUVJTlZBTC4KPgo+IFRoZSBy
ZXZlcnNlIGFsc28gYnJlYWtzLiBBIHU2NCByZWFkZXIgc3VjaCBhcyB6bDMwNzN4X3Bpbl9wcm9w
c19nZXQoKQo+IGZpbmRzIG5vIHU2NCBlbnRyaWVzIGluIDMyLWJpdCBkYXRhIGFuZCBzaWxlbnRs
eSBza2lwcyB0aGUgcHJvcGVydHkuCj4KPiBTaW5jZSBkcGxsLXBpbi55YW1sIGxlYXZlcyB0aGUg
d2lkdGggdW5kZWZpbmVkLCBzY2hlbWEgdmFsaWRhdGlvbiB3b3VsZAo+IG5vdCBjYXRjaCBlaXRo
ZXIgZW5jb2RpbmcuIFRoYXQgaXMgZXNwZWNpYWxseSB0cnVlIGZvciBvdXRwdXQgcGlucywgd2hp
Y2gKPiBoYXZlIG5vIG1heEl0ZW1zIGhlcmUuCj4KPiBBIGJpbmRpbmcgYmVjb21lcyBBQkkgb25j
ZSBpdCBpcyBtZXJnZWQuIFdvdWxkIGl0IGJlIGJldHRlciB0byBwaWNrIG9uZQo+IHdpZHRoIGZv
ciB0aGlzIHNoYXJlZCBwcm9wZXJ0eSBhbmQgc3RhdGUgaXQgaW4gZHBsbC1waW4ueWFtbCwgZm9y
IGV4YW1wbGUKPiB3aXRoIGEgJHJlZiB0byBhIHVpbnQzMi1hcnJheSBvciB1aW50NjQtYXJyYXkg
dHlwZT8gQm90aCBkZXZpY2UgYmluZGluZ3MKPiBhbmQgYm90aCBkcml2ZXJzIGNvdWxkIHRoZW4g
Zm9sbG93IGl0LgoKZHRzY2hlbWEgdHlwZXMgZXZlcnkgKi1oeiBwcm9wZXJ0eSBleGNlcHQgb3Bw
LWh6IGFzIGEgdWludDMyIG1hdHJpeAoocHJvcGVydHktdW5pdHMueWFtbCksIGFuZCB0aGlzIGJp
bmRpbmcga2VlcHMgdG8gdGhhdCBydWxlOyB0aGUgL2JpdHMvCjY0IGV4YW1wbGUgb2YgemwzMDcz
MSBpbiBkcGxsLXBpbi55YW1sIGlzIHRoZSBleGNlcHRpb24uIFJldHlwaW5nIHRoZQpzaGFyZWQg
cHJvcGVydHkgYmVsb25ncyBpbiBhIGRwbGwtcGluLnlhbWwgcGF0Y2ggd2l0aCBpdHMgdXNlcnMs
IG5vdCBpbgp0aGlzIGJpbmRpbmcuIHYxOCBhZGRzICJtaW5pbXVtOiAxIiB0byB0aGUgaXRlbXMg
b2YgdGhlIG91dHB1dCBwaW5zJwpzdXBwb3J0ZWQtZnJlcXVlbmNpZXMtaHosIHNvIGEgemVybyBy
YXRlIGlzIHJlamVjdGVkLgo=
