Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=cCRK71ARumcxSaqpC4BP0BqVD/g3ySSjzU+t4EKjAxDl6BVRDtqqhGzyNimLTVcDQrd0
	 AaTFdCHvWUCd7SeFAuIBTVPvqgRo5BCweyg2CkcSFtgRvY0ry6uHpgTE5rmG7P6ggSGD2
	 Y1XMr63Dsx86v32mHr/6i9xnxRhb8WhV9le+aLgefzSFi22uiqKNcIsmUxzshER4Mi8Ic
	 EcealqJNHHDeMQ9zc4GCQXd/WFtMXseEAGC3BhETpMCa6SWR8arjNuljG7VW8CvDBQwvV
	 zCAYS+j7KQ3Bpnp6pHIeVWJyudfAukCTacH8C6vYr8AEzuPtWn1YZ0xyTCqG9wmoQ9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169123;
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
	bh=o4NVhDuVZMH/CgE7fV1wgaTKtuIiGNua1mMUzgS9rsI=;
	b=KhBFR8xruwqIP7v7fX8+CiHN8CNUZbq/c1PEBR8Gx9aWqz4FTuXWU82wwdL1bG/4pnYC
	 Pjoe4cFNUZTBVuedjwXljlpbYGqVG3TeBui+qNQOKoU4PFzymMM3AeWY+AUlia75uUbLn
	 RN/zFnGH7wt422zaa3QDxtzo2HmQPlDQtXfwIrQF9WuMIQhmcGXqf85yalNepDrOkV2NW
	 mezZxi21TUocly5zH/lLW/qHa2LdFv+2Bf5uqOP3IZiuBi/9tYaj2fogoHaiHNWR4N5C+
	 /3hrm2/69XnnIl3I/ryY4Jrhevmxs1NnW28URpVMHqSMPi6QEuWYIgYOCpl7PhfyC4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=cZMtng0G;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=fndNS32I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C45606A6AA;
	Tue,  1 Dec 2026 23:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C45606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=cZMtng0G;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=fndNS32I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=o4NVhDuVZMH/CgE7fV1wgaTKtuIiGNua1mMUzgS9rsI=;
 b=cZMtng0G+Y3KtX/eSaqacSnGQKdHOCbSQC7Pr30za5fobgtyvcGx7g74wKgtSZpXahXVz9ixtLjhDPZdUw38LRUIFm4qH4iRLoB0TLadFpvUGOEJeYgOhim4ilimsMtA6e9nwI9ftfG4xEYYH2JJ8HtXH/GclGJUaU22CikQpNdpv8Fd1qaOR7ahfjODFP7XpV5KxHZyXEitvsYti8pFF3OwG3PfbYtLpjjHN/fX0BA90fp0VXN3Dl359Z0az/Dx1rWd59vmAx9TnfeT/+CfOFwH1JEbLNkEL6+TFyn36lylDh5eI4qH3r5CFqTnyvzK6YU5Q1x62bNGXs3peD7VCw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B8563300072;
	Tue,  1 Dec 2026 23:51:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bliEciE/7nRztfj7pBMSsd39FyCD4bPDyG9fvusW1xRp+nPA3NaI2aZo+XNWwBRAO9+GSLcIlDaEUkLnymmuCQTJyWuNK9eWHV6gO/HuarwoX8u7Ers/XMBNHFdWqY/eFklCttKJYYIiUHdKbVyji456k2QIrZRpmEH5byrjNzOnC52CMQUEZFspwWmPqA6JqQxLPhlXNqy8Y3o+ylRbqYijQnVCIBr2IwMDHSNOHylu2w8z4o2vwHmvaeILQoYJML3+uCgB+8D5MLB4flQ1VCDEqbaWnsl3w4HyOha7vcgS2ZIit0lbfd64GgNTbsRoISkjrO8Rdi8MoD+DpZLVFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4NVhDuVZMH/CgE7fV1wgaTKtuIiGNua1mMUzgS9rsI=;
 b=vQBNNkfkFhHDzClwBZSdnkBrYNjTepWJTUIgBsT0epDVNM+JYU0EJpH8OYcVK1ab750OZBtt5E9aeJpmr3oXrSfovDX5aDJQ7i4QktSmfvXP3KL3M53O9gZZFwg4aQ0lvctEt9VuiHwvICPSuTvJHib3xcMppAIqVXRUdn5GshQlKEoV12gDzOvWQEMehlo6sCHZRS2w6CI/ZDNkqYtCpzuIpuGAm/Oc5umT8hnNIVFzXuhXwOl10+MuOAym/D0sljNGYY3AweDF98qGDhn/Aw4Wk49w27mqbzrxutWpxfABDP0tUFvwBTHKdVjACLgTj/kXDPyYP+rsGY0EI1rH2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4NVhDuVZMH/CgE7fV1wgaTKtuIiGNua1mMUzgS9rsI=;
 b=fndNS32IuHlOvwvFC+q1l9ipqHsJUmFLLdb3h/+zdprzp/E7wVQPeAKqxRYDoT/CHeQyrOU/ttqYn2fiaPWXuInQqvixN1QtL7Ff7JSc18nYb3jOnLGjRJgydLV+6EjYB3XZ6OjSHNIt17Fo8y1V9TFH6p7kjQaauO4ZgV7rqlPTgABeLKQVU8E8mPUtFgqe+l/z4WZEhGs0gRG8Qy/UU8Gl0Y7dkweSSg8f+wguzNGaQxlN/TX/uNHf4ScWm2lh+CTeSrlAgJMHQxKarR3Pxp8j0eyNiIryruNqDABBQJ5yYbitExu+HRyHLKsCGyMNcEFYyxYK/e5DjLI4FSCulA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:45 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:45 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "ivecera@redhat.com" <ivecera@redhat.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"cjubran@nvidia.com" <cjubran@nvidia.com>,
	"Oleg.Zadorozhnyi@devoxsoftware.com" <Oleg.Zadorozhnyi@devoxsoftware.com>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdeHltejn5SXtNw0OgFe5aWWGKarc8Z/qAgAyE4AA=
Date: Tue, 1 Dec 2026 23:51:43 +0000
Message-ID: <20261201235136.95422-12-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-14-arouhi@sitime.com>
 <179548085598.3135.2881887396981027757@kernel.org>
In-Reply-To: <179548085598.3135.2881887396981027757@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: b8927fbf-4dfc-4884-826d-08df50060e8d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|5023799004|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 jfYXxXyuk3Mg2NV3bwmbwR+HJUr2GSrJhadRyV75669LXim8aLPLpqrcu4RYkTv13wYiOhxjGFrkTJ9MQSAkS1UB2XfsQAudqT02ER9J/82Pjd7k+gBJzfweWp7o0MEJkaXWIC3gKJ8A9qU4Nx5K7cG3bSHbvRDluyeWB5EZB6cuUBEC0Lov328SoBhNL63Gntp+eOlTIIM0pW88l1UmUiJ4aNcE2PdvIsduV9x85o2B+aDhqeFsPmlJOoR2Lhl3ZvaDIHVjgfRumer5lgCtA8D554IYeVM94sGw0uKlC+cbWXsD1l0wSn3sW8mve5/IELOi3w4m5Wfg+oDD6GuKDIhxR+rpHv9o3du011RPxHMfOV199r5F2LWf0VFYNIE9lk92drCiy82NB86DOQNaLbyhLuGHSxFhUF8IYgbPHRUVEmmhe3m3nfwAqm39ywRZOvoOB/eaSMCRxhKGGM4p2ntnvdXoJIB9ItS7MUY89uvnscqoCzJV18btODa8vflgCIF/tUnikR9kw75gxo88C9Vef7wANSFi3WzLwitVkmxNUWlvHv+YOcCkKuQFeNzTCXWT8ZXLqVpTOvUkvzIzowF4Wz0ObNVfs1aVQyKGr5zT/CfG1fAQQlRMY6bou6aYSbfQ3C5Cbe3/Dyg7ENGZ4Mc+p9UQZO3ap020UtsoexDmQ6V2ZcmLIIVAhQRoAFtaPQ4AFxnj/4ltJvLPdFWYVhOymPNu7WCpefgcOi0SUxI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+l+2hzVuseiWZ/xqCgVRK3nksfTLLAPPXqO6NAyb/VNkv/lvC9caU2rOCI?=
 =?iso-8859-1?Q?LSWHoHQ4NuvyUuRMaPHAgRKtaNdL0Jul4SozCEfZNBD8wKgS/3NaOu1VOI?=
 =?iso-8859-1?Q?ImBvFjwDuE1nzqxflOV6UpyoM+zab3tSoygN/5ehNsKX6j4rlZSoej8kZ2?=
 =?iso-8859-1?Q?LKLHUIo0m6fYFFIaiDUK7cPjwAakEWhWjIdVefHIL4aU0Xz72MtULCjO+I?=
 =?iso-8859-1?Q?pzfiDI8Um+ny9jRqOokAyGSG/4AWjDrIxfmWeRxKo70psA8CYdKoxpX0ss?=
 =?iso-8859-1?Q?kN+ioc36guL7shYYQIJFhPechqAxg/8icMSnO7jAGLC90OasYFw5iTyq2w?=
 =?iso-8859-1?Q?duD1/SGhhtNd1erGW1gdV1GVBQvdFrBdFhjShxKZ/CtWl5B9j5cVd+DTiB?=
 =?iso-8859-1?Q?i1NxfJKLvDVkbSE9UbvWnh21d81Nzpa54m1KRLHx4teWYMIzOk2x7QxCoA?=
 =?iso-8859-1?Q?yPJjoWMVntucWFPsfRRxn6rThp1mwMO3lNwE00HiAU/6bwwdLnZDhq6pIf?=
 =?iso-8859-1?Q?HK6YV74ugz510knAfPBgCZTJqvYY5x/LUPzwVEnos+55fesSOdmmJI3AWs?=
 =?iso-8859-1?Q?ds7pqdsUPKu6E9bPWHI0XYsEbRu/qSChmelAgEU8N4CMEThXvKfHlWeNz3?=
 =?iso-8859-1?Q?IKzLFNU9sv8kJf2HN4P7/nLMVIrTHAYTxYrZdob6ETmYg361S2dlbje/j9?=
 =?iso-8859-1?Q?LFAnnVqjW3+d9GoPE0RMH7btdDEbvXaJWyaTFoGrOPHj8Sf2Jiq6jTLsSa?=
 =?iso-8859-1?Q?FTJHIdeHLzEb34ah0Kfpktu2lHkDZaD3pxHO0tBt/v08fU0j0evxpvuOh9?=
 =?iso-8859-1?Q?ndKoqFnN2WCO48HJxBtMJmFKrZaqBtauSGbhWZs3JL9kVXQI6FcKlrST85?=
 =?iso-8859-1?Q?n7mzXu/BMQmVx5r+j+mXjRww0QMXPa1JDe3tTlQKg9fL9teNQatCiJADFI?=
 =?iso-8859-1?Q?ECmGQrUqkPnDevSijFluGgLIosIGa8yYKE24NRqDSt/OeMir7VKD/Y/b60?=
 =?iso-8859-1?Q?DC3maX+4PXrlws6xW6A16+KyERxi6cm5VIMqD4pOz6g1Q3xDIJ5jMNtGay?=
 =?iso-8859-1?Q?6YTksc3mynAwbjwnjaso+7kGLcBvv9Vys95CoxCkCuoAqiuRoIeUrJYeMj?=
 =?iso-8859-1?Q?QA6KhMM4bVeKfaGTDJ2xD2IrzolzMrz5OlWYwbgX8FZFCctxbribrRMS1u?=
 =?iso-8859-1?Q?OFC1q24minuma3yYbXQrr0Yw7J37p6GeHgO22Df3XpKi7kvQ7oakxTk/kM?=
 =?iso-8859-1?Q?dE3y5zR+Kb9S8wcUstAjGIZGwXZZwjPDVfE0rN2Z8vG7ajEDG37MXDUo1C?=
 =?iso-8859-1?Q?DMt3rUYpokYpj2Rnf3vJaWa90fBxtWx3Jlai1DW5sWZboEVz/QPb2Fu+sX?=
 =?iso-8859-1?Q?2nkv/Rz48ikAJbsbDWv+PDAUWzi9hGO/rJIJg/Shc3le4dI9kLvVcy1O2Q?=
 =?iso-8859-1?Q?O7DQk4RvY/an7yU6GAf1/eDZ9sAyMhap70G5rNy9ojou48u5XgEtAWrOoM?=
 =?iso-8859-1?Q?tFJoVlaJurJloYdlSB8MEEpHbvDNmPpJRnJTn6vL8FYtpFXh9SfunqE1OV?=
 =?iso-8859-1?Q?fuZEmoVNGROQsfiH82duR/NIc7s0prh7L1w+FiP0xC/7mGRnJgsoXDIYL6?=
 =?iso-8859-1?Q?VosvF7vjVQTKNV1Bj4rf4V+MypEuYYSb6jBc0FsmfWCRm/cCsOIJD4V8vB?=
 =?iso-8859-1?Q?Gw849plfSu+gcLyZyvVv4JrKlgFKHqOW4GcfEfg7LIyhhF6kS0yxndcDWc?=
 =?iso-8859-1?Q?RLIxhapmK5SSKs9lZX5GNImiYMGJoXYnnh/ygz5RU4kJwW?=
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
	WqHDxCOMoGF4QHxxmLHuxeYBcue+IORJPpUzJGuw3ErBcsP2JCfMwnCqBk4kxvbm7FWPkMayIJ8fOGdBk9KcSuKEnmyjr1NVmUiL/swY6Em3m73Rq+YH4ysk4dsY97ReY3kvJ6GPKPGCypID/WR0y5lnkLNHPnURtmSGRLMeYV1/DK88QiE+pGBYaJUA15jqPzTqoYo295rS7jdaIEwv1V+sgKgNA/0kp8+i6EV+mohsmVG0jr7Wjb6Y6YQKL/DKHPzaEwbE7DBI+70ueo7BVP5rVji9L8V5KYlSWdp0kpatzOPyfo2jJg5BLn0hLe8N6NEbS6vVR4dyCWjgQmxLpA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8927fbf-4dfc-4884-826d-08df50060e8d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:43.7109
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LQM5f1aKvzZ8ar8XNs69KBe/EiEdXwg3E4Lq5r1uLmyLnw4jkqkel8CtSfbIUWHDM7h+Q/TrRNxjHjxJkQHSNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169118-CLyBZlxZQ5uq
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169118;CLyBZlxZQ5uq;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:55 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	{ 0x54, 0x02, 0x00 },=0A=
> > +	{ 0x55, 0x28, 0x20 },=0A=
> > +	{ 0x5C, 0x0F, 0x00 },=0A=
> > +	{ 0x5D, 0xFF, 0x00 },=0A=
> > +	{ 0x6C, 0xDD, 0x00 },=0A=
> > +};=0A=
>=0A=
> [Severity: Low]=0A=
> Could each of these eight registers get a short description? The only=0A=
> reference is Intsync_enable_disable.py, which isn't public.=0A=
> sit9531x_intsync_src_detect() decides source, partial and conflict only=
=0A=
> by counting matches against these bytes.=0A=
>=0A=
> The comment says the pattern "locks the frequency PLL to the phase PLL".=
=0A=
> The commit message says "one PLL drives the others as a reference".=0A=
> Which one describes the hardware? The second is the model this patch=0A=
> exposes to user space, as a source pin plus a destination input.=0A=
=0A=
v17 drops the sentence about what the writes do to the PLLs, so the=0A=
comment and the message agree; the comment cites the whole-byte writes=0A=
of the reference sequence for enable and disable.=0A=
=0A=
> > +	    (sitdev->intsync_src < 0 ||=0A=
> > +	     (sitdev->intsync_src =3D=3D src && !sitdev->intsync_partial))) {=
=0A=
> > +		sitdev->intsync_src =3D src;=0A=
> > +		sitdev->intsync_partial =3D true;=0A=
> > +		sitdev->intsync_foreign =3D false;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does this mark a source that is fully driving the line as partial again?=
=0A=
> Suppose an earlier partial record exists for PLLx. If the new scan finds=
=0A=
> the whole pattern on PLLx with the global enable set, the second half of=
=0A=
> the condition is true and intsync_partial goes back to true.=0A=
>=0A=
> That isn't one of the meanings core.h lists:=0A=
>=0A=
>  * @intsync_partial: @intsync_src holds part of the source pattern, or th=
e whole=0A=
>  *   pattern under a clear global enable; not reported as the source=0A=
>=0A=
> Both sit9531x_dpll_intsync_src_connected() and sit9531x_intsync_driven()=
=0A=
> ignore partial records. So the PLL driving the line would show a=0A=
> DISCONNECTED source pin. The other PLLs' INTSYNC inputs would show=0A=
> NO_SIGNAL unless one of them is locked.=0A=
>=0A=
> sit9531x_resume() uses this same readback for the power-loss case ("A=0A=
> part that lost power returns with its profile's INTSYNC routing ... read=
=0A=
> them back"). The partial record may be left by a failed connect or=0A=
> disconnect (the owner_kept or rollback_failed paths). If the reloaded=0A=
> profile then sources INTSYNC from that same PLL, would connects on other=
=0A=
> PLLs be refused with "PLL%c holds a partial INTSYNC source"? The only=0A=
> recovery would be a DISCONNECT, which turns off the profile's source.=0A=
=0A=
The partial record is the only trace that the latched state may differ=0A=
from what the page reads, so the driver keeps it, and it refuses=0A=
connects on other PLLs. A disconnect on that PLL's source pin clears it.=0A=
No change.=0A=
=0A=
> > +		dev_warn(sitdev->dev,=0A=
> > +			 "PLL%c: INTSYNC pattern written but the debug window was left open=
: %d\n",=0A=
> > +			 'A' + src_pll_idx, lock_rc);=0A=
> > +=0A=
> > +	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL,=0A=
> > +			       val | BIT(SIT9531X_INTSYNC_EN_BIT));=0A=
>=0A=
> [Severity: Low]=0A=
> What closes the EXT page debug window if this lock fails? The other=0A=
> debug windows have a pending flag that gets retried:=0A=
>=0A=
>   - PLL page: chan->key_pending, retried by sit9531x_tap_back_retry()=0A=
>   - OUTSYS page: outsys_key_pending, retried by the poll=0A=
>=0A=
> The EXT page has no such flag.=0A=
>=0A=
> Two other places have the same problem:=0A=
>=0A=
>   - The relock label in __sit9531x_intsync_disable() only warns, and=0A=
>     the function can still return 0.=0A=
>   - sit9531x_intsync_src_detect() returns early on a failed lock and=0A=
>     leaves that page open.=0A=
>=0A=
> The setter's follow-up detect or readback re-locks each page. Some=0A=
> failure cases don't set intsync_stale, for example:=0A=
>=0A=
>   changed && !rc && detect_rc && !intsync_conflict=0A=
>=0A=
> If that follow-up scan fails in one of those cases, nothing seems to=0A=
> retry the lock. The EXT page INTSYNC registers would stay writable, and=
=0A=
> the driver would have no record of it.=0A=
=0A=
Nothing did in v16. In v17 a failed close of the EXT page debug key is=0A=
recorded and retried by the poll and at removal.=0A=
=0A=
> > +				       SIT9531X_REG(ext_page,=0A=
> > +						    intsync_config[i].offset),=0A=
> > +				       intsync_config[i].dis_val);=0A=
> > +		if (rc)=0A=
> > +			goto restore_global;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can this overwrite profile settings that are not part of the INTSYNC=0A=
> switch? Enable and disable both write whole bytes from intsync_config[].=
=0A=
> There is no read-modify-write, and the old contents are not saved.=0A=
>=0A=
> sit9531x_intsync_src_detect() allows pages that hold "other values",=0A=
> and a connect on such a PLL is not refused. The page then ends up with=0A=
> the fixed dis_val bytes instead of the profile's values. This happens=0A=
> after a connect followed by a disconnect. It also happens on the=0A=
> enable-failure rollback, which goes through __sit9531x_intsync_disable()=
=0A=
> with restore =3D=3D false.=0A=
>=0A=
> Offset 0x55 has bit 5 set in both en_val (0x28) and dis_val (0x20). That=
=0A=
> suggests the register holds at least one other field, and this code=0A=
> forces it to 1. Would it be better to save and restore the original=0A=
> bytes, or to change only the INTSYNC bits?=0A=
=0A=
The driver writes the enable and disable values whole, as the reference=0A=
sequence does. No change.=0A=
=0A=
> >  		return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
> >  	}=0A=
> >  =0A=
> >  	if (index =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)=0A=
> > -		return false;=0A=
> > +		return true;=0A=
>=0A=
> [Severity: Medium]=0A=
> Once these pins are registered, user space can see their type.=0A=
> sit9531x_pin_props_get() in prop.c gives both of them the same type as=0A=
> the XO:=0A=
>=0A=
> drivers/dpll/sit9531x/prop.c:sit9531x_pin_props_get() {=0A=
> 	if (sync_in) {=0A=
> 		/* INTSYNC destination: a reference the PLL can lock to. */=0A=
> 		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
> 	...=0A=
> 	} else if (sync_out) {=0A=
> 		/* INTSYNC source: driving it is not a reference selection */=0A=
> 		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
> 	...=0A=
> 	} else if (xo) {=0A=
> 		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
> 	...=0A=
> }=0A=
>=0A=
> Is INT_OSCILLATOR the right type for a line driven by another PLL? User=
=0A=
> space that finds the free-running oscillator by pin type would see three=
=0A=
> INT_OSCILLATOR pins per DPLL, and two of them are not oscillators. Pin=0A=
> type is uAPI and is hard to change after release.=0A=
=0A=
The uAPI has no type for a line one PLL drives inside the device, and=0A=
INT_OSCILLATOR is its type for an internally generated clock. The v17=0A=
message says why both pins use it. A new type would be a change to the=0A=
DPLL core. No change.=0A=
=0A=
> > +	u8 i;=0A=
> >  =0A=
> >  	/*=0A=
> >  	 * After power loss the part is on page 0, not the cached page. The=
=0A=
> >  	 * configuration read at probe is not read again.=0A=
> >  	 */=0A=
>=0A=
> [Severity: Low]=0A=
> This isn't a bug, but this comment now contradicts the code below. That=
=0A=
> code re-reads probe-time configuration through=0A=
> sit9531x_intsync_readback(), sit9531x_output_phase_read() ("read them=0A=
> back as probe does") and sit9531x_output_state_refresh().=0A=
=0A=
Agreed. The v17 comment says the part may have reloaded its=0A=
configuration and that resume waits as probe does.=0A=
=0A=
> > +	 * A part that lost power returns with its profile's INTSYNC routing =
and=0A=
> > +	 * output mutes, which the poll does not read; read them back. Arm on=
e=0A=
> > +	 * re-select for a source lost and restored between samples.=0A=
> > +	 */=0A=
> >  	mutex_lock(&sitdev->multiop_lock);=0A=
> >  	sit9531x_reselect_arm(sitdev);=0A=
>=0A=
> [Severity: Medium]=0A=
> Is the part guaranteed to be ready here? This code assumes the part lost=
=0A=
> power and reloaded its profile. It then immediately reads and caches=0A=
> HO_CTRL, the output delay registers, all four EXT pages and the output=0A=
> mute state.=0A=
>=0A=
> Probe waits for internal boot after releasing reset:=0A=
>=0A=
> sit9531x_dev_probe() {=0A=
> 	...=0A=
> 		fsleep(10000);	/* internal boot after release */=0A=
> 	...=0A=
> }=0A=
>=0A=
> Suspend and resume don't touch the reset GPIO or power, so nothing here=
=0A=
> knows when the part came back. If this runs while the profile is still=0A=
> loading, these fields could be cached from transient values:=0A=
>=0A=
>   - intsync_src, intsync_partial and intsync_foreign=0A=
>   - out->phase_adj and out->phase_armed=0A=
>   - out->enabled=0A=
>=0A=
> The poll does not re-read any of them. table_pending and=0A=
> ho_release_pending could also be dropped based on a transient HO_CTRL=0A=
> read.=0A=
=0A=
Not in v16. In v17 resume waits the start-up time first, as probe does.=0A=
=0A=
> > +	}=0A=
> > +	if (sitdev->flush_ctrl_pending) {=0A=
> > +		dev_warn(sitdev->dev,=0A=
> > +			 "flush trigger source select pending before suspend, dropped\n");=
=0A=
> > +		sitdev->flush_ctrl_pending =3D false;=0A=
> > +	}=0A=
>=0A=
> [Severity: Low]=0A=
> The commit message says resume "drops the writes left pending from=0A=
> before suspend, logging each". This loop drops retime_pending,=0A=
> flush_pending, flush_arm_pending and flush_ctrl_pending. It drops=0A=
> table_pending and ho_release_pending only when HO_FORCE reads clear.=0A=
>=0A=
> Several retries are left in place:=0A=
>=0A=
>   - tap restore (tap_pending, key_pending)=0A=
>   - input-off=0A=
>   - the loops_open relock=0A=
>   - the outsys_key_pending close=0A=
>=0A=
> The poll queued at the end of resume then runs them from=0A=
> sit9531x_dev_chan_states_update(), against a configuration that may=0A=
> have been reloaded:=0A=
>=0A=
> 	if (sitdev->loops_open)=0A=
> 		sit9531x_prg_relock(sitdev);=0A=
> 	else if (sitdev->outsys_key_pending)=0A=
> 		sit9531x_outsys_debug_close(sitdev);=0A=
> 	...=0A=
> 	sit9531x_input_off_retry(sitdev);=0A=
> 	...=0A=
> 		sit9531x_tap_back_retry(sitdev, i);=0A=
>=0A=
> Is that intended?=0A=
>=0A=
> Separately, most of the resume work belongs to the output phase, output=
=0A=
> state, flush and priority table code rather than to the INTSYNC line.=0A=
> That includes the delay and mute read-back and the dropped flush, retime=
=0A=
> and table writes. Could it go in its own patch?=0A=
=0A=
In v17 resume also drops a pending bank update and receiver power-down,=0A=
and keeps the writes that undo a state the driver set; the comment says=0A=
which. The re-reads of the inputs, select modes, routing and output=0A=
state moved to patch 6. The delay re-read stays here, since its=0A=
notification uses a helper this patch adds.=0A=
=0A=
> > +	mutex_lock(&sitdev->multiop_lock);=0A=
> > +	rc =3D sit9531x_dpll_intsync_refresh(sitdev, extack);=0A=
> > +	if (rc) {=0A=
> > +		mutex_unlock(&sitdev->multiop_lock);=0A=
> > +		return rc;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can a failed refresh here end the pin dump for the whole system? While=0A=
> intsync_stale is set, sit9531x_dpll_intsync_refresh() rescans all four=0A=
> EXT pages over I2C. If that fails, the error (for example -EIO) goes=0A=
> back to the DPLL core, and dpll_nl_pin_get_dumpit() only skips -ENODEV:=
=0A=
>=0A=
> 	ret =3D dpll_cmd_pin_get_one(skb, pin, cb->extack);=0A=
> 	if (ret) {=0A=
> 		genlmsg_cancel(skb, hdr);=0A=
> 		if (ret =3D=3D -ENODEV) {=0A=
> 			ret =3D 0;=0A=
> 			continue;=0A=
> 		}=0A=
> 		break;=0A=
> 	}=0A=
>=0A=
> The dump then stops, so the pins after this one are never listed,=0A=
> including pins of other DPLL drivers. The same pattern is in=0A=
> sit9531x_dpll_intsync_dst_state_on_dpll_get() and=0A=
> sit9531x_dpll_intsync_dst_operstate_on_dpll_get().=0A=
>=0A=
> Each INTSYNC pin is one dpll_pin shared by all four DPLLs. PIN_GET and=0A=
> change notifications for it would fail too, and=0A=
> sit9531x_drive_pins_ntf() would keep setting intsync_ntf_pending.=0A=
>=0A=
> intsync_stale is set right after an EXT-page read has already failed,=0A=
> in sit9531x_resume() or in the source setter. So this path runs when=0A=
> the bus is already known to be failing.=0A=
> sit9531x_dpll_input_pin_phase_offset_get() maps such errors to=0A=
> -ENODATA for this reason.=0A=
>=0A=
> sit9531x_intsync_driven() already treats a stale record as not driven.=0A=
> Could these getters answer from the cached record instead?=0A=
=0A=
It could in v16. In v17 the three getters answer from the kept record=0A=
when the refresh fails, and the poll retries the refresh.=0A=
=0A=
> > +		if (sitdev->intsync_src >=3D 0 &&=0A=
> > +		    sitdev->intsync_src !=3D sitdpll->id) {=0A=
> > +			if (sitdev->intsync_partial)=0A=
> > +				NL_SET_ERR_MSG_FMT(extack,=0A=
> > +						   "PLL%c holds a partial INTSYNC source; disconnect its source =
pin first",=0A=
> > +						   'A' + sitdev->intsync_src);=0A=
>=0A=
> [Severity: Low]=0A=
> How would user space tell which pin needs disconnecting?=0A=
> sit9531x_dpll_intsync_src_connected() returns false when=0A=
> intsync_partial is set, so the partial owner's source pin already=0A=
> reports DISCONNECTED.=0A=
>=0A=
> A redundant DISCONNECTED write does reach sit9531x_intsync_disable(),=0A=
> because the core doesn't short-circuit same-state requests. Nothing in=0A=
> the reported state shows that the pin needs it, though, and tools that=0A=
> skip no-op state writes would never send it.=0A=
=0A=
The refusal's extack names the PLL that holds the partial source and=0A=
says to disconnect its source pin, and the v17 pin-state contract says a=0A=
DISCONNECTED request on that pin clears the page.=0A=
=0A=
> > +					      &owner_kept, &changed);=0A=
> > +		break;=0A=
> > +	default:=0A=
> > +		rc =3D -EINVAL;=0A=
> > +		break;=0A=
> > +	}=0A=
>=0A=
> [Severity: Low]=0A=
> Should this default case set an extack message? SELECTABLE ends up here=
=0A=
> with a bare -EINVAL. The end of the function skips the generic "Failed=0A=
> to set INTSYNC source state" message for -EINVAL, so user space gets no=
=0A=
> explanation. The destination pin's CONNECTED refusal does set one=0A=
> ("Device selects its reference by priority; use selectable").=0A=
=0A=
Agreed. In v17 the default case sets an extack message.=0A=
=0A=
> > +	if (sitdev->intsync_src =3D=3D sitdpll->id)=0A=
> > +		*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
> > +	else=0A=
> > +		sit9531x_dpll_selection_state_get(sitdev, sitdpll,=0A=
> > +						  SIT9531X_INTSYNC_PIN_ID,=0A=
> > +						  state);=0A=
>=0A=
> [Severity: Low]=0A=
> The pin-state contract comment doesn't cover this case. It says the=0A=
> INTSYNC destination is "SELECTABLE while listed in this PLL's priority=0A=
> table and DISCONNECTED otherwise".=0A=
>=0A=
> Here, and in sit9531x_dpll_pin_snapshot(), the pin is forced to=0A=
> DISCONNECTED whenever intsync_src matches this PLL. That includes=0A=
> partial records and owners detected at probe or resume.=0A=
>=0A=
> A profile can list INTSYNC in the source PLL's own table.=0A=
> sit9531x_dpll_intsync_selected() only refuses that combination for the=0A=
> driver's own connect requests. In that case=0A=
> sit9531x_dpll_input_pin_prio_get() still returns the live slot, so the=0A=
> pin shows DISCONNECTED with a valid priority. Could the contract=0A=
> comment and the reported state be made to agree?=0A=
=0A=
Agreed. The v17 contract says the destination is DISCONNECTED on the PLL=0A=
recorded as the source, whole or partial.=0A=
