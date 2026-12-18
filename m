Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634426;
	b=HQRPzQpj3f5/IE0I961PTTMb09pqroj/0VOAKi6E0Gjy7zmI45z1qH/wHwdG5lCtVkqN
	 /SUbna1yk887IasV51HENW3IteuDLtVt8B1stDBr0116lDM16leWUFLeg5VSrZHmqoxH5
	 m6N4AZGxgcDaGh/870h1k8kVsW8T36KulYCiZjNKzdRgJWnr/u+dDs0apBX7u6Za22oSl
	 wlKlfvHz4YJcf4iBJ1UIbJGSolom8nbV6+2b5n6eld+FkdbyI8mIPQVpya0MeXb3d02qP
	 rEeJUwMAH62T5E2JXrbkhNH6Om4wVxdSc4X5OBa4QzhlDJzGm77cvRwoZMGFqwFYsFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634426;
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
	bh=Q44C6/4zfkID/uTmUJH5rvD/aP4YsMiPw+9kjBhmd8g=;
	b=JdPbsVqi7Z0B9aZtzT8x83R2KxVP+lgtzta9ECCwB5pHncS6GObjyCBou4/lRTZSmKU6
	 uecblPPw39gObWgky+kyMmuwlm543vQxD2NnQ1rxmJpjVsfv8BM5OPU2w8UAiZtA756f+
	 E8oovLPxHiHz0UpfhFIyH494KH4g/kfemxSU//kzE6UQ7Z3hVO1HD5I35mGsM4lniQgQo
	 Tmxc4hrFnSYJ03iGBJcXtfUe/+IdbzqxxTZPkHqBFYNZ3Ry+KMgWx39GrZjQJfwhqQgAP
	 W4C0w+3OCMlhn31C92kXvDfH4T0mbdrW600EbQiHqCPGOYdmivEb2ViyXyaprqVvVkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="H0Ibd5/2";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=IJnt8UGg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A34560A2628;
	Fri, 18 Dec 2026 22:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A34560A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=H0Ibd5/2;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=IJnt8UGg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Q44C6/4zfkID/uTmUJH5rvD/aP4YsMiPw+9kjBhmd8g=;
 b=H0Ibd5/2FWDa1G/H/Zb5p0OY8G7MAB5g0pNcbrgiZygzPVE80nHbak87Hkx1BhdPWe6curMXk5QbCh/Po//UWBH0VFBS6j/WKIfrPs95MQFJyDj3R+IZX0BkPha4Eq1duVKDPCASPcEEuR5UM2So4qHU9OnJXAUPmMy211U2PsiJg3leVy2QLqJtGZ10SgcmXpu74HnCsg36nGLsrIqu4CoSpT6xApICM8cXJsdPFcTO1NkjC4rAPZGt9k1ym1d3fvzmohF6LaSsXvTGOz5eWKa+8DiwnDwCOJUaXXVbI4eyrD4tkRy3HtdZBMMkl8jHkFaK5yYe5oBIeAaPDfYrrQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022120.outbound.protection.outlook.com [52.101.43.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 0C45A700065;
	Fri, 18 Dec 2026 22:53:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkqFJvPa0a3NRqgBMlpGyLQrZTf71zO+nJpj9Ia0blk3FgZ4QZIATohfimR7RPlgC/jQDZT7TucG7Dqo6aS5G1LEiX3nNPdEY/J6cHMhyY/iDTT25fiPNN/WeWw5JTbwOoqyc70retbzeJzEtxYM1OR0bibKN91Nmkxd0jNsFBYyle/HNHaC6eKPeGbXitTml6EROXYuf4ngei8KkcwMo3cpqh16HLTG1iubRrP2CRoesMtas9c6UBWGQcbC+GWQ52ot39DI0nh3RNr5QbwJOOBpPBV2Qnty6wxUPJfTyd/jNrqi+UaCXZ7SOMDlJxyYvt5L9YB7xB6MLbuQUzvsCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q44C6/4zfkID/uTmUJH5rvD/aP4YsMiPw+9kjBhmd8g=;
 b=LJK8IaO5k7Cf6Y9+jdGCgXlEFd/eslo1PjtlT6KOLcXMjAPQ/gpQy6LdevvDnxkdjRwc0f8KxH92RIE4MDH33d8Vy21wfIG8dvV9vx8Rshzd5LUtu5N6p6wvNBZAFEZq3YV58W74y3dOSyulq6Ai1osNQS74XYXLu50U9KyH42fmKSnmRL25N3d7DMaB/6MG5Dkjd3jofDXhRUNiXSgGOD2TTnWvDtRFn6Ne1+ceNxJ0p3/vjxbulfH1rQzQ5YStQ9ENhkyktIPrJLqarYKrcEgKM7dL851LYaNxFKpK8kZMIYtOo/5h9s4tHPUG29R2AyfzNW63OHkx7BjJ35UX2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q44C6/4zfkID/uTmUJH5rvD/aP4YsMiPw+9kjBhmd8g=;
 b=IJnt8UGgPYzRpB+Lydsvhd/4Gln3S07BnQ7CZ8Ba8aVMEtgQg1+87H/iPv5CdFfMzDM0HcJNZf0ZM5HVj+WtCjEdDQvIG1535osjEomG09ccC1NrNbc0uRFOKSyJzTo/oCTfc18TIYmudUIK6bkR/3djHPr2e75TlgOOsf06pOuHKqa0bOypmjGrKUPG2QoUcQv/kb+t49l55hLX1gd8kmq43RmGRW6y8xWCLvx9HyhhDPZoVb/lPK4SlwNTgXj1BEhba5VuY4o3vserOYCnhTD9OD9fPSxYHxU5FAYUyANEn1PlX+ZDY2wsNxOD/F/38UNKynkmp2uKxbfAGplBng==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:37 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:37 +0000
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
Subject: Re: [PATCH net-next v18 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Thread-Topic: [PATCH net-next v18 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Thread-Index: AQHdicHJsza9WSLtqE+9BkD5Sf6vrrdaKhsAgAlHkYA=
Date: Fri, 18 Dec 2026 22:53:35 +0000
Message-ID: <20261218225328.60623-8-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-13-arouhi@sitime.com>
 <179712425817.3136.12754052964834038638@kernel.org>
In-Reply-To: <179712425817.3136.12754052964834038638@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 6671dcac-fa43-4bc4-d663-08df5d59c09f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 +B9bjQchzoaawHN8Gm1mcKOS4a4qaWi6MUNyKXwCa0aeOl/cfG5cO9+pj5Czw/R0TobOtDsFY+k5Zp3qckiQVWDIMG2Ok5O7yJVpBWdUEJe7v18nht2yIVmppNBZbYDJj9Rxbzcd32RdUt74XcluIGrJltU0oN2qm4CEUxPtCf+hcjI9i/HgAg2lJ1cICy53Of9SsCe6ojWYfhha7EpnOB5iqGkiYg5lENO7fshWQOJhqP8U7NFHhbtYeR0wU4lVFzwlv2S9HGRJIDyDqSuzOuJcW7Fo+JH+lukZHr9asuJMYyYPMAzezZv5bRHJ1q915BcFZsbPskPnhJZdBxyBKsj6VxDNjDbVQhr4EfgM6h/vejfGoQ1M09zEaqYfLzv0/qk+D1Xf03hubMJTh3UYTT1SdEsd0QVnlhrNBn8nGbDcLgWkH4MGChT8MQL2riMw3RFo9InEIbGmM7CxWUxnpI9X3hDSZZeQc+4xS+aoR5ibTm8M/alXmQOhEaPseKph+VTnbRODiCRDBF/BQ1Rok6pl2ofV7IDTLVY1eMZmLAmOW2Rp7ue4uUdOtICrXsqnbagD9GZYjd6eIg8fxBEqe8AKx8hXp58zcIxgnz+E/9KGh94OWS6AAJLoJ+IEf0ssWkoiaAURegX3uXOs27MXqElPTsH16m4N/C6avol6j28J1/YUqmrk76Pt2IRltVDTRuR/KvhijunMrJZtcbdsX8yCGr1g4vhcO/G0tmNd5So=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?TCQsdbcdtrj1qZmeyHuVf+HPfHzPCniCAMO5wrH6gMuNZ+jJuRHq21wUsE?=
 =?iso-8859-1?Q?DZby4381VuuASFMRpdHXGfvZe3NanlwUbW2hL2kLQk2L1Efr+AUdO7nlZz?=
 =?iso-8859-1?Q?boR7BQ30fPSuChQrBktFiM1MO0lycOo4VtdqTm/XHfhkoxL7pl3j/ToeXA?=
 =?iso-8859-1?Q?HXHOYSzljLuL0UD+cYcAvLs7MCkkA1wLKUiDzHCwFGqrHNXut9eWTFDcfu?=
 =?iso-8859-1?Q?OcoDGImpGLd074pIDpV4So9IqJAKVz5WmJRpIRJEWX2sdPChZeifanmJyo?=
 =?iso-8859-1?Q?/N01OAwuPSI+5tJ2yUGdPyGjLvDuuRbsiY1YSNyBX6HErWtj1o9AlV8anl?=
 =?iso-8859-1?Q?FX5TR/EYG+vBa6K5U/XAnZC4sAL2R2AcPK7PhIOdSykihM0loLGn1kuFZQ?=
 =?iso-8859-1?Q?X4fcizix8qCFfYPzRPNBL21Yvwq0UKTMmaqtdF68xgD5NyiaBX3V9+YJLg?=
 =?iso-8859-1?Q?t8C5hulsXenT8tmKHIxTaY1J/Yv+scHV3mYBNb17mNsE/MUqjXvALpH3XD?=
 =?iso-8859-1?Q?rpGkWQ5Xt4kamkjI8/4JE7MPuiK/IqqWDBIBnkJo9dApo1WuvO9MFRYbIv?=
 =?iso-8859-1?Q?Mm2VvT+fqgkM62J8k3jDjuRNFn+iSYZLzn0JxeP49JT6PUv/hthn+0J4j2?=
 =?iso-8859-1?Q?i/bz0Ev7419/vgYilmpGZ5DPugGdGS6raHgrulXW5El316Cwe2bEhUyFiF?=
 =?iso-8859-1?Q?XoHSPs37z9wpadXayH5M7PVzPQfDcUAq6PXecKoU/GfRc6+73LOjCC/Af3?=
 =?iso-8859-1?Q?T4KdXkEEQ3hGl5YJ+L0FDB9UNhxkGQKqi57IHjtjWz1C8PcHrjFtwgrin1?=
 =?iso-8859-1?Q?stevMl4apVM0G9J2xOK43ol7fH57qX7GCAuEWWXWKY6SNMkhmzjohN3FaE?=
 =?iso-8859-1?Q?GPWlX33iuQc9hSOAZkF3qvAjZt0xYqBTyR7eMBN6BGIFyUoSn7E7a+eUyk?=
 =?iso-8859-1?Q?52B2iRkS8WcAksdQQ0qoWT1uEI3mM4KwBfP76fDaXL6KDp/6oIxN6T7MSc?=
 =?iso-8859-1?Q?5PoRqa2V+fVJ4CVx35orwfYk+5gCjzL9+4pzcGs9Zcph3F9Soy9eMIXNOy?=
 =?iso-8859-1?Q?59Xx9NkaqGuHwlT1wMLbwKKRmDQQUEcwPNomyuOg/w1ej4/AKHV2e1+Ja8?=
 =?iso-8859-1?Q?tGdcu4iFW3UwSuKgMg4qBhtxSqaSoirU2stTvZ+aOr8nE5q7UYpuo5cLAp?=
 =?iso-8859-1?Q?IIXGvvkBz2NAGyuLftsFRs1wu7A3YOd9Qd+PbZAroF7vQatnTjtbTgyX+y?=
 =?iso-8859-1?Q?L/1IxIIZuxvtVKTizBzLnI1rf2EaT46tkr6JnvxNJcLL+Mzg769mxr7RiR?=
 =?iso-8859-1?Q?2gxOhGxlU2tQq/0ejimNWel5cqPLF+EBDtb7tUy97Tv5ANukHK+WgBOkl0?=
 =?iso-8859-1?Q?AgObib6JkkSuow5Xf/ENvXzxM6yTzdw84csA4QL90BdXB/cEthx+d9scuv?=
 =?iso-8859-1?Q?iqu/S4+ubkd5kcfQ5TIvvNiR8tIJACdk4tYWxsuRW3HOqnoWgDuSW+9TiY?=
 =?iso-8859-1?Q?rYlEOTBWw/1SoYVNyLTrTpdSRX4MhGDgzt6hUH+sM0InfTDEPo1vK9brqy?=
 =?iso-8859-1?Q?3RyBZ7TgeNaY/+7Ij9cDX6fiT0Frk3YUoT5TXr/rG7cq/VFJugHrEwQJnq?=
 =?iso-8859-1?Q?bgAoiSR42GC+FTa/94Z96IG5deDAEZhhgxUSvg+gmClWIw14gL3JY+KH6X?=
 =?iso-8859-1?Q?aAEw+HNHKIOcGAHlVLicnWEhowoddLnF/p65mT+CJVeLNomWYP3pBLkMpl?=
 =?iso-8859-1?Q?M7Ytckj2yybLZywftfmL0ZdlXwlmzvt6CiPqJ6/ZFhA8WC?=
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
	kTSMNXc0n45spgIFS4FmqFUBlqz/MQBZZG69y+aZqBlrxWH+c0VgS//Hq30WZE9GnEt8U8blxLM5q/+VPsq4Yc4oppItWyMmv1Kvw5O8VUQfaUevPDFkPt9yAlpxoTTIAUzTy5F2HfEqOII4khI9BN1euLI5zOukFXk8UB9Q8IMJtlVsvuOTKhquB42SXi5/AjHnrn+GqH28Rc1hZBWNHNn+mqQGgVddyjCkDn0Ko/87sIeL5x73Vj1BuA5lAt4J/bXzw/bkB1LIZR0jUvOUpAZ0JzugS09yNkWrgOTNSra27xqsvRcxJajdGjkXu16nbmGVJilA/4+UMbNS9m1ulg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6671dcac-fa43-4bc4-d663-08df5d59c09f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:35.1365
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sZQ7h8OJujDdGU4LmBVn2by6HPJiD1+FM87AeYhZGzjL2/PNGH2WIOttM2L8sah/QZtCuZNg95rQM/YmooiarQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634419-JM29SYsH87vW
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634419;JM29SYsH87vW;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:58 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
> > +					  SIT9531X_PLL_REG_DBG_STATUS_DATA,=0A=
> > +					  &v);=0A=
> > +		if (rc)=0A=
> > +			goto relock;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does the TDC latch in this loop depend on what=0A=
> SIT9531X_PLL_REG_DBG_STATUS_ADDR selects at the time?=0A=
>=0A=
> The loop never writes the status address register. The only code in the=
=0A=
> driver that writes it is sit9531x_chan_routed_ref_read(), and it always=
=0A=
> selects the routed-source block:=0A=
>=0A=
> drivers/dpll/sit9531x/core.c:sit9531x_chan_routed_ref_read() {=0A=
>     ...=0A=
> 	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
> 				   SIT9531X_PLL_REG_DBG_STATUS_ADDR,=0A=
> 				   SIT9531X_DBG_STATUS_ROUTED_SRC);=0A=
>     ...=0A=
> }=0A=
>=0A=
> sit9531x_dpll_input_pin_phase_offset_get() always calls it immediately=0A=
> before this function:=0A=
>=0A=
> 	rc =3D sit9531x_chan_routed_ref_read(sitdev, sitdpll->id, &routed);=0A=
> 	if (!rc && routed =3D=3D dpin->id) {=0A=
> 		rc =3D sit9531x_phase_offset_read(sitdev, sitdpll->id, &offset);=0A=
>=0A=
> As a result, every TDC sample is taken with the status address still at=
=0A=
> 0xB0. The documented procedure probably starts from a different state,=0A=
> most likely the reset default.=0A=
>=0A=
> regs.h describes the register this way:=0A=
>=0A=
>  * The address register selects the block the data register reports. A da=
ta read=0A=
>  * returns what the previous read latched; the documented procedures read=
 it=0A=
>  * three times.=0A=
>=0A=
> Suppose the latch into DBG_DATA_0..DBG_DATA_4 follows that selection.=0A=
> Could these three reads then latch the routed-source block and not the=0A=
> TDC tap? DBG_DATA_0..DBG_DATA_4 would still hold an old TDC code, or one=
=0A=
> that was never latched. That value would then be reported to user space=
=0A=
> as a valid phase offset.=0A=
>=0A=
> This depends on hardware behaviour that the code alone can't confirm.=0A=
> Could the status address the TDC procedure expects be written before the=
=0A=
> latch reads? If the tap latch does not depend on the status address, a=0A=
> comment saying so, with a datasheet reference, would cover it.=0A=
=0A=
The TDC read follows the documented procedure, which doesn't write the=0A=
status address. The comment above the loop says so.=0A=
