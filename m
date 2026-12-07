Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643337;
	b=pKvlJ6MtYF9ghqzjBh0s443xIV6D/d+N11uBaK87fvFLckEoddU+Jpb7TGXhiXg5CVaK
	 hMIVrrPwtN70vYt7Zpo3IDYDGc2Gavmba2xIGm1EovAtKRrdA8f3r79ILMlkE98DaDWEK
	 5BlP09QL1w2UvxPoUKevH0EbQicIpTMzRqXZ+qf2YYrIb9mvOI5aDP29sNlYnIpgeij2z
	 wyXtKcWrEfAPpn08//QtRPt4Tp6bljWkkOkBxDHwlOtZTb1w4X2LX176zWtPcw1fZRdFI
	 c2PuBi2sg+cVfXngE6b48OTQe/5s3LNlljQiWyO2r20rd0QkiLG2qBjfIwp/iUhtFJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643337;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=UglllA3HaawA8k9H4qtDjNuTN6x5WwvYbKypD+ZAROo=;
	b=m0/nxVPeuhYJ0bvUU76iSvvvHO99Fv/fj3fdTiMJkCm1yt6ooZxoEWFpmHYVtcEmJjqS
	 mxenhKB+z8sNe7H7rIXV7I9Oh83cjJse36Ny3k3hgDRbhHi/zsi5DDP9/kMaEti+srs4a
	 AejRpRW9yN5W4NZgqpsDxt23KlzcKsnZEHeFIAlUctI/DuY2yffxcC6QUw9j9L78UJVwP
	 1+yH8GpjDHeU2N+WIpLcCtOLPr4e3nhZrJfSSlVvaYrpP/m0d9PpGG+0cnzNCW6nsI3wG
	 oA218TW6TgpLumhBtuLSB/x7KIXA0MpDSCMlAWF5I7aWEcb/Yreasju/JVY9J/KdVtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=TKz5M6HF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.77
Received: from rcdn-iport-6.cisco.com (rcdn-iport-6.cisco.com [173.37.86.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB9E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=TKz5M6HF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1899; q=dns/txt;
  s=iport01; t=1796643336; x=1797852936;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=UglllA3HaawA8k9H4qtDjNuTN6x5WwvYbKypD+ZAROo=;
  b=TKz5M6HFUCjqDh+b7AH18qK3lnoKiZgUvilJhD2FiKGVVeqkVt6O3Cdz
   M13Lajme+Wz0M7mC1j4F6fRfrsUvAGjR9MEJYaneivdELmC6VvQaBPBnS
   Hju818vJeG273NkORkkns3JgnuGkXlVBKslkwUYej67tplbLH5Hos52FZ
   +bC85rQ7cRAllx7IKQ00AHdYWbWKiInV2VW3RRIm0RXg9Yu5ypzS6DMMx
   h37ccdAf/y3R3XEax0hbFtoxkcfDMai93QL6ewX34IZo7DvWpTU0Q4IAW
   7XkCf9FAqXygPnkYBr0X80Qk0hO0ka5fZ39/VMz61VdkbhRqEnkDkv0DC
   w==;
X-CSE-ConnectionGUID: VtTqXCvUThWIfOt5HJNkFg==
X-CSE-MsgGUID: aH5swWsTTT66e2aFlFd50A==
X-IPAS-Result: =?us-ascii?q?A0C2AwC0mBZr/5X/Ja1agS6BK4FuU4EJgRMSiG4DhSuIe?=
 =?us-ascii?q?gOeKoF+DwEBAQ0CUQQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZQDJATAQEBAxJnEAIBCBguMSUCBA4NGoVVAwECryhzA?=
 =?us-ascii?q?oodeIE0gQHgPRWBOIUIg1oBhXwbHYRGJxuBSUSBV4IyOD6EQwKEFIIwBIIig?=
 =?us-ascii?q?QyQL4lyUngcA1ksAVUTFwsHBYElQwMqLy0jDzwFLR2BIzsXER5YGwYFEiAqQ?=
 =?us-ascii?q?ENbgRKBA1uBKyZdAQIfRC0VgXYCglGBI10CAUZBDgdFUwklPgUSRyQiCBIJA?=
 =?us-ascii?q?RMaLAqBGjU8CSY/FQxbDAsaBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdG?=
 =?us-ascii?q?xcOAigGFSELgQsaBQdmbT03FRkDBIE1BZc8YQsGfAkSAoF2CiURKT2SQ5F4o?=
 =?us-ascii?q?D+BPgqEI6IWF4QElBqSVZYlgmMjo1SFJwIEAgQFAhEBAQaBaDyBWXAVgyNSG?=
 =?us-ascii?q?Q/gXoE3AQEHAgcOAwuBaJAAK4FVAQE?=
IronPort-PHdr: A9a23:yClnYB3/l+2QLRi0smDPmlBlVkEcU/3cJAUZ7N8gk71RN/jl9JX5N
 0uZ7vJo3xfFXoTevupNkPGe87vhVmoJ/YubvTgcfYZNWR4IhYRenwEpDMOfT0yuBPXrdCc9W
 s9FUTdY
IronPort-Data: A9a23:Oh9YBaz4G1wzs/1eSGR6t+dixyrEfRIJ4+MujC+fZmUNrF6WrkUEz
 WFLXmyAbKyJYjPxLdAnPdiw8x9X7cCAydIxHgBuqVhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaj1MsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJH8qAZQo0fhKPWFx1
 PI/NG0tTDaAqe3jldpXSsE07igiBNPgMIVavjRryivUSK98B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cMnWjOX9PYH46tOSvmn/yaBVTqUmeouw85G27IAlZjeW3b4aPIIDULSlTtk+4+
 3nZwH/FPi1EatHFwBSB3H7x3saayEsXX6pXTtVU7MVChFyV23xWCxAMU1a/iee2h1T4WN9FL
 UEQvC00osAPGFeDVNLxWVi85XWDpBNZAoAWGOwh4wbLwa3Ri+qEOlU5ovd6QIVOnOc9RCch0
 RmCmNaBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:s4a6TauJ/3My8aZ0CdkK19AF7skCcIAji2hC6mlwRA09TyXGrb
 HMoB1L73/JYWgqOU3IwerwRpVoIUmxyXZ0ibNhW4tKLzOWyVdAS7sSo7cKogeQVBEWmdQtr5
 uIH5IObOEYSGIK8voSgzPIUurIouP3jZxA7N22pxwCPGMaDp2IrT0JdjpzeXcGPTWucKBJb6
 Z0kfA33wZIF05nCfiTNz0uZcSGjdvNk57tfB4BADAayCTmt1mVwY+/OSK1mjMFXR1y4ZpKyw
 X4uj28yrSosvm9xBOZ7GnO8pRQluLmz9tIFOaMhsIWJjiEsHfpWG1mYdK/lQFwhNvqxEchkd
 HKrRtlFd908Wntcma8pgao8xX80R41gkWSi2OwsD/Gm4jUVTg6A81OicZyaR3C8Xctu9l6ze
 Ziw3+ZjZxKFhnN9R6NouQgFisa0nZck0BS19L7vEYvCLf2r4Uh9bD3yXklV6vo2hiKs7zPXt
 MeVv00r8wmAW9yJ0qpzVWHhubcHUgbL1OhXlUIvNCT3nx9mXB0yFZd+ekk901wqa7Uj/J/lr
 v52mMCrsATcicbAJgNdtspUI+5DHfATgnLN3/XKVP7FLsfM3aIsJLv5q4pjdvaMqDg4aFC0K
 gpamko/lIaagbrE4mDzZdL+hfCTCG0Wins0NhX49x8tqfnTLTmPCWfQBR2+vHQ78k3E4neQb
 K+KZhWC/jsIS/nHptIxRT3X91XJWMFWMMYt94nUxaFo97NKIftquvHGcyjaYbFAHIhQCfyE3
 EDVD/8KIFJ6V2qQGbxhFzLV3bkaiXEjNtN+Wjhjp4uIaQ2R/pxW1Iu+CGED+mwWEl/jpA=
X-Talos-CUID: 9a23:HFU18m8ahYBYk64HdLeVv3AIJtkVWWPg8HfvAkGfFTtJapuWZ1DFrQ==
X-Talos-MUID: 9a23:sLYMLQp1i1rQOg+4iuAezzhCadx33L+SNHxTz5hcsueAGyAtYx7I2Q==
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-12.cisco.com ([173.37.255.149])
  by rcdn-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 11:35:30 +0000
Received: from rcdn-opgw-4.cisco.com (rcdn-opgw-4.cisco.com [72.163.7.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-12.cisco.com (Postfix) with ESMTPS id DE23C180001C9
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:35:29 +0000 (GMT)
X-CSE-ConnectionGUID: E6PVf4azTHaDPH55ykpXQA==
X-CSE-MsgGUID: 5a6Xxb2WSyaudhi6BFlFDw==
Authentication-Results: rcdn-opgw-4.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="101534241"
Received: from mail-northcentralusazon11013070.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.70])
  by rcdn-opgw-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 11:35:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zGTd6N/Riy0AYb2ExHs3081IRMg2D7XvNrjTenFznEtYrcKudIb4fFUTT8fKCmjO7H762WkJ8jWUcOibYjigolh29kXJdq/jvnDtQV787SYjUoprsU2R3UVVmeboO0IiGtBpJoG0HBKrPnOqNgAy+aItLl5GFXvkASi2tkIUMLDebEtG8vm2eMgcrvXub5BOE2leJGNqGit1OTacgEmlbPPXuV6dM1tnl0W42W8NCRkkf8Soqi9mr5MweBP7RfM5AW6iN6lnP09LWIBOw5mlLPw84/GJ4E0reV3dokBVzSHGZ+aFALNEGa7EgaRXYhCVyd0E74o9CDetrzBj/6qvzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UglllA3HaawA8k9H4qtDjNuTN6x5WwvYbKypD+ZAROo=;
 b=fAwSwwjMTvJC0+YOmATa1Jvrce6+qzvG56ZzDp7gPUxDgPfVPwNNUe544JbYJ4/m7ZWZJgXZAv/3168g1166ObcI2TUReH8Di2hPS87YtDeeH7VcUPIA9hIbQGa+QJmnJT3rCfE6CJEEJlVpvSpjY4EJUGcSTEPZTUX8UWf5WTyV6bKRAp3CwCh4wQKvRdVw+Wt0ItGIgqz/dD66sC5JLNqYfDJlf65QWFpI4Vc4z17ZoXzYonyl8RHPCR91UAIHV5pVPER/QG9dwcy3A7s6unZ70TzbpOM4Hokq4ptI15MYZK3FwRulkzF6IrlGgHRGMELrVStlJKyUKXbXhRRLew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5807.namprd11.prod.outlook.com (2603:10b6:510:140::14)
 by PH0PR11MB7660.namprd11.prod.outlook.com (2603:10b6:510:26f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 11:35:26 +0000
Received: from PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160]) by PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:35:26 +0000
From: "Kristian Otnes (kotnes)" <kotnes@cisco.com>
To: "brgl@kernel.org" <brgl@kernel.org>
CC: "das@emlogic.no" <das@emlogic.no>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "srini@kernel.org" <srini@kernel.org>
Subject: Re: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Topic: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Index: AQHdfnm0m+B/Fb0hoUKdkgpjeAaWDLdCYEqAgAJdSQOAADzFgIAAG800gAxlHkU=
Date: Mon, 7 Dec 2026 11:35:26 +0000
Message-ID:
 <PH0PR11MB5807434AA890270601309049C8572@PH0PR11MB5807.namprd11.prod.outlook.com>
References:
 <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112959-enactment-catty-ef3b@gregkh>
 <PH0PR11MB58070C4E47E3E39EC5A341A7C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
In-Reply-To:
 <PH0PR11MB58070C4E47E3E39EC5A341A7C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5807:EE_|PH0PR11MB7660:EE_
x-ms-office365-filtering-correlation-id: a220d28a-6c50-4d7b-26f3-08df5456305a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|10070799003|23010399003|376014|22082099003|18002099003|38070700021|56012099006|261009223027099003|261009221227099003|4143699003|11063799006|10067099003|261022075727099003|261022105027099003|261021123027099003|261102124527099003|261028144727099003|261026140227099003|261026121527099003;
x-microsoft-antispam-message-info:
 rxraGvKxCX7Nq8GEnIgbIz/hCTTf0hU9dKU/Zns3Db7ChrgE4EniJ8AoxUCS51PxGrGghdME1OMXKQK5AuTYedeZ0wupeks9vFeGCxMtvqHo1fOUsPDLHw3QVrmlynkgdYQqxV+hzT9fNGfAPNgGaBQ5nV5pOlk6fl0D4197qgaSSGdt+M5m8PJZii23OQByovAYs7OdEuRz23d4Y6/+Z0LGYVDfGnaSeTZSLI27Ed1hDTD/FE0R/RmEYQxQTUAx9OwZS+okWxEqj6pp64C6GXjMjJas9P0i1O8mhYj47s7sRUz+w6l/mlo1ArM6E3VWLYrwZJjbVFfwUu+E7b4f4rvU9LgE0LGPw6vGHMJKy/wFcu0+oGSuea/6k+rNu3wg8YOKOWlgGtbqoTd5vt4eF0zHMSzfRFY4yWhwLFb5UeDSTbDxdd3dUb8n2py30ka68p5cCNqfsHm49PvFTD6Bz5KygxI1EFVoaseZMaVvJSpyu6E2JH+G5Tlp8VxS2g/3k5YCi9DewmXZfIdq248Xx7Xkd9abKFW49UN58HBW6sz+K83/kYzywmP3aXB/TrY3FuwzLHzwOEv5PF2kAMyr6ppntet0KdIDTiQlnnS29fCl1fY3PxGWCuov/WqWaJkaexjbfzghnU0F/ja36C3he2ipIoSp8c9YSvSy7hb4gwAKtAHeWdNS7hqLRsLoa77yMrX2vBsVpH6m3EqkB1fvQI3x3NYnc1dWK2PGWid0j4M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5807.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(10070799003)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(261009223027099003)(261009221227099003)(4143699003)(11063799006)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102124527099003)(261028144727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wFXh/e0oOJoqaY1BQnhYFXMu/WP4FSDQalgBWdDf5xZSW8lFmSWGzTvOhk?=
 =?iso-8859-1?Q?mBJdjlNLJKIDjV5WCymeLGK7WDvhrrfW76ArlgE7X9qrSqcSQJT5x252Oe?=
 =?iso-8859-1?Q?dUKk3o/ycfcg/ZaBc3Vwz/GiYz1YvZ2JLesnDci1yGca4JRUi4HLmFZmhA?=
 =?iso-8859-1?Q?hjtFWp4JPfPzSuUlCLCX5NAkTg4p0g6WoNILrGtui6ad3v5tFCeV+Jx7ux?=
 =?iso-8859-1?Q?WBo/yf5jYmpV1W0tUpBCRKh5vPA2cVe/FoG8I+KMF7HK2pSjS3JMYP/c1Q?=
 =?iso-8859-1?Q?VN3Js09bsyAN/3qR8Cz7pXViQHJGdwyhjNpnVMtdyzBjMS1Bn1HdX52Jl9?=
 =?iso-8859-1?Q?qb9QqpAsgQc4gkk8G1CrP6/ScSrcBBJQAnBpaDY9TuIiIVjuwu5xAYdEcK?=
 =?iso-8859-1?Q?y5QPjqKD3JSP+AybzsM8lWUKeMsy+lIRqyE5JGJ93PUEy1BCMRQfPKeMbO?=
 =?iso-8859-1?Q?OmVGY9ISPLRAojEBNmKJwuf0jwS5gCi+dKsJYl/QcL/kDEh/zJdX0fkVq+?=
 =?iso-8859-1?Q?ilWNbn9XOkChdhl48/ILdqdjFf+8sFyoNthmpOczc+zZF0pWBkcrzlyYyP?=
 =?iso-8859-1?Q?VgwUOpoir1Ne5LyqN4Qa+ZhK5k2R98/GMKIk3XBAZ63La8WQ+PCTlsSvof?=
 =?iso-8859-1?Q?vL4Ts7cd5f6QFvp9UThFmbGnFK02IfYiPhZbYz3JrcGNqGy5VFGpaSQfcU?=
 =?iso-8859-1?Q?F/0Omp1fvzGqDU+QB3XIW9i0mJkUh6P1jVcMAeZyNnDMaQk+jRFU/bOSwJ?=
 =?iso-8859-1?Q?CNTKndGuRisoekqFnNdD06WXpL26qRXBVjsX8Som/QSR6WuRHDTOEQjy7n?=
 =?iso-8859-1?Q?FVF5F5XeosLiq6PH4MqFYAk53ZbaY7Z0n7FUBS0IhI+niYfwA2ml8lSNTi?=
 =?iso-8859-1?Q?hk3oJwF9toU+8Y5JjLryRpItytiIVdF+Au7j0mpBoVhJzN7nvZgDaBG3hF?=
 =?iso-8859-1?Q?yEgAUHYSx/VYwZ1ojxQwsQd5NwTszjqnwoBs2kPO+1iryvg0oTn97x3yYt?=
 =?iso-8859-1?Q?68zTZ0EvOiLgSiiHERI4/J2R+MFsg+YB50tDNJ+J30MnH/T5ZCxIHzJoVn?=
 =?iso-8859-1?Q?HL4BvzThGFfrANsqNIanxWuCHKtRkV2KBFcIHG4jEx80xx54I1SMhNgzJf?=
 =?iso-8859-1?Q?dcrjW1SP+AoFOeQc5UCZzSxJnKthnk00VL2piLJo4Z7EyadQ4rUmg/PKNB?=
 =?iso-8859-1?Q?HvrF/lYR1xYMG0CVH6yb3iNCq16isDQCDwbtaWutIbydwGjPCSEU2MbwRZ?=
 =?iso-8859-1?Q?AQLS1wydgDIetYs30ES80TuNEfpn3ozzDsG7fzwqWoRbbdYCnAPcVtu3B6?=
 =?iso-8859-1?Q?Ip0SbrJSksOmuK9S0A75AxWn1sljaqxXFx54lFXzB5BqQKx6YzGUDafD2m?=
 =?iso-8859-1?Q?UStJ+AtUIYADf97jH0+nkt3M1gnPPskWNn4moLOYD9bAhvXXxC5tGNM1sl?=
 =?iso-8859-1?Q?8QSYB4CiCYuAE5cuNHKrdeS7NR1aYF07v20gICxGtMBTCG16PnsAQntYsA?=
 =?iso-8859-1?Q?xt2sipMrrcQGy+2UDxhlBaSFq94RGJZj27dbM2FfXRSpQhOKiCEiwAV/lO?=
 =?iso-8859-1?Q?S6V/bRd0EbprBDMZaIv1T4XJ8lmlGvNhBp4MO0WV6bep6Gm16XHjU7NQnZ?=
 =?iso-8859-1?Q?bqRSBlfbaYGgvTw39LKGkDAdyyKUFZcdhvnSVOR/fs3o6A/lcLy3MA3vT8?=
 =?iso-8859-1?Q?3HwEItFGBAG7XlZyKh9zoCdSjujB5VURYW73JEJ1y8zuJcMjVlGBQ47kds?=
 =?iso-8859-1?Q?cJ/PqS/EtwqQTO0Xwbeau8QC1+2pwu1Y8zF7TdtU4DepTdPS6vlXlwp5fD?=
 =?iso-8859-1?Q?PfmwyvCGid2RkwKb+PVqpKgbUmjuzaEC9xvOArzCYgfYQqIyfvuE?=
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
	Pw2qg/KM4Xt9yzsblMTkdItWs8j14JTNb4dITZzyHdW2iitzFYXror+/AiLdSZRfIbZ0CbHwGShpJsh9OX5ty6m04GQJj5pe8qPgF1wRGSWkEcfX+X5vMkGLF31IDDIC5ycRj+vRU8otPUidEGChnEuuWpaCeybsT11RNCZS8hpuiWRRo9+jgeDa5Qji+GHpzGNoj85rJfOuEszB/fizhINpCbhM+PwN22IDHtfw1WJHG/3tTU30CKo0ILkSWA8KDpzF7oa0yhLvEb0XvummIPUQ7b3f4ddPHXRSq1IyTRXmUyQy3Hkyxna9enm4Bv2jZ27fyITiStOKLk+oOyRoRw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5807.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a220d28a-6c50-4d7b-26f3-08df5456305a
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:35:26.4913
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CcecwFdYrXVHCpeg3Fa2NNfW1lDhbVU8/sbutDfPl8X3UID+/jIjyeHUpTs7vxeiM6CCS0ApLw7rK17BW8cYeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7660
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-4.cisco.com [72.163.7.165];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.165, rcdn-opgw-4.cisco.com
X-Outbound-Node: rcdn-l-core-12.cisco.com

Hi Bartosz,=0A=
=0A=
A gentle ping on the question below. The patch was reviewed before I=0A=
raised it, so I am not sure it has been seen.=0A=
=0A=
On Sun, 29 Nov 2026 14:11:53 +0000, Kristian Otnes (kotnes) wrote:=0A=
> The driver is based on the principle of retries prior to write or=0A=
> read in case the EEPROM is still busy with a previous write cycle.=0A=
>=0A=
> One possible reason for this behavior is to avoid making the=0A=
> caller wait for the final write cycle. This may have been an=0A=
> intentional latency optimization. The proposed change would=0A=
> keep at24_write() from returning successfully until the final write=0A=
> cycle completes. Is that an acceptable trade-off for the suggested=0A=
> patch?=0A=
>=0A=
> Could this failure instead be addressed in the runtime PM handling?=0A=
> Since it was introduced by later adding runtime PM support, autosuspend=
=0A=
> could preserve the driver's existing write behavior. For example,=0A=
> the autosuspend delay could be set to at24_write_timeout, with=0A=
> at24_write() using pm_runtime_put_autosuspend(). If this seems=0A=
> preferable, that alternative would require a new patch proposal=0A=
> with additional runtime PM changes to configure and use autosuspend.=0A=
=0A=
One more observation: the proposed read-back of the last written byte=0A=
does not protect against a forced suspend (e.g. system sleep). If the=0A=
supply is cut while the read-back is polling, the last chunk is still=0A=
lost, although the caller then gets an error instead of a false=0A=
success. I realise this is a narrow case.=0A=
=0A=
If the read-back is the preferred direction, I will not propose=0A=
anything further. If you would be interested in an autosuspend=0A=
variant that also handles forced suspend, I will prepare it as a=0A=
follow-up against your at24 tree.=0A=
=0A=
Thanks,=0A=
Kristian=
