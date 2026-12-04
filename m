Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419276;
	b=mJ1dJV9T1OnUQUQuc9PM1in2//HVtYL4+C+nzXvy1flcG+1Tcs0BP9RxC7STg93PNP+I
	 TfoaGBg+RcVU/GTIP/YI3UQfH+CR66usL6FLcpFzZlAFpx6avAMoFucGwkb04oKuBr19z
	 Erd2C9juWwzHvqgmg09iw/1FMgAukxBsHYUEHFkGeIOcpE3RfPvBtpT81+PaAuqgI0TCz
	 bcjXMls+Ciu47upiKglrM6GVhcK28ZuPGp9Q/joSghztnCLabThQwMnQtbs2XJFanDTN0
	 Aw11bYgy6o/lu+PVani/6GhvzT8A5QYPTPfh0tM77gqA1Sxv4FQ+V44Lo8HICze2Nzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419276;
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
	bh=/Ck0+frmGHqWyUqXFsE7697jXhFwy647n9oWcy0iXIg=;
	b=pCJNR5Btr4tBZ3mw2gbfbkZ5mfAnG0fQoa685EPEMeJc1oTvAKV2oxTVVaCLuPxG/mfW
	 djmXOx/piY+xhY5UqdXdbDRnfwVsvR9d22EJBVlulPT48Aam7TnnZH+h3v6V8cRLR0ZJY
	 THI88eSgpt2kyOHBflAXUw8NWVSYYQlVhIaTxYsfQBMFe6KZfKYY+pM5hjPYT5gHRZH/0
	 TdfF1YtzAzcbbycWMtrSsqzrJm7PrDR8lvm9yiy4qXlvBKRunF4sXUw9CnVaX2iNnaW1J
	 bjUwfnuzD386RMCxZRm108ll3cCQWWxiEw5LsNcVCTgKxRGTtN5M/6+dD/7xIOLv0hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2Jn3XD9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3AE606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2Jn3XD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796419275; x=1827955275;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/Ck0+frmGHqWyUqXFsE7697jXhFwy647n9oWcy0iXIg=;
  b=C2Jn3XD9zvrviPQ/DRhYETGtC3SYNwyNcRSzp+gIV3BZF5iBrAggZ+gY
   lXpm0WE5th/+RFUNgEOOLGUUrzsWw2ztNHTKTdi5Qd5WHmQEC9FjMAjNe
   1N+HA0fXJ+juDQ/jU9fxBFEYzoMhtSzYMV7FJK9Mkvzac/80IlKxq2CY1
   2yPZcDJ6q4eFIC4irch9YN/5qZ8iukCBSOseUqI3QgTdbK7NH2EDXKbYq
   w36HW6s5NquHo+9xJs8xdAojJCIkZ3BWxBmS/QtPqeqWsqvKYUMeLXHAJ
   rGsNAwvwAPBn3Xa2fYPAcJCeqQFZjqPaacNCUVuXerAsJUOl5t2JnS0NJ
   Q==;
X-CSE-ConnectionGUID: gYUXKIFIQt+9cZcTvMSOYw==
X-CSE-MsgGUID: SXXE/OyxT7qOhVmlexSDiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5349889"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5349889"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:21:14 -0800
X-CSE-ConnectionGUID: T621WyvFQOS3co4rGb4dxQ==
X-CSE-MsgGUID: XDbW2tG1SyOLIvjQ/HsudA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14657994"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:21:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:21:13 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:21:13 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.69)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:21:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oaeMKcQZ99n4yPwCNeYiTlJ9c4uuR4hQg0joWjh4oUOyif5FEMaS4h6Ty8S3KIvvcuNZEtp6og02VEzFiUP42CO3PNqbclpQbMA13BfmgR3CcqertSZ2sr1BvwKhn0y03zngfNJwEEOzr15FAMDwvuCS0K4LLLxsxm8NGTHklSgd/Kt0Z9oe3PJ1MVR+edkGj2WCtWVY7QKDzvvZjMJcxlmFE8D7RIBfmQMIGo2BC3+SJ7zs5hzyqXqaFBPeX7PFFH3bm12doToe0mrqUEf6jYNKIkmO20hsiHL71WPobeZ38NdfmCp+I4bzYOrKevydH0n4jdCpWplgetV6U6OFUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Ck0+frmGHqWyUqXFsE7697jXhFwy647n9oWcy0iXIg=;
 b=Ld/AYW86A/Md4Thmveayo07o47Z75j+VU16HfsNVoCb+MgpwD3m+Ie6FH4EYlUMhrIt1Hu5eJVn8pcKbVLYCAtpDHhko2ZxNKO95t74DRs9zQ8jK/8SuQIrJryYMYzsnAO9aoVHqpWwIZIcXtN4ysMd+JohN5wYtODjNrrJCMiPg2hgt9pehPMC5wR93Mg/WS5dzRwSgi1DqdCkUhtHAodsCdjDDcM5lP7mzGohAWSN16nyS+rIh1mjwhFtSl8neZGZAESRH7DFC/+F6iULz9cAFU0FUgmPNET80ueEvIAykmXUpem3ipDyW9x1OpzSorCi2vm4wo7N0+Lmgqrzy5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by CH0PR11MB8165.namprd11.prod.outlook.com
 (2603:10b6:610:18e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 21:21:08 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 21:21:08 +0000
From: "Luck, Tony" <tony.luck@intel.com>
To: Hungyu Lin <dennylin0707@gmail.com>, "Chatre, Reinette"
	<reinette.chatre@intel.com>
CC: "x86@kernel.org" <x86@kernel.org>, "Dave.Martin@arm.com"
	<Dave.Martin@arm.com>, "james.morse@arm.com" <james.morse@arm.com>,
	"babu.moger@amd.com" <babu.moger@amd.com>, "ben.horgan@arm.com"
	<ben.horgan@arm.com>, "fustini@kernel.org" <fustini@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "josef@toxicpanda.com"
	<josef@toxicpanda.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "fenghuay@nvidia.com" <fenghuay@nvidia.com>
Subject: RE: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
Thread-Topic: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
Thread-Index: AQHdeM2oSm7q0583qkChoWAiSFfYJLdNazkAgAAMv2A=
Date: Fri, 4 Dec 2026 21:21:08 +0000
Message-ID: <CH8PR11MB403433CCBD723F063E78BFFC25FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261120090022.44526-1-dennylin0707@gmail.com>
 <CAGEkeHcFgMC52C6JTvFNvf764u1Ywk=4wRF8+CX4nhLwEkO5_g@mail.gmail.com>
In-Reply-To: <CAGEkeHcFgMC52C6JTvFNvf764u1Ywk=4wRF8+CX4nhLwEkO5_g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR11MB403433:EE_|CH0PR11MB8165:EE_
x-ms-office365-filtering-correlation-id: c35c9a6c-e5ac-45c5-080e-08df524c8340
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|22082099003|18002099003|261021123027099003|38070700021|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|10067099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: sfEatUrm9pelaySlDR6VvtNd5WbopqNjoVf9RwtBWesfCvMhsSA0asIW6qy6gq4yvQ6RhGvLTEIETFi7NkfdSD7urEstGZzc3nGnzOrZwlbR/BFEk5V3WlWbT0Xv5lYpUIZfg8MzgL5mUrsd7e0zaKzh3li3lgzgqVDnvwHNAMo693pJHjyiDrpj+k1tCAqxVOQV5tReZc4z8yrg2jfomy5Amdzvn/Gb9xBt/vCw0PPynltXXf25CTDatsUFHw2V27urJ/v/k31HmHXr+N64aGdZZCIcy7UZ4kiMN3Qnujbjwo5/XEY+fTIVZmnC+5k0twpp7BjyCJLK/IUE5R3VtR19rWPXYvt/l2rmAbgB0pzORU0DFWk2ZMIGWdVgb/4tmLLvVnsjSwUepF32Hn4P3j3cLnxkLWKeYRPTAnoUvv4T3ms1klDL5kzIy9YgP6/cT3c0oQXDxh/hnGLxU399I6AZ48cw8uRCn9mjbSlpo+6p9tUUZoGBo8nTOSrWZ0Tr1gpVoPYbRhjKcp0BBygJfLSEkpfrgnW4MSNAXcnzczelc153Poyku5VzRVWkv13ufZW17aC39psr2JtEserKA2FxIuwlCDIBQT5jEvHEyRW9sk/Ql+kG41DoGLejCMYQ+6CCwxHWMmPeebrZfYsSq50/kKhU+INOeUGJ6PXnQrqj7T7mGWXj/5W3joIFU1jg08oEKN2leGXH88EMUl1UqEJRjc3ZPd5uPZnBTIcujIo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(22082099003)(18002099003)(261021123027099003)(38070700021)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QWNwU1NUMWxWQWlBdTdSUmtYODBhRTZHaHBMKzhXeVpQdHVlNWUvS2MrYlZk?=
 =?utf-8?B?VURqMWVHcmxrcmlFYVNlb1dsOVFBSDhZNFJtb25pSmgxY3BMWFY1VWU3cmdD?=
 =?utf-8?B?Z044cXB3MnIwbnVIZ0lLekN3dGFiVjR2R3RjUlhCK3ZLcVFNVy9MNFl3SzU4?=
 =?utf-8?B?R2tFamNzdis5SHVXLzZnS3lFaGxBclVNTFA5Y0dIdHRpQ2Nvc2RqMEVpY2RS?=
 =?utf-8?B?b29aOHR6Ni9ZQy80MURuMVpMZ0J5c0hMdnJISHFqZTlFRFBTbXUwZ205bE95?=
 =?utf-8?B?ajNpeURJWmt6MnArcTlWa1pqbll0QitJVDI4T2NrbDA1T0VRMm9oU3d1YmJK?=
 =?utf-8?B?UEZaSk9PSlliVXVoajlDT3g0V0NSSEVHM3EwSWdUYXBaNzZCQVh6MjFZTFpB?=
 =?utf-8?B?ZUE5TEZ1Qk1XSlYxWXRqTG5FNlcyRW03bjIwUXllUjVaUk1PNFgzSkpXNjJr?=
 =?utf-8?B?WkVMOUN5dlNXLzl4OHMrZnV5TDJEQ2twUVFVOUtSbVRhcWFEVVhjV0IvUkZR?=
 =?utf-8?B?ZFRvSERYQml0RGZ5bUdobmNzWVVKbXhTZGVGVXYydEh3aFdnY0RPM2EzcmFo?=
 =?utf-8?B?eEQrMllVb0ROM2gvSHorUm1jUks2UTVWZXJ6N1lRYlZQS0ZwWXhuMFJDWG9v?=
 =?utf-8?B?T1BERUNMelAwSDhqK3F2U01TaG8xOTNvWFhRMGduZUYxWHB1ejJrTVVBazRI?=
 =?utf-8?B?NVJDY2RsaDc0RXFYMnhDZnh6cWxvaWNBTnVpYWR6SkVvTCs5Z2d4TmJIUW1z?=
 =?utf-8?B?eTJNa3hFR2xhUHgvaDBXTDQyd0N2U1lrekdzMmlaRi8rVk9oeGdEQXdZQndC?=
 =?utf-8?B?OWI4RHU5bzVTOEdZQ3BzMlltTkpud1cyaGUvSDNiZlFZM2xVOGFDNzBFUXFM?=
 =?utf-8?B?ckU4RzZhYVVqa0dPL1YyZm9hNU1FM3hsb1NwZlF5SW01dDd2cTdBMzhMYXpB?=
 =?utf-8?B?WjREZ2IrSVhUQ3BtTm04SWN5UjBHNXdtSmVYVi9ua2ViblJhaDlmQ0daOE9u?=
 =?utf-8?B?RzErTVExMzlsYy9aT1grMFZybWNxdUtxLy9SMXc1bUNEMDJvUjJRTWdJWWVr?=
 =?utf-8?B?cFhhZStTeGphY21JZlVmS3ZwUmx4cjJUNUV2ZEQ0ZHlZa3N3ekZYMEl5YnZU?=
 =?utf-8?B?NGU4ZTZPa1NLMUpMTzgxdm03Y2RpWWNrVVJ3UHJkRUFtMWdaaE85cGM1UVRT?=
 =?utf-8?B?cUR2emtqR3Fyald0SlN2QlF6Q3p6ays5SmNWelJOVTBzc2hMZ1FyUDlaTjhK?=
 =?utf-8?B?QlRGQUZocmJ1ZDI4OGxwQlNCN3J3VW5qQXVDVEhmY2hJL1VCVmZMZ21sZUtz?=
 =?utf-8?B?QTc5SWYrVE9pakErYzgyaDV0SjZtMWFZK1BXanRrOUs4RlNVaFY1NjlnSGUx?=
 =?utf-8?B?azRkVUR3WHhqMVhpUVoxOS9ESGo5VXB1UDNvZ3MyeFovekhRdVhvN041ZnBY?=
 =?utf-8?B?aVRZU2JDV2p1ZjljYlIrTk44Ynk4T1VHdG1Zd011TVBJK09WRm5ieWZpUFgr?=
 =?utf-8?B?RFhLb2NTKzZkTEZUVzZWeVhqTnMyT3lTTFk1SzkvMVhIRHFKV1VRNDc5cTg2?=
 =?utf-8?B?a2RCdUNNUHdpSER5cU5WQ0FwL3RaV0x0Y0FnazlBNktleUF2ZmN6Q2FzQURh?=
 =?utf-8?B?UndxTzlFNTh0NU4ybGNQOURMTk1ycVYwd0hSWVFTT0FOSTdMM1k1eUNwYzBX?=
 =?utf-8?B?UFNkb2VYay9wd0Vna1ZPTEJQYWxJTlZOOHhraDUxWFlGR0tzZ1E4YitkMVFx?=
 =?utf-8?B?WEVkUHN5TXFaeUJHTjRZYU9kMmRPZnVLbDFWbDMvSHdrODl6TUhVam9HTXdW?=
 =?utf-8?B?SWZKenJxRkExMVhydGFTYzZEdlUza05zWTkrOUJuNjhyZ2tubWVzRlpZQWNM?=
 =?utf-8?B?ang3ZW5EOTY4WmprUEJTeXRMVDVGYWRjUEtPRlBua0lVdTNFQ0l0bXNkei9E?=
 =?utf-8?B?SFkxdGx1QWF1aERCRHNWcGl3d09tR1NhUUVybzhsNkc0ZlVFK2RQS3ZocFY2?=
 =?utf-8?B?aUlseml0alg5MW5RQjYxeHFVSUdRdVJBQURUelZIZ0FGN2t5c1dKMUU1eS8w?=
 =?utf-8?B?TDhRejR2bVJvSEtQVzI5amptY0xPNUNJdEIycE9aaEl6eVFRR0lockVvajd2?=
 =?utf-8?B?Z0JwUXB3T1l0bmRBNHhwZEpuMTN6Qk5QME9zZWtObS9BdnorUHY0cnVqU25o?=
 =?utf-8?B?eWNoTWlBUnZEOWxZSHlRN0wyc1JoMXpyTkxQU1NYcFRvSVd1SU5LNm9EdXpB?=
 =?utf-8?B?U0pPK0pvMEhFaGxlWVFJOTdUM0hKU2Y3UWdxQUdRTTNpL0JzY1N2MUZUYXVx?=
 =?utf-8?Q?0PuaMxOyKxF/Tr2pqr?=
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
X-Exchange-RoutingPolicyChecked: SbwyCaS45W8Y+1a8AYja4Ia3BzE8Kscubw7ouNDjJmhlftoiRDTRpDcg/OSFCDbxiE+8TnKhNmXnTotP2n3gMhPBSksCur4mjmlWSsfwrJeROsHx0W7YCbQpoZXmXOHkzG4UviPdxxnuRS3fr01/kbtedMY6Dex2cYqsck6XrZgwBiHgKTyM7qEKngku1YWG6iMhIOF531L1ZY4CNVeetnBnxZCDkUFjYCQV6x+nMt57VU4GzcDxCMI4gjPOLvaQVXaKguDKY5w6p/qJW8nopby0z8OINLgPJwt3LN6tYmMxBfbal8XqVossiNBrDQSbmhphq43TLMHGVVELt63YHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c35c9a6c-e5ac-45c5-080e-08df524c8340
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 21:21:08.2574
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LqoR/ajonblgQT+/cVnr8SZqX0G0coPWgRN6EMbM35V2O8RJS8ljf/M/O2FOjmtFjuZiawtaKtVgC727oQklhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8165
X-OriginatorOrg: intel.com

PiA+IFdyaXRpbmcgYSBQSUQgdG8gYSByZXNjdHJsIGdyb3VwJ3MgInRhc2tzIiBmaWxlIG1vdmVz
IHRoYXQgdGFzayBpbnRvIHRoZQ0KPiA+IGdyb3VwLiBXaGV0aGVyIHRoZSBtb3ZlIGlzIGFsbG93
ZWQgZGVwZW5kcyBvbiB0aGUgUElEIHdyaXR0ZW4sIHNvDQo+ID4gcmR0Z3JvdXBfdGFza193cml0
ZV9wZXJtaXNzaW9uKCkgY2hlY2tzIGl0IGF0IHdyaXRlIHRpbWUsIGFwcGx5aW5nIHRoZQ0KPiA+
IHNhbWUgY3JlZF9pZHNfYWxsb3dfbW92ZSgpIHJ1bGUgYXMgX19jZ3JvdXAxX3Byb2NzX3dyaXRl
KCkuDQo+ID4NCj4gPiBJdCBjaGVja3MgY3VycmVudCdzIGNyZWRlbnRpYWxzLiBUaGF0IG1heSBh
bGxvdyBhIGxlc3MgcHJpdmlsZWdlZA0KPiA+IHByb2Nlc3MgdG8gdHJpY2sgYSBtb3JlIHByaXZp
bGVnZWQgb25lIGludG8gd3JpdGluZyBpbnRvIGEgZmQgdGhhdCBpdA0KPiA+IG9wZW5lZC4gQ29t
bWl0IDE3NTZkNzk5NGFkOCAoImNncm91cDogVXNlIG9wZW4tdGltZSBjcmVkZW50aWFscyBmb3IN
Cj4gPiBwcm9jZXNzIG1pZ3JhdG9uIHBlcm0gY2hlY2tzIikgY2xvc2VkIHRoZSBzYW1lIGhvbGUg
aW4gY2dyb3VwIGJ5IHVzaW5nDQo+ID4gdGhlIGNyZWRlbnRpYWxzIHNhdmVkIGF0IG9wZW4gdGlt
ZS4gcmR0Z3JvdXBfdGFza193cml0ZV9wZXJtaXNzaW9uKCkNCj4gPiBzdGlsbCB1c2VzIGN1cnJl
bnRfY3JlZCgpLg0KPg0KPiBUb255LCBSZWluZXR0ZSwgZ2VudGxlIHBpbmcuIFRoaXMgc3RpbGwg
YXBwbGllcyBjbGVhbmx5IHRvIHRpcC9tYXN0ZQ0KPiBhbmQgbGludXgtbmV4dC4gQ291bGQgeW91
IHRha2UgYSBsb29rPw0KDQpJIGRvbid0IHVuZGVyc3RhbmQgaG93IHRoZSAidHJpY2siIGhhcHBl
bnMuIEkgbG9va2VkIGF0IHRoZSBjZ3JvdXAgZml4DQp0aGlzIGlzIG1vZGVsbGVkIG9uLCBhbmQg
c2VlIHRoZSBzYW1lIHBhdHRlcm4uIEJ1dCB3aXRob3V0IGRldGFpbHMgb2YNCnRoZSB0cmljay4g
VGhlIGNncm91cCBjb21taXQgaGFzIGEgUmVwb3J0ZWQtYnkgdGFnLCBidXQgbm8gTGluazogdG8N
CnRoYXQgcmVwb3J0Lg0KDQotVG9ueQ0K
