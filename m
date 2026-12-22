Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948467;
	b=t4VA6mzYyEn03kSpipgDIHUXC3Wh/N6Wq/PF+E0JODUQpQ+tGMSluUxotzhgWlb2rDDd
	 wpDShWz9jXGPOIIYqY51txrolk73KUXEVRJL74PpvWUm67pFSLD75wyfDl6PWZSC5rBYy
	 Q1s//swEOuQmBpxKrxjyyEpt2ZmiQB0HbofbBAsnb1LVwBf8js3B9Ftjrx0IW3r8TrHif
	 6/KxznIHgAEYPgFyyMOVQZP5r6JxfsR8lMVTARHV551+4p5Kud9Y4wm5lfy4DI3MEf7I6
	 jbY+RQ39qWFWXoOlvjpr+BFi2L+Z3cAbSSuPw1qooK+5WvvhZrP5s6QQBobYE6FQgxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948467;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=qxqO204cUX1w8J8YHVQ8DSwT220Lzpw9SgKUbWV5YVw=;
	b=G5nXDkmCK3F8BC52ZUG7t6j/lLjOEkfCrdpU9mQhskIjiD1Qyul4hGHg2XXUcxowNTbd
	 v+6b29smVgi/cFH/iFvtXN5m8wYxr7FUjZRD4GWqmlV1CGm+wkzESFwUehiHioABsq9NO
	 qqi9PBkaLHrjY0EZtvWAH7r0jpzvoIufhxiN3B7a25KDr3KX4GyvQjEaMTeCRmJK90ryr
	 V0C4pmmPKvhEE3AMOwzsqeJdcL6wZAtX7b79myvfoEMsm20PktQERQB93JhWt6WsvGIBX
	 YzpAONd9UJJfL/1rjkstugZvnAhej2Fc8rtiRgn55UqnSuDdUbYRdCqlvOlBkSp6kxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWWmuskG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA51A606A336;
	Tue, 22 Dec 2026 14:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA51A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWWmuskG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797948466; x=1829484466;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CjsAv2qw8gDIKawUvj42TB9EF+ECod8aBZ66lc+KUr8=;
  b=FWWmuskGHsNiUxa9QbW3jx2uEuRLvvcCjBquWfov1gAYRPE+KZZ26zmo
   vNws7mytaP3cWFSq0/wtOMvwnUDWnfzRs08A2Q7wTcCIeNZoFNxqJBFhw
   5oOQgKG46TmqfGcVoTFYTutdrv+sfOoXw42BLPyS5MG6QZMXZwLER7/w8
   jHFEu5zK4l1a+VnLuEK9zi7qQEakQRlTSdKkC/fTzXzvDfUxZZf12LyZQ
   W0AOfUvtG40h3sZMoJLMQmxdo/o1eZBmdZpvdpc9LsaAM8kgaRDTvejry
   hYgoTDAHzkMhE4Rr748aHDlyiJPq1ozhkUZOjLbB8jE1xFxek5tnFBDzk
   A==;
X-CSE-ConnectionGUID: vYISvY47QOOAx7dLM8WXTA==
X-CSE-MsgGUID: z0IhE+3YT6aJ9awtDe4QKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1017804"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1017804"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:07:39 -0800
X-CSE-ConnectionGUID: MgGPJjl+Trq82AjYAylcqg==
X-CSE-MsgGUID: EOob60PBRF+D7RapBNLwIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19597128"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:07:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:07:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:07:38 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.12) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:07:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t1TvhzE2uum6KZWjsX//itxcbYINJYgbkRyWqk/RfOt9L1Ky1Ririwjtk1Z0T7ESoeZMhVZgaFxHPEVm9YUrDGKtN/X3IdZGHr1xzOm6Y3qMgYV2qJtO+S9gvlwEs1/+zsLQOmKwi6rNwR/YedbvulYQRRnDuEkL/SDS3I8AkxFypyiAfvjLrth4Sz1CLkQz4eVXiT2zh784WljFGcJqmj5h1sPVh/HBjGd/clLopaNVRVshCqgGqbdFiRaMZECOTRNCMoWLGR4wH/aEorTlvbGHu84qN6A2KUH4bZPw2oLrEUzFv6BxNdw/Ef0goW6yELR9AA4+9sFfziYnC0+N3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qxqO204cUX1w8J8YHVQ8DSwT220Lzpw9SgKUbWV5YVw=;
 b=J8464mFRrYl/QZ7JaJhK8uk7fpYUS2V8gNe6vB32fFywrKQqyFy+7e9BYkmAXufSjfZJQo7R4i3yNinPdTaWYtxG2HPUHGH1rbGrvhUrBO88DlyhspwiB9BrfcOA8yubQnCkuILVblyB4O1n5UGtvaSTnt6TiNBlhVoRbDPtNR3KPDFyy7UECYECgOnpNEkY4JQT0pfGqBoSYCfsdBwnZISEfGhZm+mCV3kw8OH4kY4/Olru+Qj/DdrE0MJBwwVLoMD4BpIyFSrsu6AoHKVv7puce3jxVGvueGlxdwdPe/zIzuORXq815SrF878YHWtuEWDCFzMBKnvmfjsUpXEW/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SN7PR11MB7537.namprd11.prod.outlook.com
 (2603:10b6:806:348::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:07:23 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:07:23 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Luyao Bai <bailuyao1997@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Ahmed Zaki <ahmed.zaki@intel.com>, Marcin Szycik
	<marcin.szycik@linux.intel.com>, Simon Horman <horms@kernel.org>, "Samudrala,
 Sridhar" <sridhar.samudrala@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
 limit is reached
Thread-Topic: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
 limit is reached
Thread-Index: AQHdkhrMOeMONA1D9E6xuZK+CC3kKbdpF0Cw
Date: Tue, 22 Dec 2026 14:07:23 +0000
Message-ID: <CH3PR11MB5668954D61EB8278F4D4A44FFEE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261221235625.1020881-1-bailuyao1997@gmail.com>
In-Reply-To: <20261221235625.1020881-1-bailuyao1997@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SN7PR11MB7537:EE_
x-ms-office365-filtering-correlation-id: 6158bf64-4a27-4b27-0e20-08df6034e678
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|7416014|366016|1800799024|10067099003|261009223027099003|3023799007|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261022075727099003|38070700021|11063799006|56012099006|5023799004|6133799003|921020|18002099003|22082099003;
x-microsoft-antispam-message-info: ISPiXXov1iyrhM+SCP2AY5qViL5dGq0wO/t8xZTDqI9s8e/ZPflc21GdLONR2zjqmcu+eCETp8KKrho0f5zHL6XvmOqVV5GwTQ3nClc5ABvJFxH65shc4HyxrtvgEKdW6pXFLi9JGWelQrnllzGjf8QyO5fIgKD8dfc+Idf++bjhtj2GYuDCzug00bjRO0ZuMYGtWmhwok4j5a4VpZkmPOzs1i1aSNKrfz5DBERKHeot4m9I4L/kMLhG/w3b96TvAm0LQS1gm8KVzdwhJ3Ywv2BMGqO6nt0TFgI8tqNbK9F1CGkEgdhFfFb7ETbgC5eupW+8aE8mj24TBZuCQcMXoAmBphHKguL2Ls+/Og/sE2ZVe7apcP1KcYnCDNx0qeR3FGre8bzFYjLExh5oI/KJLLu7OXDP9HvHn4eybRADT1Uw9EGtE2+Q3SqKUvN+viP1+OERXQcCB9y/SjexCAAuOFLRjBN64xB3P2XcXeS8BC3ZEENhLRIOAgAZ6+4BEZ8PK0twRkwcpBEMPETjYG2sBFrivva+rnGVLConkUquI5RtrvpmTTmKv7azY5q7eqPD62ye7bi24PrLjEAj1eUix7ROckXGeOmbIogN786+eD/Q0WmM1TZwpfIyftTq1Twe71+gBZxjlQ4xzNKTqYwXcnI4xdEz/61tw6dJUOhCWu6Ji4mR+C8WFApu6LfBhgBIE9hpkdXMM3kXYzd8kf/TyVpJF5rwPvH7DannbwA8J1PBR1N11osiKkQyOkl5Zh7x
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(10067099003)(261009223027099003)(3023799007)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261022075727099003)(38070700021)(11063799006)(56012099006)(5023799004)(6133799003)(921020)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XXQfNINpjpEf40VJc32nOtQ+qxuyZGCzPCoCHQPgWPllUysdcf2snabw435M?=
 =?us-ascii?Q?u1dQkSOJB2zD1ViMJSIweea/GyEVk0qdKR4wu61GQ2mdtfrT/QOySK50aNAn?=
 =?us-ascii?Q?Dzxb6HMtpBPVAndm3MI07YDwYV2AhLHhHgSwetSBURILb0fwI+Uz8dt4pRZR?=
 =?us-ascii?Q?rEQWp/RKcvLX7U2tn09Pcu2+i6N375grgxLMDJlXhVXY4tRrGOW/zdVkfQw6?=
 =?us-ascii?Q?fiscAcewluL332JRt2/y7q+JRBuCMaYSPyBFwUjAjY5rG/rvt+g13X/UEHNJ?=
 =?us-ascii?Q?fwSF+kJ70ycXRx8NvVjBdnUbsfw9kj6aNgWB0XIc4f2nHJ6KRvIZWDGOIq2T?=
 =?us-ascii?Q?tFyawPd7rqQzXOVLZnuj66Pqj13Ixj+fDr07zKh5Tu+Kbw76qfd+2SMhGN/S?=
 =?us-ascii?Q?Si75kMJoAxl6rVFKEieMQSlCyaloadCZA0fuh6Q8C2VwG/vzO9am5HtPXWDc?=
 =?us-ascii?Q?KJV4ArXR9MdGmQeB1qpFiYsvcy4syuPNUYkB8i6OoLd8sIwBDdiOuiF53W0+?=
 =?us-ascii?Q?8JPZoO71XKNBp6DsIwWDeMAsYfBCbxWsUdXHMOL4BOes1Ey30ilwj3KSxjeg?=
 =?us-ascii?Q?SYdReZz07bM7QIBmnNDM6TaP97/4Tg7ISyEU90EDchXBFesYoha9jq2kFwD4?=
 =?us-ascii?Q?Q/DRVPGI7v3CcHi9Em7Cz1Y66a+DwVllbO/Drd8F890veslH1a9hU++9NWWT?=
 =?us-ascii?Q?tQBJLEK1qoEHCMTxnUr9zETNmE4WLxBFXrX6W8ZifWrEVjvnngmRH9DFtl0x?=
 =?us-ascii?Q?FnAcgC5UiqbszOO1gAc4R9In2IbaXN/snaSbQTtrC7jGfTzDHtJfeVrb6lz3?=
 =?us-ascii?Q?qOd9BEImA3yGMZH/yyC1eNsnuypnpajN73lQMPLvRk8QCzaucNZsfSX+iaRy?=
 =?us-ascii?Q?FLwjWaBBpVJiFhJPS2e2rI7d+0onMR9BL7OOpbbqHZwHebWIZFUvYexfU6iN?=
 =?us-ascii?Q?0H3DjgkW/mp5xcAKpvuWH0FrHp1kqT7a1SQ+AxXcuyztyX/aLwGCL0TbgeM+?=
 =?us-ascii?Q?pk4M7xFv9qeq8Z+xy1jqVpwSTePkTtFZfelLPLKt+MO63mGqPps2/CM9rx3O?=
 =?us-ascii?Q?alpfAQGrno407n8INCBJd7swYtD4WpX/0yVqCWjfT0EaVBLGr3cc4eC8rtSY?=
 =?us-ascii?Q?gW5ZBlYSY9bRejXg1Yxtvip4FvDAp4UEfW/Vbr6mNMZEKjCWwT55HLk43VAo?=
 =?us-ascii?Q?pFTXeLqOmP2CIwpeTst1azPVQmmNl0cgB2Y1bnFsmvqglEFUP75yE6Nto77e?=
 =?us-ascii?Q?98M3gP05u+HClCWlQ6QPPv35F4qHltzurUNvilOP8rkyNHNv1oRH7Nd95EoO?=
 =?us-ascii?Q?4Vjv39VIKzpe4rUqbMyJGeNK6CKScqB+Dfck0IK3v3vPxRecM2NqibGxxLJ5?=
 =?us-ascii?Q?RtZ7KoEZJ3axa+Sr6pIh6TOeeNJCfPtEXueb/wdG8gbOQBTqKhGDBtRslt+D?=
 =?us-ascii?Q?90zpkWgJY49eCIF/41OC6EWrg2NLfg2QhyvQ154aFqB3kvIOQi+8t5Hz93YC?=
 =?us-ascii?Q?u73IsMLC8mTpaKnHtCjk38BvMrxEVWX0SproM1EpBg47mH1DDbaV6JV1+HOT?=
 =?us-ascii?Q?gw0j6bhLTWGow0UNiCDpNEwdIIjczxDwVTnFeVtWMFStm0vcAMsAk8vLeH4W?=
 =?us-ascii?Q?2hqcgUoxnJAFlaDWKFKhXokbWadx51DEh41E/l/KWG5/jQI3mb8cmkHTitAO?=
 =?us-ascii?Q?yuBv83JJJPUNhecYd7vFsx2nugCz1O5w+UGDXLdRq3bhtTgvZdwV+EdDl0iX?=
 =?us-ascii?Q?fXiFdsATYmJ40IS6Otx1X24EizKCIxw=3D?=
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
X-Exchange-RoutingPolicyChecked: QyZsbPtftKE5ht6mZuAJ2uti8lSb2yinRdaOmSiaWMh0pAFiTSN77dFaXL8naoCKf0rzhOhsSa4YM/ezkSKc7KYJZFsyxjTvZO9PlMVHaIg82R8Cwdb6t2Oxwv3Ygs46NYAc7N4dRhMIfASUw8dh4pKEDKCAodaJlTFHtjnXCtViX7g/BLREUdxfO2jZ1L+Wh4VlxBWTS0Szfpa7aEYaSSovXPOGbUJ4eYCLBnx49YI0TIBLXiiKTQQJP6JtHus4B22P0ODHzSyNTpwyxwjw+gSdjCKP431KdUZx6H8N5+EqTp8cWCcV3TWOjr8bc8O7cPp//4lBLCRGhQJPKENIxQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6158bf64-4a27-4b27-0e20-08df6034e678
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 14:07:23.0247
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 62f9vCCcJvwJzPW1u94qHXzd+QgOYo0phRpa5jOaxz3Yfrumg3YSlOCMqq+xWBJA40jmbOAaRbD66xW9iV6AtO/I8gTaGRVjz6g7QNGBbLw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7537
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Luyao Bai <bailuyao1997@gmail.com>
> Sent: Tuesday, December 22, 2026 12:56 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Ahmed
> Zaki <ahmed.zaki@intel.com>; Marcin Szycik
> <marcin.szycik@linux.intel.com>; Simon Horman <horms@kernel.org>;
> Samudrala, Sridhar <sridhar.samudrala@intel.com>
> Cc: Lobakin, Aleksander <aleksander.lobakin@intel.com>; Fijalkowski,
> Maciej <maciej.fijalkowski@intel.com>; intel-wired-lan@lists.osuosl.org;
> netdev@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
> limit is reached
>=20
> iavf_add_cls_u32() allocates a struct iavf_fdir_fltr and passes it to
> iavf_fdir_add_fltr(), which takes ownership only when it links the
> filter into adapter->fdir_list_head. When the flow director limit
> (IAVF_MAX_FDIR_FILTERS, shared with the ethtool ntuple rules) is
> reached, it returns -ENOSPC without taking the filter, and
> iavf_add_cls_u32() returns that error without freeing it. Every further
> u32 offload request on that VF leaks one filter. Without skip_sw the tc
> command still succeeds, because cls_u32 then keeps the filter in
> software, so tc reports no error and only the driver's "Unable to add
> Flow Director filter" log line shows that something happened.
>=20
> Free the filter on the existing free_alloc path when
> iavf_fdir_add_fltr() fails, as iavf_add_fdir_ethtool() does.
>=20
> This was found with an experimental script that looks for functions that
> return the result of their last call directly although an earlier
> failure path in the same function frees something. We wrote it for a
> research project that turns review feedback on earlier kernel patches
> into search rules. The hit was then checked by an AI code review agent,
> and I confirmed it by reading the code.
>=20
> I have no VF to test on. I tested in a QEMU guest on v7.4-rc7-58-
> gdb76e4b3b62c with a test module that builds a struct iavf_adapter by
> hand and calls the unmodified iavf_setup_tc_block_cb(), the callback
> cls_u32 invokes, with TC_CLSU32_REPLACE_KNODE requests (one
> IPv4 destination key, drop action). After 128 accepted requests, 8 more
> were sent and logged one by one, and then 20000 more; all returned -
> ENOSPC. Without this patch none of these filters was freed (2792 bytes
> each, from kmalloc-4k): over the 20000 requests kmalloc-4k grew from 288
> to 20288 active objects and SUnreclaim from 11692 kB to 91772 kB. With
> this patch each one was freed before the call returned, and kmalloc-4k
> stayed at 280 active objects. Not tested on real hardware; there the
> path should be reached with hw-tc-offload on and more than 128 "tc
> filter add dev $VF ingress protocol ip u32 match ... skip_sw action
> drop" commands.
>=20
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: 623122ac1c40 ("iavf: add support for offloading tc U32 cls
> filters")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> ---
>  drivers/net/ethernet/intel/iavf/iavf_main.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>=20
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>=20
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>=20
> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c
> b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3..e5b01927d435 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
> @@ -4344,7 +4344,11 @@ static int iavf_add_cls_u32(struct iavf_adapter
> *adapter,
>=20
>  	fltr->vc_add_msg.vsi_id =3D adapter->vsi.id;
>  	fltr->cls_u32_handle =3D cls_u32->knode.handle;
> -	return iavf_fdir_add_fltr(adapter, fltr);
> +	status =3D iavf_fdir_add_fltr(adapter, fltr);
> +	if (status)
> +		goto free_alloc;
> +
> +	return 0;
>=20
>  free_alloc:
>  	kfree(fltr);
>=20
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> --
> 2.43.0

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
