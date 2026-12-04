Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385671;
	b=STYdVVPdLUjNf7YYHLQrIbpC9CfqPpC18yk+Y/rqHhePKhJzO3enA8HwPuMOC6+wHgiP
	 js69cyyt/fAqIj7m2OU8NXasQ5lAxOKouWixou9k2z7FsGQPDfuqv8qWW6po8XOHM6sTU
	 4A+V55LJvFwWrBLrnrKO2hD8Tg34BvNESqFMHQLYzQwb97OpM/g5EsBlNGHQK7xoGnbvg
	 ktj8gvR0PFe1tKWE+Wn3xqTgAwsMNbqM/iEClhf29GxcglXWXkmDHUTaoS7V5EDvPRpuD
	 X69YQkX+qekCf4/xj47Hs4DQLq6NMFTTW38pTOpR7d6Af5heYLBVFhMni5pLz6wv5zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=KLJ2oGt5wQDJuBG8ZrzkTu+yL8PJ6EC9srQXyZtaZTQ=;
	b=METUsF2vk5YJjWuNmj7MRCthxt3zjQGPge67U3qlLfFZNI/v1mUDtS8c7p+XzWT0TWpK
	 8Bj16hgU4B6C9GEwHZ52MvlPwB4uQmhaquxBY8VW0GLQfER+/IUKSWbwxVfAawEl0ACJD
	 iRt7QlTFRqozK9vpY5E+3+tOx1ideUvSvdTyXZrtP0WThO/8fAOY+vQhg8bD/NlBlFtyD
	 +ZU9csbkIMU/BFor/z+8fqqoLHUAjj1c1ax8xhs7OyjP8T+sIub4b+4QclSFXhfNnhCXd
	 4W3S+ALR/ir2uei7bJ0sWAwiEwqCawWpdDjRHgdLJNVsUh+LAfh1UociYVMN35P/e2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZmgbGvhk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EDC606A322;
	Fri,  4 Dec 2026 12:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZmgbGvhk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796385671; x=1827921671;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KLJ2oGt5wQDJuBG8ZrzkTu+yL8PJ6EC9srQXyZtaZTQ=;
  b=ZmgbGvhkFf7R1Wv+efNbXaukXhxaaJl80EGrr4f+j2AQ8L1Wp6QM9+Bz
   +EBqCRxkxw61+4EW50bkgiEq/y30NbaDcYQApgElcMgPFpokcICkbk3DO
   lVvGsTu8uncyOXiZjiBiirIWmO7ynLIw0vmVZl4W6eX05l2wN2OsPQaYI
   oRRBV3THVvhrEg01gWyj810HOQwyoJxw6hzkSJzTPSYb+dEEmvAksYd2o
   +/bU6f5aATM18PlJhwkU05aXfZWt9S6BpK60hPEK4JDK1yPnJ6wpAGa+C
   WbUN/fESDF58z3cnG+njg+u0wRtFwoMEIO8FmKzH4wpORKQduvcv2lYRL
   g==;
X-CSE-ConnectionGUID: jfWmMYNTTki314hUHuYWjg==
X-CSE-MsgGUID: jpGBhwdeQqegjd9bcsEIaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5365676"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5365676"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:01:08 -0800
X-CSE-ConnectionGUID: /QnA0uDHSQ+GNgyQcLFCSA==
X-CSE-MsgGUID: r0NYBH4mROaDHyR5unBZqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14353430"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:01:07 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:01:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:01:06 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.17) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:01:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZeYLK++rHUWlhBWFYereeJ9fl2uo/LGQDgZf51glYZMBKViGa+mjkn5EJBlSa7LKO12aoWd2krI51hYp2J1T0CyrYFFD9v+p+aScGi8ZNnp9naDPtK9Fv2cFCiOp2z+jddos8PO6ocG6Y4n4oXTVAuwZXBlyMO8bTpL+b7mo9vlBgDESBcU8QadLw6t67dQdGRkpA3qFnFRHTYbkipE5i63uTgu2AS/+lT74Xu7CKFpAFa8v9KOEdcXDUQQDIG0dbI5QG23UY699U24nVPiCe5j5+JdGI2lNE8otyXr9CxOTf4u0JcaQsVITm4DYizhNnfM+u1o/cOqnrHIw/StFBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KLJ2oGt5wQDJuBG8ZrzkTu+yL8PJ6EC9srQXyZtaZTQ=;
 b=QbBmomCxY27uMPOBEoLomJb40daGWNW59BKJ12PdxDO4gGqntYhALQcoVq+e3QEooBu6W5Ih9DYCTNkLQ87I736/omneDrX28goTndZjXVSlvOYyyF0vF9kzRgAyR3msqiIdOJoDmmHfszjDJaDzxP283SSnnIiVX7K98jYekmCwAXov085hfovpcWKHOJm7e6X7LzIEjk6wNurG/r3bySVlLFqLBMoTWyYA7i0UcZtMsgqZPP5Egton52f64iGCSlNHxp1YKEjuha2jAmUTbcEaNjeZMFeMesmb/nsJwh95TK80dxR1PR6OWUMpFfDFVCcmhLpNGoJE7yP+8sushw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by SJ0PR11MB4893.namprd11.prod.outlook.com (2603:10b6:a03:2ac::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:00:57 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:00:52 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: "Vecera, Ivan" <ivecera@redhat.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Donald Hunter <donald.hunter@gmail.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"Lobakin, Aleksander" <aleksander.lobakin@intel.com>, Richard Cochran
	<richardcochran@gmail.com>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, Min Li <min.li@microchip.com>, "Nitka,
 Grzegorz" <grzegorz.nitka@intel.com>, Karol Kolacinski
	<karol.kolacinski@intel.com>, Saeed Mahameed <saeedm@nvidia.com>, "Tariq
 Toukan" <tariqt@nvidia.com>, "Oros, Petr" <poros@redhat.com>
Subject: RE: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
Thread-Topic: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
Thread-Index: AQHdfeVWUBXyi0A7gkaspdUIgAd87LdLnKCg
Date: Fri, 4 Dec 2026 12:00:52 +0000
Message-ID: <MW4PR11MB6984F03386BB443ABE4CD5309B4A2@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261126203231.934632-1-ivecera@redhat.com>
In-Reply-To: <20261126203231.934632-1-ivecera@redhat.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|SJ0PR11MB4893:EE_
x-ms-office365-filtering-correlation-id: 8e1852b9-361a-4422-cd02-08df51fe3e87
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261102130727099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|11063799006|5023799004|3023799007;
x-microsoft-antispam-message-info: OmrIMcJF66wmniXNsJ6gQOF/DF66F00gr7wt8jsEsnmnyv4xrlgwTYmRqr5EP8frMvjsuL+pZM29k13uq0v5noYZRMHIJ7pufDPYyvhLm4/asHHMcOxqTK/55pVdjW/BA2QXs2temiZ3Oy1PftyuDHLRTJNULpCIuzVslUifvpypIePtuqkNJAL/mT+13A9csLKfK0uxpGq6tia3kXT2GQLJDtQ1U0hENaC8llh62388i6vogjpU+z3cFdP9lIjmzvhT4unUdBGP/nEofkPndyBylt7G54paDLSEHZBFqeJb5GDCx1NvPenePWanutYll6qXr9fb1Pr11GSP0aGPDZ0EOwNigVieX1+iVcIGndv3NJaUGK8ULhDtxmzxAVN/r1+Z9S3Y+vXNQVYBiqBmcnJHHMmK7KcFt58uMo6ICXerJKeIfuSDTCco3ITe7dlrETmjo1WQkzWV9UyxMIxOO6ZdGctYoFzJmEIVUe0oOs+Fx44ujWaL8peHurb8Da5ixSoLpy7j8Abfb73D+TyRgAMmORSkmexK8O129EQa5FxbXKjnoffhKsLmXMOShw6llEGV0SHpQyZiEiFRmcdwvAgbBCCLn6dZVNjgwy4hXshKArhClV2ee7t3ATvF63WrpPEbAKRQsqLm8L5BWG8qBQSBuZZL179g9Ilt59neMrY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6984.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?YqDH1MG0Q6yES9pUrA4JyVd0Z2fRVPUMA405/xvkFhL9dE8AanxnCcr4f1yZ?=
 =?us-ascii?Q?YTDahP9rWjrVMzFkOvoMuNmWc/TOUtQzG9T1ifoV5HLk8mBWiVwn3rBgFl5+?=
 =?us-ascii?Q?/UQtWdhzELcvQsX0Qv4TP6Uo6nIiDG2fZGn0/5iFyYuSZkF6jm1yEpok3TvT?=
 =?us-ascii?Q?+87o9WkkzTULlvPdyXRQ2OemkgjV6JOfP7VzwmEquot9HeJbgc53XhN9thkX?=
 =?us-ascii?Q?cGsmBYDxhThS16JslQPa5Eb4ZEp3WMBarlXiDXAX1yoThquxZop8IGZGSBlF?=
 =?us-ascii?Q?KrxwT/Se4onXT9icnObHnsP69IDb+m/H1eng6mANW8Hca80Y3UQXe+cjyGVU?=
 =?us-ascii?Q?6IPjJffk8XF2XBZzWTX/JLOVmHSbgb/uedQgR8IV89RhJYf+QMRgqW+9lG2f?=
 =?us-ascii?Q?nIeEiBO4pAFyqKviHLTs5RvpiqxH23Q4psS2i+YWuU09xtNerQVusOg4bvNZ?=
 =?us-ascii?Q?3a+I6HxGKYUKNc4rAUYWbvtiHhou2WP7SviZtPHy49vC+vEvbPtGaVbJ52/W?=
 =?us-ascii?Q?x+jAc57r/P6nhxDDQs7BlrYdqana+xdMQGbipvCuBkMyHMoVHmCOwrSF8Mhg?=
 =?us-ascii?Q?0AWL96M3/3oqRZ5KQ1k5ABylNuZp+JUmorJV/l4zc3o+1U9pyt2J/XkWJapL?=
 =?us-ascii?Q?7E+EIINe2anMmG54lTad/Ie2LXXM7C8Efco2rDX1Td/I5ZxSyjSl+5FjkNUR?=
 =?us-ascii?Q?mb6TwwjUn9QibGjMmrOJBKA7ozqb8TKJt3nSE52pG14s1kM2stNO4ZL585dt?=
 =?us-ascii?Q?rlkIHN9So1kspBaf0ecMlTg6Lt5npIAOdPhxwdmGCXJRK6SLnVUAhtMK1ej5?=
 =?us-ascii?Q?QjJ6X78tpWjeB41pTfup1/uo/oxtTeA/BD2q+cUsHGzxhQDSdR7P9gKCYxE9?=
 =?us-ascii?Q?kj1Boz9RrtU4TC9QGIQSdbh8G5ht1aIiXNM41zdUCCLH0Pr/apbNWX0JKEDY?=
 =?us-ascii?Q?+B6mjq9bMUNRLblTXpHmQpMokZfKoUgUUrVnyKn28n6VXH1O4Ks3alg3XguN?=
 =?us-ascii?Q?54aHTDqFmNnzq4anbS+CfxhMGLszwTUTrFllvuBhafxX3BuwpsNsfiCex0U4?=
 =?us-ascii?Q?OquHjqGzy28lvuVWyuWZljPXqgMToxTxGlIZrS/e2jNtF0YUHY9XCB6Cr7zr?=
 =?us-ascii?Q?5IZ5oF03KfhrBPZ/o6bmTHCt8RXVEIWbFffT986SQ7w6L4/k5t3KyPKVL3pu?=
 =?us-ascii?Q?wHk0VNFM9H9SON3wLsV/K2tcoR+s1X1pGihVW1jet5KNxWl+oaKoyYXtJMR7?=
 =?us-ascii?Q?YXMxqpT7etQlP5AS3C0g9RWmh6cyBInUHp8H5imwin16kiDY5AoFoFpHLHER?=
 =?us-ascii?Q?RyArparJV6lqhfvZj1VjaJ/Z9iBP2yKBUOhSUA4viYfoc9pUXfG1+YgiL4a5?=
 =?us-ascii?Q?RIT0PtWknUkcU6p8o5+M5OY3VfUDKX2e+0f7qNzGiPCxsIOEbtS+/9xwP25n?=
 =?us-ascii?Q?zswBRRJmmXLVBfYDPA7mjxqUyxNA2Oz4tVbbOk5JlYNqm5+ClpDwwFm0be0A?=
 =?us-ascii?Q?y/0yE+zttJSivRevDEG8Q/2IRQzqS4AVit96DJ8kBNn7skvWni88kt+3jywH?=
 =?us-ascii?Q?WhKBsE3roVSXrEQRyoSZh1MtwS8mxUjht/qql9Pk+9gk4w+QwwbFn82EHpwR?=
 =?us-ascii?Q?5IWoU+h4OHmW3K9Bc3OFML1lqcBFAbwNyjFUXUj50h5vXcGTDa9nlO4dsdbJ?=
 =?us-ascii?Q?j97zYE/4eZj7rpu+aK4FGt2CbnKEEKZliDPm2mOoH6Q2PxSMZXH0C5cBIglT?=
 =?us-ascii?Q?35xplIntXNek1iB2/tXCOSvBKathgvc=3D?=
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
X-Exchange-RoutingPolicyChecked: Nd9ogKrPIxfBbRxILyum6AfyjImS4C1SdnRZpHiYgVXkVAD0Myj+R8W24JlsJxCoByqyAHN4zOn++wdNlG3HWCpWTuYzIgdVuwRWz/BvPUxz2kWXm6xRTwab6lwRcHU2FzWGjOLIpryiDRTqyjZPsiPHk+FIc8OQLZWm08MzgBnuPvQVdLBTHqAV5H14oSM2vYxmviF2ttndQLs7nPZu/tbMCRP3vHJrvTk1i8HwGdclke8IJMZtRltG58QFmJRpVdC9LVTuLAS5IAsWb4956YONwejC1fjQrckxMhssqdd/ede0nLPfS2UWsTFbNyVyZX9qWQ4MjzRNlgXR5ggZ/g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e1852b9-361a-4422-cd02-08df51fe3e87
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 12:00:52.2300
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uvWWYCIWzoTlkVIYPxPfuytMF3EBqT4oDeIsYaPclOT4xm7xf+QW8YXwzsfrreHE5xhyqrkIZ28MVxeVTvhUab/V14hpv71OYAGRB5TLV4E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4893
X-OriginatorOrg: intel.com

>From: Ivan Vecera <ivecera@redhat.com>
>Sent: Thursday, November 26, 2026 9:32 PM
>
>Sorry for the size, I know 19 patches is over the netdev limit of 15.
>For the RFC I kept each step in its own patch, so all the changes are
>easy to see one by one. The final series will squash some of them.
>
>In the thread on "dpll: do not serialize driver callbacks under global
>dpll_lock" [1], Jakub was not convinced: relations between DPLL objects
>are hard to follow, objects of one driver plug into objects of another,
>and the driver API should be much more "dummy-proof" [2]. Vadim agreed
>and asked to step back, because the subsystem was shaped to model one
>NIC family and is getting more complex for its next generation [3].
>Jiri agreed with Vadim [4]. This RFC removes the sharing of pin objects
>between drivers instead of picking a lock scheme for it.
>
>Problems in DPLL today
>Model:
>- One pin, two owners: on E825, ice registers zl3073x output pins with
>  its DPLLs (c191b319f208) and hangs its recovered clock pins under
>  zl3073x inputs, so one request runs callbacks of two drivers.
>- Per-registration needs on one object: a state change bypass for
>  firmware node pins (521b6d5de08d), zl3073x inputs typed MUX although
>  the mux is in the NIC, one pin that is both an output and an input.
>Driver API:
>- ice waits for the zl3073x pins on a notifier chain (2be467588d6b) and
>  holds references to them, so probe order and lifetime are its job.
>- Core code exists only for that: the owner check exception, the
>  notifier source id (0bf47f722fa9), the owner ref selection
>  (2c1bd78dc8e2, 84e85c325e5e) and a cached module name.
>- Callbacks run under dpll_lock and must use __dpll_*_change_ntf(),
>  notifications go out without driver locks. Only comments say so.
>Locking:
>- dpll_lock serializes every callback of every driver. With a dual NAC
>  E825 and a ZL80132B, ice DPLL requests during zl3073x ToD writes took
>  a median of 1448 ms, at most 3.9 s (idle 0.1 ms). zl3073x is narrowing
>  its waits, but callbacks that wait for hardware stay (planned zl3073x
>  resync, up to 1 s; mlx5 commands, 60 s timeout).
>- No lock scheme fits pins shared between drivers. Options A-E from the
>  thread each cost something, from callbacks invisible to lockdep (A)
>  to one domain for everything connected, the global lock again (D).
>Fragility: 13 fixes in a year in the (un)register, on-pin and
>notification paths, e.g. 32239d600236, df0ba51ccf87, 1a2292101c0d.
>
>All of these come from one dpll_pin being both a pad of a chip and a
>wire on the board, so two drivers end up sharing one object.
>
>Proposal
>- I1: a pin is registered only with DPLLs and parent pins of its owner,
>  the module and clock_id it was created with. The core enforces it.
>- I2: so a request about an object runs only its owner's callbacks.
>- I3: a wire between pins of two devices is a link. The driver of one
>  end adds it to its own pin with dpll_pin_link_add() and names the
>  other end by its firmware node, so no driver holds a pin of another.
>- I4: a link is only a wire, with no state and no callbacks. pin-get
>  reports DPLL_A_PIN_LINK with the peer id for both pins while both are
>  registered, the peer is notified when one of them comes or goes.
>On E825 this covers the TX reference (zl3073x output to the ice TXC
>DPLL), the time reference (zl3073x output to the ice TSPLL) and the
>recovered clock crossbar: two ice mux devices, one per CGU output, with
>the port pins as inputs and outputs linked with zl3073x inputs.
>
>This removes the model and driver API problems and options A-E. The
>code of one fix is gone, the cross-owner cases behind other fixes cannot
>happen. The stall and unenforced rules stay, per-owner locks become
>possible. Not addressed: a netdev names only its recovered clock pin.
>

Hi Ivan, Looks good at least in theory :)

>For a driver
>TX reference and recovered clock, before and after (the first PF of the
>adapter creates the muxes):
>

This is where first confusion comes, I don't get the examples, you
Mention 'before and after', don't see this here, probably needs a fix
on a proper submission.

>  pin =3D fwnode_dpll_pin_find(fwnode, &tracker); /* or wait for it */
>  dpll_pin_register(txc_dpll, pin, &txclk_ops, priv);
>  dpll_pin_on_pin_register(zl_input, rclk_pin, &rclk_ops, priv);
>
>  pin =3D dpll_pin_get(txc_clock_id, idx, THIS_MODULE, &prop, &tracker);
>  dpll_pin_link_add(pin, fwnode);
>  dpll_pin_register(txc_dpll, pin, &txclk_ops, priv);
>  dpll_device_register(mux, DPLL_TYPE_GENERIC, &mux_ops, adapter_mux);
>  dpll_pin_link_add(mux_out, rclk_fwnode);
>  dpll_pin_register(mux, mux_out, &out_ops, adapter_mux);
>  dpll_pin_register(mux, rclk_pin, &rclk_ops, priv);
>

Why mux is a device if we already have mux type pins?
Without a dpll-device the pins are not visible? It is the only reason?

>For user space (ids from the GNR-D below)
>The zl3073x output OUT3 (id 36) no longer lists the ice TXC DPLLs as
>parents; it is linked with the EXT_SYNCE pins of the eight PFs, which
>are inputs of their TXC DPLLs:
>
>  {'id': 36, 'module-name': 'zl3073x', 'package-label': 'OUT3',
>   'parent-device': [{'parent-id': 11, 'direction': 'output', ...}],
>   'link': [{'id': 4}, {'id': 8}, ..., {'id': 26}]}

A attribute name 'link' seems a bit confusing as id is used for both
dplls and pins, we could make sure that link refers explicitly only
to pins and means only that within docs.

>  {'id': 4, 'module-name': 'ice', 'board-label': 'EXT_SYNCE',
>   'parent-device': [{'parent-id': 1, 'direction': 'input', ...}],
>   'link': [{'id': 36}]}

>
>The port pin of eno1np0 (id 2) had the zl3073x inputs as parent pins.
>It is now an input of the muxes 2 and 3, and RCLK0 (id 0) is linked
>with REF1P (id 29):
>
>  {'id': 2, 'module-name': 'ice', 'type': 'synce-eth-port',
>   'parent-device': [{'parent-id': 2, 'state': 'connected', ...},
>                     {'parent-id': 3, 'state': 'disconnected', ...}]}
>  {'id': 0, 'board-label': 'RCLK0', 'link': [{'id': 29}], ...}
>
>pin-set {"id": 2, "parent-device": {"parent-id": 2, "state":
>"connected"}} routes the port and disconnects the one routed before.
>The clock-id of the port pin is the adapter index instead of the DSN.
>The E825 pins exist without zl3073x too.
>
>What it removes
>Core: everything under driver API above, cross-owner on-pin registration
>is rejected. ice: the notifier work, the firmware node parent pins and
>the foreign pin references. The tolerance for a DPLL without
>registrations (33f016b23a21) stays: on E810 the recovered clock pins of
>the PFs without the CGU stay registered with the DPLLs of the PF with
>the CGU when that PF goes first.
>
>  core (dpll_core, dpll_netlink, dpll.h)  +224/-173
>  ice                                     +727/-503
>  KUnit tests and build                   +563
>  docs, spec, uapi                        +69
>  exported symbols 21 -> 20 (+2 for KUnit only), ops unchanged
>
>ice grows, as the PFs of an ASIC share the muxes and the adapter
>records the routing. An E825 with N ports had N+1 DPLL devices (TXC per
>port, TSPLL) and 2N ice pins, now N+3 devices and 3N+3 ice pins. A mux
>is not a DPLL, but the generic type is for devices outside the EEC and
>PPS classes, and two driver-local devices replace two core mechanisms:
>cross-owner on-pin registration and a MUX parent of another driver.
>
>Locking series: v3 is on hold until the direction is agreed. On top of
>this the rule for drivers becomes "your callbacks run under your lock",
>and options A-E are not needed.
>
>Status: W=3D1 build at every patch, full build, sparse, kernel-doc,
>ynl-regen, htmldocs, KUnit (12 tests, UML, lockdep). Tested on a GNR-D
>platform with a dual NAC E825 and a ZL80132B: links, routing of all
>eight ports with notifications, the recovered clock at the zl3073x
>inputs, PF reset, CORER, GLOBR, PF unbind and bind, zl3073x reload and
>the TX reference; the test script and its results are in [5]. Not
>tested: EMPR, and the recovered clock of the second NAC, whose ports had
>no link. Prepared with the help of an AI coding assistant.
>
>Questions
>1. The E825 TX reference and recovered clock views change. Fine, or
>   should netlink translate the old view?

We shall never break userspace, right?

>2. Is a mux fine as a generic DPLL device that reports locked while it
>   routes a port, and are N+3 DPLL devices for N ports fine?

Not sure if the number of dplls itself is problematic but number of the
same type could be, in the end user needs a way to determine which is which=
.

Mux type pin is still there, why not use it, could link the pin and
such linked pin is available for userspace as long as the linked is?

>3. The two muxes share module, clock-id and type, so device-id-get
>   finds neither. Is finding them through their output pins enough?

Yeah, that's some issue I was thinking ad.2, seems a bit problematic to me.

>4. The firmware still types the zl3073x inputs as MUX. Leave it?

The idea is that mux is moved away from zl right? But this seems fine as
long as it links with mux-type something.

>5. The ice pin does not know the frequency on the wire. Omit it, as
>   now, or read it from a firmware node property?

This could be also a problem for some designs, frequency may change due to
link speed changes, as we design time-critical stuff we shall be sure that
it would be possible in the future to read/write the frequency from driver
over the linked pin?

>6. Should the locking series be rebased on top of this?
>

Those needs to be serialized?

Thanks!
Arkadiusz

>[1] https://lore.kernel.org/netdev/20261111164021.273409-1-
>ivecera@redhat.com/
>[2] https://lore.kernel.org/netdev/20261119133851.3f25074c@kernel.org/
>[3] https://lore.kernel.org/netdev/ff8b63b7-b943-444a-bd37-
>b6fb493b5d9f@linux.dev/
>[4] https://lore.kernel.org/netdev/awMP9Gj3Xhia0ZeI@FV6GYCPJ69/
>[5] https://gist.github.com/ivecera/b31f67adac6deac318719bbe0f282707
>
>Ivan Vecera (19):
>  dpll: add pin links
>  dpll: report pin links
>  dpll: notify linked pins when a pin is registered or unregistered
>  dpll: add KUnit tests for pin links
>  ice: dpll: use own pins for the TX and time references
>  ice: dpll: drop the filter of notifications from own registrations
>  dpll: register pins only with a DPLL of their owner
>  dpll: drop the state change exception for pins with a firmware node
>  dpll: drop the source clock id from pin notifications
>  dpll: drop device events from the in-kernel notifier
>  dpll: drop the cached module name of a pin
>  ice: dpll: track the E825 recovered clock routing in the adapter
>  ice: dpll: register the E825 recovered clock muxes as DPLL devices
>  ice: dpll: route the E825 recovered clock through the mux devices
>  dpll: register pins only with a parent pin of their owner
>  dpll: drop the in-kernel notifier chain
>  dpll: require a registered DPLL for pin registration
>  dpll: drop the owner reference selection of pins
>  dpll: add KUnit tests for the pin owner checks
>
> Documentation/driver-api/dpll.rst            |   53 +
> Documentation/netlink/specs/dpll.yaml        |   15 +
> drivers/dpll/.kunitconfig                    |    5 +
> drivers/dpll/Kconfig                         |   18 +
> drivers/dpll/Makefile                        |    2 +
> drivers/dpll/dpll_core.c                     |  253 ++--
> drivers/dpll/dpll_core.h                     |   20 +-
> drivers/dpll/dpll_netlink.c                  |   82 +-
> drivers/dpll/dpll_netlink.h                  |   10 +-
> drivers/dpll/tests/dpll_kunit.c              |  538 ++++++++
> drivers/net/ethernet/intel/ice/ice_adapter.c |    3 +-
> drivers/net/ethernet/intel/ice/ice_adapter.h |   33 +
> drivers/net/ethernet/intel/ice/ice_dpll.c    | 1175 ++++++++++--------
> drivers/net/ethernet/intel/ice/ice_dpll.h    |   11 +-
> drivers/net/ethernet/intel/ice/ice_ptp_hw.c  |    8 -
> include/linux/dpll.h                         |   32 +-
> include/uapi/linux/dpll.h                    |    1 +
> 17 files changed, 1583 insertions(+), 676 deletions(-)
> create mode 100644 drivers/dpll/.kunitconfig
> create mode 100644 drivers/dpll/tests/dpll_kunit.c
>
>
>base-commit: 2388bb763e323442f4dd8189238ac0c5f334c4a0
>--
>2.56.1
>

