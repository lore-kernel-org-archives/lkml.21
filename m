Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614080;
	b=rr6IWLIXTfaWT7PW7Ziw7SS934f4fj9utxeFpNnoK426w2UOTwGGz+nJnjMwEHnoxaVb
	 iz7eDUb/tXtcbQKwGPbDnLR5ZHTSTd1oc+gESxvWmKEShN7B2zrqHP/wHRhR/YyzjEAl5
	 gNNPWbMK4+53joU7pjJ7M1jfe2GAUbCxgRDni4FsTQtKhSkBBi8Ohl0PN1Gvgx+YLfTxe
	 +mZ/iP/bJcGd1z/n5+HrY7kGW7IiE7RUX033gMjOVaAT9sZZ7FFIN17cdZGFUR5ueY/wY
	 PRsaextr9H2ImRiXp7dLWlJh83K3Vj3SEnRrmZa7xiebruiKSAWmflLJFiUMhokSCQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614080;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=D3zEC5FFq+VIUJ1WCiy/tOWicrLD76uNw9sqHiiqnE0=;
	b=RJFZpyN6cr8Sqvfc6j+fCPfO/tXlbDXyqjWqYT/aVO+0xtbZApWjhKBC0+jY8pNFsyiE
	 hU47losCBCeTbXIeBraog97XNVoSJtu3Yx3R6cd+dN883SjUvjpcGbdfUueJg8SpQYn3s
	 BaL3Tl4zx9Zhjae9wlFFC706y9hweQbO3hLbTku0+oVGtRGy1mrCEvOtM5FpSSiNAF68L
	 Lm0ZfJb7R/Niwsgd9S+fHI76LkD5KfzvdfJ/genCN6UisoNU9tV5gHvLiAO0qC3UzH2BI
	 VninzXWa2NTQNZdPKdSaNwaor0F6ms4kUQ4UQkPITMX+lAAmJuKoVOA12KoQbQ0BqwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=faxn5AQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011035.outbound.protection.outlook.com [52.101.65.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC6D606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=faxn5AQC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vLr58aRQg+uX/5liGZPiQpNLuwlMxuzURQusthWDxU5/jz5JwNVWbPUFnZdQuWVpEjLmuipwS+sz0k2ZAPspLvoSba76ZxAw7fPK9qz4AEqratuz3OtKvZ1oMU4BiHE3Te91uMreTkWPkQDcCQNf4ptCtdqvGpjWNCf5AB6DWzh0irrUsvZeJZA/TuXP4KGHsw8ath2MniwQLyeQVEokht5TyEw6emypUfkHfNiEU6orK6L9CfhyLs3XlihB5ZTdThvnrSGSdGJtM/ZJtOoYo+SPzpRc1eXxIT3OFzRqKcmnIUpW1aBPuD1chXtQv+sFeOR+qq1lE1GAx6zRHhsOig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D3zEC5FFq+VIUJ1WCiy/tOWicrLD76uNw9sqHiiqnE0=;
 b=zIKCe/LlQMvdnfPtPcFK/itDieeXYX1hZTLwXKxhkiXwiKmF/KOaPhenAKsadv9P7VBVwE2v0IeHmhnba46diM4OjCH/fYO9qj0rpJDaF3GV/AACHrt3w+0DQjHSlYjZ1f1h3UoGHnKXEgMz5joAmAjL2Km/e7ZKUEp84uleP+nwal0kTPrS2lj2tkeHatQJw0NC5rjLGpIFEA7LkUa3MBIGB0vcgoNwmkQ/0KKTOydO+qHyh82bGm10u33fm71CwxBiXV962iJvYVrGIqU7lJmKFFeBgDnoTXoIZtMWLaSMVchn5AXcf3FdmZ8oHrrjQOQCM2pEZBTwgA/PjWSoHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D3zEC5FFq+VIUJ1WCiy/tOWicrLD76uNw9sqHiiqnE0=;
 b=faxn5AQCGxR2PONVIEgukxoq+5qjIQrQ1FGLFZxGo7TpEstN5FwotaPeKXLIHJDiSMaJ6WkJiGUYQvjzXDcz5RNDz4Bja5SJqlepg4arwVtCIUWSQjFSJYbRzK3YEvMCjtBA4Ar3uYjQEpN7CDbqmd6gmbcKw+YuxM/jqjJDI4/ZC5ZoD9G7kckQIczuMANzhu9ezo7yunJcezJdVBHeG/nHXxAOoRDZNYjOSQWtuKprzaZvY+Lmf5+keWi+HYv9J15/TkrYZclNuZfcSo9MMGGdQCAPz0a/ZRVbOW/U1qLtffp/poYkhQdNBZdu1uJH0+Q4Ma/B0TasUX+1n7d1Xg==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by PAXPR04MB8460.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 17:14:36 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:14:36 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
	"broonie@kernel.org" <broonie@kernel.org>, "mfd@lists.linux.dev"
	<mfd@lists.linux.dev>, "lee@kernel.org" <lee@kernel.org>, Frank Li
	<frank.li@nxp.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>, Vikash
 Bansal <vikash.bansal@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>, Aman
 Kumar Pandey <aman.kumarpandey@nxp.com>
Subject: RE: [PATCH v24 03/11] i3c: master: Track device address slot
 ownership
Thread-Topic: [PATCH v24 03/11] i3c: master: Track device address slot
 ownership
Thread-Index: AQHdjrwLF7x2l7aIiEuW6B+30CWq0Ldi+o0AgAAK6NA=
Date: Fri, 18 Dec 2026 17:14:36 +0000
Message-ID:
 <AS4PR04MB9362CFD5B1835BC44615E350FB5C2@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-4-lakshay.piplani@nxp.com>
 <ayVd1LSHLkPUTqSS@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVd1LSHLkPUTqSS@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-18T17:01:56.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|PAXPR04MB8460:EE_
x-ms-publictraffictype: Email
client-request-id: 6df91776-a7f0-4bb1-bd7e-ca0b330808de
request-id: 974301e8-f860-48ee-d5f9-08df5d2a642a
x-ms-office365-filtering-correlation-id: 974301e8-f860-48ee-d5f9-08df5d2a642a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009221727099003|261009223327099003|261009221227099003|261009223027099003|261102123227099003|261009220027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 7DWVmDFVHUeK3rUG7bG3xPqJaGrung1ufIbkNmiR/HrhdJUDWkjhdVd0Q1pURcgy8zc/UurNoS22fqoOrAugO6yYGuBA1hR339+R0W7JdRMwVkwwVOYJ1extzjOUm0h2ih8OweT+fSCWC3ak92s3Bxh14kb2P6Hr2wx41N0lIlHcnEGEQBN94MycP95gdBFNwZWi71GEdmZZl7AJBxnMgLWqLUwHxG5bTg1x4E7B5ey7WAeyywkdMhEfXlC9Dxp7PFHhjPf6Sd0m+FCADFsMlA3OgkEnvFkMJdpmYxxT0lH2XE3tpjPddlO63V5a1+70awEvm7MWI56Mu4k8VZTQFxNpqAnYBjRLbCKHnNRGJ7PM2vDAsm/9vvS3/mw4AWlu3Sa3wkPedpasQOLv8CEt6XXZKoA1wfCVSHYk+fFqPks1+z9vh/d0hW4JjNtdIpKqoW7pi/gsY9i3DltSMd1gDQONgznJY7UmxbuEX5JSD8Hibd5nbYPnAvcoMtlDNGOvO+Ye3O6I1SHTZlMW6/wAGL3HbuVwUKMauIHw/nEySI/bVMSQcz09uwpsBQT72E7+sCQ5MLT3EuwvYrdgvXN6P+e3V3oA6cA2CEbXeYCI11widrhcmFbx++zHfGrDG1Dp3oP390RWRjD/H2bt9Q6gjE7zQkvZhW37unh9V8OATNrrtehYCWZh4FokzHI0voNmgkBG5yB8IFrBCBTDXEUKkupnA4uBYP1KUsE72BKnY7c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009223027099003)(261102123227099003)(261009220027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?SPZXpaJGfk7Hvqz1OjM0nDg+8MW9W2IvthiP6jBr/O8gCtbpRpylQ7fDY1JE?=
 =?us-ascii?Q?rnCR5SiUIsnQ/kEmslwk4vE643Czf6C31Dq9r3zMJMX2X6R4fYBNUmnQc/ux?=
 =?us-ascii?Q?CZEnELmuAfEw/8hgiZGs1HwvgAhKn5Cx7gSXWTdJ8R77XQ+rRUobJ1e2RgB0?=
 =?us-ascii?Q?pxB7jlLA+yPGqDmc+G1s3fZcqokdYFIqF3SCoOQkU4Tvb36NZ26Vlo9Lm969?=
 =?us-ascii?Q?rNbMf6KrPsZUB0WmxxkpwWwjQDi5cmrwu05D+8GxKZfsLRmD055vzM2ZsEuD?=
 =?us-ascii?Q?1o3xn4TD4ha9vDWkHX16ejCzABy0vLFtjX333d04BhTEfoKmlhb02xLWL9Uf?=
 =?us-ascii?Q?9WISOcqAan7TLIdlCH4NHtSwfR1/WvdhCMnukPLq7FkCFWVP3xoG1NGrhYEW?=
 =?us-ascii?Q?/o2wzrCwL9TL6jocc3s8xBBhS8QIUuJWkRODY3RlyKY5ZzduaZddYg0sTRHS?=
 =?us-ascii?Q?N1eFLYEMgKLTabK6F6Bsf8EpNLgzl1XGAIJcSvFa0RVhH4DkzkFeQ+2Q2DPT?=
 =?us-ascii?Q?ZyoFulDNXuni+75PDBRsOHozZnepizYVVMvb1GDR9dGyHrVerCs3yaB7g0Wd?=
 =?us-ascii?Q?CaN0x7bnfR1ElaQ48Ewbrd9JqLiGVOPKj/A7baIBDm1qaQsi0tUYaDA+prGj?=
 =?us-ascii?Q?eKEGGHFxXHt13XC7lUbW2jhfdqaznkuKqDQ0JC7iBvvKWEB4MO+OJ0n+eOTm?=
 =?us-ascii?Q?biprFCx72JWjnxtPtdRsCadABGTCVpFLwZkKd2x4jkydyQnpaqJUVtmrJady?=
 =?us-ascii?Q?qdcynrwavPSkLu7+Bj6vk/HAQMyZIiTMzv2axjCzTGKts6SnGOmBQIDMPR8K?=
 =?us-ascii?Q?Sd6K8lY2iZly+kWfxCOMHfptVycnF73E0Vaq9MDWCcNI32PAS68umYys3ns6?=
 =?us-ascii?Q?LZfI2Ykk416b3/lAlIA3MaZIZ2dTAsIPSOCz+k1ZdyL7iSLTk/KDWr1DrzA7?=
 =?us-ascii?Q?jvvXcwquhEi+MzcKxAZ7+7WwbrOKdvVX0XCtHD5Y5/79bfHuR4RWeLRamJat?=
 =?us-ascii?Q?bzUXDsGtCs+dWGYL4w0enSSl4rIp7i+vuO1876UH17cUPX24aqIBDzjWfdIX?=
 =?us-ascii?Q?X37XXT3Qj1NMf0ODfGuorpz9EmojgWgYqihCrCYVmBdQTzLQPSTdn8LC5V1t?=
 =?us-ascii?Q?6uH9+xjSvYBSbmFeATiJs9sNzOQkdzY0xwR0oHFZj8cScSCj6H3CkOrH98JK?=
 =?us-ascii?Q?CUf3+nWLCxyiP4wusyncYMmoAHe15rZ1rcWAkynwQYqDtGnzHfZ1CuX9Xvpl?=
 =?us-ascii?Q?x6/DBXwd9mmuFvcHztBhYwKtBpEYisaLyMj4UAgqDLT2fMfYyn0ouLXRtssJ?=
 =?us-ascii?Q?ZZLmDB3/njIrteuDgea/K955TvXbNXxnkKy+AfFDXAfhnHemAnoJttlW3o9U?=
 =?us-ascii?Q?RbBeqv8RaQ8YRRzHb9mAzNO8/w+TrL6scQGEu9imbQq2h3jb5w/4apSwyrzj?=
 =?us-ascii?Q?e682v+NzDIXTlthTmAQpMQMuR7bhd2aYz7N/pMkHEURoYtu8cxqwBc6ISWvX?=
 =?us-ascii?Q?bGSmYPxxnbrItMoalq6Du0he/O4QJuZIlL4wKkGffD8IAfQeJ3fQG4AQVmBw?=
 =?us-ascii?Q?6rtnYF3LjY82SFlCFkJifreWSKjq3cQGcT1pFxnbdM6EBSihd1CKkgf2CXoq?=
 =?us-ascii?Q?DUW8U2Q5MdgsJGk/dzTXQajbGYkdvZTP5vHUmCNnZt2Q4HMA/evNpyLc3Uc0?=
 =?us-ascii?Q?Ox4LqVcFGrD7t59r0E6D2OE8waEoo9lCB/GDcbbuojM8bbXS02nZ4+r1shwG?=
 =?us-ascii?Q?rp0Pj1wT/Q=3D=3D?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 974301e8-f860-48ee-d5f9-08df5d2a642a
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:14:36.0345
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kOx2fhwjj4XCx/JX/ONqsx0V7MuFZ0x9vGlYuuIVpf/Lnoui7ak/xMrLUJloykQz5ZOcpaGkVcpMynsobXwLjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8460

> > +   u8 taken_static_addr;
> > +   u8 taken_dyn_addr;
>
> why not check info.dyn_addr =3D=3D  info->static_addr check if taken stat=
ic
> address?
>

For ENTDAA devices, i3c_master_attach_boardinfo() populates info.static_add=
r
after i3c_master_get_i3c_addrs() has already run, without acquiring the
corresponding static address slot.

For example, a SETDASA device with static address 0x48 and dynamic address
0x30 owns both slots, whereas an ENTDAA device with the same addresses
only owns the dynamic address slot.

In both cases, info.dyn_addr !=3D info.static_addr, but the static address =
slot
ownership is different.

Hence, taken_static_addr and taken_dyn_addr track the slots actually
acquired by the device rather than inferring ownership from the addresses
currently stored in the descriptor.

Thanks,
Lakshay

NXP Public
