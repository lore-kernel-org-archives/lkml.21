Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=oFxPP+Gbiw6UFVE/S0+abqfbljbU8kAFyOYv6TCNEzs2DX4yhlnEdh7+Fgxg4cVq6DS4
	 79iG0iHfIky+H/P1CpXpzaHox82xvdzGsTblUncaKAvopqVtZDWXJTGutyRYBBt7hu+KQ
	 AaYd9afb/I6oxv/T07Yjs/SzeG6rW587AUjY0SF6/pHnz5fbfmJr1K4TovjQDNBkTnvcL
	 SAxKdmA/mgSSz0wJslyDHUHsmFItbxsgWQsoWTT+eLMahZzf5dG3rxQFj4xHCYSWlC5Vb
	 RjkTKYOPr5meSLIAwlosBuu7bYLco4xZ0r2E9bn25o6l+OLw1l/15mNgavUBeuX0FVQ==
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
	bh=0rYo9B4M2PUvIA3o7rMdmxji9/rfaAi04wL76aapl14=;
	b=nIeM2Swbe0LuKZfUn6QCosUEUG1vA3ya2AB4tVP1Cz8dLqgQbtqw8RtLO7pA9XApTONJ
	 EOLreOem152xlHo+G3oiQ+qXY8QaQuRKSuLVBvsbKo/NslBjdrump8zufNXaqLK8JyG+h
	 nXJNmeaIRkZ/ucbSijd+LNVi6KU65k8EyeKKtE281m1DOOxIeNMqD+uXu7eNgzfqcn8b1
	 eqRZO7UUNoIbnZ30y67eFddowkBtKNAI4aVut92ODzL7QTlIqNWFX7frUyyQvPA+GeegU
	 QZEm6/rReXgEbI6St8TrX4/irnstSj2a0KCTyVpwjwYVNcWGP+E5J2TtxSGiM+MXn2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=GOMbqBL4;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=s2mvA4C0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F284606A69D;
	Tue,  1 Dec 2026 23:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F284606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=GOMbqBL4;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=s2mvA4C0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=0rYo9B4M2PUvIA3o7rMdmxji9/rfaAi04wL76aapl14=;
 b=GOMbqBL4JLC9ItZDR0otvgdBvaqPiQMZ7bfVoo/MoGev1qL2L6QzfjaHwOshBA6KKeBsFvkKBJ2OatO9q8fXgwOzO1JxpejLoztS0O79R4C6iKcot94VwfC3Gxg3vQDktJrNwEC1dUJwuWNsrXO6DDGRGs43SopDuZZVh8kg0wMtqQNWYl2dwQ21FIu+8L5vkoyXs06V1imoflk2AsmKnisPEQy5xfupdCYEcK2vgVZ2O1l6NDETuLW/zmax4wN4FeXrRrMPKWH2WWhGUmJH0E3s+UMvrpSkR1PAOBlXItRRDh+AFGaaF4CvHR04gxJ4PMWaS+gPdHLFgbGqvlkmcg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 7F574300073;
	Tue,  1 Dec 2026 23:51:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kFNUpz0hqv/VqBUTTgVDChvG2qrbULyMkos5oMuT60NKeKHlLcNexqm1Ks4NoBid6Ua+Wmb0EJHrl+ytBoJjuLMqfpaj1jlxUn8Ak4kSv1lcGV1u3WQYFC2IS90AC4dNgrr4qP0x5fiYfVRqMFWiNEhdmN0zXJ/2AqmcMkuaT9gx8AIFom/8b0XpuRGI4Xtzcg3fdtXZ9dERBVsu5w6rNQinIb0PFC2RNS1kY4LvAyca+RI393OkX9xVH0KMBn9qLbsAFhk3GW3szCmZ7S0tHTYeENihxMQ3x9IZCnrh9zCTz533m6M4iuhMW6vk2J2l+z8BgI1Zc8nUFNSmnAwdRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0rYo9B4M2PUvIA3o7rMdmxji9/rfaAi04wL76aapl14=;
 b=TXGDFNpV3OB/mnRvG8JBtAvRiWpggocJXUsa0CG68jymEIpEq1Apy6qYUBfWOYljgYaQFuiy1A02i6KZKmFMis5C4TdoHquI2Yb7gQlrYQSBy2EL2ykXxaNiP60powix9kcnad6uRhphd4HNG3P4dhpn4h0wezqeEXVvIzOenlPJIDiNXq++2VJE90pMK/UjfOppDQLe/iyXV+/SHcLzsY4aVz6+0+xFNtbTnJmAk+Cfw5OAMHfLLx9732Q4L+FQHJib4qHJ1cZoDcqfHNdlcU4dpXtDd8hTBSkzoSHIsTeuGcTHHGjiesr3ZFl1wooNYRcAUpd63lpsze7yX3IJtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0rYo9B4M2PUvIA3o7rMdmxji9/rfaAi04wL76aapl14=;
 b=s2mvA4C0dcz+Cq6DBqE0BaKEQ6pMbNw28z8THpB+qq2arploovzdIb+SLr5pMZ4x8w75fhfgnwVRhMHxeg3oXb2J0Tn0KMVXp7yEYoBWkOtBfIi54R+LkJYW20KZNT17+DAY+Dsvs8dkOZDXblNxzXbF8RRNfN3Ra2vEVh4lcbiJk+g9IYTWF+duYo4HMXEr5hSzrydmmC92q+ZsNhVeZ0ocEjhigNW7sffu/WvbTqpUGc+GuBUw+xuwYR3ju8wZiSGOszljllIc9Ld2LKeSWncF5s1Vy3Sha1mebcVMXyeAtxJL58qK5LzXWdCLk5bA5YQrx+UERHZ9AMeDyguYfA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:40 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:40 +0000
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
Subject: Re: [PATCH net-next v16 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
Thread-Topic: [PATCH net-next v16 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Thread-Index: AQHdeHlpY/LoPYSTQEWWNa4YvbeJZLc8Z+YAgAyE6AA=
Date: Tue, 1 Dec 2026 23:51:38 +0000
Message-ID: <20261201235136.95422-2-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-4-arouhi@sitime.com>
 <179548083810.3135.6950210693310283023@kernel.org>
In-Reply-To: <179548083810.3135.6950210693310283023@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 20a9bea3-f48a-4865-2c94-08df50060bc6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|261009221727099003|10067099003|56012099006|261009221227099003|261021121427099003|261009223327099003|261009223027099003|261009220027099003|261102123227099003|261026121527099003|18002099003|22082099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 9oeB11+JSFNFzKSHWiv3e1X6DxGWJolwyGciKVd7pODQzfHyfL0D6xgjvYonfQ2MpDE2OEzju/ItVPW5u+85H2kDfOr6U/QRx/DqI3qu7UpUPvJywjXfe3jEQjT6auTraFM7xUja5t35szI4UVkgajvovoEvwfhvv3WNnaUL7G59NGb/bCE9s0BBWnHN84yJHT0HoZzb/8aeMAOcW7D7Kx9qELLs2SPQFN5pc0euRMHHPhGI1YjLlvG7W2cS1enwEHR6QkPOxKoBgycrD8fvrHSA8l3zSbNj3+s3Rc9ivKAXneYp33Z2hVotCsq6HgoaqgM/oHXXzgq65Yk2jlc8eQKTS//q+4NhUE779DBDfcf4UAvorTniDtFRZvF6ydBuGctzd6loDUmIc+y1v8SFlDYOAizgy9PL4oOocBNQdwf7xC0j5QHldJ4wE5Jh1Caiz75L+1ku4uqHHTIvDLaFTdO/e6D5is7eif7Lb9lOb5LZasyQkzAae+1yhYgeHiN4Wbm7Femed5BuFIM1BLg8CMXR/nR/IYd2nZclxUs3v0wpFLLIe3Yo9g1ZzXkNeqBt2GFi0AE4hXfXyI7DROO9ou0PQZrpaPLwr7WoqC8mrhQU5bawHD/+jSpL5wTANeP+sq30dyzSV1uFDVKeXrWAoMclaUlgA1sWJpCXOl9x/XudwOLdXoX5pXdPyJjT3O1rl8h24/FSTiyH4XlZZbXH9D3tuiDYZ5xHgQ4d2FexY64=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(261009221727099003)(10067099003)(56012099006)(261009221227099003)(261021121427099003)(261009223327099003)(261009223027099003)(261009220027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?pqtVb6bLOwSQi+mVnxV8HMnNdtfPv/YQlUoQOViL19izcvxX7ysFCPrPvd?=
 =?iso-8859-1?Q?T4irzlIg3Ao94Zf1Zq4r88OZKIn1jYNojPbikLzY6KHo6yKPjmusi3RUYm?=
 =?iso-8859-1?Q?Q/Ow9KRILWrSPsC+7LB/Geg5sOUFN/mm5khHUkI1Nb/2QJB0gMz47xBKn5?=
 =?iso-8859-1?Q?E4jB6SremwL9nqQMW7WjvHR8T2RJiNa+RC5ha+OHNAritozQ90Io5lr/1w?=
 =?iso-8859-1?Q?Ybal3z5CrqZ8r1oOaoG2alkoA1PCC/SRlHkGC948M9MIi18D58h07S6UWZ?=
 =?iso-8859-1?Q?fp3yHgD4CA9SDfOS7JR2ixnLQGB8ob0h06mTpMG3PZkdEdIw+cvq/wdhpn?=
 =?iso-8859-1?Q?ZsXXEGTknj19eXrRnjQ4iUrUr0uQmI27II4SXofMkIO0izH1ky3a0yjQgC?=
 =?iso-8859-1?Q?rok+LMzorJf8apx1fhAKj52X0RZr32es8gSJgt9TWvsagUmdfwUJGtQVEq?=
 =?iso-8859-1?Q?AZeg7qRc6D1uAkzpesOJ2mwPhgewSYgm7XxARWo1c/UZz1yYqmBM4BmYRe?=
 =?iso-8859-1?Q?nsJmfaJJs6W4JWyu7PxHfyYtZIiY7g27pS1xEb86FVdMZWepfyv+vonuyq?=
 =?iso-8859-1?Q?ImF4973OiNPp9b47cJWNvT0/k1pVziltOD87x4BzUhKjAEMFLiGdet9ggg?=
 =?iso-8859-1?Q?6eO1mB2bGM5G18blIMR1AfG7ud/qEuaSjLv+r0E9Y+mm2gt8FPnHIIQB1a?=
 =?iso-8859-1?Q?n8Olzul5V5MWcNW82AzTBBaVvlRBGZMvOWzVmRPNryPksHR1jy0CqB7MXt?=
 =?iso-8859-1?Q?t5EpV2i5IzjXPEJxINJP0h/ZX4W0f2j8w+/lnJjkbhTu90xdXWTigI+qPt?=
 =?iso-8859-1?Q?3mZZV6bUDJTZDaJ0//oqcjovPKVRkNqeAxcl95GrkfX4TxS1cD9lq8lDd3?=
 =?iso-8859-1?Q?yb9BrjcEY/h13hCNahYFIfW2RqTau4/dT5UJ+Z5V23NI/S2Jg7kScXWbJb?=
 =?iso-8859-1?Q?XU9zzkuS8S/OqgBZCQ65fpSf851t3fPq26e9SZx3OjdXZA+Xv6b2CiuSNn?=
 =?iso-8859-1?Q?ItUVq1ScIqjESX2acfGaCOPBwjwdV0l//5uHO/0Ev+1FgLjZypsdMSVtXU?=
 =?iso-8859-1?Q?/IAu7TZ/X1AWO/OCcGlGqGokrPgdzeZ0HViIKLMpEKUwREGblfwUkVIkJA?=
 =?iso-8859-1?Q?DIop7BEI5kIBzkg9HdT/JE7KGISwzGsz+xmVsSb38XmOcmEPGr5K4hYwLl?=
 =?iso-8859-1?Q?8NYIhoy8h0zC/FQ9wb0XDvcWoYIPPNiMzdtRqtu8sAXo/vQbbgz24VkeGV?=
 =?iso-8859-1?Q?/G806sKCvKXXlPzG7RUGpiw1U1cYSSG9U2+/VpHtIFD1q8tQkQX5SU5+gA?=
 =?iso-8859-1?Q?9jurQlOlhOELe4aSdD3iKmV1vCuBBgZ70NezqPz5LYPzbX1n4RddtcLXDY?=
 =?iso-8859-1?Q?2XdTSb5PkNx6iJVXOI1GA4cqJU2b37D1dH+6USpTFqV6ViECSQr6GDsOI4?=
 =?iso-8859-1?Q?7Qdotyvx7kOR3hfRh5fTGsEsty8jzvNC4Sy8Z+m4nAwwyrpkp0/M+9+SNi?=
 =?iso-8859-1?Q?L4BoIhHnMNMnvhHuxHb0ExFsued/OAylr1YdT5JQkP2td6QuhgtQ7asJRU?=
 =?iso-8859-1?Q?s+rEy5+yHb5+1J6Dzs+ONzmQNu5wn10PPg7jtjGIMbuYxaPmj+D4cjmZ7/?=
 =?iso-8859-1?Q?EN/aoluh1lfjdHzHkE3O7KdEDJYUlPUYKD1pdUh2l/FYxgE4Orddq55sx3?=
 =?iso-8859-1?Q?G2Tylxn6iY7tswvgAfjnQ6YISN5cIYEK/eIJyLAOP9i/YiS/hv5riUo/+c?=
 =?iso-8859-1?Q?iZyHsCmMm+8VC0B6KwejsHcsOHAJGgNKE7/DtfyhlIeZPY?=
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
	jvqJCFbGH0x5sFdynPvOwT0VjddRcSgB23Bq8tI0CabkVQxD5L3BFwcC3d37nIsSEbN2c1Pap7Xbdh+wYzK5gEVvxNGiPQoQce7j6ae/mYRuwZ/EumM+78F3t4BP7L9quyHIb3SZiDn+4kSt2ZVGmoGBF3VmaBeceAiB7j3S4voukIYzM5bXft8+F3/9aRhMQXrBz+a6OxEPrxMVqm1ewCnlcKvbiGYMIrpyw5aOj1H/q72IlwsRNcBaWWC/hDotSZqqLezhw2RLiNlSWgjjYyn+gzEo5KDZTnK2U+3EYTuEcJoOnz/ZqSGGj/u166VUNd+B/pCJPDfrqWL9QfqDiA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20a9bea3-f48a-4865-2c94-08df50060bc6
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:38.8671
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hSou/TDPANeBuP3r9Mt3EoWN6XMexGPX/n1bZckZCs63HErAdpgyQYuit0pJcp70M8Ufnf8C/8+Mpi28GAc5Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169116-EDQlFzjrmj6j
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169116;EDQlFzjrmj6j;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:38 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +            maxItems: 1=0A=
> > +            description:=0A=
> > +              The rate wired to the input, in Hz, as a single entry.  =
An=0A=
> > +              input runs at the rate the board feeds it and has no=0A=
> > +              frequency to select, so that entry is what the pin repor=
ts=0A=
> > +              as its frequency.=0A=
>=0A=
> [Severity: Low]=0A=
> Should this binding state the cell width of supported-frequencies-hz?=0A=
>=0A=
> The shared definition in dpll-pin.yaml has no type:=0A=
>=0A=
>   supported-frequencies-hz:=0A=
>     description: List of supported frequencies for this pin, expressed in=
 Hz.=0A=
>=0A=
> The only other binding that uses it, microchip,zl30731.yaml, writes it=0A=
> as 64-bit:=0A=
>=0A=
>     supported-frequencies-hz =3D /bits/ 64 <1>;=0A=
>=0A=
> zl3073x_pin_props_get() in drivers/dpll/zl3073x/prop.c reads it with=0A=
> fwnode_property_count_u64().=0A=
>=0A=
> The example in this binding uses 32-bit cells. The sit9531x driver added=
=0A=
> later in this series reads the property with fwnode_property_count_u32()=
=0A=
> and fwnode_property_read_u32_array().=0A=
>=0A=
> A DTB does not record cell width. So a sitime node written the zl30731=0A=
> way, for example:=0A=
>=0A=
>     supported-frequencies-hz =3D /bits/ 64 <10000000>;=0A=
>=0A=
> would be read by the sit9531x driver as two u32 entries, [0, 10000000].=
=0A=
>=0A=
> For an input pin, the driver takes the pin rate from freqs[0], so the=0A=
> pin would report 0 Hz. For an output pin, an extra 0 Hz entry would be=0A=
> advertised. Output pins have no maxItems limit, so validation would not=
=0A=
> catch that case.=0A=
>=0A=
> Could the encoding be stated here, for example with a uint32-array $ref=
=0A=
> or a note in the per-pin description? Or could the type be fixed once in=
=0A=
> dpll-pin.yaml, so the two DPLL bindings don't use different encodings=0A=
> without saying so?=0A=
=0A=
Yes. In v17 the description says each rate is one 32-bit cell, the=0A=
convention for -hz properties, and patch 5 refuses a 0 Hz entry, which=0A=
is what a rate written in 64-bit cells gives.=0A=
