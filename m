Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634781;
	b=eC6Q4enZ5StDr3yg3CyzurCblnpRjCq6eS8fRigESNrDcKvo2pf5EtDoHFtm1z558rTT
	 GwahveNdAy2TmbEJqcc/CcKSa9wb3PIObjBA5wKDKxEYpCqLvxqMvnbAon60gEj5igrIN
	 xrfoE+JqmziO3UOePnlu6OAyz0NybJpMztBXFqeXaHXfXCVIGdfmfeDSlqpPMs+umPNCK
	 HJuSGjpsOgtUfDFLuhkCJBWS25F5eJVzoIw/gHTcWoLZvzEiyplTCUgWIruOZqn+YOJde
	 ud6kKweDK1zfFxwlkdVbQMJEt4KphLc0kxaZmLuEPMopkcDN8PWigzY2uqXKMvgacdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634781;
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
	bh=P7GTbsc2nAK2afCV7y3S9abHW826FKDS4moPwXszCWg=;
	b=XZLkCPyO+gSm/aUz04iV8cHM4PF+UHckqWPpJYWnBHgBX+5o8BL/8QwiMYwcjFkuZ6fg
	 hbngK9It0h1NBrG4MiK+y0E+m9NR5kaBznN9+ZGcrYgCHV5GI7pETtq4eehYoBMkDs5ak
	 B+BHmwNx8H45UBO9dMjuTJ8vJz7hJ2zb6gvPctKjm+b3zRcwV289HVmDxk71DMxlgWdVG
	 RH+xu+lkRFFPpWstE6Ew0Q5tX+ug7PGzAWKRyM7aPMHwXWLL9ULn3HzrL68ESWOJm4kQE
	 +M6on4cUkeTihvDx+jegjbnF7iX8d30sjJ7qEFiK9bMjc0lNYwZnZd+VzoNpEUN6L/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=BRBSECF6;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="gEi/BvRp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89653606A697;
	Fri, 18 Dec 2026 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89653606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=BRBSECF6;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=gEi/BvRp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=P7GTbsc2nAK2afCV7y3S9abHW826FKDS4moPwXszCWg=;
 b=BRBSECF6fyGL/qDfGOrBWJ1vQdsqAeWvboS10EznYvtLe2qASSqhipSMeSIqgiw8y/RhMP2p0XGPyL9wX5MvKSRlnx9IJw/UVu4/+Q+SOvbh3gWP++3BbshlYc5CQW5W21UWhseW69KMXZ1xKsCDTl88+6pbyOMGS3KYFxPwo/oZJHS9k1KiAFLudymYW4X/q/gBNcsyEmqwH9FedzkxAsbwskOBY0tQ4RZRjH0w2v6GM4vQR2Yb1Ev57kXCkassaqzz5mfrt/gjyY5TzSihhAzF6SIFPbeG/xaGzVIzcTCmxs6GGLEEVLfAn/Lad3yDhRt9Y0KRghfc0RQwu1faWg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021123.outbound.protection.outlook.com [40.93.194.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 6B0E79C0090;
	Fri, 18 Dec 2026 22:59:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u/Iga/m1G/7ff9oHG7g4qkA2+i2MQzqUtU09gDJ9WTShKb4uhE7c3zSWlJ9Jnj9kO0yRUjoJo0Oj3vfxw1Hwo0FDwFX76FPfu8P3imeWRxu/qtZnkdiwK5eCg8H+PJyerCJ9xLjuXugVGdIf47pxD1SpBMY8RvQlwkmYXL3Lc+q3iUqHQFjgRcampzAPuXi1PCvycuGeuoa7BBnSuGvODNnc3NNlI6oN8Eo8CIz8VDd7dFua6/agZoJinyY5ur33gSoO+S2lxKKIOFM60ZeRIdXugmjMxgaFsdC+srtfwBG1jL4bX5PW5yrue0syWJwf5MeszeMOmPCnRjRuCZ095g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7GTbsc2nAK2afCV7y3S9abHW826FKDS4moPwXszCWg=;
 b=g9qnUfiB2dlJ6eOLiYJkOI1WZFXOAxodMBXNnUGlKhiVbr7Hd5IZGXPwB9luVIwrjwFUYS1G9yO78JjW94ORp7o/V8MAksPJJcjde5NtR2iZYRoY4UxKCMbw7lFpe1yWcsuwkpUTak6HBxtYqcUsaJlHxF1QWwz87zGtYt4vyOX6eVA4yma9xAjzUayFCFw+Y+v0ovllMnkQ6qxPZhmoxxlamVw63bI5k3o+aM+o/trmLpdvNIHeWGR+yx79IVA/KL76WRAuB3L6Pj7swYTv4t20zh1OLRDVopTtu6t5XaUabYr/WGRywYY/svLS743DiSwEgpoWXe6k+XdC81n9Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7GTbsc2nAK2afCV7y3S9abHW826FKDS4moPwXszCWg=;
 b=gEi/BvRpPYApNPKUMm+dT0eErnUtZRDXWM/4P/tI9xIHdMW0tpiS8M+RwTyFih16GSktxXv3RyDvfrRHPvbL3iEoirwsJh1Rako8ASoOPtMX8dBvUmeVwckyPwtzvZtj1oCatnMnzAzXMO2qCx502iEP+hO6UktVWYtYcHScbrepq3MKLm+0QbcRlLFp3uFkORR3brR97cag/N9ba+aAwUWDTiZIOsZPoejxdI4/1vpKuuxcIZGFrXf7mYSf4FH0H2dI9BWJYiDYorK0HbVasNEcWTMzN9HjUaJhVkP+rr+22X3wSnkzF0YJFSHyT/zR7EFh7oVbmAC/OU+S48zCRQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:30 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:30 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 08/13] dpll: sit9531x: add support to get and set
 priority on input pins
Thread-Topic: [PATCH net-next v19 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdj0NwkzMVBDhYR0Ww6Lj2yGLDbA==
Date: Fri, 18 Dec 2026 22:59:30 +0000
Message-ID: <20261218225925.63198-9-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: a603ba05-775e-4e00-d545-08df5d5a933f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261021133027099003|261021123027099003|261022075727099003|261021135927099003|261022115727099003|261102123227099003|261022105027099003|261026135527099003|261021130227099003|261022113327099003|261009223027099003|261026130827099003|6133799003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 dbWhdJ378nXXwFKe82UGUmi1SNSNk941MLt1Ep3R7CJ1jzo3j98lZDJV5HslovRpFMUliOqBYJFpiqQVncqc2v8Uhkxfl2ACPIwlFBQVq3W+0B5cpOiMvZ2/XznAsRg6bpczu9y1FYdIC0P/9IMAlI/GFfp/OUlF50uXA05EfRuZcmByYgnOd/Zdxdom/EJed7GWs1LB2vXGAs6vpkrf3b7zc9iAWtWiYihpniVem6nCqdu1jZ58aeAwUhDrQlRxrBa1N9DGEg2/dH7aO4LIevPj8f8ZeayqQMDkprhHglxHEaLPnI9JwWSHSlOuZAgx2PFlU1Ux68oMMMgidy6bcd4NjH1PRlhGo8WPCXaqPLHS9istAVr8esjl5sQTU4SANypFy/OhD5oVUTq67EE54Rh8y8l1KY7ZWPCeC3mMwJL/URGo8CcF9ecDm0x9yAnACuORZj8OJgkCAgkC/UkL/JwXwzdoZlry9H2agZDQM75CUHhteARGI/Fdrdx3e9ygGIlaKyezk7kAnag5s4EcglT7u7NEbVZ64nfHGTALGiTSpNMVON+gSqTZoaiY7dVFieVuv1cDhrMm87gcmI8uLPcQdAoDeI4kgwHGsWzFmxWK+mxfR9LR47ojAb2j1GMEDavYIgdmq+ynvTxscZAfMrScEPg80SW8EugUWLtKS+BxrkYEUlDs5HpHAxqUQXDb2vsUYZhEefF3VE1KPHF+fhVasjhf37cOqiACeNpRN1E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021130227099003)(261022113327099003)(261009223027099003)(261026130827099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?rjQwcpzbVYByzNq3ql2Y9BIz1h/VZk8luFy6opNAxFT/2PUM1PD3GaUwg3?=
 =?iso-8859-1?Q?Vxcd7Dyb28wUgMG47PVEeSojPZ7IzlgIT2dQqnlXiITD5JfxFm+14s/fAk?=
 =?iso-8859-1?Q?cl2JyhXlslSqkiVF1atCZx3IB8xLOsS2LaLs3VPnJBqv2t+kdRwfvJPP1O?=
 =?iso-8859-1?Q?rb7I756M7GLjfxrkmJLevuQamoTS/ZZER+/avpIwcrePHt9vOGjxUwFChq?=
 =?iso-8859-1?Q?Csm4gQhyyItxUviPHQQ8tiQcVDaXjs7u2vsgRQ2BNekUKHpDXs2JJX3ur5?=
 =?iso-8859-1?Q?2WUViJJD+ArJHCg8x89eOx4XcRjouLwIFiBLHZkWYsurKM2MmXTwMN4xl2?=
 =?iso-8859-1?Q?44gZJPmRfRYr1C6tezl5iPga5F1NbLmsB0dFRb/k5HJsDWNKnXoWr1kN+4?=
 =?iso-8859-1?Q?qXCMLLFMcAM9WKAER/weBSPIHvuUCWGUikd25MJH+CLHO7nhzxpGlmsZMD?=
 =?iso-8859-1?Q?5ruRUYt1Qj0jgsks7TEXLsyx0sCWXNM0LxGuzMoxufjy6lK49l+02QC9lq?=
 =?iso-8859-1?Q?zFRx6f+ty1GCIhk7py5J9TtH/9KQrg57eJrfI2l3KqPBpZlI249ZcaveYL?=
 =?iso-8859-1?Q?rqquvmsl0B3gtnu7Bf+vJ2vJnekWGCvAbn2xJyIvxIsCKeuXC+8P2ZOIMn?=
 =?iso-8859-1?Q?G+V9DPYqksy9U9RWfksyU47yACHFWNnUddCQKwvrkegRx9RqK4OdZmNgzU?=
 =?iso-8859-1?Q?t30qlrzu2Faa+yFwDe+B6l7LzgQhundG0isTajIhZEWby0dwEKES7LrWT0?=
 =?iso-8859-1?Q?sA3CAe75VAUo+t1V7HGGnFrEbcOdqaDQ5/BFY6tGiGOhFoQOaI8woV5L/Q?=
 =?iso-8859-1?Q?oIRRLAAGzcwecft3hCr/G17BN8rpFV72fCytfySQ6A/f+aMGCCnovOKBBy?=
 =?iso-8859-1?Q?Kh7dF/HPAOeSm575oyXQ9NgW8FPgOGgul9cakoQWmzykdbQq/wBU76TQUV?=
 =?iso-8859-1?Q?rxFS6mgA6XLpdczpPoRTQmtKyLtIGHPXxPLqioue1Yunwf2RDJjMHpn13Z?=
 =?iso-8859-1?Q?Ntt/L2LjT6mX2TPHCvtpg/ycvBZ6OI/6XdUO29tJMagF9xAjiREAwT31zJ?=
 =?iso-8859-1?Q?mDCTessOnlgtGJGsqATpNx3j0XILYX2mrOhC0I3DjN6BQHzpDgQffJWbTr?=
 =?iso-8859-1?Q?6Zp67u/SZqvVCA2cWW1QgObumMOqlap9l0sPPzKxBnI/xn8HH6KqIN1/Zu?=
 =?iso-8859-1?Q?C5W7DXBoqpyECv1yYX5IBJNskJkF9BNlPWRWBQGuNH5vml97FPiB06/NEC?=
 =?iso-8859-1?Q?EKRCs+y7zFQ5qTfYn4zuzZsluP8WU/7s0bQcvrIFOokUMHw5NxmfLLxt6X?=
 =?iso-8859-1?Q?Fe1KE4h4K2uJDSUltV0bn57Wv3nC7dhinjV74CX/57CRdT3c+YMHP7kYc7?=
 =?iso-8859-1?Q?4p07ysvtWaViaU3P/Ngis8yr8GafaoBmS6//GyqaXkiLdZKJRcvRWeuzeR?=
 =?iso-8859-1?Q?hVqPabfaLg92xgrkpcjFvvTip96wG5iPhLEkTM4Y6KICzNHwt3JbnYDjiS?=
 =?iso-8859-1?Q?tJ6dgzdwImstnjFSbgKiWCOLQ/B/oNepYDJ1L2Si55uKBqlrutgwg0fp/m?=
 =?iso-8859-1?Q?BuYOLstTCHtYdUaD8faWqmquaE5PmFl+zoF8rlUo27P5LednfrB8l1d17d?=
 =?iso-8859-1?Q?FyQv6JNe9CIbaVo5SsoEU0mLP9oqhkNfflBul1tCb41taKyEp/irYcKx8k?=
 =?iso-8859-1?Q?9e41Ku5/A9B+GqwnIv/ZrG6nIX7ZNzaIaUgl0sB7BEaGKhrUGcc7nVpI2r?=
 =?iso-8859-1?Q?rA3CTjgP3gPfScYb7Q2NqHi1E0YGF9193PMXttmltejOYY?=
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
	VoRZadovjxsEgWNUWvy+hMcxDJx70EjwFQYEQyTO7Z0uTND9zJKWXf7uRm/pO7tc8/MQhM3ixbMRlQ0BXlLBcNQoKibiv9Oz1cByILcbMZPCSNj++XUhjv4FBlrPggd2MpzUO6vAYTTl3azYa0N08mTSJRW0fXRgfZGc9YU39yfDJl292efSSucgWu/k+T0/ZkKL0N1vR+LqzJzOkUxtVbXWSSSCH37kVXgE++W22R7gXm5GGkkQSVpFXJ9pvSWdwDVV2E4iGsInGOUkIGlnbuX2r0FB8RjeSFPXVmhBY6vbZ7VBlicg7qc+86EWZjdVmOavE0+BBbKNN0U6Hq/CYQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a603ba05-775e-4e00-d545-08df5d5a933f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:30.8302
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1pF7mroZ+6MKaKeLWIVYRp00BXxtsijmrM5y2bEE3KrDXUECN4abyioC3dM1Te/PVIu1SGgffxlsHzJ8xm9xwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634779-FEY4NrcunT7h
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634779;FEY4NrcunT7h;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Let userspace read and set the priority kept per input and PLL; a set=0A=
rebuilds a listed input's table, a disconnected one keeps it. The range=0A=
is 0 to 255 over eleven slots; equal priorities keep their table order.=0A=
A PLL in manual select at probe refuses a priority request and reports=0A=
none; one found on manual select later reports the kept priority.=0A=
=0A=
Every table write, a change among standby sources included, uses the=0A=
forced-holdover procedure of the previous patch. While the best live=0A=
source stays the same, the selection latched is the source the PLL=0A=
tracks or acquires, so the PLL is not moved to another source. The write=0A=
samples the lock state and the routed source, refining the previous=0A=
patch, as the part falls back without changing the selection register.=0A=
The XO pin of an automatic PLL reports, read-only, the priority the=0A=
table gives the oscillator.=0A=
=0A=
A table rewritten by a profile reload, or by an I2C tool that restores=0A=
the page select, becomes the new configuration. The poll compares each=0A=
pin with a record taken at registration and after a request the core=0A=
notifies, notifies a changed operational state or priority, and resends=0A=
a notification that fails.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 198 ++++++++++++++++++++---=0A=
 drivers/dpll/sit9531x/core.h |   8 +-=0A=
 drivers/dpll/sit9531x/dpll.c | 299 +++++++++++++++++++++++++++++++----=0A=
 drivers/dpll/sit9531x/dpll.h |   4 +-=0A=
 drivers/dpll/sit9531x/prop.c |  10 +-=0A=
 5 files changed, 454 insertions(+), 65 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index bbe27afffd62..92617543098d 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -653,6 +653,33 @@ bool sit9531x_input_prio_present(struct sit9531x_dev *=
sitdev, u8 pll_idx,=0A=
 	return !!(sitdev->chan[pll_idx].prio_mask & BIT(input_idx));=0A=
 }=0A=
 =0A=
+/*=0A=
+ * @input_idx is in hardware encoding (see sit9531x_input_hw_src()). A sou=
rce=0A=
+ * the PLL has never listed reports the last slot index, 10. Caller must h=
old=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_input_prio_get(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx, u8 *prio)=0A=
+{=0A=
+	const struct sit9531x_chan *chan;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);=0A=
+	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)=0A=
+		return -EINVAL;=0A=
+=0A=
+	chan =3D &sitdev->chan[pll_idx];=0A=
+	if (chan->cfg_known & BIT(input_idx))=0A=
+		*prio =3D chan->cfg_prio[input_idx];=0A=
+	else=0A=
+		*prio =3D SIT9531X_PRIO_MAX_SLOTS - 1;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Take the configured priorities from the hardware table: a listed source=
 gets=0A=
  * the first slot it occupies.=0A=
@@ -770,6 +797,7 @@ static void sit9531x_prio_mask_build(struct sit9531x_de=
v *sitdev, u8 pll_idx,=0A=
 =0A=
 static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_id=
x,=0A=
 				    u8 *srcs);=0A=
+static int sit9531x_chan_lock_fetch(struct sit9531x_dev *sitdev, u8 pll_id=
x);=0A=
 static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx);=0A=
 =0A=
 static u8 sit9531x_prio_top_live(const struct sit9531x_dev *sitdev,=0A=
@@ -808,14 +836,14 @@ static u8 sit9531x_prio_table_code(const struct sit95=
31x_dev *sitdev,=0A=
 }=0A=
 =0A=
 /*=0A=
- * Pick the active selection to latch. The PLL keeps the selected source=
=0A=
- * unless the best live source changed; an @idle PLL, found without a=0A=
- * reference by the poll, takes the best live source. The pick is the code=
=0A=
- * the table lists the source by.=0A=
+ * Pick the active selection to latch. The PLL keeps the source it tracks,=
 or=0A=
+ * the selected one it acquires, unless the best live source changed; an @=
idle=0A=
+ * PLL, found without a reference by the poll, takes the best live source.=
 The=0A=
+ * pick is the code by which the table lists the source.=0A=
  */=0A=
 static u8 sit9531x_prio_activesel_pick(struct sit9531x_dev *sitdev,=0A=
 				       const u8 *old, const u8 *srcs, u8 cur,=0A=
-				       bool idle)=0A=
+				       u8 routed, bool idle)=0A=
 {=0A=
 	u8 top, code, i;=0A=
 =0A=
@@ -824,6 +852,13 @@ static u8 sit9531x_prio_activesel_pick(struct sit9531x=
_dev *sitdev,=0A=
 	    (idle || top !=3D sit9531x_prio_top_live(sitdev, old)))=0A=
 		return sit9531x_prio_table_code(sitdev, srcs, top);=0A=
 =0A=
+	if (sit9531x_prio_src_usable(routed) &&=0A=
+	    sit9531x_prio_src_live(sitdev, routed)) {=0A=
+		code =3D sit9531x_prio_table_code(sitdev, srcs, routed);=0A=
+		if (code !=3D SIT9531X_PRIO_SRC_NONE)=0A=
+			return code;=0A=
+	}=0A=
+=0A=
 	cur =3D sit9531x_prio_src_canon(sitdev, cur & SIT9531X_PRIO_NIBBLE_MASK);=
=0A=
 =0A=
 	if (sit9531x_prio_src_usable(cur) &&=0A=
@@ -870,6 +905,16 @@ static int sit9531x_prio_table_commit(struct sit9531x_=
dev *sitdev, u8 pll_idx,=0A=
 	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,=0A=
 	       sizeof(back));=0A=
 =0A=
+	/*=0A=
+	 * Sample the lock state and the routed source for the pick before the=0A=
+	 * forced holdover changes them.=0A=
+	 */=0A=
+	if (!empty) {=0A=
+		rc =3D sit9531x_chan_lock_fetch(sitdev, pll_idx);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
 	/*=0A=
 	 * Treat a forced holdover as set by this driver only when the table is=
=0A=
 	 * empty, when the driver kept it for an empty table, or when a release=
=0A=
@@ -877,8 +922,12 @@ static int sit9531x_prio_table_commit(struct sit9531x_=
dev *sitdev, u8 pll_idx,=0A=
 	 */=0A=
 	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,=0A=
 				  &val);=0A=
-	if (rc)=0A=
+	if (rc) {=0A=
+		/* The lock sample above has no holdover state to go with it */=0A=
+		if (!empty)=0A=
+			chan->stale =3D true;=0A=
 		return rc;=0A=
+	}=0A=
 =0A=
 	if (!(val & BIT(SIT9531X_PLL_HO_FORCE_BIT)))=0A=
 		chan->ho_kept =3D false;=0A=
@@ -925,15 +974,23 @@ static int sit9531x_prio_table_commit(struct sit9531x=
_dev *sitdev, u8 pll_idx,=0A=
 =0A=
 	if (!empty) {=0A=
 		u8 sel =3D sit9531x_prio_slot_get(val, slot + 1);=0A=
+		u8 routed =3D SIT9531X_PRIO_SRC_NONE;=0A=
 		bool idle;=0A=
 =0A=
+		/*=0A=
+		 * The pick needs the signal state now, not as of the last poll;=0A=
+		 * the routed source and the lock state were sampled before this=0A=
+		 * write forced holdover.=0A=
+		 */=0A=
 		rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
 		if (rc)=0A=
 			goto rollback;=0A=
+		if (chan->routed_ref !=3D SIT9531X_REF_INVALID)=0A=
+			routed =3D sit9531x_input_hw_src(chan->routed_ref);=0A=
 		idle =3D reselect && (!chan->locked || chan->inner_lol ||=0A=
 				    chan->mode || chan->ho_freeze);=0A=
 		sel =3D sit9531x_prio_activesel_pick(sitdev, chan->prio_srcs,=0A=
-						   srcs, sel, idle);=0A=
+						   srcs, sel, routed, idle);=0A=
 		val =3D sit9531x_prio_slot_set(val, slot + 1, sel);=0A=
 	}=0A=
 =0A=
@@ -1104,6 +1161,65 @@ static int sit9531x_prio_table_apply(struct sit9531x=
_dev *sitdev, u8 pll_idx,=0A=
 	return sit9531x_prio_table_commit(sitdev, pll_idx, srcs, false);=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Check if the device holds the table the configured priorities give for=
=0A=
+ * @members.=0A=
+ */=0A=
+static bool sit9531x_prio_table_held(struct sit9531x_dev *sitdev, u8 pll_i=
dx,=0A=
+				     u16 members)=0A=
+{=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+=0A=
+	sit9531x_prio_table_build(sitdev, pll_idx, members, srcs);=0A=
+=0A=
+	return !memcmp(srcs, sitdev->chan[pll_idx].prio_srcs, sizeof(srcs));=0A=
+}=0A=
+=0A=
+/*=0A=
+ * @input_idx is in hardware encoding (0-11, see sit9531x_input_hw_src()).=
 A=0A=
+ * source not in the table keeps the priority for when it is connected. Ca=
ller=0A=
+ * must hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_input_prio_set(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx, u8 prio)=0A=
+{=0A=
+	struct sit9531x_chan *chan;=0A=
+	u16 old_known;=0A=
+	u8 old_prio;=0A=
+	int rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);=0A=
+	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)=0A=
+		return -EINVAL;=0A=
+=0A=
+	chan =3D &sitdev->chan[pll_idx];=0A=
+	old_prio =3D chan->cfg_prio[input_idx];=0A=
+	old_known =3D chan->cfg_known;=0A=
+	chan->cfg_prio[input_idx] =3D prio;=0A=
+	chan->cfg_known |=3D BIT(input_idx);=0A=
+=0A=
+	if (!(chan->prio_mask & BIT(input_idx)))=0A=
+		return 0;=0A=
+=0A=
+	rc =3D sit9531x_prio_table_apply(sitdev, pll_idx, chan->prio_mask);=0A=
+	/* Keep it only if the source is still listed and the table holds it */=
=0A=
+	if (rc && (!(chan->prio_mask & BIT(input_idx)) ||=0A=
+		   !sit9531x_prio_table_held(sitdev, pll_idx,=0A=
+					     chan->prio_mask))) {=0A=
+		chan->cfg_prio[input_idx] =3D old_prio;=0A=
+		chan->cfg_known =3D old_known;=0A=
+	} else if (rc) {=0A=
+		/* The table took; the poll retries a failed holdover release */=0A=
+		rc =3D 0;=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Removing the last source leaves an empty table, which keeps the PLL in=
=0A=
  * holdover. Caller must hold sitdev->multiop_lock.=0A=
@@ -1399,14 +1515,13 @@ static int sit9531x_chan_routed_ref_read(struct sit=
9531x_dev *sitdev,=0A=
 }=0A=
 =0A=
 /*=0A=
- * Read the PLL's run, lock and holdover state, mode, selection and priori=
ty=0A=
- * table.=0A=
+ * Read the PLL's run, lock and holdover-freeze state and, while it tracks=
 a=0A=
+ * reference, the routed source. Caller must hold sitdev->multiop_lock.=0A=
  */=0A=
-static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx)=0A=
+static int sit9531x_chan_lock_fetch(struct sit9531x_dev *sitdev, u8 pll_id=
x)=0A=
 {=0A=
-	u8 status, outer_lol, inner_lol, ho_freeze, pll_status_1;=0A=
 	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
-	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8 status, outer_lol, inner_lol, ho_freeze;=0A=
 	u8 routed =3D SIT9531X_REF_INVALID;=0A=
 	bool active, tracking;=0A=
 	int rc;=0A=
@@ -1452,6 +1567,38 @@ static int sit9531x_chan_state_fetch(struct sit9531x=
_dev *sitdev, u8 pll_idx)=0A=
 			return rc;=0A=
 	}=0A=
 =0A=
+	/* STATUS_1_GENERIC reports loss of lock, so invert it. */=0A=
+	chan->active =3D active;=0A=
+	chan->locked =3D active && !(outer_lol & BIT(pll_idx));=0A=
+	chan->mode =3D !!(status & SIT9531X_PLL_STATUS_OUTER_DIS);=0A=
+	chan->routed_ref =3D routed;=0A=
+	/*=0A=
+	 * The input the PLL tracks wins over the register choice: its receiver=
=0A=
+	 * is the one to keep claimed.=0A=
+	 */=0A=
+	if (chan->manual_input && routed !=3D SIT9531X_REF_INVALID)=0A=
+		chan->manual_ref =3D routed;=0A=
+	chan->inner_lol =3D !!(inner_lol & BIT(pll_idx));=0A=
+	chan->ho_freeze =3D !!(ho_freeze & BIT(pll_idx));=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read the PLL's run, lock and holdover state, mode, selection and priori=
ty=0A=
+ * table.=0A=
+ */=0A=
+static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8 pll_status_1;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_chan_lock_fetch(sitdev, pll_idx);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
 	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_STATUS_1,=
=0A=
 				  &pll_status_1);=0A=
 	if (rc)=0A=
@@ -1474,15 +1621,6 @@ static int sit9531x_chan_state_fetch(struct sit9531x=
_dev *sitdev, u8 pll_idx)=0A=
 			sit9531x_prio_cfg_seed(sitdev, pll_idx, srcs);=0A=
 	}=0A=
 =0A=
-	/* STATUS_1_GENERIC reports loss of lock, so invert it. */=0A=
-	chan->active =3D active;=0A=
-	chan->locked =3D active && !(outer_lol & BIT(pll_idx));=0A=
-	chan->mode =3D !!(status & SIT9531X_PLL_STATUS_OUTER_DIS);=0A=
-	chan->routed_ref =3D routed;=0A=
-	if (chan->manual_input && routed !=3D SIT9531X_REF_INVALID)=0A=
-		chan->manual_ref =3D routed;=0A=
-	chan->inner_lol =3D !!(inner_lol & BIT(pll_idx));=0A=
-	chan->ho_freeze =3D !!(ho_freeze & BIT(pll_idx));=0A=
 	chan->ho_valid =3D !!(pll_status_1 & SIT9531X_PLL_STATUS_1_HO_VALID);=0A=
 	chan->stale =3D false;=0A=
 =0A=
@@ -2480,8 +2618,9 @@ static void sit9531x_dpll_pins_unregister(struct sit9=
531x_dpll *sitdpll)=0A=
 		sit9531x_dpll_pin_unregister(pin);=0A=
 =0A=
 	/*=0A=
-	 * Detached under multiop_lock, as every list change is; the poll is=0A=
-	 * already canceled or not yet queued.=0A=
+	 * The other walkers of this list are stopped: the poll is canceled or=0A=
+	 * not yet queued, and resume does not run while the device is probed=0A=
+	 * or removed under its device lock. No callback walks the list.=0A=
 	 */=0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
 	list_splice_init(&sitdpll->pins, &dead);=0A=
@@ -2534,13 +2673,24 @@ static int sit9531x_dpll_pins_register(struct sit95=
31x_dpll *sitdpll)=0A=
 			goto error;=0A=
 		}=0A=
 =0A=
+		/*=0A=
+		 * Taken before the pin is published; see=0A=
+		 * sit9531x_dpll_pin_baseline().=0A=
+		 */=0A=
+		mutex_lock(&sitdpll->dev->multiop_lock);=0A=
+		sit9531x_dpll_pin_baseline(pin);=0A=
+		mutex_unlock(&sitdpll->dev->multiop_lock);=0A=
+=0A=
 		rc =3D sit9531x_dpll_pin_register(pin, index);=0A=
 		if (rc) {=0A=
 			kfree(pin);=0A=
 			goto error;=0A=
 		}=0A=
 =0A=
-		/* List changes are made under multiop_lock */=0A=
+		/*=0A=
+		 * The other walkers of this list, the poll and resume, run=0A=
+		 * only once probe has added every pin.=0A=
+		 */=0A=
 		mutex_lock(&sitdpll->dev->multiop_lock);=0A=
 		list_add(&pin->list, &sitdpll->pins);=0A=
 		mutex_unlock(&sitdpll->dev->multiop_lock);=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index e3e789cc1efb..ed1ba411dcb5 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -147,8 +147,8 @@ struct sit9531x_out {=0A=
  * @active: PLL reached its active state; an unused PLL never does and its=
=0A=
  *   loss-of-lock bit stays clear=0A=
  * @locked: PLL is active and its outer loop reports lock=0A=
- * @stale: last state read failed; the fields hold the previous sample and=
=0A=
- *   are not reported=0A=
+ * @stale: last state read failed; the fields hold an earlier sample, or=
=0A=
+ *   part of a new one, and are not reported=0A=
  * @mode: 0 =3D sync (outer loop enabled), 1 =3D free-run=0A=
  * @routed_ref: input the device routes to the PLL, as a logical index=0A=
  *   (INTSYNC: SIT9531X_INTSYNC_PIN_ID); SIT9531X_REF_INVALID if none=0A=
@@ -314,6 +314,10 @@ int sit9531x_input_enable(struct sit9531x_dev *sitdev,=
 u8 index);=0A=
 =0A=
 bool sit9531x_input_prio_present(struct sit9531x_dev *sitdev,=0A=
 				 u8 pll_idx, u8 input_idx);=0A=
+int sit9531x_input_prio_set(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx, u8 prio);=0A=
+int sit9531x_input_prio_get(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx, u8 *prio);=0A=
 int sit9531x_input_prio_remove(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
 			       u8 input_idx);=0A=
 int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index 2fa5c2ffe891..be6b4a3a49ac 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -34,6 +34,17 @@ sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pin *=
pin)=0A=
 	       pin->id =3D=3D SIT9531X_MAX_INPUTS;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Check if the pin is a reference the snapshot tracks; the XO, whose stat=
e=0A=
+ * also changes without a request, is tracked apart.=0A=
+ */=0A=
+static bool=0A=
+sit9531x_dpll_is_selection_pin(const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	return sit9531x_dpll_is_input_pin(pin) &&=0A=
+	       !sit9531x_dpll_is_xo_pin(pin);=0A=
+}=0A=
+=0A=
 /*=0A=
  * A frozen PLL that selects by priority with an empty table is in forced=
=0A=
  * holdover; report holdover only while its holdover memory is valid.=0A=
@@ -191,7 +202,8 @@ const struct dpll_device_ops sit9531x_dpll_device_ops =
=3D {=0A=
  * CONNECTED: the one the PLL tracks or last tracked, set to the one the s=
elect=0A=
  * register names at probe and resume; on the select pins or the indirect=
=0A=
  * choice, none until the PLL first tracks one. A state request is refused=
. The=0A=
- * XO pin reads the PLL's OCXO source as an input pin does and takes no re=
quest.=0A=
+ * XO pin reads the PLL's OCXO source as an input pin does, with its prior=
ity=0A=
+ * read-only on a PLL on automatic input select at probe.=0A=
  */=0A=
 =0A=
 /* Caller must hold sitdev->multiop_lock. */=0A=
@@ -426,6 +438,10 @@ sit9531x_dpll_input_pin_state_on_dpll_set(const struct=
 dpll_pin *pin,=0A=
 		break;=0A=
 	}=0A=
 =0A=
+	/* The core notifies this request; the poll compares to this record */=0A=
+	if (!rc)=0A=
+		sit9531x_dpll_pin_baseline(dpin);=0A=
+=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
 	if (rc =3D=3D -ENOSPC)=0A=
@@ -437,16 +453,103 @@ sit9531x_dpll_input_pin_state_on_dpll_set(const stru=
ct dpll_pin *pin,=0A=
 	return rc;=0A=
 }=0A=
 =0A=
+/* Report the configured priority of the source on this PLL, listed or not=
 */=0A=
+static int=0A=
+sit9531x_dpll_input_pin_prio_get(const struct dpll_pin *pin, void *pin_pri=
v,=0A=
+				 const struct dpll_device *dpll,=0A=
+				 void *dpll_priv, u32 *prio,=0A=
+				 struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	u8 slot;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	/* As the poll records it: a PLL on manual input select uses no table */=
=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {=0A=
+		slot =3D dpin->prio;=0A=
+		rc =3D 0;=0A=
+	} else {=0A=
+		rc =3D sit9531x_input_prio_get(sitdev, sitdpll->id,=0A=
+					     sit9531x_input_hw_src(dpin->id),=0A=
+					     &slot);=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	*prio =3D slot;=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Rewrite the Page 1 priority table for a listed pin; an unlisted pin kee=
ps the=0A=
+ * priority until it is connected.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_input_pin_prio_set(const struct dpll_pin *pin, void *pin_pri=
v,=0A=
+				 const struct dpll_device *dpll,=0A=
+				 void *dpll_priv, u32 prio,=0A=
+				 struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	int rc;=0A=
+=0A=
+	if (dpin->dir !=3D DPLL_PIN_DIRECTION_INPUT) {=0A=
+		NL_SET_ERR_MSG(extack, "Priority applies only to input pins");=0A=
+		return -EINVAL;=0A=
+	}=0A=
+=0A=
+	if (prio > U8_MAX) {=0A=
+		NL_SET_ERR_MSG(extack, "Priority out of range (0-255)");=0A=
+		return -EINVAL;=0A=
+	}=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return sit9531x_dpll_manual_select_refuse(extack);=0A=
+	}=0A=
+	if (dpin->id < SIT9531X_MAX_INPUTS && sit9531x_input_is_n(dpin->id) &&=0A=
+	    sitdev->ref[dpin->id].sig_mode =3D=3D SIT9531X_MODE_DE) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Input pair is differential; use its P-lane pin");=0A=
+		return -EOPNOTSUPP;=0A=
+	}=0A=
+	rc =3D sit9531x_input_prio_set(sitdev, sitdpll->id,=0A=
+				     sit9531x_input_hw_src(dpin->id),=0A=
+				     (u8)prio);=0A=
+	/* The core notifies this request; the poll compares to this record */=0A=
+	if (!rc)=0A=
+		sit9531x_dpll_pin_baseline(dpin);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc) {=0A=
+		NL_SET_ERR_MSG(extack, "Failed to set input priority");=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_input_pin_state_on_dpll_set,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
+	.prio_set		=3D sit9531x_dpll_input_pin_prio_set,=0A=
 };=0A=
 =0A=
 /*=0A=
  * For a PLL on manual input select: the select pins or register choose th=
e=0A=
- * reference, so a state request is refused and the pin has no priority.=
=0A=
+ * reference, so a state or priority request is refused and the pin report=
s=0A=
+ * no priority.=0A=
  */=0A=
 static int=0A=
 sit9531x_dpll_manual_pin_state_on_dpll_set(const struct dpll_pin *pin,=0A=
@@ -459,14 +562,27 @@ sit9531x_dpll_manual_pin_state_on_dpll_set(const stru=
ct dpll_pin *pin,=0A=
 	return sit9531x_dpll_manual_select_refuse(extack);=0A=
 }=0A=
 =0A=
+static int=0A=
+sit9531x_dpll_manual_pin_prio_set(const struct dpll_pin *pin, void *pin_pr=
iv,=0A=
+				  const struct dpll_device *dpll,=0A=
+				  void *dpll_priv, const u32 prio,=0A=
+				  struct netlink_ext_ack *extack)=0A=
+{=0A=
+	return sit9531x_dpll_manual_select_refuse(extack);=0A=
+}=0A=
+=0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_manual_ops =3D {=
=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
+	.prio_set		=3D sit9531x_dpll_manual_pin_prio_set,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 };=0A=
 =0A=
-/* The XO is the OCXO source of the PLL's table, reported as any input */=
=0A=
+/*=0A=
+ * The XO is the OCXO source of the PLL's table and reads as any input doe=
s;=0A=
+ * its priority is the one the table sorts that source by. It has no sette=
r.=0A=
+ */=0A=
 =0A=
 static int=0A=
 sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
@@ -491,6 +607,14 @@ static const struct dpll_pin_ops sit9531x_dpll_xo_pin_=
ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
+};=0A=
+=0A=
+/* For a PLL on manual input select, which uses no priority table */=0A=
+static const struct dpll_pin_ops sit9531x_dpll_xo_pin_manual_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 };=0A=
 =0A=
 static int=0A=
@@ -513,19 +637,103 @@ const struct dpll_pin_ops *=0A=
 sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_pin *pin)=0A=
 {=0A=
 	const struct sit9531x_dev *sitdev =3D pin->dpll->dev;=0A=
+	bool manual;=0A=
 =0A=
 	if (!sit9531x_dpll_is_input_pin(pin))=0A=
 		return &sit9531x_dpll_output_pin_ops;=0A=
-	if (sit9531x_dpll_is_xo_pin(pin))=0A=
-		return &sit9531x_dpll_xo_pin_ops;=0A=
 	/* As read at probe, before any pin is registered */=0A=
-	if (sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input)=0A=
-		return &sit9531x_dpll_input_pin_manual_ops;=0A=
-	return &sit9531x_dpll_input_pin_ops;=0A=
+	manual =3D sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input;=
=0A=
+	if (sit9531x_dpll_is_xo_pin(pin))=0A=
+		return manual ? &sit9531x_dpll_xo_pin_manual_ops :=0A=
+				&sit9531x_dpll_xo_pin_ops;=0A=
+	return manual ? &sit9531x_dpll_input_pin_manual_ops :=0A=
+			&sit9531x_dpll_input_pin_ops;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Check if the pin reports a priority: by the ops it was registered with,=
 or=0A=
+ * before registration by the ops it gets.=0A=
+ */=0A=
+static bool sit9531x_dpll_pin_reports_prio(const struct sit9531x_dpll_pin =
*pin)=0A=
+{=0A=
+	const struct dpll_pin_ops *ops =3D pin->ops;=0A=
+=0A=
+	if (!ops)=0A=
+		ops =3D sit9531x_dpll_pin_ops_get(pin);=0A=
+=0A=
+	return ops->prio_get;=0A=
+}=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static void sit9531x_dpll_pin_snapshot(struct sit9531x_dpll *sitdpll,=0A=
+				       const struct sit9531x_dpll_pin *pin,=0A=
+				       enum dpll_pin_state *state,=0A=
+				       enum dpll_pin_operstate *operstate,=0A=
+				       u8 *prio)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	u8 id =3D pin->id;=0A=
+=0A=
+	sit9531x_dpll_selection_state_get(sitdev, sitdpll, id, state);=0A=
+	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll, id, operstate);=0A=
+	/* Keep the record on a manual PLL and for a pin without prio_get */=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input ||=0A=
+	    !sit9531x_dpll_pin_reports_prio(pin) ||=0A=
+	    sit9531x_input_prio_get(sitdev, sitdpll->id,=0A=
+				    sit9531x_input_hw_src(id), prio))=0A=
+		*prio =3D pin->prio;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Record the priority the XO pin reports; return true if it changed. Call=
er=0A=
+ * must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static bool sit9531x_dpll_xo_prio_update(struct sit9531x_dpll *sitdpll,=0A=
+					 struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	u8 prio;=0A=
+=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input ||=0A=
+	    !sit9531x_dpll_pin_reports_prio(pin) ||=0A=
+	    sit9531x_input_prio_get(sitdev, sitdpll->id,=0A=
+				    sit9531x_input_hw_src(pin->id), &prio) ||=0A=
+	    prio =3D=3D pin->prio)=0A=
+		return false;=0A=
+=0A=
+	pin->prio =3D prio;=0A=
+=0A=
+	return true;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Record what the pin reports, for the poll to compare: before the pin is=
=0A=
+ * registered, so the first poll notifies a change a request made, and aft=
er a=0A=
+ * state or priority request that succeeded, which the core notifies. Call=
er=0A=
+ * must hold sitdev->multiop_lock.=0A=
+ */=0A=
+void sit9531x_dpll_pin_baseline(struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D pin->dpll;=0A=
+=0A=
+	lockdep_assert_held(&sitdpll->dev->multiop_lock);=0A=
+=0A=
+	if (sit9531x_dpll_is_xo_pin(pin)) {=0A=
+		sit9531x_dpll_selection_state_get(sitdpll->dev, sitdpll,=0A=
+						  pin->id, &pin->pin_state);=0A=
+		sit9531x_dpll_selection_operstate_get(sitdpll->dev, sitdpll,=0A=
+						      pin->id, &pin->operstate);=0A=
+		sit9531x_dpll_xo_prio_update(sitdpll, pin);=0A=
+	}=0A=
+	if (!sit9531x_dpll_is_selection_pin(pin))=0A=
+		return;=0A=
+=0A=
+	sit9531x_dpll_pin_snapshot(sitdpll, pin, &pin->pin_state,=0A=
+				   &pin->operstate, &pin->prio);=0A=
 }=0A=
 =0A=
 /*=0A=
- * Send notifications for changed lock status and pin state; called from=
=0A=
+ * Notify a changed lock status, pin state or priority; called from=0A=
  * sit9531x_dev_periodic_work().=0A=
  */=0A=
 void sit9531x_dpll_changes_check(struct sit9531x_dpll *sitdpll)=0A=
@@ -558,40 +766,63 @@ void sit9531x_dpll_changes_check(struct sit9531x_dpll=
 *sitdpll)=0A=
 	if (sitdpll->ntf_pending && !dpll_device_change_ntf(sitdpll->dpll_dev))=
=0A=
 		sitdpll->ntf_pending =3D false;=0A=
 =0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
 	list_for_each_entry(pin, &sitdpll->pins, list) {=0A=
 		enum dpll_pin_operstate operstate;=0A=
-		const struct dpll_pin_ops *ops;=0A=
 		enum dpll_pin_state state;=0A=
 		bool changed;=0A=
-=0A=
-		/*=0A=
-		 * Only references, the XO among them, change state or=0A=
-		 * operational state without a request.=0A=
-		 */=0A=
-		if (!sit9531x_dpll_is_input_pin(pin))=0A=
+		u8 prio;=0A=
+=0A=
+		/* A table written outside the driver moves the XO too */=0A=
+		if (sit9531x_dpll_is_xo_pin(pin)) {=0A=
+			sit9531x_dpll_selection_state_get(sitdev, sitdpll,=0A=
+							  pin->id, &state);=0A=
+			sit9531x_dpll_selection_operstate_get(sitdev, sitdpll,=0A=
+							      pin->id,=0A=
+							      &operstate);=0A=
+			if (state !=3D pin->pin_state ||=0A=
+			    operstate !=3D pin->operstate) {=0A=
+				pin->pin_state =3D state;=0A=
+				pin->operstate =3D operstate;=0A=
+				pin->ntf_pending =3D true;=0A=
+			}=0A=
+			pin->ntf_pending |=3D=0A=
+				sit9531x_dpll_xo_prio_update(sitdpll, pin);=0A=
 			continue;=0A=
+		}=0A=
 =0A=
-		/* The callbacks the pin was registered with */=0A=
-		ops =3D pin->ops;=0A=
-		rc =3D ops->state_on_dpll_get(pin->dpll_pin, pin,=0A=
-					    sitdpll->dpll_dev, sitdpll,=0A=
-					    &state, NULL);=0A=
-		if (rc)=0A=
-			continue;=0A=
-		rc =3D ops->operstate_on_dpll_get(pin->dpll_pin, pin,=0A=
-						sitdpll->dpll_dev, sitdpll,=0A=
-						&operstate, NULL);=0A=
-		if (rc)=0A=
+		if (!sit9531x_dpll_is_selection_pin(pin))=0A=
 			continue;=0A=
 =0A=
-		changed =3D pin->seen && (state !=3D pin->pin_state ||=0A=
-				       operstate !=3D pin->operstate);=0A=
+		sit9531x_dpll_pin_snapshot(sitdpll, pin, &state, &operstate,=0A=
+					   &prio);=0A=
+=0A=
+		changed =3D state !=3D pin->pin_state ||=0A=
+			  operstate !=3D pin->operstate || prio !=3D pin->prio;=0A=
+		if (changed)=0A=
+			dev_dbg(sitdev->dev,=0A=
+				"%s: state %u->%u operstate %u->%u prio %u->%u\n",=0A=
+				pin->label, pin->pin_state, state,=0A=
+				pin->operstate, operstate, pin->prio, prio);=0A=
+=0A=
 		pin->pin_state =3D state;=0A=
 		pin->operstate =3D operstate;=0A=
-		pin->seen =3D true;=0A=
-		if (changed) {=0A=
-			dev_dbg(sitdev->dev, "%s state changed\n", pin->label);=0A=
-			dpll_pin_change_ntf(pin->dpll_pin);=0A=
-		}=0A=
+		pin->prio =3D prio;=0A=
+=0A=
+		/*=0A=
+		 * The notification takes DPLL-subsystem locks the callbacks run=0A=
+		 * under; send it after dropping multiop_lock.=0A=
+		 */=0A=
+		if (changed)=0A=
+			pin->ntf_pending =3D true;=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	list_for_each_entry(pin, &sitdpll->pins, list) {=0A=
+		if (!pin->ntf_pending)=0A=
+			continue;=0A=
+		if (dpll_pin_change_ntf(pin->dpll_pin))=0A=
+			continue;=0A=
+		pin->ntf_pending =3D false;=0A=
 	}=0A=
 }=0A=
diff --git a/drivers/dpll/sit9531x/dpll.h b/drivers/dpll/sit9531x/dpll.h=0A=
index 3e00d7ef2868..d240fcda42e1 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.h=0A=
+++ b/drivers/dpll/sit9531x/dpll.h=0A=
@@ -29,9 +29,10 @@ struct sit9531x_dpll_pin {=0A=
 	char				label[8];	/* "IN0", "OUT3" */=0A=
 	enum dpll_pin_direction		dir;=0A=
 	u8				id;		/* hardware index */=0A=
+	u8				prio;=0A=
 	enum dpll_pin_state		pin_state;=0A=
 	enum dpll_pin_operstate		operstate;=0A=
-	bool				seen;	/* baseline taken by the poll */=0A=
+	bool				ntf_pending;=0A=
 };=0A=
 =0A=
 struct sit9531x_dpll {=0A=
@@ -56,6 +57,7 @@ int  sit9531x_dpll_register(struct sit9531x_dpll *sitdpll=
);=0A=
 void sit9531x_dpll_unregister(struct sit9531x_dpll *sitdpll);=0A=
 =0A=
 void sit9531x_dpll_lock_status_baseline(struct sit9531x_dpll *sitdpll);=0A=
+void sit9531x_dpll_pin_baseline(struct sit9531x_dpll_pin *pin);=0A=
 void sit9531x_dpll_changes_check(struct sit9531x_dpll *sitdpll);=0A=
 =0A=
 #endif /* _SIT9531X_DPLL_H */=0A=
diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c=0A=
index 237be6bb2188..12fd028b427c 100644=0A=
--- a/drivers/dpll/sit9531x/prop.c=0A=
+++ b/drivers/dpll/sit9531x/prop.c=0A=
@@ -25,9 +25,10 @@=0A=
 static const u8 sit9531x_out_freq_mult[] =3D { 15, 20, 24, 30, 32, 40, 48 =
};=0A=
 =0A=
 /*=0A=
- * An input pin is registered with all four PLLs and takes a state request=
=0A=
- * on those found on automatic input selection at probe; the core keeps on=
e=0A=
- * capability word per pin, so a PLL on manual select refuses with a messa=
ge.=0A=
+ * An input pin is registered with all four PLLs and takes a state or=0A=
+ * priority request on those found on automatic input selection at probe; =
the=0A=
+ * core keeps one capability word per pin, so a PLL on manual select refus=
es=0A=
+ * with a message.=0A=
  */=0A=
 static u32 sit9531x_prop_input_caps(const struct sit9531x_dev *sitdev)=0A=
 {=0A=
@@ -35,7 +36,8 @@ static u32 sit9531x_prop_input_caps(const struct sit9531x=
_dev *sitdev)=0A=
 =0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
 		if (!sit9531x_chan_state_get(sitdev, i)->manual_input)=0A=
-			return DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+			return DPLL_PIN_CAPABILITIES_PRIORITY_CAN_CHANGE |=0A=
+			       DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
 	}=0A=
 =0A=
 	return 0;=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
