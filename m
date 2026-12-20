Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797760588;
	b=saiTQQflqxs2UVnZXX1voqwDaRfwSKs/c83rqK80yrZbNJbUrkOUTTjH24ukN0QBt+aW
	 WxqX88/ZlI1rrL6Z6usgRcq1bWXWqWpTTjuIIiPcb/w94K1OIzyWNKdukRdZkcjUwQ+Yu
	 oozQwFuMXsoVXKclhTNC6LEHPGzcZg0iamayqECD+BoZlGevmUXmCmU30PEEhpF/LcaTl
	 vpN/lgx2G7FzYGthMxUo2vuI+O3B1nILQPfQSiAGMeclQ4MciJBW1wziDfAYnZlg6wSyG
	 mjA7MyXiFT+1eS65SbNPyXIDG1gIwEgwCzYvVn4uJtytQBbmESETwzW5cGsd756TsBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760588;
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
	bh=3FVi2F/Czycbm9qWx2fs099SncMzAM7Xr5vn/cSUQGM=;
	b=prUy3C4h3TQj0sdBxbAekTs5GCakvYQVNMu6sGxJfbL5ixxHddVEqb39iwm/KTS+vBmE
	 pw4bSe3IYPqFWg50nX8CA5v1Qv/cTWyuFvu96qVmxix1miNOqbeC4o5OPAjvfnI9jcoDB
	 EvIqji4z//nlJU4PZki0h5IM6/8gwgPIu0IZDAougbdtfGf7OtCSHwOxWXHmfMh+ik/J8
	 8/D8J9eZdltbaS7mYB9aq1lGC7PUroti6OveCBKhAFICqsWfNM47YCvYQ5U5czEysjYMC
	 G3motU2c6Xvvl9YAk5eorxud+PxIk1ne+IUys9xVbMKn1u2GM25JcyyCg4GOM3CBNug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPnnZRrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71192606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPnnZRrh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797760588; x=1829296588;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3FVi2F/Czycbm9qWx2fs099SncMzAM7Xr5vn/cSUQGM=;
  b=GPnnZRrhHYTVaDCnu5pJJCjND2aUYZn3fQw7yFGS9l593T2jmIW3QjmO
   oYuGrS7MfjmHswoYKXqbSXQUwXe3gMMK6ELBhKl+ppfkeBv7A+U9UDcZ5
   X5tmzyyXDN+yPkP+jcQ4gQnJRa+xuWudCBOOXuh9UBApDppFlEjHE8xB1
   D1r+p0FcnGSFg3fiSOL3nrqJQs90mYiCTOvya+HE9RogHxcbtk9GG57PG
   UJJaL5dn+AXo6aJYk0M3njAwE/DphJSjCDEbKIuquNc3Td5OHKog8zRGk
   2YOiK2mO2kUmrm3Rw4d5nfcLaXLCO4mCrJfKMZrJR5+9v7NT5Imf7+yhG
   A==;
X-CSE-ConnectionGUID: alrSiGxmRLO4DTP4/PnoHQ==
X-CSE-MsgGUID: cY4KLtbTQ7y/wWQlBQ1S5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6789274"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6789274"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:56:27 -0800
X-CSE-ConnectionGUID: kx6YJ5YsSi6+U7mEULseFg==
X-CSE-MsgGUID: UidumMQCTeuDxcnxWAqg5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18217485"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:56:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 01:56:26 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 01:56:26 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.42) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 01:56:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sReDjRwkZqNvto4NqbdHGVbMXXTFAPAj8zw+TiTXzEGD4RKTLJ3oJlKlO+4TouOwgrupYdjJmJ7zAvZQ2B/XPmtJlJ1HbOOBDQzx8Mnehm5OmonEW5EExIliGQvIGiGag+Bq6Pl8VQbotsHr629ndZBLfd0Id08r63W9wugjLZCR/82hE9+py6KY7gKDVSBeNqGXsCyOCiz8T55coXnLzddhNLNwUTItOmtSwd0Toi4p0z6mFiuzG15VRyHIKVkcS5205HIYWNke423Fft7jhtV3OPyZ385/xdQ1YVuuWPcmz9EaPAm8mNk37bJVxFyYMimZFz8/MAfboNbxXXRrUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3FVi2F/Czycbm9qWx2fs099SncMzAM7Xr5vn/cSUQGM=;
 b=fU+dM8SRI2Oyv7Mv/YRZYPG7Ux9lDaTNhr7beLrs+0y6GAZlfbP0PuNdbPA9gIIfMZWp8GyxrDzAuY/U2Neyo5K1BU5lzTd692GCyKo4IE9WdN2z+103bU1BQ++Hz6GsW/+WhjFvPNYFm1IXewoHocKFF1CMpaYltZjfZz/N2HDXlx2JQmDigycH1NrodOc1Y/Fz/va8Dh/gBVVIImnJJSJyd6u8DeEPNvl15gitZZxDjdOkuDI/mfGW8vLd3wYfhoFmqJxRf12IxQfA/ns300cUMOPxLz+DS9Qyma4nnMXCMMYd5hKYmJbPgWaf2QVfKg9bgkqXmHkqmsswg83aAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by FT1PR11MB715909.namprd11.prod.outlook.com
 (2603:10b6:170:21::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 09:56:18 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08%8]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 09:56:18 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Arnd Bergmann <arnd@arndb.de>, Karol Wachowski
	<karol.wachowski@linux.intel.com>, Vitaly Lubart <lubvital@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Baoli Zhang
	<baoli.zhang@linux.intel.com>
Subject: RE: [PATCH] issei: Don't take client_lock in the wait conditions
Thread-Topic: [PATCH] issei: Don't take client_lock in the wait conditions
Thread-Index: AQHdjF6ymVQzaOyq7kmynWToefmoVbdhqhiAgAQNjtA=
Date: Sun, 20 Dec 2026 09:56:17 +0000
Message-ID: <SJ5PPF16CC3A048D7EFB9D5C373C653E330ED5A2@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <20261215-issei_no_lock-v1-1-e78b5cf98e02@intel.com>
 <2026121723-unbutton-dreamy-de5d@gregkh>
In-Reply-To: <2026121723-unbutton-dreamy-de5d@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|FT1PR11MB715909:EE_
x-ms-office365-filtering-correlation-id: 3acd9363-7603-4493-94e5-08df5e7f7e28
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|38070700021|4143699003|56012099006|11063799006|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003;
x-microsoft-antispam-message-info: SfLnaVh6CGoj88/puK2jbhZjAsuVdYYwd+OwjU/2x6uEvH1ICjlmIGuMOSZlZar9Bp3cn7h3jA2siUoLr74X1V/9RidEyhZ+/n/0j65UFUs4F5L12DUZbMlOqpXZ7Y9GouZI6lkx3W0lKAcKtFJpRrkJHupOF4L3vUjWiezxIcjA4HEt8GCROlI672nWH/l+oi/NPnnhbSyBO6PdowYNMdwwLEiNKlHVbbqxkhDypAX1EAeZi90xceQbk1u/LnAMG7tQs93jmVfDG48J1eIvjUcyIwlSlr0lN2csPjmLK4roDNKYh3UnyVT5VgK+5hby1omMLS2zGYw7bKWtTErBHij+hIreCecMUgwVy9ulggMYbPM1IzWq3VPAZa3XzPE64I0CiKivZcAbPmSGZY3q/U9OjGnLVTmrS58Xtmymx2SMqd6eeQXfWJyT+IqtHSIHizabu0BdETcPCxSiS+olHcjJMPvPmEYPYaQ107oL/d2KrwgUBoJWp98VwgzyvMBa8NQ5pxrPo9hBP1bQ6LjSIRq8AxezDYnWY/vgI4UJ/2S2sXRceucSuabzydreioJNqusj8UNsDIqJM2VYFRBsI4zY0hMpfzm5IoytqPL+g/OovYMvLtZ6Wa1G7JKNfajoxFBraiASGxVnfdke3m6pDxT2gsgNSWzg9IB8McvesNhp1VHRiC/zL5BvR3U4Ptt5PkAp+haCaPNAvqxIReqq7q8QZ5xcG5I+tlCTjcZ2E/g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF16CC3A048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(38070700021)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M05uYkNwU0dzenVidENBbWNCb2VMdFh6RXp1WU80WUdlYXJ1bnRDNmh5ei9x?=
 =?utf-8?B?UXhzYzZQNithNThBN3NnOHFqQ0REaU1xQWgvdzg2b1hnTFcyYkVZM20xR20z?=
 =?utf-8?B?KzJqVkNhSVlwQ2w1K1BqUHZidU9GRE44d292U25ZYzFZWU14NWhzSUNyUXZz?=
 =?utf-8?B?N20vSUNlS1RHYmFEK1ZyaUNaYm9xR2FhZXFoV2xwaWEwVXVxYWtiWERvZG50?=
 =?utf-8?B?SUNRQkx1UzJZMWI2VUE5b05SWGhqeHAwSE56ZTIzOFhRUEpLVnNOTkRBMWRj?=
 =?utf-8?B?ZUNmOFhybkZiQUhDTHBTZlNVRG52Njljb3ppT09lNGk0ckd3bU1aV20vUnJ5?=
 =?utf-8?B?c01NZGV0WU9lL0JweENmVDFKVng2Qzg1VHdTQXBoTkxsdFBUUmFYM1h1dlR2?=
 =?utf-8?B?N0JDV1dzaW94cEk1RVlQVVdpNmdNSDhEZHpKOXRZV21mbmtUY2h0WE40WFVO?=
 =?utf-8?B?TENCblpUKzFiZi9pM2RrcTh0aFluM0prSFgyR0tTQzNvWUx6Z0FiaE9jLyta?=
 =?utf-8?B?dE5jb04zUTNqSWJVUmtSRnFjcXY2Vm02V0F5WW5YQmp0T0VrdFlJaWFhUWNZ?=
 =?utf-8?B?bVRpK2I1TWdMYzZCbU9mdWE1UlZPODAwTDBhZzFQYTgvZU1abHdJUEVOT1Ir?=
 =?utf-8?B?RkNtQlovT0ZpL2dQcGVmS1UwbVNlbmpKRXNRZTk5a1hBdTFpd0l2ZE5kanp3?=
 =?utf-8?B?KytDeVNnWkVxNWtveG5HTWU0OC9yditOeGM2ZFFXS2lmbUszdG5HS0tGSG83?=
 =?utf-8?B?R3l0Q1Z4SHdGdXBIOHZyYyswbDdKTk1TdXkzWjVOU3VEanAxTVd3dyt2YmRY?=
 =?utf-8?B?a0VrTDNTNzRkREZTRnEwTmRzUEltLzBxL3k5cVJhU1ZlTWYzVXZ3K2JwTEFR?=
 =?utf-8?B?T3Jnb3pSNE52VTJrdmVBRlJxUENZVFZ0TG85dytNNlF1R1E3NEt4WnQxN2Vy?=
 =?utf-8?B?Y2YwNjlMbmcvMjY4N2Q0Y291a0lnelRtWVRjTnNSdzlBTnJaK2ZtbCtOaGZI?=
 =?utf-8?B?UCtEOEZlSGN5b2pQbWQrRmlla2RsRmE1ZGlCUFg2OTlmSm4wZFJlY25QSHFh?=
 =?utf-8?B?ZkxrNGdxZ1psSzI1RmsxUUFMTWhPaEpNRktMQUpVMVFBR3ZwNWthU1ZmMjYz?=
 =?utf-8?B?bHFvZmFmTmNER09hREtZdU1sSWZjZWMwTExFNDMxY2VqNjdVOVdmNjRraE9C?=
 =?utf-8?B?MWJwTURFaTQ0QlRJWW9qdWpSYkIxUEdzcFc1L1lHdFVwOUxqWlA4UTg2azJB?=
 =?utf-8?B?RG01YTgvRHBXVExHT2hWNXlyRUZiZnQ5UjlJcHd5Q056Q3VDNkZCajJmUWJF?=
 =?utf-8?B?YS93VjMrRWZyK3ZOYXF5MUppS0dnNGMxem5CckhINktteG9HTFduK0hqK1Jo?=
 =?utf-8?B?Zk5tUGcyQStmdWxxMWp4dC9ldzh2T0QyT3BsaWdaL25xeFZ4TGt4eDJ6dndz?=
 =?utf-8?B?Tzk5Mm5vMmxJbldTR0lmOU5BTDJxenR0MEw4RGVqbVgyaGM2VXpUWGZYeE5L?=
 =?utf-8?B?V1ZERXhDWHJrRlJOSXlpVGV3ckRRdUpjRy8ra0F1aVArclpCb2txK2lyWjJL?=
 =?utf-8?B?RzRibkNJY2hLMEFTVEU1WEk0SzVUK2Y5RUxHRnc1dDA4ZXE2UXNUVFJxelNE?=
 =?utf-8?B?Mkdjdm5CamJNSUFqczJoUDhvaEY0Ym1HUTRDRG54OHdRWGxadjBITTdWeTVH?=
 =?utf-8?B?QjVrS2NsMGptYXdqdUVNdW42S25nN1JTMjVobVh6NUdNdCtodDJnc0xhS3p4?=
 =?utf-8?B?V3lzUlBVemZ4SmVaVlljRXdIYUZndzlJeWNvcElZaHRMN2FXbGN1SktqMGNP?=
 =?utf-8?B?Wm9VcnErbEYwaEdSZ2xoMk5tNGZVVWdjaXB6YjNFOXVZNVNuNCtMbGdWLy9Z?=
 =?utf-8?B?MlFyeU5jMnRJZWxuWWk3M3NOd0N4UGZYZ1dBdlBXMmFBQkUvYVhLTG8zb3lm?=
 =?utf-8?B?K0RsVS95eWdtTzJWL3RRbU11cTE4TFRYbWR0ZXNUVitYSHdFYzdWajBDZEh4?=
 =?utf-8?B?ZGdsQ1Z6ZlJzZHBwRG5ZTmxRaGZxK29WazdSUVZHV1o4Z0JvZU5ZelROSXZl?=
 =?utf-8?B?QnVuZ3BwQ3pRaDFIWnVrSDVrQlNsQ2k3Uk5SZ3dBaGVEUTFUcWYwWjRhNDB2?=
 =?utf-8?B?Ry9saVpyS3NlTFhxalUvSEZ6U1JsaDMzMElaaEIxa0hRQmxNMm9UTWZ1bmhQ?=
 =?utf-8?B?MEV0VlhXOENWMUJaWllVdmNKaWF0bXNGdmN5MmQ1Z2I4cy9XdkRMWHEzd0F3?=
 =?utf-8?B?WEZaRHVjTis2SEdjaHZmTlVCOS9kdGNHbVRQdUo4MTE4Z29PQ0x1cmpUMDky?=
 =?utf-8?B?M1MvTFJlWk9lSGVYemFqa0p6dGtxUHl3VE5IOEpHVVkzS2h3UVNaZz09?=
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
X-Exchange-RoutingPolicyChecked: HqkQ8xYgOCrJRSLHtloMDo1m7UWnOst1dECi49OgPfA9Fxe2Bkk6EiMUr3O3IKnqkMWujbVtpxPC3j6JRpa4WLvuBQLmXOa8lOzuo2x2duUEfmguHTtsDBFiPNxjxg+jFL8INNQilZVbHiDFj1mErSircGxCIMFVhPBalZ0MVRj2MPzY+qqqfX8izqxm28ckzjcdYTFqAPSdxMqZ0wxYWQn3frb1UQCLreN9Qv1nsk/NzGP7O2E6qRoqgGoEl6I1H5yCtyM66sTvU9CbDo29gXdsSBtequbiOvI9u7NkdbT7svxPPH+Y9jUMmS5ddvZzJMLTOwgHBFBVCUfzXXq57w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3acd9363-7603-4493-94e5-08df5e7f7e28
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 09:56:17.9237
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ba5Fnw5uOZkILjcKqekZgoslGor8/uLzGrBtwMlg6NQCoQjsaNKcZKa01XAq9Nebwbb/0O+XeBesmOJWvYPQ7ptS7nGS+I85oCiO3vww/hI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB715909
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIXSBpc3NlaTogRG9uJ3QgdGFrZSBjbGllbnRfbG9jayBpbiB0
aGUgd2FpdCBjb25kaXRpb25zDQo+IA0KPiBPbiBUdWUsIERlYyAxNSwgMjAyNiBhdCAwODozNjoz
OUFNICswMjAwLCBBbGV4YW5kZXIgVXN5c2tpbiB3cm90ZToNCj4gPiBGcm9tOiBCYW9saSBaaGFu
ZyA8YmFvbGkuemhhbmdAbGludXguaW50ZWwuY29tPg0KPiA+DQo+ID4gaXNzZWlfcmVhZCgpIGFu
ZCBpc3NlaV93cml0ZSgpIHVzZSBpc3NlaV9jbF9jaGVja19yZWFkKCkgYW5kDQo+ID4gaXNzZWlf
Y2xfY2hlY2tfd3JpdGUoKSBhcyB3YWl0X2V2ZW50X2ludGVycnVwdGlibGUoKSBjb25kaXRpb25z
LiBCb3RoDQo+ID4gdGFrZSBjbGllbnRfbG9jaywgd2hpY2ggbWF5IHNsZWVwIHdoaWxlIHRoZSB0
YXNrIGlzIGFscmVhZHkgaW4NCj4gPiBUQVNLX0lOVEVSUlVQVElCTEU6DQo+ID4NCj4gPiAgIGRv
IG5vdCBjYWxsIGJsb2NraW5nIG9wcyB3aGVuICFUQVNLX1JVTk5JTkc7IHN0YXRlPTENCj4gPiAg
IFdBUk5JTkc6IGtlcm5lbC9zY2hlZC9jb3JlLmM6OTE4NyBhdCBfX21pZ2h0X3NsZWVwKzB4ZWMv
MHgxNjANCj4gPiAgIC4uLg0KPiA+ICAgIGlzc2VpX2NsX2NoZWNrX3JlYWQrMHg0YS8weDEwMCBb
aXNzZWldDQo+ID4gICAgaXNzZWlfcmVhZCsweDNkZi8weDZjMCBbaXNzZWldDQo+ID4NCj4gPiBU
aGUgbG9jayBpc24ndCBuZWVkZWQgdGhlcmUuIFRoZSByZXN1bHQgb25seSBkZWNpZGVzIHdoZXRo
ZXIgdG8ga2VlcA0KPiA+IHdhaXRpbmcsIGFuZCBpc3NlaV9jbF9yZWFkKCkgY2hlY2tzIGFnYWlu
IHVuZGVyIHRoZSBsb2NrLg0KPiA+DQo+ID4gVGhlIHdha2VycywgaG93ZXZlciwgdXNlIHdhaXRx
dWV1ZV9hY3RpdmUoKSBhbmQgcmVseSBvbiB0aGUgd2FpdGVyDQo+ID4gaG9sZGluZyBjbGllbnRf
bG9jayBmb3Igb3JkZXJpbmcuIFN3aXRjaCB0aGVtIHRvIHdxX2hhc19zbGVlcGVyKCkgc28NCj4g
PiBhIHdha2V1cCBjYW4ndCBiZSBtaXNzZWQgbm93IHRoYXQgdGhlIGNvbmRpdGlvbiBpcyBjaGVj
a2VkIGxvY2tsZXNzbHkuDQo+ID4NCj4gPiBVc2UgUkVBRF9PTkNFKCkgYW5kIFdSSVRFX09OQ0Uo
KSBmb3IgdGhlIGZpZWxkcyB0aGF0IGFyZSBub3cgcmVhZA0KPiA+IG91dHNpZGUgb2YgdGhlIGxv
Y2ssIHNvIHRoZSBjb21waWxlciBjYW4ndCB0ZWFyIG9yIHJlLXJlYWQgdGhvc2UNCj4gPiBhY2Nl
c3Nlcy4NCj4gPg0KPiA+IFRha2UgY2xpZW50X2xvY2sgYXJvdW5kIGlzc2VpX2NsX2NoZWNrX3Jl
YWQoKSBhbmQNCj4gPiBpc3NlaV9jbF9jaGVja193cml0ZSgpIGluIGlzc2VpX3BvbGwoKSwgc28g
cG9sbCBrZWVwcyByZWFkaW5nIHRoZQ0KPiA+IGNsaWVudCBzdGF0ZSB1bmRlciB0aGUgbG9jay4N
Cj4gPg0KPiA+IEZpeGVzOiAyMjA3ZThkNDgwODggKCJpc3NlaTogYWRkIGZpcm13YXJlIGFuZCBo
b3N0IGNsaWVudHMgaW1wbGVtZW50YXRpb24sDQo+IGZpbmlzaCBjaGFyYWN0ZXIgZGV2aWNlIikN
Cj4gPiBTaWduZWQtb2ZmLWJ5OiBCYW9saSBaaGFuZyA8YmFvbGkuemhhbmdAbGludXguaW50ZWwu
Y29tPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBVc3lza2luIDxhbGV4YW5kZXIudXN5
c2tpbkBpbnRlbC5jb20+DQo+ID4gLS0tDQo+ID4gIGRyaXZlcnMvbWlzYy9pc3NlaS9jZGV2LmMg
ICAgICAgIHwgMjQgKysrKysrKysrKystLS0tLS0tLS0NCj4gPiAgZHJpdmVycy9taXNjL2lzc2Vp
L2hvc3RfY2xpZW50LmMgfCA0OCArKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0NCj4gLQ0KPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDQxIGRlbGV0
aW9ucygtKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWlzYy9pc3NlaS9jZGV2LmMg
Yi9kcml2ZXJzL21pc2MvaXNzZWkvY2Rldi5jDQo+ID4gaW5kZXggYjdkNjVlMmQwODEzLi5mYmI0
NWU0NzAxMTEgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9taXNjL2lzc2VpL2NkZXYuYw0KPiA+
ICsrKyBiL2RyaXZlcnMvbWlzYy9pc3NlaS9jZGV2LmMNCj4gPiBAQCAtMjI2LDIwICsyMjYsMjQg
QEAgc3RhdGljIF9fcG9sbF90IGlzc2VpX3BvbGwoc3RydWN0IGZpbGUgKmZpbGUsIHBvbGxfdGFi
bGUNCj4gKndhaXQpDQo+ID4NCj4gPiAgCWlmIChyZXFfZXZlbnRzICYgKEVQT0xMSU4gfCBFUE9M
TFJETk9STSkpIHsNCj4gPiAgCQlwb2xsX3dhaXQoZmlsZSwgJmNsLT5yZWFkX3dhaXQsIHdhaXQp
Ow0KPiA+IC0JCXJldCA9IGlzc2VpX2NsX2NoZWNrX3JlYWQoY2wpOw0KPiA+IC0JCWlmIChyZXQg
PT0gMSkNCj4gPiAtCQkJbWFzayB8PSBFUE9MTElOIHwgRVBPTExSRE5PUk07DQo+ID4gLQkJZWxz
ZSBpZiAocmV0IDwgMCkNCj4gPiAtCQkJbWFzayB8PSBFUE9MTEVSUjsNCj4gPiArCQlzY29wZWRf
Z3VhcmQobXV0ZXgsICZpZGV2LT5jbGllbnRfbG9jaykgew0KPiA+ICsJCQlyZXQgPSBpc3NlaV9j
bF9jaGVja19yZWFkKGNsKTsNCj4gPiArCQkJaWYgKHJldCA9PSAxKQ0KPiA+ICsJCQkJbWFzayB8
PSBFUE9MTElOIHwgRVBPTExSRE5PUk07DQo+ID4gKwkJCWVsc2UgaWYgKHJldCA8IDApDQo+ID4g
KwkJCQltYXNrIHw9IEVQT0xMRVJSOw0KPiA+ICsJCX0NCj4gPiAgCX0NCj4gPg0KPiA+ICAJaWYg
KHJlcV9ldmVudHMgJiAoRVBPTExPVVQgfCBFUE9MTFdSTk9STSkpIHsNCj4gPiAgCQlwb2xsX3dh
aXQoZmlsZSwgJmNsLT53cml0ZV93YWl0LCB3YWl0KTsNCj4gPiAtCQlyZXQgPSBpc3NlaV9jbF9j
aGVja193cml0ZShjbCk7DQo+ID4gLQkJaWYgKHJldCA9PSAwKQ0KPiA+IC0JCQltYXNrIHw9IEVQ
T0xMT1VUIHwgRVBPTExXUk5PUk07DQo+ID4gLQkJZWxzZSBpZiAocmV0IDwgMCkNCj4gPiAtCQkJ
bWFzayB8PSBFUE9MTEVSUjsNCj4gPiArCQlzY29wZWRfZ3VhcmQobXV0ZXgsICZpZGV2LT5jbGll
bnRfbG9jaykgew0KPiA+ICsJCQlyZXQgPSBpc3NlaV9jbF9jaGVja193cml0ZShjbCk7DQo+ID4g
KwkJCWlmIChyZXQgPT0gMCkNCj4gPiArCQkJCW1hc2sgfD0gRVBPTExPVVQgfCBFUE9MTFdSTk9S
TTsNCj4gPiArCQkJZWxzZSBpZiAocmV0IDwgMCkNCj4gPiArCQkJCW1hc2sgfD0gRVBPTExFUlI7
DQo+ID4gKwkJfQ0KPiA+ICAJfQ0KPiA+DQo+ID4gIAlyZXR1cm4gbWFzazsNCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9taXNjL2lzc2VpL2hvc3RfY2xpZW50LmMgYi9kcml2ZXJzL21pc2MvaXNz
ZWkvaG9zdF9jbGllbnQuYw0KPiA+IGluZGV4IDhmMzZkMWMzMTllYy4uNmRkY2FhOWQwN2M4IDEw
MDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvbWlzYy9pc3NlaS9ob3N0X2NsaWVudC5jDQo+ID4gKysr
IGIvZHJpdmVycy9taXNjL2lzc2VpL2hvc3RfY2xpZW50LmMNCj4gPiBAQCAtNTAsNyArNTAsNyBA
QCBzdGF0aWMgdm9pZCBfX2lzc2VpX2NsX2NsZWFuX3didWYoc3RydWN0DQo+IGlzc2VpX3dyaXRl
X2J1ZiAqd2J1ZikNCj4gPg0KPiA+ICBzdGF0aWMgdm9pZCBfX2lzc2VpX2NsX3JlbGVhc2VfcmJ1
ZihzdHJ1Y3QgaXNzZWlfaG9zdF9jbGllbnQgKmNsKQ0KPiA+ICB7DQo+ID4gLQljbC0+cmVhZF9k
YXRhID0gTlVMTDsNCj4gPiArCVdSSVRFX09OQ0UoY2wtPnJlYWRfZGF0YSwgTlVMTCk7DQo+ID4g
IAljbC0+cmVhZF9kYXRhX3NpemUgPSAwOw0KPiA+ICB9DQo+ID4NCj4gPiBAQCAtNzIsOSArNzIs
OCBAQCBzdGF0aWMgdm9pZCBfX2lzc2VpX2NsX2NsZWFuX2FsbF93YnVmKHN0cnVjdA0KPiBpc3Nl
aV9kZXZpY2UgKmlkZXYsIHN0cnVjdCBpc3NlaV9obw0KPiA+ICAJCQlicmVhazsNCj4gPiAgCQl9
DQo+ID4gIAl9DQo+ID4gLQljbC0+d3JpdGVfaW5fcHJvZ3Jlc3MgPSBmYWxzZTsNCj4gPiAtCS8q
IHN5bmNocm9uaXplZCB1bmRlciBob3N0IGNsaWVudCBtdXRleCAqLw0KPiA+IC0JaWYgKHdhaXRx
dWV1ZV9hY3RpdmUoJmNsLT53cml0ZV93YWl0KSkNCj4gPiArCVdSSVRFX09OQ0UoY2wtPndyaXRl
X2luX3Byb2dyZXNzLCBmYWxzZSk7DQo+ID4gKwlpZiAod3FfaGFzX3NsZWVwZXIoJmNsLT53cml0
ZV93YWl0KSkNCj4gPiAgCQl3YWtlX3VwX2ludGVycnVwdGlibGUoJmNsLT53cml0ZV93YWl0KTsN
Cj4gPiAgfQ0KPiA+DQo+ID4gQEAgLTEwMCwxMiArOTksMTEgQEAgc3RhdGljIHZvaWQgX19pc3Nl
aV9jbF9kaXNjb25uZWN0KHN0cnVjdCBpc3NlaV9kZXZpY2UNCj4gKmlkZXYsIHN0cnVjdCBpc3Nl
aV9ob3N0X2MNCj4gPiAgCQlpc3NlaV9md19jbF9kaXNjb25uZWN0KGNsLT5md19jbCk7DQo+ID4g
IAkJY2wtPmZ3X2NsID0gTlVMTDsNCj4gPiAgCX0NCj4gPiAtCWNsLT5zdGF0ZSA9IElTU0VJX0hP
U1RfQ0xfU1RBVEVfRElTQ09OTkVDVEVEOw0KPiA+ICsJV1JJVEVfT05DRShjbC0+c3RhdGUsIElT
U0VJX0hPU1RfQ0xfU1RBVEVfRElTQ09OTkVDVEVEKTsNCj4gPg0KPiA+ICAJaWYgKGNsLT5yZWFk
X2RhdGEpDQo+ID4gIAkJX19pc3NlaV9jbF9jbGVhbl9yYnVmKGNsKTsNCj4gPiAtCS8qIHN5bmNo
cm9uaXplZCB1bmRlciBob3N0IGNsaWVudCBtdXRleCAqLw0KPiA+IC0JaWYgKHdhaXRxdWV1ZV9h
Y3RpdmUoJmNsLT5yZWFkX3dhaXQpKQ0KPiA+ICsJaWYgKHdxX2hhc19zbGVlcGVyKCZjbC0+cmVh
ZF93YWl0KSkNCj4gPiAgCQl3YWtlX3VwX2ludGVycnVwdGlibGUoJmNsLT5yZWFkX3dhaXQpOw0K
PiA+ICAJY2xfZGJnKGlkZXYsIGNsLCAiRGlzY29ubmVjdGVkXG4iKTsNCj4gPiAgfQ0KPiA+IEBA
IC0yMjgsNyArMjI2LDcgQEAgaW50IGlzc2VpX2NsX2Nvbm5lY3Qoc3RydWN0IGlzc2VpX2hvc3Rf
Y2xpZW50ICpjbCwNCj4gY29uc3QgdXVpZF90ICp1dWlkLCB1MzIgKm10dSwNCj4gPiAgCX0NCj4g
Pg0KPiA+ICAJY2wtPmZ3X2NsID0gZndfY2w7DQo+ID4gLQljbC0+c3RhdGUgPSBJU1NFSV9IT1NU
X0NMX1NUQVRFX0NPTk5FQ1RFRDsNCj4gPiArCVdSSVRFX09OQ0UoY2wtPnN0YXRlLCBJU1NFSV9I
T1NUX0NMX1NUQVRFX0NPTk5FQ1RFRCk7DQo+ID4NCj4gPiAgCSptdHUgPSBmd19jbC0+bXR1Ow0K
PiA+ICAJKnZlciA9IGZ3X2NsLT52ZXI7DQo+ID4gQEAgLTMwNyw3ICszMDUsNyBAQCBzc2l6ZV90
IGlzc2VpX2NsX3dyaXRlKHN0cnVjdCBpc3NlaV9ob3N0X2NsaWVudCAqY2wsDQo+IGNvbnN0IHU4
ICpidWYsIHNpemVfdCBidWZfcw0KPiA+ICAJd2J1Zi0+ZGF0YSA9IGJ1ZjsNCj4gPiAgCXdidWYt
PmRhdGFfc2l6ZSA9IGJ1Zl9zaXplOw0KPiA+ICAJbGlzdF9hZGRfdGFpbCgmd2J1Zi0+bGlzdCwg
JmlkZXYtPndyaXRlX3F1ZXVlKTsNCj4gPiAtCWNsLT53cml0ZV9pbl9wcm9ncmVzcyA9IHRydWU7
DQo+ID4gKwlXUklURV9PTkNFKGNsLT53cml0ZV9pbl9wcm9ncmVzcywgdHJ1ZSk7DQo+ID4gIAlj
bF9kYmcoaWRldiwgY2wsICJXcml0ZSBxdWV1ZWQgJXp1IGJ5dGVzXG4iLCBidWZfc2l6ZSk7DQo+
ID4NCj4gPiAgCWlzc2VpX3Bva2VfcHJvY2Vzc190aHJlYWQoaWRldik7DQo+ID4gQEAgLTM1Miw5
ICszNTAsOCBAQCBpbnQgaXNzZWlfY2xfd3JpdGVfZnJvbV9xdWV1ZShzdHJ1Y3QgaXNzZWlfZGV2
aWNlDQo+ICppZGV2KQ0KPiA+ICAJCXJldHVybiByZXQ7DQo+ID4gIAlpZiAocmV0ID49IDApDQo+
ID4gIAkJaWRldi0+b3BzLT5pcnFfd3JpdGVfZ2VuZXJhdGUoaWRldik7DQo+ID4gLQljbC0+d3Jp
dGVfaW5fcHJvZ3Jlc3MgPSBmYWxzZTsNCj4gPiAtCS8qIHN5bmNocm9uaXplZCB1bmRlciBob3N0
IGNsaWVudCBtdXRleCAqLw0KPiA+IC0JaWYgKHdhaXRxdWV1ZV9hY3RpdmUoJmNsLT53cml0ZV93
YWl0KSkNCj4gPiArCVdSSVRFX09OQ0UoY2wtPndyaXRlX2luX3Byb2dyZXNzLCBmYWxzZSk7DQo+
ID4gKwlpZiAod3FfaGFzX3NsZWVwZXIoJmNsLT53cml0ZV93YWl0KSkNCj4gPiAgCQl3YWtlX3Vw
X2ludGVycnVwdGlibGUoJmNsLT53cml0ZV93YWl0KTsNCj4gPiAgCWNsX2RiZyhpZGV2LCBjbCwg
IldyaXRlICV6dSBieXRlc1xuIiwgd2J1Zi0+ZGF0YV9zaXplKTsNCj4gPiAgCV9faXNzZWlfY2xf
Y2xlYW5fd2J1Zih3YnVmKTsNCj4gPiBAQCAtNDIxLDExICs0MTgsMTAgQEAgaW50IGlzc2VpX2Ns
X3JlYWRfYnVmKHN0cnVjdCBpc3NlaV9kZXZpY2UgKmlkZXYsDQo+IHUxNiBmd19pZCwgdTE2IGhv
c3RfaWQsIHU4ICpidWYNCj4gPiAgCQlyZXR1cm4gUFRSX0VSUihjbCk7DQo+ID4gIAl9DQo+ID4N
Cj4gPiAtCWNsLT5yZWFkX2RhdGEgPSBidWY7DQo+ID4gKwlXUklURV9PTkNFKGNsLT5yZWFkX2Rh
dGEsIGJ1Zik7DQo+ID4gIAljbC0+cmVhZF9kYXRhX3NpemUgPSBidWZfc2l6ZTsNCj4gPg0KPiA+
IC0JLyogc3luY2hyb25pemVkIHVuZGVyIGhvc3QgY2xpZW50IG11dGV4ICovDQo+ID4gLQlpZiAo
d2FpdHF1ZXVlX2FjdGl2ZSgmY2wtPnJlYWRfd2FpdCkpDQo+ID4gKwlpZiAod3FfaGFzX3NsZWVw
ZXIoJmNsLT5yZWFkX3dhaXQpKQ0KPiA+ICAJCXdha2VfdXBfaW50ZXJydXB0aWJsZSgmY2wtPnJl
YWRfd2FpdCk7DQo+ID4gIAljbF9kYmcoaWRldiwgY2wsICJSZWFkICV6dSBieXRlc1xuIiwgYnVm
X3NpemUpOw0KPiA+DQo+ID4gQEAgLTQ3OCwxNSArNDc0LDEwIEBAIHNzaXplX3QgaXNzZWlfY2xf
cmVhZChzdHJ1Y3QgaXNzZWlfaG9zdF9jbGllbnQgKmNsLA0KPiB1OCAqKmJ1Ziwgc2l6ZV90IGJ1
Zl9zaXplKQ0KPiA+ICAgKi8NCj4gPiAgaW50IGlzc2VpX2NsX2NoZWNrX3JlYWQoc3RydWN0IGlz
c2VpX2hvc3RfY2xpZW50ICpjbCkNCj4gPiAgew0KPiA+IC0Jc3RydWN0IGlzc2VpX2RldmljZSAq
aWRldiA9IGNsLT5pZGV2Ow0KPiA+IC0NCj4gPiAtCWd1YXJkKG11dGV4KSgmaWRldi0+Y2xpZW50
X2xvY2spOw0KPiA+IC0NCj4gPiAtCWlmIChjbC0+c3RhdGUgIT0gSVNTRUlfSE9TVF9DTF9TVEFU
RV9DT05ORUNURUQpDQo+ID4gKwlpZiAoUkVBRF9PTkNFKGNsLT5zdGF0ZSkgIT0gSVNTRUlfSE9T
VF9DTF9TVEFURV9DT05ORUNURUQpDQo+ID4gIAkJcmV0dXJuIC1FTk9UQ09OTjsNCj4gPiAtCWlm
ICghY2wtPnJlYWRfZGF0YSkNCj4gPiAtCQlyZXR1cm4gMDsNCj4gPiAtCXJldHVybiAxOw0KPiA+
ICsNCj4gPiArCXJldHVybiAhIVJFQURfT05DRShjbC0+cmVhZF9kYXRhKTsNCj4gPiAgfQ0KPiA+
DQo+ID4gIC8qKg0KPiA+IEBAIC00OTgsMTUgKzQ4OSwxMCBAQCBpbnQgaXNzZWlfY2xfY2hlY2tf
cmVhZChzdHJ1Y3QgaXNzZWlfaG9zdF9jbGllbnQNCj4gKmNsKQ0KPiA+ICAgKi8NCj4gPiAgaW50
IGlzc2VpX2NsX2NoZWNrX3dyaXRlKHN0cnVjdCBpc3NlaV9ob3N0X2NsaWVudCAqY2wpDQo+ID4g
IHsNCj4gPiAtCXN0cnVjdCBpc3NlaV9kZXZpY2UgKmlkZXYgPSBjbC0+aWRldjsNCj4gPiAtDQo+
ID4gLQlndWFyZChtdXRleCkoJmlkZXYtPmNsaWVudF9sb2NrKTsNCj4gPiAtDQo+ID4gLQlpZiAo
Y2wtPnN0YXRlICE9IElTU0VJX0hPU1RfQ0xfU1RBVEVfQ09OTkVDVEVEKQ0KPiA+ICsJaWYgKFJF
QURfT05DRShjbC0+c3RhdGUpICE9IElTU0VJX0hPU1RfQ0xfU1RBVEVfQ09OTkVDVEVEKQ0KPiA+
ICAJCXJldHVybiAtRU5PVENPTk47DQo+ID4gLQlpZiAoY2wtPndyaXRlX2luX3Byb2dyZXNzKQ0K
PiA+IC0JCXJldHVybiAxOw0KPiA+IC0JcmV0dXJuIDA7DQo+ID4gKw0KPiA+ICsJcmV0dXJuIFJF
QURfT05DRShjbC0+d3JpdGVfaW5fcHJvZ3Jlc3MpOw0KPiA+ICB9DQo+ID4NCj4gPiAgdm9pZCBp
c3NlaV9jbF9jbGVhbl9hbGxfd2J1ZihzdHJ1Y3QgaXNzZWlfaG9zdF9jbGllbnQgKmNsKQ0KPiA+
DQo+ID4gLS0tDQo+ID4gYmFzZS1jb21taXQ6IGZkYTA4ZTBlNzE4ZDQ0NmZmNjM3ODc4Y2YzZDMy
ZDQ2ZTZjZjM1ZTYNCj4gPiBjaGFuZ2UtaWQ6IDIwMjYxMjE0LWlzc2VpX25vX2xvY2stYjI5ZmU1
Mjg0NTM2DQo+ID4NCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gLS0NCj4gPiBBbGV4YW5kZXIgVXN5
c2tpbiA8YWxleGFuZGVyLnVzeXNraW5AaW50ZWwuY29tPg0KPiA+DQo+IA0KPiBEb2VzIG5vdCBh
cHBseSBvbiB0b3Agb2YgbXkgY2hhci1taXNjLXRlc3RpbmcgYnJhbmNoIHJpZ2h0IG5vdyA6KA0K
DQpSZWJhc2VkIG92ZXIgbGF0ZXN0IGNoYXItbWlzYy1uZXh0IGFuZCBWMiBzZW50Lg0KDQotIC0g
DQpUaGFua3MsDQpTYXNoYQ0KDQogDQo=
