Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898698;
	b=jwZVQB20c2Hbp1O6/Gd6O33a8PTvYCgaObermKz0VfEmEP8jivIEctvHmyKoKQMRhDVo
	 EWP9oqVtBQkQOdU1ygsm8Abc/9AtVQiLg9VgVBmSJrdykINBI5/RzdYe+IQr3Inrx2w1H
	 BISlEhfjdM1L6rTVwpq5ESfmcVG735ab6QZgSJjRjti4Jt7AIJiyfvZZ8SRwJy4x0oBky
	 zHacvqsZCklKAjtHfobFz5akmDpvn+/ehs8lLVh0B6iySm3emunS7x/oNk0DCfupgrsTz
	 jPrN64P5t1owvHXv+bCB40Ic8/Cqyh/iUmcBpXCadzlyFXEnVS/DZUdkmhCiE1aZ7Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898698;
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
	bh=CUy8aAN5ZzF7p3UMTMFsaQvGQ+5jg9i2p8JI4JZ1+SE=;
	b=fUw3GNWpKUagoHZ9y8z9yp+vSQvxUx8YsxlbtCYc+0oTUppHVbR5ML/kHSFU8EU6KNM7
	 r9A4zsISWQSowBJ/sX1RaKjXneHgWuabTs9bSN/I3QlUMR5GfE6jKd2jU5NblmmHk5Db9
	 6xK++v4xL1Ro8Fn/kBcl6ATS7m4TpOOPv5sQ9TLDHULh/PvNouw2GIRTn/K6zsyZxA4ym
	 c6izEFCzmy38FKB8+XH/4XCkc6X8+FW0THvt7bb6czv25XyA3VV1siIe/ZOxkZqFA6XA4
	 aNrc+THsPpQnjEaNmKiSu+7FIktGshtmDyJUOOBtEHGDGXZULJvLVW++TWD64kLE3Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TOuDxMhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC6F606A327;
	Thu, 10 Dec 2026 10:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC6F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TOuDxMhD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898698; x=1828434698;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CUy8aAN5ZzF7p3UMTMFsaQvGQ+5jg9i2p8JI4JZ1+SE=;
  b=TOuDxMhDJm9fjtTvdksVDrNf1DhWrsk7hIgjxwFHazt3MUQJOobMuewC
   90PjuI3InR1AzoCWQQ/BSeXl1DLah4JMHg/MWZdyOExwRw17KoqGjKhJq
   A0q+YhJVUoMQWlqfe71NH0+KdU78sTG4zMO09K+kaTgjgaqSieXmFANun
   K937go1H7KrlLIaxL6u5C5eAnurCTCwVb9EFA6EAzW3HirLigc44hTIui
   GHwvi9qJaub8UcyUccElHHSGpUBz4M3qzdLRMsgSTYVnwrDiP701YmdBj
   KS9cw1pl02pVsmgyVTuGsylgO+AE1ZhgbuBD+edVqtuJCJRGhuIvCtxKx
   g==;
X-CSE-ConnectionGUID: fcWAppWbSMyLxT30HU2OEQ==
X-CSE-MsgGUID: pS3Y2S+fR4uDsT6Z+gBhig==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5819675"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5819675"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:31:36 -0800
X-CSE-ConnectionGUID: sTyyroUxS/Ka8rSlXsxU4A==
X-CSE-MsgGUID: SCh29OzEShKtrvBwtS8+eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17201087"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:31:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:31:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 02:31:35 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.5) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:31:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jwtRbuHqQ2ThiMYPN+HVCLXCFLcIsTTDnDfkzIntDK6QbL64ZnqrnJmmfJUKjaBzxEWsMYNyb2gr/taOU3dOFl0jsRd1Vg6PgqaPUjGh86WSFH+BQtZdEI/zw5I/xXNscvNgBF3RJ23kvl7YuoUjn31I695h8SG171ixbBjFlbtn5sdzO/IRwJFU6bhvM0tkyZ17RYsmm+tT3J4WTnbiTD7xU/W56/aatRRNxVmUaDtqyy+YMLEdZ1/z3dZSSDTrD5Wjhp9KFWpK3RGH5cRt5qXxahLi1m6UXKIoCkEWzt5U+Xvy/nPPeu36FUKNVkZR8sAU41hOBpfW8J/4f7JfaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CUy8aAN5ZzF7p3UMTMFsaQvGQ+5jg9i2p8JI4JZ1+SE=;
 b=UdJ6VqDLEf5Vm1u0OnylhW+7YLFSVc9ogQax4bQ9BwcChDP+3BqTJhU75eP3YrZ+WEYUBMozQz5s/nXbWuFxacVwlLeh9U8G/j0ZWNlWTPmNGApxpILewX8jI+1gb2ZPvpQg8iHEYFIS/NW66myevAeVe+EFbMYjwIdXh+eGs18A5P/l5giBi7w/vLOjX8Z1SorA1nYCyENG+M/HRWRYOGgPxckMy8kY0dnUolsJ8rYEFR3AIEPg8NaMIbRM/DMjIcxCKU9CiTrmKuA+8b4tawlv1FcraaJSI9X7tsOQdKtfeSniHeLZIJqScFoS0pLrssFpMlvk2g6fuVsPBDo6kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SN7PR11MB6851.namprd11.prod.outlook.com
 (2603:10b6:806:2a3::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 10:31:29 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 10:31:29 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Joseph Telaak <joseph@telaak.dev>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>
Subject: RE: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100
 GbE
Thread-Topic: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100
 GbE
Thread-Index: AQHdhqprm8IiNhqJk0mAfJfYHXSNe7dWFdtw
Date: Thu, 10 Dec 2026 10:31:29 +0000
Message-ID: <CH3PR11MB5668950B1C90D1231621C8CFFCE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SN7PR11MB6851:EE_
x-ms-office365-filtering-correlation-id: 9ecedbee-d8a6-4c0a-a2ea-08df56a8c09f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|3023799007|921020|18002099003|38070700021|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003;
x-microsoft-antispam-message-info: nonF9Xk2mkPoFxi6lKX4i/SvUaXJy+x7ejIfqLZdjx1Mg8WN/RASL0bpcjZmpNnpDWPganaVei84TgfiooamxOjv5cbLv1o4vFtne6XTc454CzcdMqbQyHAs2dYV6JL+gvbjjLnMNWw/CHD4HM8rFHfrxTIp5dfQOlekS0OKpmI97lypDS+9oaXuLzIkxuinSdsN0Wi5UwC+pees/VRqqaFyb/ixJG1vJ2STZyxlr/etZTDC/0Mh67inmSM4KmhExAnNU7Orn4ozbgybJqvSyk197IOQGb8oZy0CfBAVpZKf4sMWppZ9Fn/8kyYDNzvyV03RUAefQ+oUGhFb1zgO00zVmybBHlo5P2aUhj1QX1cNQ/+ZYdtQ3efSkZG9nBgb8psOFA3227H+mxXDlTeBJXue44EkHQjlnBX/4H8rVtbA/ik80T5cZby92gKd/bb8uGkhH98UzZ0WCpYgg5WgzSO8wCNTl9h5gdcfqiTThL7ap5aOGLdW1ki+0XOBGnCayZ89UpI+ziGhfO0/koUY2DzlEdMFe1LrQxe5AKRW+BqcAnFMUUBTylcDc0jM8WS4Z2f7/oI+5kaufl08Pd1TYcKQMJJczfQXqzBRqNi/T25JUOVWOn5553mTJAV3KSOmOsjQvgYMnxITcigUfizz+UZDlz1IpnDAT5JXC3MYA6jk6TbRttOH2M+HDueAZ6fv
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(921020)(18002099003)(38070700021)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MDRMWk13TG9hUEtKRllRaVlLMlh6RDlEWi9DQ3d2VG1HbjZrMjB3aUtJY0NM?=
 =?utf-8?B?M1hUU2puNFVtN2U0djAxUmpPR0dWYUVMUmlBdkl3eThhcDBaN0Rjd216dW9F?=
 =?utf-8?B?cVZxaXlCSkhHM21HLzFFMVhRN2VSMVlrWVJOWk43RWduR04wcVF4UG9yY2tC?=
 =?utf-8?B?ZGg0Q1Rqc1dMZVh2Mjk0eG54QVRieDNyb0MyaXlNYXBLWWU5SnQ3c1JPWmFV?=
 =?utf-8?B?a2xJTlVvVk1WNHEzR1E5cVNMc2EvTG4ybEg2ZUlYV0tVK3JJUjIvYTJmYWpx?=
 =?utf-8?B?ZS9OSnhRQU1CR0x4THF1Z29ORGtLWXNLZzBCaUJmSmE2Y20raCtBUTRJUDQ1?=
 =?utf-8?B?N2VqK3pHVlBnajN6cFE1VG9zNWxIMUUvL0R4dVdIQXJCWDk2aEx2SXRuNDJK?=
 =?utf-8?B?MDBXYzliSGtydFEzbVZMUHV2QjVwOHVjN0t0R29SN05LQTFhU3RnZjgwM2Q4?=
 =?utf-8?B?Kzd6STIrTUp5d2gxRlVENXlDSVNvbTNFTWhPejk5NjFpQXNPT0ZUR0JBbE9J?=
 =?utf-8?B?MUgzK2cwUEhVdTlaWUFZQ1pieWJIYmNPMmZDZ1A1Y2V3d1ErN1Urem95cmlo?=
 =?utf-8?B?M3VUbk5KeStzUFJvdXZhZTh3Qm52cDJna3hBdnphNXRTM2psL3BDS0E3MkFB?=
 =?utf-8?B?Ykt1N0hybThmUEwxQnh5TytNSko0bHdFaFdaZVdtQytNZmdXbzNZU2lhUVNz?=
 =?utf-8?B?YWJjeERkVHgxTHJHeG5NT1BSWEZFQk5oZnVxSWNGdUtDNmdYRFQvVzhYY3FW?=
 =?utf-8?B?UkZFRkttOThnSXVMby9Sc0kvbzBJTFp6VmpiTzFGVVlJK2RkOCtjSHpFRWJQ?=
 =?utf-8?B?eEpmTHpMVWREcVRHZnRjbVVickNYcUlod3hTODZuVHFZU0xlcXR5clZzWE1V?=
 =?utf-8?B?VzcvRUU5dTNKQisvTGQ3R2I1dnNqenZXd2QzNjdHZnlDeitaS1JFeXBjM3Rr?=
 =?utf-8?B?aHdZT0RMdjduRHhEWTd5WGk2ZFk4SjBLclN4bUxaa3U2bFZjNnJ6Y3gvL08z?=
 =?utf-8?B?QWhuUHc3N1R0KzZSL0J3L1ZtNks1eVZ1cUxxdy9HdC9TSFU4czF5K3B0S004?=
 =?utf-8?B?T0lYUlorYUhpdW90MWxkbmhWbmpkWVNqa05DT3NGaGVQNUUyMGl6eTY0eGI0?=
 =?utf-8?B?d3FqanhrUVpQSGZ0K2JkeUE3eCtpRVNNakEzd2E1cFl4UnQ2MU1ndlVPVUlC?=
 =?utf-8?B?dVJ3U1Q3aGd2UXViMDV2NVN5OGhTcnBNM29KdGZ6MjFna3dkSVJXNmRMeXIx?=
 =?utf-8?B?ZWkrV3czb3pQZ242WnFCTVV2RzFpYnNoc1lVNXBoRWlyRWJUS3FqVHc4SlVi?=
 =?utf-8?B?aGVRTjlJYWRuRnJNcGFHN1F4cFR0bkJPY0ZsUk9ab3VyS2VyUmxTNjJoQW0x?=
 =?utf-8?B?ZFNSaXNPNCtNdGszNWdmUmF4eVBza0FUSFI3L3NMckpOM292UCt2dm9sOWJJ?=
 =?utf-8?B?MW5Idko1SEFCNWpUckZTTTh6d0xTUFhXeXZFUFp3bXU4NHJ4SE54ZDFLMHdy?=
 =?utf-8?B?bFdpMjN2ZUJiSG5EcDdhOGc4QzhYTllWejFSU1pDNllOdWZXUkZZVXRDOGRl?=
 =?utf-8?B?cHlvRjhaTWRhVVBtVzE3YS96VnNSMFpEUE5sRXRwYmNMWWxtanpQajVLN3RP?=
 =?utf-8?B?VnFjQWh2VVpnZzlYdVB2b1BNTTRzNklWeUdVeCtBYXprMmxlNStwa0U3SUx5?=
 =?utf-8?B?akdBeW1PcWc5dDVSdG9qaThrbXlsVURYalpiRmNKcFVqbVd0OXBOSFpBYjNp?=
 =?utf-8?B?V3Fhbk9PZkpHVlBaRXd0Ly9LblhUZmYvY3JoazBrK3pmTWw3ZUpXS3dwejZ0?=
 =?utf-8?B?TEU0bFBWQUZNSWNza09PQmhYRDcrY0JvY3BBVStVZVNwd0FBSjd2SGtNZlFR?=
 =?utf-8?B?K3J0TmEvTkpxUnBZa1l0MFUyWFZ3VERtM0tZUk1wbVQ5TEo2eHZQeTgzdzdm?=
 =?utf-8?B?UTFvSzlsZ3BZemxpMnpyUVQzWnI2KzNZcU01Y0NTSGp6WlhJcnh6TXZ6S0Ju?=
 =?utf-8?B?Mm83dFZsbCtzNmRsZVMwb3ZURG5iUGRHTDN4MWhhSVErcy9nOWp4ekFVTDNx?=
 =?utf-8?B?WHU5NFM0RUpuZkV2d1AxaDNtcFBzay9HeWFsWEMxemY4djlHRVU3dXltMnBj?=
 =?utf-8?B?OGhqYXNybzArMG16MFNKUU1CbmNDUXlSS0V5Q3NEMS9WUDdFM0E1OVJOZTd1?=
 =?utf-8?B?UjhDNlNETjduTGpiRUtHam85Z3pJa1lqdERPaFZHd1pVazEyenMwWU1SY1ZX?=
 =?utf-8?B?THlVQ0cyc0E0OEdROUVnT05iaVVxWW1Fd3lCdzYxaFRzdVhiT3JSbUN5QTRK?=
 =?utf-8?B?Q1BLWTh1dUJFOTc2QTVZK255NkhBck5RK0RWWFVheHNUM1VrSHdYQ0RIN0c3?=
 =?utf-8?Q?RUJlxug+60/9PTJQ=3D?=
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
X-Exchange-RoutingPolicyChecked: jsvctuURUJxM09DUnXvdyL/FMQb0yG6J8jZigrytC+Q1LrYDhEGwLCW/P58KHKQ58BCzYPNk/jIfbgmme7WSe/QJ5nHnelIzITUXAqfpmPIUydIiSQkd8d0lk+QfKBSAik490wvObI/XZTLmWXF5ZOuoOwqJHalWW5IaPJgGiWXT8Rr9mLN+gHVTqoW7btmRWeREJScWHa45R1a4QUNYEzk7uBNvi6iJCzxaJawKuhKjXfKLTcaVc+v51dmIj98bxzs4vExc5gDT7KzvKV6xXGuhTulx0AwZQPCwBOLvwyfru0ZP+oVMX236Ihf8lTC3LaPH1dkdlSpFT8Gn/eubXg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ecedbee-d8a6-4c0a-a2ea-08df56a8c09f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:31:29.5769
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ckJ3nIIFq2iAtS/ZqefVnti6uKnGUO8Upo4oswRzk//aeNmtK1C1Tj95FU5qbaat4Pn45fAJFH+xiiGGmlQ3x6FonlDDdBzsFkg/F7LlT9Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6851
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSm9zZXBoIFRlbGFhayA8
am9zZXBoQHRlbGFhay5kZXY+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgMToy
MyBBTQ0KPiBUbzogTmd1eWVuLCBBbnRob255IEwgPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29t
PjsgS2l0c3plbCwgUHJ6ZW15c2xhdw0KPiA8cHJ6ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT47
IEFuZHJldyBMdW5uIDxhbmRyZXcrbmV0ZGV2QGx1bm4uY2g+Ow0KPiBEYXZpZCBTLiBNaWxsZXIg
PGRhdmVtQGRhdmVtbG9mdC5uZXQ+OyBFcmljIER1bWF6ZXQNCj4gPGVkdW1hemV0QGtlcm5lbC5v
cmc+OyBKYWt1YiBLaWNpbnNraSA8a3ViYUBrZXJuZWwub3JnPjsgUGFvbG8gQWJlbmkNCj4gPHBh
YmVuaUByZWRoYXQuY29tPjsgUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47IEtyenlzenRv
ZiBLb3psb3dza2kNCj4gPGtyemsrZHRAa2VybmVsLm9yZz47IENvbm9yIERvb2xleSA8Y29ub3Ir
ZHRAa2VybmVsLm9yZz47IFJ1c3NlbGwgS2luZw0KPiA8bGludXhAYXJtbGludXgub3JnLnVrPg0K
PiBDYzogaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5l
bC5vcmc7DQo+IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJuZWxAdmdlci5r
ZXJuZWwub3JnOyBNYXhpbWUNCj4gQ2hldmFsbGllciA8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxp
bi5jb20+OyBKb3NlcGggVGVsYWFrDQo+IDxqb3NlcGhAdGVsYWFrLmRldj4NCj4gU3ViamVjdDog
W1BBVENIIGl3bC1uZXh0IHYzIDEvNF0gZHQtYmluZGluZ3M6IG5ldDogYWRkIHRoZSBJbnRlbCBD
RTQxMDANCj4gR2JFDQo+IA0KPiBUaGUgR2lnYWJpdCBFdGhlcm5ldCBNQUMgb2YgdGhlIEludGVs
IENFNDEwMCBmYW1pbHkgKENFNDEwMCwgQ0U0MjAwLA0KPiBDRTUzMDApIGlzIGEgUENJIGZ1bmN0
aW9uLCA4MDg2OjJlNmUsIGRyaXZlbiBieSBlMTAwMC4gSXQgaGFzIGFuIFJHTUlJDQo+IGludGVy
ZmFjZSwgd2hpY2ggY2FuIGFsc28gcnVuIGFzIFJNSUksIGFuZCBpdHMgb3duIE1ESU8gY29udHJv
bGxlci4NCj4gQm9hcmRzIHB1dCBhIFBIWSBvbiB0aGF0IGJ1cyBvciB3aXJlIHRoZSBNQUMgc3Ry
YWlnaHQgdG8gYSBzd2l0Y2ggcG9ydCwNCj4gd2hpY2ggdGhlIGRldmljZSB0cmVlIGRlc2NyaWJl
cyBvbiB0aGUgUENJIGRldmljZSdzIG5vZGUgd2l0aCBwaHktbW9kZQ0KPiBhbmQgYSBwaHktaGFu
ZGxlIG9yIGEgZml4ZWQtbGluay4gQW4gbWRpbyBjaGlsZCBub2RlIGRlc2NyaWJlcyB0aGUgTUFD
J3MNCj4gTURJTyBidXMuIERvY3VtZW50IHRoZSBub2RlIHNvIHRob3NlIHByb3BlcnRpZXMgaGF2
ZSBhIHNjaGVtYS4NCj4gDQo+IFRoZSBleGlzdGluZyBmYWxjb25mYWxscyBDRTQxMDAgdHJlZSBs
aXN0cyB0aGUgZnVsbCBQQ0kgYnVzIGJpbmRpbmcgc2V0DQo+IGluIGNvbXBhdGlibGUgKCJwY2k4
MDg2LDJlNmUuMiIsICJwY2k4MDg2LDJlNmUiLCAicGNpY2xhc3MwMjAwMDAiLA0KPiAicGNpY2xh
c3MwMjAwIik7IG9ubHkgdGhlIHZlbmRvci9kZXZpY2UgZm9ybSBpcyBkb2N1bWVudGVkIGhlcmUs
IGFuZCBpdHMNCj4gSU9BUElDIGludGVycnVwdHMgZG8gbm90IGZpdCB0aGUgSU5UeCBwaW4gcGNp
LWRldmljZS55YW1sIGFsbG93cyBlaXRoZXIuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBKb3NlcGgg
VGVsYWFrIDxqb3NlcGhAdGVsYWFrLmRldj4NCj4gLS0tDQo+ICAuLi4vZGV2aWNldHJlZS9iaW5k
aW5ncy9uZXQvaW50ZWwsY2U0MTAwLWdiZS55YW1sICB8IDkwDQo+ICsrKysrKysrKysrKysrKysr
KysrKysNCj4gIE1BSU5UQUlORVJTICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgIDEgKw0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA5MSBpbnNlcnRpb25zKCspDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9pbnRlbCxj
ZTQxMDAtZ2JlLnlhbWwNCj4gYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbmV0
L2ludGVsLGNlNDEwMC1nYmUueWFtbA0KPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0KPiBpbmRleCAw
MDAwMDAwMDAwMDAuLmQ3YTdhNGQwZjhkMA0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9uZXQvaW50ZWwsY2U0MTAwLWdiZS55YW1sDQo+
IEBAIC0wLDAgKzEsOTAgQEANCj4gKyMgU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IChHUEwtMi4w
LW9ubHkgT1IgQlNELTItQ2xhdXNlKSAlWUFNTCAxLjINCj4gKy0tLQ0KPiArJGlkOiBodHRwOi8v
ZGV2aWNldHJlZS5vcmcvc2NoZW1hcy9uZXQvaW50ZWwsY2U0MTAwLWdiZS55YW1sIw0KPiArJHNj
aGVtYTogaHR0cDovL2RldmljZXRyZWUub3JnL21ldGEtc2NoZW1hcy9jb3JlLnlhbWwjDQo+ICsN
Cj4gK3RpdGxlOiBJbnRlbCBDRTQxMDAgZmFtaWx5IEdpZ2FiaXQgRXRoZXJuZXQgTUFDDQo+ICsN
Cj4gK21haW50YWluZXJzOg0KPiArICAtIEpvc2VwaCBUZWxhYWsgPGpvc2VwaEB0ZWxhYWsuZGV2
Pg0KPiArDQo+ICtkZXNjcmlwdGlvbjoNCj4gKyAgVGhlIEdpZ2FiaXQgRXRoZXJuZXQgTUFDIGJ1
aWx0IGludG8gdGhlIEludGVsIENFNDEwMCBmYW1pbHkgb2YgbWVkaWENCj4gK1NvQ3MNCj4gKyAg
KENFNDEwMCwgQ0U0MjAwLCBDRTUzMDApLCBhIFBDSSBmdW5jdGlvbiBvbiB0aGUgU29DJ3MgaW50
ZXJuYWwgYnVzLg0KPiArSXQgaGFzDQo+ICsgIGFuIFJHTUlJIGludGVyZmFjZSwgd2hpY2ggY2Fu
IGFsc28gcnVuIGFzIFJNSUksIGFuZCBpdHMgb3duIE1ESU8NCj4gKyAgY29udHJvbGxlci4gQSBi
b2FyZCBlaXRoZXIgcHV0cyBhIFBIWSBvbiB0aGF0IE1ESU8gYnVzIG9yIHdpcmVzIHRoZQ0KPiAr
TUFDDQo+ICsgIHN0cmFpZ2h0IHRvIGEgc3dpdGNoIHBvcnQuDQo+ICsNCj4gK2FsbE9mOg0KPiAr
ICAtICRyZWY6IC9zY2hlbWFzL3BjaS9wY2ktZGV2aWNlLnlhbWwjDQo+ICsgIC0gJHJlZjogZXRo
ZXJuZXQtY29udHJvbGxlci55YW1sIw0KPiArDQo+ICtwcm9wZXJ0aWVzOg0KPiArICBjb21wYXRp
YmxlOg0KPiArICAgIGNvbnN0OiBwY2k4MDg2LDJlNmUNCj4gKw0KPiArICByZWc6DQo+ICsgICAg
bWF4SXRlbXM6IDENCj4gKw0KPiArICBwaHktbW9kZToNCj4gKyAgICBlbnVtOg0KPiArICAgICAg
LSByZ21paQ0KPiArICAgICAgLSByZ21paS1pZA0KPiArICAgICAgLSByZ21paS1yeGlkDQo+ICsg
ICAgICAtIHJnbWlpLXR4aWQNCj4gKyAgICAgIC0gcm1paQ0KPiArDQo+ICsgIG1kaW86DQo+ICsg
ICAgJHJlZjogbWRpby55YW1sIw0KPiArICAgIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2UN
Cj4gKw0KPiArcmVxdWlyZWQ6DQo+ICsgIC0gY29tcGF0aWJsZQ0KPiArICAtIHJlZw0KPiArDQo+
ICtkZXBlbmRlbmNpZXM6DQo+ICsgIGZpeGVkLWxpbms6IFsgcGh5LW1vZGUgXQ0KPiArICBwaHkt
aGFuZGxlOiBbIHBoeS1tb2RlIF0NCj4gKw0KPiArdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxz
ZQ0KPiArDQo+ICtleGFtcGxlczoNCj4gKyAgLSB8DQo+ICsgICAgcGNpIHsNCj4gKyAgICAgICAg
I2FkZHJlc3MtY2VsbHMgPSA8Mz47DQo+ICsgICAgICAgICNzaXplLWNlbGxzID0gPDI+Ow0KPiAr
DQo+ICsgICAgICAgIGV0aGVybmV0QGMsMCB7DQo+ICsgICAgICAgICAgICBjb21wYXRpYmxlID0g
InBjaTgwODYsMmU2ZSI7DQo+ICsgICAgICAgICAgICByZWcgPSA8MHg2MDAwIDAgMCAwIDA+Ow0K
PiArICAgICAgICAgICAgcGh5LW1vZGUgPSAicmdtaWktaWQiOw0KPiArICAgICAgICAgICAgcGh5
LWhhbmRsZSA9IDwmcGh5MT47DQo+ICsNCj4gKyAgICAgICAgICAgIG1kaW8gew0KPiArICAgICAg
ICAgICAgICAgICNhZGRyZXNzLWNlbGxzID0gPDE+Ow0KPiArICAgICAgICAgICAgICAgICNzaXpl
LWNlbGxzID0gPDA+Ow0KPiArDQo+ICsgICAgICAgICAgICAgICAgcGh5MTogZXRoZXJuZXQtcGh5
QDEgew0KPiArICAgICAgICAgICAgICAgICAgICByZWcgPSA8MT47DQo+ICsgICAgICAgICAgICAg
ICAgfTsNCj4gKyAgICAgICAgICAgIH07DQo+ICsgICAgICAgIH07DQo+ICsgICAgfTsNCj4gKyAg
LSB8DQo+ICsgICAgcGNpIHsNCj4gKyAgICAgICAgI2FkZHJlc3MtY2VsbHMgPSA8Mz47DQo+ICsg
ICAgICAgICNzaXplLWNlbGxzID0gPDI+Ow0KPiArDQo+ICsgICAgICAgIGV0aGVybmV0QGMsMCB7
DQo+ICsgICAgICAgICAgICBjb21wYXRpYmxlID0gInBjaTgwODYsMmU2ZSI7DQo+ICsgICAgICAg
ICAgICByZWcgPSA8MHg2MDAwIDAgMCAwIDA+Ow0KPiArICAgICAgICAgICAgLyogTUFDIHRvIE1B
QzogdGhlIHN3aXRjaCBwb3J0IGFkZHMgdGhlIFJHTUlJIGRlbGF5cyAqLw0KPiArICAgICAgICAg
ICAgcGh5LW1vZGUgPSAicmdtaWkiOw0KPiArDQo+ICsgICAgICAgICAgICBmaXhlZC1saW5rIHsN
Cj4gKyAgICAgICAgICAgICAgICBzcGVlZCA9IDwxMDAwPjsNCj4gKyAgICAgICAgICAgICAgICBm
dWxsLWR1cGxleDsNCj4gKyAgICAgICAgICAgIH07DQo+ICsgICAgICAgIH07DQo+ICsgICAgfTsN
Cj4gZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMNCj4gaW5kZXggYmZhNWE3
MjQ4OTczLi40YmIyYmZiMWNmMzAgMTAwNjQ0DQo+IC0tLSBhL01BSU5UQUlORVJTDQo+ICsrKyBi
L01BSU5UQUlORVJTDQo+IEBAIC0xMzQyNSw2ICsxMzQyNSw3IEBAIFc6DQo+IAlodHRwczovL3d3
dy5pbnRlbC5jb20vY29udGVudC93d3cvdXMvZW4vc3VwcG9ydC5odG1sDQo+ICBROglodHRwczov
L3BhdGNod29yay5vemxhYnMub3JnL3Byb2plY3QvaW50ZWwtd2lyZWQtbGFuL2xpc3QvDQo+ICBU
OglnaXQgZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3RuZ3V5
L25ldC0NCj4gcXVldWUuZ2l0DQo+ICBUOglnaXQgZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3Nj
bS9saW51eC9rZXJuZWwvZ2l0L3RuZ3V5L25leHQtDQo+IHF1ZXVlLmdpdA0KPiArRjoJRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9pbnRlbCxjZTQxMDAtZ2JlLnlhbWwNCj4g
IEY6CURvY3VtZW50YXRpb24vbmV0d29ya2luZy9kZXZpY2VfZHJpdmVycy9ldGhlcm5ldC9pbnRl
bC8NCj4gIEY6CWRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsLw0KPiAgRjoJZHJpdmVycy9uZXQv
ZXRoZXJuZXQvaW50ZWwvKi8NCj4gDQo+IC0tDQo+IEdpdC0xNTUpDQoNClJldmlld2VkLWJ5OiBB
bGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg==
