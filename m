Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=IlJqgIkbt3zD0btx2VlqjRCYlA25E9DAkS/cX2XfUKwBuF7Uk6qGGsuaAxP0HPz5PX2h
	 nB2iH6breb+w8ldQmp9DDyzDcMd/TSlryAzCxfGRPb/jFCFdA1E30fhL5hmCZ4SrevEn0
	 rHZ+dCL8eStdwiiBCFltnvKUa8TSkByHLG+mdYG5mFe76skX8k5n/59tPbNQy98LJtm4r
	 aUMgT7UBM30xW2b2MZHf9z07iu2Kt0WfBhn5WzcwDMQ0g9GI/QyWDzU2kUR1Db5c/W5Cj
	 YglHfA4arH9EpfBL9qW2FkwUfHZiWuJHfdE6YobVpbFREOgqP2vDKyO2YOgdag8kECw==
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
	bh=u6nQtK/oef/K3W24APOXovkewuMNYGp5n6c5CZcpF2E=;
	b=0yRat1LaEDOQ6m/3xDIk+voHuYe5UN0WGnuhU3A2WVWjHFBJ4AzVt3TwfqKPpcFkw8eJ
	 hDXM/lPhIO7xFJUOBEhdRIrbkEyXgGN2sI/pcuMkFxp/Np/V2XJbK9KC5s1IbM4bcDN5R
	 5IFq7CsEIfDz0XqHkH7YvA6g0nYYJFvyynA3P0KwmWoN1Ie4RhIg7VNCZgpN/RsyB0UBR
	 2Lp1NvkwD0CH1/gtf2f/NsAG5jdBpDKJEAosOu+YyqaxSdYtfWIo1h9QSernda9v3HFQB
	 SWnZxl1JouIm3RL5u3LR27VO+eF33MGCQmdgcQ/Ja6dEsAAsbHaRPtbtRvrjzY/pntg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=S309EFnv;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=tJpWawGJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E809606A69C;
	Tue,  1 Dec 2026 23:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E809606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=S309EFnv;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=tJpWawGJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=u6nQtK/oef/K3W24APOXovkewuMNYGp5n6c5CZcpF2E=;
 b=S309EFnvEnn+RcQrywRDfXHBD59nROPj5IsrDIzqzRTAe22/7kCFlm6omv2RB+ujIXNOft8ro4HRUocY9SMhCIaTn1gw0u5NVMFFrXSZkgrAbRiaddm+SyDNW/jUDlfkkbk6ehJdI5uyYAgcai+vgGXtzurm3mk/WZ7gMrioZfLUjkRivCv/guF2R90KgGM9uhEZv3co2L00k5uhNrHsTK0GAZxcu6d2CGzbhNFK9Zx9MtHQhWmexi0EqVxFBTbbXCJW0HRzFIm9FFKRXEMDsZRaa98UM44R0YyUTqnm848AZB+NxPeSoyA4mFXBPx0KNStS7UsqsY5chccROzsi+w==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 8E31F30006F;
	Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XhyAz36gJdx6bY733FPQMU4aAzUrp/xJ3sAsAgEwW+Tp841FTo95/j8rkfCS/VZl7ZaHw64H/GYluxoscb3mtalyhdBkS2v5GN682p43Re8mCIDgkloZ9Xn7pcBO01ida4sEYaarDYw9pnr+bBukNrOyL4dU27B33kg+wW500EnT94T2rCSJIZXeATMVyXD6/yPLfzSlSg9JuEGOCZA8Oql9HD9FqtTMOCx4IoA7+RxkRX7sozHW4VidQWLTneJdGgrEPNoUeR8u9xrWP3q3Y9h7Ogkr51g4xFdnXIwh5VVklJFNYZcBgIY8DT3MvCir/FfUqzhTsOvRlaHUYXzFXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6nQtK/oef/K3W24APOXovkewuMNYGp5n6c5CZcpF2E=;
 b=inNjeLQR1IFeiC7HopuKEM7foGqN+tBilRsDhHGgn2rBkck5FCrTySIJukie8gcUwpj+RkGBTjlHB+P7R5h55q/lgZbfALXLsAWHRNq89kY3lYP3HyTyZX6UXqu9eovSFI30PSO/MTavP+Boyz/8VZ5ug8NkVlDdGQAL5WHNtKGwmO0Eaq6RV0+iqICuAxDjVXvz3dYw7vpSDvz/dIcK3hPsnZF8UXfZtXJfF/9fgm8A9q+ThLF1vaS5psLTbzp32kIEtEjPv3s8HA8MGBTiHXVQ3vXdaSI+bDwQv18g1CJm0e3MWX51vFBKGMKfxg8SJt5FljLVFH6kG+D9y3UKkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u6nQtK/oef/K3W24APOXovkewuMNYGp5n6c5CZcpF2E=;
 b=tJpWawGJZZLWZrQDycLgAuBsuA9b2HTBxkgT3Y2UZFk6ceMbl5k59KZ/nxJ7anpGBuQ4d1qDbpmXhSMYuqTlHRPyXVTpFwhqQ/Uir/rZFqDn0qwtdBU1TzXaDc5Sp1weUUeUg+094Sg7zViWfnKaYOc8NKz4a8qe0kttEAr2ylJBB3Eb7DcAVWmOQM/0gfeYzklud3A6aOmYOoJwzkncwtTiO4FsfpcefxlxwcG764azN19MhJpHNpqPVz86GfWVXZErxx51jefCYDzISOrPQhBYxs4TwrSMAw0ATCX5+ZkRaep58v6/O1VAapsKWYFlVfBJEBXAtSCHbIAtqTpbVg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:41 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:41 +0000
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
Subject: Re: [PATCH net-next v16 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
Thread-Topic: [PATCH net-next v16 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
Thread-Index: AQHdeHlqdsP0RAi1bUqMZSJ2TRgoZw==
Date: Tue, 1 Dec 2026 23:51:39 +0000
Message-ID: <20261201235136.95422-4-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-6-arouhi@sitime.com>
 <179548083991.3135.257746872384905150@kernel.org>
In-Reply-To: <179548083991.3135.257746872384905150@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 4c424856-80a9-44df-1022-08df50060c4b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|261009221727099003|10067099003|260925021311599003|260925022911599003|260925021911599003|56012099006|5023799004|261022075727099003|261009221227099003|261021121427099003|261009223327099003|261009223027099003|261009220027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 ReCim5sjheW6w4ySgXyJm7RSSFHgL5kf1fGsQwFzlC7F3dqEZrFtXuRw8SU//d5EpVAUQLmqJWvHN1TGbl4sep7+MA6mTsDYlbgqiUH8gvmnmajzGF50skkbN/gcBMV1a+1/ICUbZ2B0r5CrJ86gBjFZLpgQzsbgGLvMfZvt5kGUPncbH8BfSgnqAvoFFt+0eTLGWh2LmyDCW2JA2HRHIwg+w7L4z7wj2YarOgL2NVTP72KFl+PD7k1eat553VwkqlGgWfpPwh530HEuZ9t2x1AAxFjXlDnOeVNdedrZJhIo6Lol5JhW7geOdxd0yiKSLdfl/FS452gLBJA50tDdOvRAddwmYTBrjNt/YxR5xLxEdmE+Pe6Pf3lZ8yh3YRAGS3wPMMDKyInTiQaWJlc23GXMwU2yA2h0dJMvhMdFP2Hc5/AZkGxCjLABICtX53OJwEv2Z8qbm+H5fc1HlWgY7ZLdqOMGzW9FfT3iIkU2f4PrKIEpB9L7NUgi+RI0aXS7xGePoPoH/AdKFHwxxRuzfaVdtyB2q1lyJD+fRkUEz7CrAl7xfwDBmqAKG4N3d2fOWimHn3sLSKm776Qwdz4M37AUQLiyPRiWEYGR9QC6oSuX0r3gHMeebpGyiIbLDge/k5Rp7KaJJalyuWU3QpIpSjYWA0FXMkHFeAjogiIwhh6lUQYpgCN0xLrOkyntO+z75J/1mt3PxStKMOjjzhOT6Q==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(261009221727099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(5023799004)(261022075727099003)(261009221227099003)(261021121427099003)(261009223327099003)(261009223027099003)(261009220027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?kKv47l04SOOB+9uxYW8pmkYm9oIv6U/DedOUNMybGZ2ym01skJrtiWVL8k?=
 =?iso-8859-1?Q?dhJxRi6LbmOUsz0OYcnVAIe5vUT+LTrJPb90xKgxJcLCs5gpTqXGXoj16y?=
 =?iso-8859-1?Q?7MCnkY0rj45j32EdrEVnveB9/lkbvZD9BWt/KceThOF4wwBs6UqfAdfAci?=
 =?iso-8859-1?Q?7o7BxpUK8NbgyWAeRfHPdguGvrDfyYwOLA85BCo6QCbAj+SVRxLmt7FRKS?=
 =?iso-8859-1?Q?NLQLyvC+/u0PTeK0YAWKMc+A4o32oazLvFX4XiA34VKX3U2XP85woV5Wm2?=
 =?iso-8859-1?Q?JVLn2pc0uuvmnKmisKDpIlWTPNPK2pcsfulcBKvEbm2VMYV1pWtK9t5T3u?=
 =?iso-8859-1?Q?xJNsRkvM69pQgADimOguY4OTRl+hLoWsyAjDzlg4MZCybFo/LQMcG85U5F?=
 =?iso-8859-1?Q?TZT4mw0I/KIGmF5J/cBQo1GgBNlojWSEZQ1I7KM++HfZxsCD3SY/8n4naz?=
 =?iso-8859-1?Q?Sx4CnHJAUr4glpRBTR54ipEqNyuAbhM1r75IF50iNElytTnrD8ueLomOSM?=
 =?iso-8859-1?Q?kAI7NhSWGxFj7+wfUOf4rtDqHlBSpi7VNI5rJQT6DPqjmwohlQAogSTms7?=
 =?iso-8859-1?Q?nK81Su+iQTbO3ZhqYqOW5BX65qgkv1cIFli8C7EtWdVMEjpHHFhnqRzuo4?=
 =?iso-8859-1?Q?nvA1HpPf8rVDl3VXogWDHZ36XCRlUvfMS/7ck3JQ2a7B+1K8mTKMP+Wf7j?=
 =?iso-8859-1?Q?8jnmh1+Kmb4VjD8xFGaJh29RduZNuc+HuuzwuuBNwh8he0RJ8z7t+SBviy?=
 =?iso-8859-1?Q?QZZAxQ+vhxz5hTIGJEMGxUBlqiFdG0ZIlf4OuXlFMkKe9ZCRzBnMMIqsM5?=
 =?iso-8859-1?Q?i2ugE182X8iVDfKwpV/h8vZr/XqPquV92QWUJKgirATInhJEBlvZtrNyH2?=
 =?iso-8859-1?Q?+9oCfUQeaiEub5+VQwph/epsYBn58aIYkUIayLib4dBn1RGGbe7uTFJxoZ?=
 =?iso-8859-1?Q?g+94aCq6OK+oxvaKRntCyOLI2n5992DAn+h5+7by/A3y95tH+EaplA4nDe?=
 =?iso-8859-1?Q?H9MVZaX8WYD2OgZn50eNxuU+9gB7f6W8DDXDHB9Tv/ikNNzHCAGA598/kf?=
 =?iso-8859-1?Q?KvemShVb1rvz1hrGpcKDY+zIFdBO19vKJm0OQSuJ23LsxHtETCuAreSzqG?=
 =?iso-8859-1?Q?odA0iI37zyUadxiumYlA5B6cRn2IHufstbaDlas1YDDaIkodNy/mM/fO4K?=
 =?iso-8859-1?Q?ZH9Bo1aS5RhQqo9uywI5rH8bZBuPKMgsqh5CUa54+zOf9GgO6oqbgQPJwb?=
 =?iso-8859-1?Q?281K3izTsaGxUMz3eTE+FG+3zSHw3o3hHkMnKWOCm4JT9C/DyTNv5FaFZv?=
 =?iso-8859-1?Q?aq6qG99leLcFRfKH9XIuVXRkvz5vaJORrDbfzYCnakfqB+L09foOyLrFUQ?=
 =?iso-8859-1?Q?xs9OXWgvJrJb8us7lBbDYTXmeymDz0slpPT82BcOo9EKd2lT6K8PrAM/dk?=
 =?iso-8859-1?Q?tfvewC5Bvk3s2xJt3hS/KJyMiEZXm1bOXq78vCV2qUDn3FPHsN2Enx4D6/?=
 =?iso-8859-1?Q?5GXdN3hw03yteo7X/HcZEKjIjyXq9fba4ogyNlKdVKpWISjnB/wKUCvuFh?=
 =?iso-8859-1?Q?oN9Uwj4PNgjs2RfhEmTonse623cmgPz68xWqqVztZn1TH/GBv2U9qwzxwc?=
 =?iso-8859-1?Q?q+2sH80mB3bv2csMF9wmggZHcQzVEXlFi6clPC1wXilbfQEx1WcrM7xOub?=
 =?iso-8859-1?Q?z0dLMX5pnKUv9SRg+FIArpHuSFwz98rTOOeKft6f4Qb4vs0EK6ajTkNL2c?=
 =?iso-8859-1?Q?FbEsj1+qTUllMSR0Ykj8y3KsMzeRnMw2mo59R3pEJWKa/3?=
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
	NR0fY+Tv6MAlvQYxFb7qQHrY9hyPbUYdena3/O6Nz4MEtBElNECEo/YobpFelfrJ5snaAUe65XdsTgtkKanb7RDrXtrzSOcg0WLw7t/IYoDA7pEhqZNsyqZCntfc2tLq490/COMjswT6asV1gUIWFiLxKTxW6IP24opxGDbunw8lK7eRjrA4jdOZnXjVh2KDnWUlYWzeMgt9QbY/GGvRF/dTIFeynYAWkj3HirLbECksrtWjEvg2Jvi/7bWR9yUiykGuapTt2kc/uy5Q6trVsTQ91VTb4FNT/yjynkH60+owZ95qW3B995N6ooTB9CRTTjz3bTe++wlAyOY0RrzEfg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c424856-80a9-44df-1022-08df50060c4b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:39.8079
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iJKLECxgLByWDyjgJhBPCeRJEfS8rp/jQdEiXsQzowmg+f8wDa+M1JW4b/TPhTM1/63nLWlhloKuxiBV1oA1hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169115-rpcLH3ZfIciq
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169115;rpcLH3ZfIciq;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:39 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > + *   probe=0A=
> > + */=0A=
> > +struct sit9531x_ref {=0A=
> > +	u64		freq;=0A=
> > +	enum sit9531x_signal_mode	sig_mode;=0A=
> > +};=0A=
>=0A=
> [Severity: Low]=0A=
> This isn't a bug, but is this kernel-doc accurate at this point in the=0A=
> series?=0A=
>=0A=
> Nothing in this commit writes ref[].sig_mode, so it stays at=0A=
> SIT9531X_MODE_SE from the zeroed allocation. That means the differential=
=0A=
> branch in sit9531x_input_pin_label() can't run yet:=0A=
>=0A=
>     if (sitdev->ref[id].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
>         snprintf(props->package_label,=0A=
>                  sizeof(props->package_label), "IN%u", pair);=0A=
>=0A=
> The binding's pin numbering text ("A pair the loaded configuration runs=
=0A=
> differential is one input, described at 2k") also has no effect until=0A=
> then.=0A=
>=0A=
> A later patch in the series fixes this. In "dpll: sit9531x: register=0A=
> DPLL devices and pins", sit9531x_input_mode_fetch() reads=0A=
> CLKINx_INPUT_MODE for every pair at probe and sets both lanes:=0A=
>=0A=
>     sitdev->ref[pair * 2].sig_mode =3D sig_mode;=0A=
>     sitdev->ref[pair * 2 + 1].sig_mode =3D sig_mode;=0A=
>=0A=
> So the per-lane ref[id] lookup here gets the right value. Also, nothing=
=0A=
> calls sit9531x_pin_props_get() at this commit, so no wrong label can be=
=0A=
> registered in the meantime.=0A=
>=0A=
> Would it be clearer to add this kernel-doc text in the same patch as=0A=
> sit9531x_input_mode_fetch()?=0A=
=0A=
Agreed. In v17 the kernel-doc at this patch says only "signal mode of=0A=
the input pair"; the probe-time read and its description come with patch=0A=
6.=0A=
=0A=
> > +	if (!num_freqs && dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT) {=0A=
> > +		ranges[j].min =3D 1;=0A=
> > +		ranges[j].max =3D 1000000000ULL; /* 1 GHz */=0A=
> > +		j++;=0A=
>=0A=
> [Severity: Low]=0A=
> Where does the 1 GHz upper bound in sit9531x_pin_props_get() come from?=
=0A=
> It isn't derived from the part's limits, and it doesn't match the=0A=
> setter added later in the series.=0A=
>=0A=
> In "dpll: sit9531x: add support to get and set frequency on pins",=0A=
> sit9531x_output_freq_set() accepts any exact Fvco/N up to U32_MAX:=0A=
>=0A=
>     if (frequency > U32_MAX)=0A=
>         return -EINVAL;=0A=
>     ...=0A=
>     if (divo > SIT9531X_DIVO_MAX)=0A=
>         return -EINVAL;=0A=
>=0A=
> Fvco is at least 4.9152 GHz, so dividers from 2 to 7 give about 1.1 to=0A=
> 3.9 GHz across the VCO bands. However, dpll_pin_freq_set() in=0A=
> drivers/dpll/dpll_netlink.c checks the advertised ranges before it calls=
=0A=
> the driver:=0A=
>=0A=
>     if (!dpll_pin_is_freq_supported(pin, freq)) {=0A=
>         NL_SET_ERR_MSG_ATTR(extack, a, "frequency is not supported by the=
 device");=0A=
>         return -EINVAL;=0A=
>     }=0A=
>=0A=
> On a board with no supported-frequencies-hz in DT, can a DPLL_CMD_PIN_SET=
=0A=
> above 1 GHz ever reach sit9531x_output_freq_set()? It looks like the=0A=
> core would always return -EINVAL for those divider values. The uAPI=0A=
> would then report a ceiling that doesn't come from the hardware. I=0A=
> couldn't confirm from the tree whether the output buffers can actually=0A=
> drive more than 1 GHz.=0A=
>=0A=
> The 1 Hz lower bound is fine. SIT9531X_DIVO_MAX is GENMASK_ULL(33, 0),=0A=
> so 1 Hz is an exact Fvco/N.=0A=
>=0A=
> Also, the comment says "as the setter checks Fvco/N", but that setter=0A=
> only arrives in the later commit mentioned above.=0A=
>=0A=
> Could the upper bound come from the VCO and divider limits, or from a=0A=
> documented output maximum, so the advertised range and the setter=0A=
> agree?=0A=
=0A=
It had no source. In v17 an output without supported-frequencies-hz=0A=
advertises the datasheet rates, 1 Hz to 800 MHz and 61.44 MHz times 15,=0A=
20, 24, 30, 32, 40 and 48, and the setter in patch 9 accepts up to=0A=
2949.12 MHz.=0A=
