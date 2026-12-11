Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994382;
	b=V3LLXAaRdugEjyygvM+U5AYdRMImenIeiElN73QgFuYjEPTFjxckizaAzvCMsy8MHJfk
	 KrrLf3qOnsq5bvCaBLEzAiklyryKrV4dFFPaOvvyV7NrUVsk9/u9YmCcvm/CLLmI5CuHn
	 pWkyxUMh7OyZFoyQ5kNXAo9Sp7uIz0k4uUmZ57ELVU+RRSxniXmREy7ON8fD2Cfw4/+Xn
	 N3xsiBFs9+5DEV9bUDXSb6b7RIZvfQr6c3PLtz3IghT3prFA60rCCTnG8Fu+64fPjUXmo
	 IVeP8C+lRduGxoKyElXhgs0aC9nE+BaHJ90rVxkpbf89G0H318qzcu+cVoUWs3cu5RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994382;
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
	bh=ohblaJ3zoz+Be6dQ4oErbgRW9cXaLREEbAsAmgF3A8o=;
	b=puysGPiox8IWV6SioAy/0BuhsW664aWhGNeTmC4k2n/hqSHEXJRoR/MSSe9Z4BlrzVnB
	 Nq6LnY418yCZLdDQwvlKKpG8RsFrebwZ/ousu0RbDpfmDzkrQrmfgQY5nyzHmBxaLdZt8
	 pGnTAuk6EqAywMbBrqltZc43Pv7tLZ/MhNYDjKmxzZ9pIuQ3EcD/14OK6FbTT+M3azosO
	 h3a57cCBbPKhWFxY82quUvPC/QXZhMuZB76WVkS/yQw8oIrpziDHk41AUrQ1uNFPZbSOy
	 aKbtKboujaUX6JGl+5IacG6N2jKDNm0ZOHPWm6PS1IY8RhQxNEZr6HnvqPc415R28fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVqATigk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF58606A331;
	Fri, 11 Dec 2026 13:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF58606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVqATigk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796994381; x=1828530381;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ohblaJ3zoz+Be6dQ4oErbgRW9cXaLREEbAsAmgF3A8o=;
  b=lVqATigkHKNBtlPV54f4wIpPB51W9dVO9Yo6BQYVULhaJ2iet51iXnAg
   fXL1NixQa2MjI49LkLWexM0m84YFrf+0tK39w/TBY1LBPdhbQXiOS8L5e
   WIQiuRMMJyqQAGr/pMN51cmskTIPzpLQHBPFHlcetdbQwLv2zBGOIWqLb
   JhcevDgpGqMrnbZi1hknt/jcPmQZdzwD3ajMQNy+Ba6RNYbiN5g/z8qUI
   jsU5gNw8smvoryDP66UIA3aVraI7eZmcuBB79IyMdIrGBzkboC7ySXPrs
   LglEi9YYQeawCvJarRw58mN65Y6xs6nfiOCV92Lj1UnPebzoMKZdjnVlf
   w==;
X-CSE-ConnectionGUID: e5Jfq0ArTpeeCW8g5fR7Hw==
X-CSE-MsgGUID: NeOG7YtEQVyRmreU5P6UIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5941106"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5941106"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:06:20 -0800
X-CSE-ConnectionGUID: MOQXdDfbSYmLOU5c8FfC0w==
X-CSE-MsgGUID: Z5BAuv5FT+a0V7+5h5lDcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15982960"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:06:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:06:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 05:06:18 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:06:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/eVYM0+7yjU8rvx6/nHL7rQX0pGr08foKZJ8vHLwRc/JN5mO8G40rTe3MIwfXwCC70dbZLr08DjfSxLkJSjeQDnKn0ouJTTdhdvzP4PGN4mdK0fiHAUKbtGdVMe3p14772bQk69uXLENMWU76Qkqzr7FBPQ5TAcQdfay7/wRzgfjmWIkVfQyp9C9tDEYW1vRfFpuT7QJhX9x+OmUznSvD0j7uWYnm0rcqzuSf1AFBSQ/z8NvUWtslUQfUyxphaOZx7upOuujv0WNseGW7KLOwzlvbrPJ6NJb/450TWf/yqat6ierRutO/GDIs2hdE67wCBZmetgvKYpTmgy+CO05g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ohblaJ3zoz+Be6dQ4oErbgRW9cXaLREEbAsAmgF3A8o=;
 b=jy7O65v0sULTcc3mZM21uHwUnqlkYRojNXYAlGafhpwicJ/BRGXcxqgWZ3Top3v8xl5pUAlnse9c5Ox5ykWncXpGCIC/0JEAHZLEfZ6H6zglJL9dsyeCTe9GBDoAXSnxAKO7lvy280TS+ALFoLNbAxdCpMukA1LtQPCvzeBj8PmNUecEoHl6VadskDvhXhWOkmcHTeIU4A/e3Qcf+u8aVL6CkFNTQxl/ZJ8pj61ZyaPB/LZgZQU8aN99DOALobTEZGO2WUB+4LgzHPR36H+gkeD/8ODD6WmG5pFh0LlmasXKRf9ehm0cFVmSKR165GSrQTqh7VNbM951vT4dbkIecA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF6806D69E4.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::831) by SA0PR11MB4621.namprd11.prod.outlook.com
 (2603:10b6:806:72::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:06:13 +0000
Received: from SJ5PPF6806D69E4.namprd11.prod.outlook.com
 ([fe80::6031:e00a:1848:2d93]) by SJ5PPF6806D69E4.namprd11.prod.outlook.com
 ([fe80::6031:e00a:1848:2d93%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 13:06:13 +0000
From: "Romanowski, Rafal" <rafal.romanowski@intel.com>
To: Changyul Lee <lcy8047@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Zaremba, Larysa"
	<larysa.zaremba@intel.com>, Simon Horman <horms@kernel.org>, "Michal
 Swiatkowski" <michal.swiatkowski@linux.intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ice: protect VF lifetime during LLDP
 configuration
Thread-Topic: [PATCH iwl-net] ice: protect VF lifetime during LLDP
 configuration
Thread-Index: AQHdd8egbSfLV0lPLEyshs2u+K0eX7dX8SrQ
Date: Fri, 11 Dec 2026 13:06:13 +0000
Message-ID: <SJ5PPF6806D69E4242D196EF2F28A6B94228F532@SJ5PPF6806D69E4.namprd11.prod.outlook.com>
References: <20261119014446.577784-1-lcy8047@gmail.com>
In-Reply-To: <20261119014446.577784-1-lcy8047@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF6806D69E4:EE_|SA0PR11MB4621:EE_
x-ms-office365-filtering-correlation-id: 2e9591b1-f149-46ca-fbce-08df5787889a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|11063799006|6133799003|38070700021|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261026140227099003;
x-microsoft-antispam-message-info: tdPlqoidX8Zbl0XL4/nEVFBpPl1v7dLaKU12EuHVRpB3Jv/oMyl6IR3af+C/JMbYsf4CGihQSyS+Se/xtMicHsYoncfI0ebgmctkwzxp41dx+w+GoCDW9SLLa9zMlujh2AZ/NDsigy5RYHs5IVpiu7EeXLF7YzBJf9M+I4NrlvaYiwgLb0qvUPv/fHknrJ2ksoWwNb5oOKNtDKTtomMMyZZkcQ06fohYmhjZjdrKNGgEQW/s9L/sNFarvdyOOYOoeK3t0nQbGDXYOeecKQwMcr5En70qLE88QbsoZSr3witqTNpGRKfQT8Z4wAjNowdjuO6EsPHOY0EN9kVr/PHcLjpEgqelgvp/H8ZjFtESAIUIXZFL7JgJoLWIFbg0pvglN5mxaYTFRLf+HXkKS2CG1AQUtM51rwr/U2BVdFwiXEycbO5xqzFcF3FCaeTXEZ3ATQ96pQIMQj2sG1bZFd3Y8kurpjvn1e2PPFWubL2R+1UW6mpvDFfpVU04C/SzjtRPwGISJXnrNWtJxsV3ttMvAdIso0jL4XSD7y5i08SUIoOciZRQ3GfJRYtds48mzpqGai5WIteAivdiqLzwAhwPnhPHCFWpB8pVjAHSIhyp18cwh2my0yIG8EbADkH9jzWnVEoYeUeDJeuL4vNtb/sBVjMEi+pO3e5exs+qKTjnOG8O3FiJ3pf4IDgT7sd5b7qnKgonqwAZGkA/LOSKW553jor4/Zc6JWYhbA7arqoDHo0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF6806D69E4.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?X4CAuqS3IO81IlP5qH15vR0Fvihz8zkemQFDpZsvdPE5Z3woOlTARTzp6c6z?=
 =?us-ascii?Q?6MqWVgOUYNOCh/3C4am2a/pkcmVMfxvP3O+aBI8M2YuPPHd++enf+5uZFwzJ?=
 =?us-ascii?Q?K/ojnweqDTZkct9r2omQjFlh++2FeTT72juYPzA/C2RMMRDDcmRD70R5pAvN?=
 =?us-ascii?Q?6bAIe1hpJk651rErHhwbwGuwdpXCCJziFb9GF8td3w1yQ46ePvIE2keinBzA?=
 =?us-ascii?Q?ZbhIGIKDkVyUKcJrFbWnjoD9uUFCR5amwrYreAev3gNEKunpq8/TfCrGwi9e?=
 =?us-ascii?Q?aq4BmtxROVqabf1pFc9hw5MaYoUeMcA3SgzaoPGXzj5F+hHhrLc8X85slfPU?=
 =?us-ascii?Q?/U5iO2SbeXE9gYAICGuQaMSo9CO74V5cEfknwH5mvxcdacEgAOZNJ7Hx3ENi?=
 =?us-ascii?Q?dR76n3GWJiOVbcdD62eRbS5FWRr/0T/Rn3QtQFVNm6kjypZHaX14czGJS7a0?=
 =?us-ascii?Q?S2clarmsXEfxNRmL91LHAtvAM1TWOwfMiCa1zRY4m2T64nanY17Y96aA3E6Q?=
 =?us-ascii?Q?q4pT6GKkyhI8DJ/spB0aHMG9oh+gUFJbxjrWydaaoDjK/RsgZkLvKKTArHeT?=
 =?us-ascii?Q?4O7psyjF/TM0TQZySdWMBebq6+RwKVnHfWaAtTJ/bYjwCgBKXWIl+YyNqZNX?=
 =?us-ascii?Q?/9gjB8ncrMMmymMf7990ltTMVCRBv6scaH6Drkr+vY10eIPycAV+ER/qG7a1?=
 =?us-ascii?Q?5WmBD77p3luXksaXJ8znuUByjnmXd6uIgwVP5H9eJbuL4vUXZaNPaJsBpbf8?=
 =?us-ascii?Q?c/Sct3hdOvLEsY7/uQDpG3yg45lJ64gVsDQLpQ1ZS3CO98Nw+IsIcrYT7hBg?=
 =?us-ascii?Q?qn6hynSIhuFrxvv/b9znm4Rvm7nNOVLGZxJJqu4zOQPviFDJQg5b6+pUCybH?=
 =?us-ascii?Q?TrWbTaa0nbADgoQAyKwMmlJISqgbX4ZqV5TKm4SXZp7wQ3JhxVUlnDpnRMH9?=
 =?us-ascii?Q?ygty+0Z4S7PSuW3UUJEVkjvsDxGiC5Ne9gOZTg6Unf/ScbaetRwaBGl3/D/L?=
 =?us-ascii?Q?EJySoUZciA7LzzEMhIlSg94D2ec4rj450Hp+e7B4npLKHi/1eo2dLcb+9qO4?=
 =?us-ascii?Q?I6+Jm9FiKw/2VaerMx4+6MsDSfLQAuQVBakC2QJi6jeL35BsjTkQLtKqQdtm?=
 =?us-ascii?Q?gi4wwiusfjjPa2M9N7ieE0I5aN1Y0HurK59Zsh2CNyVG+IhuOBj5jAO7cduS?=
 =?us-ascii?Q?sA2xxYr7eqrsT506/ub3r+NnVbV8XTA5DT+vhRU5GFTftgRi9jIyIZ9Zi5a+?=
 =?us-ascii?Q?kz3j9mgT/ZMS05EjALtjLsCpsAOrAveN0PnKnYF8qFmxX24mvj/tOfAu5Zp3?=
 =?us-ascii?Q?mWSYiHHSg0JrN4Pjgf8JFmuD7jGH7FdU6JUalQ+0ywGHRKFGUIuPSdXQh5Va?=
 =?us-ascii?Q?HRK/8wHAjoiBDvVqnF8z+SX1wM2hH9UU3SGLnkPPwbZCwgqP8GmP/VOpCZpe?=
 =?us-ascii?Q?cxXE+EJ00ZejrYZ3X8O05QqBFILjQW+KhPSFzJHwPDKJJ0IIg3rumbSV5bDe?=
 =?us-ascii?Q?rbmhhoS3rYCYfIbb899S7HkhqdtrujR+ynSSGHq41bLuxNaZyiLdBlRYuBp3?=
 =?us-ascii?Q?QL8TTKb3vJNTV6TdyxME7O67Nf/qlwweRlME9PjLhEcBSY5qpprxk4ZBY3P9?=
 =?us-ascii?Q?B7pMsktmLYLT/mGmrXCBUPVmIK8ehpNbTPs4nuj1WjnYMuI8MJj2Ji2QCgUL?=
 =?us-ascii?Q?dpWp7EeBCKOtrc2bY/dXQSMfq+MNpra/kItYcLsQp2XhmSGwM89m5R8ouIoa?=
 =?us-ascii?Q?wLOht2sEwQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: IiLCPThGcnDilG3J9heE6aJ4vuLkCKAQfGLr8E8xTpWPvYcQftSdZq6LcS814xE0MSBBbgJZgHPHuUri4HDENNns9EpqOZ6IkbQhv9YDkNDDih0bL3X9br+B5ofozg11Oqr+ceI7yEeTbYoKnUj7Ptds6Ju6Mhl4OVxh7kl2C20jvx84btkaiK96ZpyfrSG+FIMXpVyk8NHh6pPGo8zwq3t2W9mCKfX4LOAPR65/uKcGtiZbBHcISMNGRbeRx1oJYI8a3OMbpsZsJKbkc2SkiPGExR/2L5FWifOEw4gdmQoCuVPH8AkjBj4+djNIKs0EBjlcvwZxK1LZDmncNysrKw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF6806D69E4.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e9591b1-f149-46ca-fbce-08df5787889a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 13:06:13.3621
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nbSGeF3PoCqBiUC3asn8NQMs+3gUPAW1axyfzpzn99QDcM3O5m0ht0/1BTUeedDgXtO72d+5B+Yvqmpk3R0RXXM0VcgpzcHhIWgZfvxA+Q0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4621
X-OriginatorOrg: intel.com

> -----Original Message-----
> From: Changyul Lee <lcy8047@gmail.com>
> Sent: Thursday, November 19, 2026 2:45 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>
> Cc: Andrew Lunn <andrew+netdev@lunn.ch>; David S. Miller
> <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>; Jakub Kicinski
> <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Zaremba, Larysa
> <larysa.zaremba@intel.com>; Simon Horman <horms@kernel.org>; Michal
> Swiatkowski <michal.swiatkowski@linux.intel.com>; intel-wired-
> lan@lists.osuosl.org; netdev@vger.kernel.org; linux-kernel@vger.kernel.or=
g;
> Changyul Lee <lcy8047@gmail.com>
> Subject: [PATCH iwl-net] ice: protect VF lifetime during LLDP configurati=
on
>=20
> ice_free_vfs() can free a VF or its VSI while ice_cfg_sw_rx_lldp() is con=
figuring
> LLDP. Taking table_lock here would reverse the lock order because ethtool
> already holds RTNL and ice_free_vfs() takes RTNL under table_lock.
>=20
> Look up each VF by ID to hold a reference. Hold the VF's cfg_lock while
> configuring its VSI to prevent ice_free_vfs() from releasing the VSI duri=
ng
> configuration.
>=20
> Fixes: 2296345416b0 ("ice: receive LLDP on trusted VFs")
> Signed-off-by: Changyul Lee <lcy8047@gmail.com>
> ---
> Found with a static analysis tool we are developing.
>=20
> Compile-tested only, with x86_64_defconfig plus PCI_IOV, ICE, DCB and W=
=3D1.
>=20
> Taking cfg_lock under RTNL follows the order set by commit ae82ccd68774
> ("ice: attach and detach VF representors outside of vf->cfg_lock") in dev=
-queue.
>=20
>  drivers/net/ethernet/intel/ice/ice_lib.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c
> b/drivers/net/ethernet/intel/ice/ice_lib.c
> index 773a656ba92e..4068a1aac8e8 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> @@ -2207,7 +2207,6 @@ void ice_cfg_sw_rx_lldp(struct ice_pf *pf, bool ena=
ble)
> {
>  	struct ice_vsi *vsi;
>  	struct ice_vf *vf;
> -	unsigned int bkt;
>=20
>  	vsi =3D ice_get_main_vsi(pf);
>  	ice_vsi_cfg_sw_lldp(vsi, false, enable); @@ -2215,14 +2214,18 @@ void
> ice_cfg_sw_rx_lldp(struct ice_pf *pf, bool enable)
>  	if (!test_bit(ICE_FLAG_SRIOV_ENA, pf->flags))
>  		return;
>=20
> -	ice_for_each_vf(pf, bkt, vf) {
> -		vsi =3D ice_get_vf_vsi(vf);
> -
> -		if (WARN_ON(!vsi))
> +	for (u16 vf_id =3D 0; vf_id < pf->vfs.num_supported; vf_id++) {
> +		vf =3D ice_get_vf_by_id(pf, vf_id);
> +		if (!vf)
>  			continue;
>=20
> -		if (ice_vf_is_lldp_ena(vf))
> +		mutex_lock(&vf->cfg_lock);
> +		vsi =3D ice_get_vf_vsi(vf);
> +		if (vsi && ice_vf_is_lldp_ena(vf))
>  			ice_vsi_cfg_sw_lldp(vsi, false, enable);
> +		mutex_unlock(&vf->cfg_lock);
> +
> +		ice_put_vf(vf);
>  	}
>  }
>=20
>=20
> base-commit: c2c187fd5fa667cedb0b946f5f7a5099fb8e8402
> --
> 2.43.0

Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>

