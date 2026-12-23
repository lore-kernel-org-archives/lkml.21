Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023581;
	b=glFv40qGZhvJ0RX0w8XvF1Okx8i3xtrCCln6n2CwUYjbnxyZyTo2VUjAqnp2ygAvOQ6H
	 YaUgZC054Qp2uFUOLKzRr7VAJSjv24Rb+9gvkMJ7C3ZMNBNZDUn1tKvmpBMTJI+p/JjX+
	 7Xxx0jOp/vh5udL9kPYE2Zv76LoHWDkHAeEIf599Kt7JnbxhQt6apu5DJabD3qBXUKpgI
	 4o5K7LySVuNqyi2/Ihf0AeINd48/PWh6WzO7IfTRc4FBvfUjiCMZyahmNu4cWltntrk9R
	 dWNc4VPhX82p7Btku+XenjsoLDKbsxI14v8FUbduABXyhmO4QIs9/Y2jdKyVnf8VZVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023581;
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
	bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
	b=Cdqu3kg7KO7ifCCgR9/nK1CbSvP0bC/I74MoyDbgNRfSTPvnAi5DYS2uajX3G6N1vHmE
	 XSXbyCYRsT+76brwAexApbnYRbQgC6aOKErOv3Ofr+cwQsbPmVVLwJZrSY9FhaBszobtZ
	 jk7MINMxT5R+m4Y/kXuzef62q1b0bryOqinV0tkLeeDx24Ig8xhnBOVwRQZ/s0Loyf2A4
	 FRzTILv7Up6TdturJ/R7OXFx1iIk+Dwy70YvsRiDOPxA9PY/xUz+2LqqBzuPpv0FcRTKW
	 w8LEWT3EavdsXdfdHNjeCToyZgGuHOT3DRvpvODD6JHy44fMjz3+HSBDsxF7wmLEIUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="b7/DOWmz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF257606A31A;
	Wed, 23 Dec 2026 10:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF257606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b7/DOWmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798023580; x=1829559580;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
  b=b7/DOWmzY5Dky2v8qExMzTNCmo6c/tuqQvqG/kKCOZO410cz8CzojyHd
   sLQu3ykcK97MpfjP/0iV/vvTfYl/O1uyLyjJOp26qYrI1s+uB+uprYT5D
   FWAp8TOoN877mUs8uj4Y00AJMbSZJT27eWYW2qTyMFXh4MtD8vD/o+7Kw
   rSusp+fH8lQ49V5ITpcoXibKAGuEDTlWH+nHhXajsLIxW7IzELkWsOSdw
   pCSKvnE4KEo35EsnpeouuY9z8m3PKNUYyrQE7CAe4ZhyqBvj7KkbslmYv
   jNGlG2y0J4BG64aT94GJGJIZhMbTnbiN5IfOApZqXb9ty/0YHNSLV+Tqe
   w==;
X-CSE-ConnectionGUID: 1QJtwwHoTICVTNTyp3wcBw==
X-CSE-MsgGUID: l0oa5n0fQuSC5lHfkH6gKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7075647"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075647"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:59:40 -0800
X-CSE-ConnectionGUID: Fg4fuhlESYy5CeDB+RbIoQ==
X-CSE-MsgGUID: iiXnbdPiTNa46uzCI4o30w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19968619"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:59:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:59:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 02:59:39 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:59:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AMMOyWtCdxamiFqZQXEqH1DCb4PixCMG+x0unhRQyIYZaY/rVGdnQhm3Ixmm3Dy9A/Vlk36verOlkI2FL7FeJs2lYKLt6mZd63NhAaCP1zrMfIxl98U7dhAURyPbpKNRtDp2/CEvLi0Xp2hq4F1RT6OE3SzaHzL5pFYUcxibrQHAzRQjdCQv3+iRPRw4lPLIQD062agyjjHnhh+pUmQBDdjmBYshNWT/VSDTg6h3i72MrBo0cmNtHhe0aIrdumyM7LaV3naEsno44OT3+IIy/ZwUWK3ShcHbIzqXz/a4wr4urblKWBNyq0hy9Q/oWyW6GrU16CS9pZmjL9YBNmvl3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
 b=wOcDDHGQfKQTRmEJnl/nBaOPXLlzxUlTts/rVf0QAaQo+lILVSoqBQnk+k7xkIgyOqK7FjpNizwTCsjfqggENrqL6qFP+nlshCe6JtcTMVSq1foKPUBW89Tk9fQzQIti/zcQLnAeQ9lsmf01cSd1dmVfswO/xkvHrMO5YDhgySuOGXIsZpC5gmIETGRlD+lB5VoVB5C5Gk5hJhcc78fBRe0HYMiffDDFQgx3RH4wTgyp4NdfKLMLG0TRCwaM5zX2zYDdOS7e6YQING8RmGvNANVo8runPPTBW+oZcyJQJ8hP2VzD2A0Pcu4A52uFgjU+vHazONCwt/6lh+WinmUR/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DM3PR11MB8733.namprd11.prod.outlook.com (2603:10b6:0:40::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Wed, 23 Dec 2026 10:59:35 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Wed, 23 Dec 2026
 10:59:34 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Alex Guo <alexguo1023@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ixgbe: release PCI resources when devlink
 allocation fails in probe
Thread-Topic: [PATCH iwl-net] ixgbe: release PCI resources when devlink
 allocation fails in probe
Thread-Index: AQHdkrMBlHpIjkz2FEyAWrf06LHb2LdqcQmA
Date: Wed, 23 Dec 2026 10:59:34 +0000
Message-ID: <PH0PR11MB59025F6040B04BAC7553035EF027A@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <179801251857.3138179.5550762032080124813@gmail.com>
In-Reply-To: <179801251857.3138179.5550762032080124813@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DM3PR11MB8733:EE_
x-ms-office365-filtering-correlation-id: ff67a5e0-d055-4595-6ff5-08df60e3d473
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|10067099003|261028144727099003|261022105027099003|261026140227099003|921020|11063799006|38070700021|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: rBZLt8Np0Pa02ouVaLqBaEUl8dSAljFkzRvoF33SWORkb0wXABgpiXIdPmmckbit8OHAwW45KoYn1YORBII2Jcx9kv6V940p1I2+akqT1v8VCWK11JC1W3oQkhhvOjHMC4/mIUMDWdsKdwMETP8u8zlhHRlMe2Z29Rz06igu6MO9wnCch9GKbGiQ2zmr0Aihb+yWbuesKvcLW6/IZBjpBPfJ738dTTMUcychNAZSldhRMjs1a+izzB3ciIQL/k6fzr20YycSEK5PlLkFdoKgvPQZl+xfpirdIGi58Nx9EZ3U19mBPWMALjnVNG5gjQ+Sz2960UGnCuMkaBI6toxlLWXW/1ciagBpcNkCIuLM6li3x7FCb1z+LT+PU3fAmB1P8pVZdWYIhRXVwTnOl6+co3zQLh+gvB2L6Vc5GQv+MA1VO1Rsfr3BnkPUzG9f+tFtQUms/Y9mHxX5jyxd/aTgy8stsktih+ltkvAr3yO8d/u/KU3TCL1qDqKOdNJmI/OyYm81b6pItoB47xv1SVdCChBabv25mtuIfYlHykm2YjiK8u8HiQ9ethyzW4X9qHomPfsgfL6RjEuc+A7RpeSlFILHwtc03jFd/tqFxTg++QsY5pkOr+PaeOk30Bx7kTJcLNQUDQ6ddksTXzzAhRXYZjWQH6W0X6aswrcJxeFKlw+gjZ1gJYyECMXTRb8VyAG0l+OkxFMmmA2/lphwhjYQYQYlT+/3y/Ljhuv0zQ51BvqvgrXJ082L/DiNj85iItY/
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(921020)(11063799006)(38070700021)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PXOzQvMPvAOLIPsqLb0CNWgP24mBkOiVj3fWnuIo/OwNeDqqiCbFwHuOA+pq?=
 =?us-ascii?Q?u7MNysrVI3qBsmtPDgrW77utss/i60wjw+W0JK+X30KhR1lJt7/WKuGZgfgT?=
 =?us-ascii?Q?83J7UejL/ATd2AMJqq+TIHDX2XCqzgmXPp3hed1EKN12MT1YO6heZI6uZ366?=
 =?us-ascii?Q?h+2A+MHUq5ooiSTqylGd/6RJ8pcwbTNGUjPLHMHriqfBXUBvRXkTwYt09qKq?=
 =?us-ascii?Q?LIRfz+q2iKpfA4qoZhOEDYjyS59Meog7GHTGO2H95nGM1KWDm2yge7mFgJkh?=
 =?us-ascii?Q?i/Zsed81cYobhrRn8h0G5yf/GPfk2AAvGZyDmuM3INdr2DimW6zkwUIwRwiC?=
 =?us-ascii?Q?B7cXa7LUn1vDojbQNU5N+nhk+ZhGqD/cXIvT7CDhRrKURjuo6UqOd4ujYVfG?=
 =?us-ascii?Q?4FjOWlvX0DBNolxn7LUpROYPV21Se4nEdStElKb/Nn2GpCqGRv2ollEhccF+?=
 =?us-ascii?Q?ueSADL0I84C/JD6wcvZbOHyJc77HtdQWLRe2E2RH3KbfdOYa7RK8igiDxXWQ?=
 =?us-ascii?Q?ZArcGnsCgqQgr4huHwuBX/N9VCPjBZcp34U/OH8WYOjMx3iYqAtmZ+J8+xXy?=
 =?us-ascii?Q?9xDkkp5kR+oqzSx9KM5Y4paN2OPikQ9hF9Hipq7vF3GtPppLGes8V4x6lHfH?=
 =?us-ascii?Q?74InC6G7uU+0HCIq/j1seQ8BZvbfUd4tKWmKIGvM4VZ1s1c7bZs0eLcLS3ra?=
 =?us-ascii?Q?Oxv40vqSJgrQLwqx5i3LBowvphzATqJMXUxsK7cA/SMEdRIY7ctP/Y14Y4SD?=
 =?us-ascii?Q?BvaasXaNukW8sRHUWPSCWOn/Pl+12JnBdZsvF8T0WqNV0E3HnwikgzT5GzNL?=
 =?us-ascii?Q?yUivIHoNyGkAlPtZOo8Lj0IwazO57QrYIt5CU+LA3jaHE1lOV46Rf/HxuH2f?=
 =?us-ascii?Q?RqP/rbkWZVioRXDz2iFzIOnBTe0pVFkE94k2qZmvE5cGc7yYsbulcHx/Xry4?=
 =?us-ascii?Q?kIOh55G2R3xmHt93PzIgueblwIoeAO93cJaRTbx9VD3L7Io8FDliBAI8y24I?=
 =?us-ascii?Q?uQtZvGs9NUGJbsF9a6E0tCjkGzbM+XCl6paHyPSDnStk63c8QUeCi3gSeLlc?=
 =?us-ascii?Q?mNEtChAGQx+q0M2xlx2xrRz0FcgFOTgxuc+w8qXJvNaRDCkSwdvuYmXTS3Z4?=
 =?us-ascii?Q?6cv4kRhsC5FsF9UbUFhmnM2VKDbXlDzFjeOAi2idawpT0P3sEiIhRVPulTAG?=
 =?us-ascii?Q?J+Ah8sothab7wSb6v46SG2+RXdt4U/75TAFedxsgGpELXE6JkCXjGx28x281?=
 =?us-ascii?Q?BQuVCQVLMM/JFLCM0ktdWxKlso16FpRgdyiY63yOiD4T3/WKK4+6PQPAg+ns?=
 =?us-ascii?Q?6oo1g1sLtOQcjlP1U50Z6pQKtui3IHDI6AJ+sYGI0njLAyMmhQ2NpKdVDkKp?=
 =?us-ascii?Q?2DnCyixwSyrMnEkh/xNjYBiNwmdole40+v3K8HE02TXKRWxxSKYc9iN3DUUk?=
 =?us-ascii?Q?29DH0T1/NmDLZrpusWY8HxGdZJaVxwQXSkM2/IpRlVasd4jaOC9cwBY5zIuO?=
 =?us-ascii?Q?OMt/Gwo7lYNKYEdUxJ7jbf99HxBZRn6d9IOXvZgrwkNsD3DVm09jp3tk1Hwj?=
 =?us-ascii?Q?C1gWHOAZv6Brfv9QP3wBh0hOIMBoYKEj0wYgEOgTCDWSPW2JExyak4WcdlG5?=
 =?us-ascii?Q?3LUXj9ydrIZsmmEg3Z3sCx/3l0nvXkp8upCbMW02e5LOVuZGGSX5//0Jiirv?=
 =?us-ascii?Q?w4qfP9HLAz25OSw6XgXCeGsoBDC9H3mIH0H7Pu4ZoVwOPKpX2FjGkcqUijhk?=
 =?us-ascii?Q?fKecgTHWRw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: U7kGXntJOSaNgwwlTKAmt1jMadvcE0p1XLwd/+Mcm3dilt36vWj6GgogmIdvkspbmzR005XFbV7zO255vzayYwtNgMwwQXYXrr3Zd+2b2nGvjcaqXdBpKaXRS6NVGfYg1CpoxG1T9zeM5co6hD1iQTMn32Kc2dPedm33r9HDol4Iq3fNaYWWBeUckO55rVOEN9+On4gRNp9bDCUmragT/uMLw79IkKm2/jCMw06nuwzS0DQpaZWPyuqFMScHIBTGPkqAAcY3SV1DNnP31jDCO53noUJEO5WTz85ouiwJWRNDg49RpFVreHfgPgle9sp00MFDHABNthHeaICynGao0A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff67a5e0-d055-4595-6ff5-08df60e3d473
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:59:34.7389
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X6qhL4j5gmTexrOL+P2/O+bUoBkpRnYBKilO1o08N/J+0S/ZPwaeCXlJKUnF9ml12zdozcYxsMa/Hz5bX1+uCQu/XWnuOVOu7erGxRJWijY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8733
X-OriginatorOrg: intel.com

From: Alex Guo <alexguo1023@gmail.com>=20
Sent: Wednesday, December 23, 2026 8:55 AM

>If ixgbe_allocate_devlink() fails in ixgbe_probe(), the device has already
>been enabled with pci_enable_device_mem() and its regions requested with
>pci_request_mem_regions(). The error path jumps to err_devlink, which sits
>below pci_release_mem_regions() in the unwind ladder, so the regions stay
>claimed. In addition, 'adapter' holds an ERR_PTR at this point, so the 'if
>(!adapter || disable_dev)' check before pci_disable_device() is false and
>the device stays enabled.
>
>A later probe or rebind of the same device then fails in
>pci_request_mem_regions() with -EBUSY.
>
>Clear 'adapter' on the failure and move the err_devlink label above
>pci_release_mem_regions(), so that both the regions are released and the
>device is disabled. The err_pci_reg and err_dma paths still land below it,
>as before.
>
>Fixes: a0285236ab93 ("ixgbe: add initial devlink support")
>Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Hi Alex,

thanks for finding and addressing that!

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
