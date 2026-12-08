Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743779;
	b=VauPiKwyYWgtEWTJ/Jcr0EEmithj74cgtxl0TqoGBrlxuVp/Lu9ENDhgokZcWZNCY774
	 uC493O7fV9WKj9mvaeS5yWaQep5ND44w/oklIxEffD7FeuXBRm4c83Q9BxM3mOqP//FbH
	 lXmFKKnj/3BgJWP1HNkN4PrsyNJujbl89X60Uxzk7zF8Nd2SjOmUrOxXVx4KaILfvNK2l
	 K4aU6yFTXL7dnPguyuUx+jKWEaRKMgxNZ9292bjx47wIQWH77Lf+Udxsbuz2u6favCXNJ
	 24YmvPx0VuadUXBAsKW6kFe6F41lcSNOSf6qTHfPwdvHZw5DfApf2+zzzQf1s1pqOtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=mEpMeD5iID7SGpdcs+wy+wMf+wtrRNM0ndQAFB1gxas=;
	b=BFDMbG2V+2mtvKzWSbTWPuddn1QBKipMCIpoBR1Sm3Z46rDlX+womn8ZUkGoYLCV0mbu
	 0L2CHNxAkgmrcd8fefbBnCWF1YkwZhGzmIZg72NxTFyWpLLGHq/j5oarRlcOd4td3FWUk
	 e1jf0wNjfrVoKoQC8Kz9Dbu5AYDJIWy/c0n+d/75ygwvsH+0Azgi/+Ls/SjAfexEboIlI
	 K0LADO/DD8cdBy2iYTobSve9NKP0LilUAywfPKlxXNsw4cyDzpvX/LtdStDbw102/3L+z
	 iRpffAd5ZrDwGb+dFsoBNCVce39rwR4ZCKubkc01T9kd+PXLKDMu8NOnPP/qk4QLboQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YsEvqPCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532CA606A31D;
	Tue,  8 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YsEvqPCn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796743779; x=1828279779;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=mEpMeD5iID7SGpdcs+wy+wMf+wtrRNM0ndQAFB1gxas=;
  b=YsEvqPCnsDNu2kjNQtPSdKD71eU+7pfq81HXorojfM3gD52A622uqCm8
   QCjT0pP1gw1Enr2gmk0/usv1ilHh7Bcael4uXzn7Qm8mc1yk4qmi3cZTA
   kwQMq0tRWXbO0NTV21qW5uOlaXi1M9jBTk4Yy3casMk6uYYMqaxaK2MNK
   LFCQIvsMTNigNGI8jjQJRtQrfy+Gl7HnlbTnXje1ecCNM/RzaUJORO7R8
   C3PHTD4ytR/StWbfd2Cnal2RO/dCRdeywVl7KCm9Ey6UYF1beQ6cbphxD
   k399JT0cPiwwpud/8nvzJJOhmIo8qpiAmvZwqD79qQwZfVLdwPJ7i9hTr
   Q==;
X-CSE-ConnectionGUID: hieS5DxOTLe/qDU1PIcinQ==
X-CSE-MsgGUID: 3PRY5FQBQHa2R0lZgssqtA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36236827"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:29:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:15651]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id b7fcadff-4758-458f-b711-9ceff0fc7c51; Tue, 8 Dec 2026 15:29:36 +0000 (UTC)
X-Farcaster-Flow-ID: b7fcadff-4758-458f-b711-9ceff0fc7c51
Received: from EX19EXOUWA002.ant.amazon.com (10.250.64.216) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:29:36 +0000
Received: from EX19EXOUWB002.ant.amazon.com (10.250.64.247) by
 EX19EXOUWA002.ant.amazon.com (10.250.64.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:29:36 +0000
Received: from CY3PR08CU001.outbound.protection.outlook.com (10.250.64.206) by
 EX19EXOUWB002.ant.amazon.com (10.250.64.247) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 8 Dec 2026 15:29:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sd31h4gc814F6FBESxHdndCgrIn/QMLpBChJv9/gfXw5pFuxw2GVnNqN6fT8EYZ3Oe2t1MbF+L59e6v8uvwkhy+jY54l2k+YROf7dqxgtLS3kS7VEc3ZoakBpMF0v4kCmMmOdOb/iN69ouaB0ReSv23iVI1yfLSEhcylwyDgkgr2bh1ugd7K56c3eG0cRfW6ObbPXjCasBcNzx07gs+Ps1aJqP24t+6X9OYyneIRJvQim0qva+aWhXWDMzbnFEFE2swaTH3M1G9rS+Ejw50V3p6X0PQjGRGp3EE3MlKH8DHJSv8PNFxUvD19KV7/uPLoPqNkpd3I8vHuOg6YdSXIrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mEpMeD5iID7SGpdcs+wy+wMf+wtrRNM0ndQAFB1gxas=;
 b=PSWG4viVu1GX1DlBcwF9IeyWUx4erF6mGnOHqt3GkTh28pRuk79Ci0ygKB+BGp19hcjwGUE5e+VjtAhxiyX42DWYMrzVT/mdNpNYf+Z3mwL6nJThqMfYOn2NVVgKodgPUrcJxETOfnLnhtJ661fGD0bd4NWTarP7rbpZ151Cjt3OE5DMdJDRBNvNjm2qZZvGWe/6/2LejNdyjta0u8knBu3Id6HQbcZllrz2wIV1rE59ZBTK2FgOXIzNYBfgvP4HJzCFD0zE0rpHrBokwR/SwCcJzGDv9DI5xxhWYlHY1jt+BosutNXf0sEtBM7KMkCbSjxAU4h5dRNXm6hAEHsMdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by IA0PPF840CC15B5.namprd18.prod.outlook.com (2603:10b6:20f:fc04::c2c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 15:29:28 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:29:28 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra
	<manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>,
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()
Thread-Topic: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()
Thread-Index: AQHdhyjp8TrsYoaPjkOOsfik6lhTng==
Date: Tue, 8 Dec 2026 15:29:28 +0000
Message-ID: <DS4PR18MB9883724D1E9BC5891338A545B8B7562@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <CAMnMt5bpp4MrjVDkCiVE=hsKqkJAfynRFNweWCNDuCrrcz3z8A@mail.gmail.com>
In-Reply-To: <CAMnMt5bpp4MrjVDkCiVE=hsKqkJAfynRFNweWCNDuCrrcz3z8A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|IA0PPF840CC15B5:EE_
x-ms-office365-filtering-correlation-id: 954e33a5-b70c-4f19-2339-08df55400c49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|921020|18002099003|22082099003|261026121527099003|10067099003|261021135927099003|261102123227099003|261021123027099003|261021121427099003|56012099006|38070700021;
x-microsoft-antispam-message-info: 3RcZ4dZzp2XozWaeXJra07lWGCsmByQtsAmyQwoEKa5pZLwmB2xMcXC2cl4P0yIPItyYEMcv0o2jEZN06tJBTk0XhbVF1enGe3UWq1m08+ljVXjaSyPvRVOP5q5lwi7pGO/zzBDAOd11g8YZGlAxlVloVnji78V//ozKI+oqMaHVed5NqE6FsKshIzYys+RWNdun/c9cegfUPFMyhQ41VfMRstyZOmu3jFEumfxgH2GHMKV8uu/q99P9GeBcl5xCH0VxCheF3qHienJf7l/+25GKm9uXRVPSdKrI7yqAoFr3XQBdxdOiXBlADKP/LiUk0B7lCu9KrnrEt2UZIIk+z0LgKORJTPAWRPiKWFdX2R7x1bDn8pAX6y9XhJFzm0+5KvOZmyOdznU328wnTvsGIz3Mz/dPlw8m1VVu3yxs//NqyxRlfqXho8dkN0Hvk7prfo2bi1Ihl++yhQ2jbdHv7uxWcUl3gytiw6WIyksPaSNxwjvEIYjywHmWATTzrILgNd5qVmVcO5Ym1lft9J9A1Wx9UJDYp4wVulW00f1lcB85VC6KcDDwwEpM04Gq5bIwXoZNVCTqYdbHHfJEjrSQmk1rrE7CaWyOrxdQpETC0zfN1bk+zAPhPtyOJ4wfvcUtVFGwGvbiIKh2mDf9FJBTMAuJFSbdxpq3WaC25wvBPDzv6dtEbLsyvbOqKqYieEIJ0m118gRWALpvvfK50R9GAtmLCEwLJi4dxc01LjKHXg8u7LgbknTnmgWeIVrTazYw
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021135927099003)(261102123227099003)(261021123027099003)(261021121427099003)(56012099006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WXR6RGJ4ODF2UGpObG15Q3FUNk5Ma3o4c0dyQTRscVVHcEZRT0lFZXpuemht?=
 =?utf-8?B?YVZ3VDZuZmkvMGtTN3dEbXlkZjJSQS9OYXZtMndhbkZnQkN1Zm1pcW9sYUZF?=
 =?utf-8?B?QjFVVnFzMW9xeHZFSDZIdG9iNndpUHMySmJDdWVJWjQ2di9iL2x6MkRBUWZU?=
 =?utf-8?B?d3B6ME5MQ0w0bVFoSFNuYXBkUUpuNU92Y2lXdXJNSnlQaUZuSTZ1OWhVekJr?=
 =?utf-8?B?enJGVnFHQThTTktEbkcxM1VhcCs5WFVHd3ltcWIzYTBXNGVidXJ3N2ZMYTl1?=
 =?utf-8?B?K2MrWXlXUjBiQWh3dUp4T1ZDdnduVHVvMnRBNDF6M1NOUTczZ21OVWt5bWU5?=
 =?utf-8?B?N2RGTXlIM1pzMHdPSGQ2T2hla2FQdGhwWmZUS3N4cEtNeWd6ZkcyMDlMZVJT?=
 =?utf-8?B?TnBTTGdRclZWVCtiY2ttUFNsY2J2WGo0SEJpemEzbE1DOG1kL1hJclpEbmpF?=
 =?utf-8?B?TFdJZkFXT2ZUNWR2NFlaRlpaQzNOU2o2Zi9EcjYyQWNyNDVScHl1UWpLT0dT?=
 =?utf-8?B?TGgrWUZuYmNSd25udHRnR0w2QjhITmlRUGNVeG5UWWtmWjFpTnZ1L0tGQ09t?=
 =?utf-8?B?dzhjOEdlNU1RVWRGak5sSXluMU1HZFFIdzg4MWhCYTlKdFBNSGRhRStxYzZP?=
 =?utf-8?B?YXJuT1JSTUQwTmc5YXVqbUdzYmJaQ1lGNkM4aFdnbW9rZjEzVzI1cHRuU04r?=
 =?utf-8?B?a25LMzBrRmp6d2t5bTBBd01IN0RJTTNhZWs0VjliQW1mUGl1N3ZOOGhyY3BR?=
 =?utf-8?B?bFdlRDMrVCtncWZhN1E3cEw1cnlvcHlMUmt0ZEhGUHlLaWZtUVZkek10ZW5Q?=
 =?utf-8?B?ZTEzUmdsUGV5citCYjBEb1gyTnQrSVVzMThtVlNDaEMxdC9mdmlPaXVtOW9a?=
 =?utf-8?B?VkFXNXZzVTFhWEI0ckQ3cXhVcnU1MVpMeDc3NHkybFloL3M3ckFFVFl1cUl3?=
 =?utf-8?B?Q2N2YSswbzZFek1Na1huODhNWHZZWFUzUnZlYnA2anU4QkJoVldON1ZDRzFU?=
 =?utf-8?B?eVlwTWJBU3RhWFhOSC9SVTJRb0tnYlVVMEliNUljUkpLeEhjNEVZQzNCeVhv?=
 =?utf-8?B?QU95Zk15VjExWEZLN2huM3FFZ2NZMkVvb0VUUmFoM2c4SkRwQVE0WVVsWmho?=
 =?utf-8?B?ZVVMcVdHUEVNSGJkL1hWM0g5MnZqMHpSQk05OTJWRjdOMU9HcTZrQnBtYlpV?=
 =?utf-8?B?NnFPeUs5cWlOOWRBZ21FZ0xtT3RXRCtPWVNCaGNOY0srNzlydG9pYTBtdkY1?=
 =?utf-8?B?THNvb2hwRHB0TEsvZ1U0L05oNy8vYTI3OVlFMFRTUm9xNEE4cUo2N2xLc1Vs?=
 =?utf-8?B?Mjd6eXgzcE95Z2R1bmtObndxdTRidmsranNEU1lIUGpGazBYZlJuQWFMVUxu?=
 =?utf-8?B?aHRYMTdIb1pWbmRtN25hbTJ4YXFkSHFJRDVIOUdnTkxVVEZ5endYaEVsNDVx?=
 =?utf-8?B?U1JxemM5MTcxWlMwZVJDMGVhYittWmFvcEhXMjd0M1VtVW0xK09MYzRzTXg4?=
 =?utf-8?B?dXhpYzVUYzBKbzJLQ1RGNEtudUl5eUIyQ1ZTUmVOR2dGYlh6SS9pUGU0MEt0?=
 =?utf-8?B?R3pSV3pyNDB1V2xDVUU4amZpRzRoQ1BHTGZRWXZJZkdhY2U3bHNMSTR4RW9J?=
 =?utf-8?B?U1ZuZW1MekFBSitGNmsxeGFjME5udlVhR3NKYzVlcGwwVlpVOHN0RkNtc2hY?=
 =?utf-8?B?TWFmK1BlY0tJa2s3blZnTEVvT1V3SVZwZ0ZpWWZsSWdIalZid0dHUmdJSzQ1?=
 =?utf-8?B?ZFJHWDFQSUVMT1pFQVpPVXpLRmZlS1prK2pKamwweU5yL3BpeXZhZjNUWVVY?=
 =?utf-8?B?NUpqNUxXTS8yNHNIaXRhL0FJUDNBdHRBM21nMXk4TnloTDVpSStMYTVPNnUr?=
 =?utf-8?B?RTVjNDZ1MGlxU1grcUlyZzFoeUJUNHRWd3hJdFA3ems4WXoyeUVIck9CTnhw?=
 =?utf-8?B?c0Y5c2JpZWpNQk9rS3pkQUtKZldqYytsR3BMbFhVOEQ3N3dVYXYveDU2bGdP?=
 =?utf-8?B?dDUvQ1UyeVVlZEJqeVRScVNpSzZKeVNKTldvMzZ3ZkE2MmM0bnNYS2trdkZO?=
 =?utf-8?B?dGpUd0JxT2xDeEw5MjNYZWwzcWNBVWRnbkVBcy9VTVBpT09qdGNsaGdQUzJw?=
 =?utf-8?B?VStVOXJIVSsrZFNDUlh3YXBWWXNjVWI1aEtDMlVnNk1TaklBZ0duMHg0VUdm?=
 =?utf-8?B?cGk5WWZONlNIQ2dXT0FiM3lpNFN4ZGNjTWlyVjRpSHFGK055dzdpNGNCcHlJ?=
 =?utf-8?B?VEY2YW1zWmVKaVhUTXVCYTB1T0NKaEx2cElhWkM1NHBKQjdidWxBaXpwRldy?=
 =?utf-8?Q?sArEuxGI8A7bO+b+EI?=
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
X-Exchange-RoutingPolicyChecked: NnwwKUj1wE6NxN7XwfmCr4VY6L8NNRee8XU31mfAoGiwODnu+HukvDYhCWiHa3CVOnHzxyZVzpRTJHkwVBZ3emMnu++KgIR+c6zebq1X0C2QtFSJq0RjT69hLOB9sTG52BP4EXc4Eb9Z5RRX8EgYFmkdVGox/vKaC9WP72DKicFDqsnpqUeNUQvznYPqT2V034TT3aA1ENaKLHufUWxlxbCtT0X7z5hjCcBi13W/b/iZypih8IOUX6oumk7H2/5UFhmo03VOwA4l8IchDcpvL2TrgifWb6hvMerFh5PnMMRviK/z8ZdxiA7vBPPyt2z2tmOWwbEJ1mXo/QRnYO4mIQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 954e33a5-b70c-4f19-2339-08df55400c49
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:29:28.1663
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YXna0aUO2837O5FvAAn0e0f30grFjy6rCQzWpsUc1oKZTAGQc77G3RLAH+yy0BS5czGreY1uZx8V6f/29sae3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF840CC15B5
X-OriginatorOrg: amazon.com

DQoNCj4gDQo+IEZyb20gNjg2NzFlOGI3MWY2MmU2ZDgyMDA5ZDA5OGJmMTc2NGI3ZmQzZDhkMyBN
b24gU2VwIDE3DQo+IDAwOjAwOjAwIDIwMDENCj4gRnJvbTogSGVybWFuIFNlbWVub2ZmIDxHZXJt
YW5BaXpla0B5YW5kZXgucnU+DQo+IERhdGU6IE1vbiwgNyBEZWMgMjAyNiAxNzoyMDoxNiArMDMw
MA0KPiBTdWJqZWN0OiBbUEFUQ0ggdjIgMy82XSBuZXR4ZW5fbmljOiBvcmRlciBSWC9UWCBkZXNj
cmlwdG9yIHJlYWRzIHdpdGgNCj4gIFJFQURfT05DRSgpIGFuZCBkbWFfcm1iKCkNCj4gDQo+IFVz
ZSBSRUFEX09OQ0UoKSB3aGVuIHBvbGxpbmcgZGV2aWNlLXdyaXR0ZW4gUlggc3RhdHVzIGRlc2Ny
aXB0b3JzIGFuZCBUWA0KPiBod19jb25zdW1lciBpbmRpY2VzLCBhbmQgaXNzdWUgZG1hX3JtYigp
IGJlZm9yZSByZWFkaW5nIHRoZSByZXN0IG9mIHRoZQ0KPiBkZXNjcmlwdG9yIG9yIGZyZWVpbmcg
Y29tcGxldGVkIFRYIGJ1ZmZlcnMuDQo+IA0KPiBPbmx5IGV4ZWN1dGUgZG1hX3JtYigpIGluIG5l
dHhlbl9wcm9jZXNzX2NtZF9yaW5nKCkgd2hlbiB0aGVyZSBhcmUNCj4gYWN0dWFsbHkgVFggY29t
cGxldGlvbnMgdG8gcHJvY2VzcyAoc3dfY29uc3VtZXIgIT0gaHdfY29uc3VtZXIpLCBhdm9pZGlu
Zw0KPiB0aGUgYmFycmllciBvbiB0aGUgY29tbW9uIFJYLW9ubHkgaW50ZXJydXB0IHBhdGguDQo+
IA0KPiBTaWduZWQtb2ZmLWJ5OiBIZXJtYW4gU2VtZW5vZmYgPEdlcm1hbkFpemVrQHlhbmRleC5y
dT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9u
aWNfaW5pdC5jIHwgMTAgKysrKysrKy0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9u
cygrKSwgMyBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhl
cm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfaW5pdC5jDQo+IGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvcWxvZ2ljL25ldHhlbi9uZXR4ZW5fbmljX2luaXQuYw0KPiBpbmRleCBhYjVlNmYyYTMz
ZmEuLmY4NDE0YzJlMmRiMCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvcWxv
Z2ljL25ldHhlbi9uZXR4ZW5fbmljX2luaXQuYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5l
dC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfaW5pdC5jDQo+IEBAIC0xNzAzLDExICsxNzAzLDEy
IEBAIG5ldHhlbl9wcm9jZXNzX3Jjdl9yaW5nKHN0cnVjdA0KPiBueF9ob3N0X3Nkc19yaW5nICpz
ZHNfcmluZywgaW50IG1heCkNCj4gDQo+ICAgd2hpbGUgKGNvdW50IDwgbWF4KSB7DQo+ICAgZGVz
YyA9ICZzZHNfcmluZy0+ZGVzY19oZWFkW2NvbnN1bWVyXTsNCj4gLSBzdHNfZGF0YTAgPSBsZTY0
X3RvX2NwdShkZXNjLT5zdGF0dXNfZGVzY19kYXRhWzBdKTsNCj4gKyBzdHNfZGF0YTAgPSBsZTY0
X3RvX2NwdShSRUFEX09OQ0UoZGVzYy0+c3RhdHVzX2Rlc2NfZGF0YVswXSkpOw0KPiANCj4gICBp
ZiAoIShzdHNfZGF0YTAgJiBTVEFUVVNfT1dORVJfSE9TVCkpDQo+ICAgYnJlYWs7DQo+IA0KPiAr
IGRtYV9ybWIoKTsNCj4gICBwcmVmZXRjaCgmc2RzX3JpbmctPmRlc2NfaGVhZFtnZXRfbmV4dF9p
bmRleChjb25zdW1lciwNCj4gICAgICAgc2RzX3JpbmctPm51bV9kZXNjKV0pOw0KPiANCj4gQEAg
LTE3OTksNyArMTgwMCwxMCBAQCBpbnQgbmV0eGVuX3Byb2Nlc3NfY21kX3Jpbmcoc3RydWN0DQo+
IG5ldHhlbl9hZGFwdGVyICphZGFwdGVyLCBpbnQgYnVkZ2V0KQ0KPiAgIHJldHVybiAxOw0KPiAN
Cj4gICBzd19jb25zdW1lciA9IHR4X3JpbmctPnN3X2NvbnN1bWVyOw0KPiAtIGh3X2NvbnN1bWVy
ID0gbGUzMl90b19jcHUoKih0eF9yaW5nLT5od19jb25zdW1lcikpOw0KPiArIGh3X2NvbnN1bWVy
ID0gbGUzMl90b19jcHUoUkVBRF9PTkNFKCp0eF9yaW5nLT5od19jb25zdW1lcikpOw0KPiArDQo+
ICsgaWYgKHN3X2NvbnN1bWVyICE9IGh3X2NvbnN1bWVyKQ0KPiArIGRtYV9ybWIoKTsNCj4gDQo+
ICAgd2hpbGUgKHN3X2NvbnN1bWVyICE9IGh3X2NvbnN1bWVyKSB7DQo+ICAgYnVmZmVyID0gJnR4
X3JpbmctPmNtZF9idWZfYXJyW3N3X2NvbnN1bWVyXTsNCj4gQEAgLTE4NTMsNyArMTg1Nyw3IEBA
IGludCBuZXR4ZW5fcHJvY2Vzc19jbWRfcmluZyhzdHJ1Y3QNCj4gbmV0eGVuX2FkYXB0ZXIgKmFk
YXB0ZXIsIGludCBidWRnZXQpDQo+ICAgKiBUaGVyZSBpcyBzdGlsbCBhIHBvc3NpYmxlIHJhY2Ug
Y29uZGl0aW9uIGFuZCB0aGUgaG9zdCBjb3VsZCBtaXNzIGFuDQo+ICAgKiBpbnRlcnJ1cHQuIFRo
ZSBjYXJkIGhhcyB0byB0YWtlIGNhcmUgb2YgdGhpcy4NCj4gICAqLw0KPiAtIGh3X2NvbnN1bWVy
ID0gbGUzMl90b19jcHUoKih0eF9yaW5nLT5od19jb25zdW1lcikpOw0KPiArIGh3X2NvbnN1bWVy
ID0gbGUzMl90b19jcHUoUkVBRF9PTkNFKCp0eF9yaW5nLT5od19jb25zdW1lcikpOw0KPiAgIGRv
bmUgPSAoc3dfY29uc3VtZXIgPT0gaHdfY29uc3VtZXIpOw0KPiAgIHNwaW5fdW5sb2NrX2JoKCZh
ZGFwdGVyLT50eF9jbGVhbl9sb2NrKTsNCj4gDQo+IC0tDQo+IDIuNTUuMA0KUmV2aWV3ZWQtYnk6
IFNhZWVkIEJzaGFyYSA8c2FlZWRiQGFtYXpvbi5jb20+DQoNCg==
