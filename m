Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305963;
	b=N4XDoYt5msz2jHGXhxanNhYU+A0JJx4kL6Lc2u6L+4jilllBrhZPLmQcC9hHKbIQKN+w
	 okIvLR58iEiqx4b2ia1EDi0+rBhocLRi84Gr+fekesU+s6zSD0YFhJPjDAOvHIoEU+U0A
	 XEaqG2J7M/d+oqN9T5YdlWOmiHPrD8dIcTUhS8YUEoATgIfSVDdks0HcxaolC9EOu2/cB
	 8QONkkCUmoebOKhAQJtwwkULbP6TwSDk5iYJ7O5H7dizNAkmb5PLYqO2oXNNXrSCubT4F
	 NFd0Q4cqabo96kEdCvOaGEQeib27suIIPJnsmem9CVgdaqzfgFtnDKf62m7hasYg87g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305963;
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
	bh=2ibiJxOvqITYwxeHzLWND9+u9L38YT/olBnDLhOaY6g=;
	b=PceAxKWHGuc9CneSbpEgQALl87ffwedR9cRP7f2F4BfZEZjs/LfnuvWY6azA9s8M2c4n
	 tRujFba5lnghouMLiNGfj57fXO+LLdG6zmN3jmBD9GeQb0FArNJXYuuM3mAZeEwPk8rhX
	 GSIucl2Jx7mvO2xQdP79FMFFz+sBmm2xK2gLKRtQFRf6km+XMBqvObe3ZmKPoNQ0YFuy2
	 GyJ4su+IcuzbG97mZ4Y9O+z5iasmfHmozbuEb4imPE+pmKUXb0/gBGgA9HAaeXS14lXVH
	 Jsj2Pgwtl6KIiGUyeaWbIX5j5It/ZJFLmSY1tr/YujQlsg9O9pV6FL0QzN32003f7pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXrBr7IW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47963606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47963606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXrBr7IW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305963; x=1827841963;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2ibiJxOvqITYwxeHzLWND9+u9L38YT/olBnDLhOaY6g=;
  b=BXrBr7IWLX+Xw+CwovnwOJMZ/GYp20G+Xb42jjt+H1+tMMjA0TPG7tGL
   8sZDK85n3LBU8JeCCeRxCGaNyfBaLvLoaDJwDLeove7Ekf0XQVDUZhpvM
   bmpcJLHxmMHlTOnE1G9tb6WgwWwCNhIbFDWzDeBQU7tySYMuovCsX2FnJ
   GkJaNAGNwcH613HkmRfOSGJ9ZE3qjQK9Nh7u4NhFeu0PISyboG/xSvxnw
   nCiIglJ4Ryc+89lDP7h10ehFnjX0lcqwDaezX8yTB7iSK9doh+eJhdSrc
   9r9euo/SikHtBjTWOXrXD48oNVSAyeOoVaq20Vj6iKnoQ6K66lHrGLf0x
   A==;
X-CSE-ConnectionGUID: 1aFVbQhESuufkPnyI6Z+Bg==
X-CSE-MsgGUID: 7P4i+6qSRQKp+Fvsii270A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5282787"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5282787"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:52:42 -0800
X-CSE-ConnectionGUID: dCR52ZwLQ9qrfSz4xCdY3w==
X-CSE-MsgGUID: zgoAdyu3QM6gfYDLHxvX7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13851285"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:52:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:52:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:52:41 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:52:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tp2RZt4aL/NYySU1gu1ToGtpPJ3TRC6MCU6IMDy2ScxJeW+nJHROlgISFGOH1s0cNbQIfMZpckHYCWXOmOsRbE5hrRls57opDmJwJU1ZOm+2VcfASzwb4b+5X0g+ssYXkvZXM7BzzmGPlrJMgzj8mBFXJsaarAjbd8OsVhtZiUA0w4i7ftwlgiKQeZfpyXjKVXY3/RV4Rf1jq69TvBoYGB0wrh704gvIsuox7Pbs9sgkmqV4y/Cp1u0SL64r0EJ0iOgC6ZCs3jmrjY1lilriJBi5Ro4jQHrrBsHF0B3IkFWslPjtzNWtTyS91UizVX70UXdmev4GCqtaTTYkoRDosg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2ibiJxOvqITYwxeHzLWND9+u9L38YT/olBnDLhOaY6g=;
 b=ovMZmU1M+sz4EOcwhhOUa/xcQ2B7o7F4IlIZ69W6P8SdYdmAw1uyf7XRwa9iXQp40Lgc7t8uA9BI+WHVu4PFyJsgWHYVx6XSpdDRUSQw8mPwLt2y/p7SB9bchTdcYWBptCpERJSUBrWtWwBlqlgaRDNlujet188AIczJVyAe4hTjN9BcHTuvWdrltiMuS1hviDwSwL3ytgQJhA0cPOfzBIYWCokD26y4MUwdC+01BQBhbk+iiXPIM+sznBN7HbIvdLT6yj4X3uSOYCSvR27sIxs9o4zHen0gCgX7nc9hOjl9in0niTRr8udReH88yJIyoMPcJQHyczzrCrW3a9jyQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by SJ5PPFA058327E4.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::849) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 13:52:38 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::cf20:603c:e97e:1e48]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::cf20:603c:e97e:1e48%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:52:38 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Arnd Bergmann <arnd@arndb.de>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Wentong Wu
	<wentong.wu@intel.com>, Tomas Winkler <tomas.winkler@intel.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] mei: vsc: Probe synchronously to not stall all module
 loading
Thread-Topic: [PATCH] mei: vsc: Probe synchronously to not stall all module
 loading
Thread-Index: AQHdfNWQpjkspuoxg0eJn/5XKeiac7dLYTxg
Date: Thu, 3 Dec 2026 13:52:38 +0000
Message-ID: <SJ5PPF16CC3A048E6038CED1FAC4C96351EED4B2@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <20261125120258.302758-1-pmenzel@molgen.mpg.de>
In-Reply-To: <20261125120258.302758-1-pmenzel@molgen.mpg.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|SJ5PPFA058327E4:EE_
x-ms-office365-filtering-correlation-id: bced48eb-0ae2-46fd-f1f1-08df5144b195
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: 3ybkSPmjw8mTSSbGYF/srQ7mCFdvDCZULfqAR005JtAWPmhN2byUdQ7lTkFgADCYJsQ9DYL5D+T0vUgcR/T6Oia3NphIysmogn9SFwLrFJU0fGWS7pN/VldHiOtnBD5klejbgPBu+aTiS5R5BUd9NGOkRt6SosJ2JTdKXrsFh5bJKY+bliZuVIGsB5wJiKiwitrmf1BvG3T+GIeqW4dIvZLuSDraFy3F9Rwbj10sC4GpLV+xNoBb4kg6P5k/nrRd9vSoGPv5/Tio0d9brCFEAnFgGn3cfrX7T2cf3qETma0rOSwzsqTS4hCi4J1KYTCGWDpQojB4LXhOomFRWnceri84gLSus3rRyHO1bzPa4rzW7oS6cZVDUyo3ZPlyj94j2f36Vf/2SMmANc5yNGL6OVMwyu5hkgqJI3T54iDDola8exjJE7tr/6ynEleLkklC3YuxI1/MArvwGJ6MrmF/B3uR4ETd+u5lp9l44+8Ioeg1XRNBX6k4irT/MwoZ3jtoZyHhF8Su3beK72I10oLj7OOjKpvCAHYLFEIrECEwJ3Hv9P9++1HEfgHGmbQ/xS8bRnZclXp4ZR1A8PWzlkA5+DNdnNDvRpbRXWAagLenJi00U0tN2jYKGhcFq/a7hLnyVq5RxMqfz8zf3mdIO0Jg/S9jKB/WUyHcgYJ0Wpw/OHuMIoEAjFCP0xP8hhBC7vZtA3wLWEM+GGAT+mQLjg8hAjOMUNNLz4TLizN2bpJ+/Nw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF16CC3A048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bVNGa3dRUnhrN2YwSU5DWFdNZGZlQnlUM0RjMlc5UytEek1WR084bjRmdkx0?=
 =?utf-8?B?OFFNcHJ4Q0hKc29HUmZJMzNybEF4M21SSnhGQXRPRjl0emhZaDJxc0tFcito?=
 =?utf-8?B?U2JKQmw2VGc1dER5blM0dWFjeHpqL3VqOHdVbGxHeGRaekx6Y2ZuTzdXUDhU?=
 =?utf-8?B?WU9HWU5hTllIRllWZXdlOWY2aVFGalNuRmpLeXdrUitjWGlSVmZJOWZ1QXNO?=
 =?utf-8?B?bUk2M0RzV0RsUkJrZ2JVTWJ4TkJvNHJkUkNXWVJpR0svOWRiNTBhTHIyd1VI?=
 =?utf-8?B?L0d6UWdmQ1pFZDJhN2IzS3JNbVc3b3JzT2ZsS2p4ZVBqT09wM2dudDBObkhr?=
 =?utf-8?B?OENYNXBQZHY5ekIwRmJhTXJrbSszWUFoc0dmUnpaYkc0RlRSNkdMTGZFYjlE?=
 =?utf-8?B?dWxpcmo5Qm9iV0ZOVmlyanJYejVETXdmN1lFaDhWSjJSUUNoUGJCTXF3NzlB?=
 =?utf-8?B?YXZDYkdEYS9aVjQrY0I2dFZCYVkwQjhUclRtVjVGa1hIQmFjUEVvWGVtRXZa?=
 =?utf-8?B?MjJIcks3UktHK1FtN1RmNGNDRnVvSU5FOVY5SWFvblViZUN2S0h3VUozSTly?=
 =?utf-8?B?TkhMSEI5cXNnb1k4RDBwdHVxUFhPaTN5bldCWFAxdC8zU24xYmtaS0RjTzVl?=
 =?utf-8?B?UGFUM2tNMyt5Qy9pS0tHcEVDNDBnT3BOVGxobWJERnlhMGpLRDJpcnRLVEhZ?=
 =?utf-8?B?Z3hERC9XN0IybGxINEk0d2NkQ01NQ01PYlQrWEI2OFRpNUpwcWJNVzdXZytW?=
 =?utf-8?B?bkI2VmFiN0JVb3pXRXEvbFJIZEdCTjRJVGRaWjVWZHU2ODVoSmNDY2w4TUpP?=
 =?utf-8?B?LzZlblcxUE45bEd4TFhyOFg3T2l6SHQ0UVcyOXR0dnN1SU1rZUVoakZwZWFv?=
 =?utf-8?B?VGJGQTBlRlBWbFRHWkdIeTUreGJ4SC92WGpvbmZ0TlFnVzByZlRkUFhreXpL?=
 =?utf-8?B?Tnd4VnZEcEorc0twc1N0WSt2Z3c4SGhoUUdRVG90Z1hucEsvSUtZTFcvR3pP?=
 =?utf-8?B?U3JzUHRIQiszd3dXZDBZbWdrZDZtT3MyYnRLbUZtVlRhTHY0VzJEcFE4UWpk?=
 =?utf-8?B?NktRYzZvRWtIMlhxdFQyYmpRY2Jyc0tZZGlpOTBBdVNwUzVxL3hKOURmQUNU?=
 =?utf-8?B?M2hXRGxZU3MwTVQyZ0N0MzhqZmpSNXVheEZySW5VN2JQdlpzbllBUUVPKzZ3?=
 =?utf-8?B?UmVwamQ0UkhBZ2pFclJtWVNIV0taQTIrVTB0TXNLNldsSG1zdTNIRWtNdUZt?=
 =?utf-8?B?U0JUc0RzdWp5VHU4UGo5Q3ZneWRIQnVZN0tnMjUwUWNFYTg0YzJwKzMwMWRX?=
 =?utf-8?B?dklQQ0VqMkJRMTZ6aTZIbnMvL05RWXM4N29oeGtHTlJGeEdjY1ZSS1NjRDVZ?=
 =?utf-8?B?a3lWVkx3WEttQm5MRnZBOGNCeTNTdk5IVEpTTDVLMlJDNkdaNkRZUTlIenBF?=
 =?utf-8?B?ZldsRFNwUlQzOWJlcHlBdUxwRUtRbmhsV1F4UnlmakExL3B4VWwzbkxYUEVw?=
 =?utf-8?B?THY0eERhb1J4RU9YZWhrVmw0ZktmZ1VuL3V3QUFkYnZ3MUlYUE5JYmZxMkJ5?=
 =?utf-8?B?OC9pbElKdVhTbXZUcnZTOXRjSmJIeW5YWTFPZDkzaFhyMnJyakR4SXducUJI?=
 =?utf-8?B?WGFQYkc4clhJV3I4RGVTbmREaHVjR0E1a29UU3lrT1FyYjIycDZQdmhJRWx2?=
 =?utf-8?B?cDNmamZwTlU3VkVlOVFVQ0Y5anFGcWNKOXJidlRXc3Z2SXRtMlNuVldRdzJQ?=
 =?utf-8?B?Ti9NZ1U2VUpVcnd3U3BBQWc0OXAxdko3d3hMc3Y4bUhRNUJKSm1OWVBIdFhq?=
 =?utf-8?B?dHhxOWVkQ0VlOUpKbXNXeldDd09lZDRCUk4rUkZCTkhvWlhlVDlNUGNqeUdo?=
 =?utf-8?B?Sk5BTUFvWlphRFJtMlhHdlhSWEREZzluRDZBQmNMZGhKd0tjVmxSbkRNRk52?=
 =?utf-8?B?dkNkMVBkN0JxeUtBdHpOTkVSeUl6YStiNUU2bFBYK201dUROMXdaT3NZcE1Y?=
 =?utf-8?B?QjkwNEMrclZJWGZGcUpVZUl3U1N3UVVKZWZIREhiSm5OOFhNWjJxb0hkQUFp?=
 =?utf-8?B?eGxvdGNvOUY3NlRqbnUvMHcrb0dtWkNaQnNZRGZKdnVldCtxVUErenVBV2VV?=
 =?utf-8?B?YVBqMEFFMTBDS1U5QU1NVXJOZElYZUUza0M5S1pyRzJOMnR5ZGFFYUFHekZO?=
 =?utf-8?B?ZmFaOGFlb3d3NFVid2szRjJWZHdaQ3N2d1NIWjh1YzZFOUNvMDdmdE9DVllN?=
 =?utf-8?B?Z1drOXVvQXNRdUhvaThzZEtreWkwb1ZWeTFOd2dIZFF6QlBMVHVjVDU2TnZS?=
 =?utf-8?B?SkJydEVKcDFEQnJSUkRsRDlNSUVMS1pqbTdrUE5EVEFYSis1WFFORnRzdi8r?=
 =?utf-8?Q?oY60iTGkGfc9esHI=3D?=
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
X-Exchange-RoutingPolicyChecked: Iuu2i/PDaBXFMg4wND2SEzWEWqI6Mgsw77xxdQfGMqo/9xpJnKulAKjp028oKH0UvHv9ywmElgkB4nxHaTbj/fLgXkCWfHM7itN5+9z8vEqeD6Lsin8G3URRMwhUtUMuJH54pfG1bGV9mUWTYxy92zSfvQIWt20vHyVtNZVD0N+p3NP25ol0OZEj9LYSWVG8ru84QM69Ro8BZvT8G4sjPd5TOo6YQCQw/z9w4A396xsJph4YyoEe7OPBZsTCtAP4jf7gifmW0u23+JR/GwMCCPEB/RmINrUOnvB9J1voyLnUz7a9n4izMtDV6jRl28mce32JbS9WZuMXbLw8DsKU1Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bced48eb-0ae2-46fd-f1f1-08df5144b195
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:52:38.8397
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: I7yjwCquO4wvZMtAAjDQp7UZMm2XpRxB9mMPgNWN7NYlepZMRMmwVk8Zjqq2eOCnvrD6LTXE0SyVj1UjWboJIQkHXjP0eMxkmtEpHgmdFDM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFA058327E4
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBbUEFUQ0hdIG1laTogdnNjOiBQcm9iZSBzeW5jaHJvbm91c2x5IHRvIG5vdCBz
dGFsbCBhbGwgbW9kdWxlIGxvYWRpbmcNCj4gDQo+IE9uIGEgRGVsbCBYUFMgOTMxNSAoQWxkZXIg
TGFrZSwgSVZTQyBiZWhpbmQgYW4gTEpDQSBVU0ItdG8tU1BJDQo+IGJyaWRnZSwgRGViaWFu4oCZ
cyA3LjMuNSBrZXJuZWwpLCBtZWlfdnNjX3Byb2JlKCkgdGFrZXMgYWJvdXQgMTEgc2Vjb25kcywN
Cj4gYmVjYXVzZSBtZWlfc3RhcnQoKSBib290cyB0aGUgSVZTQyBhbmQgZG93bmxvYWRzIGl0cyBm
aXJtd2FyZSAoYWJvdXQNCj4gMS43IE1CKSBvdmVyIFNQSSBpbiA2MCBieXRlIGNodW5rczoNCj4g
DQo+ICAgICBbICAgIDUuMTQ0NzQzXSBpbnRlbF92c2MgaW50ZWxfdnNjOiBzaWxpY29uIHN0ZXBw
aW5nIHZlcnNpb24gaXMgMDoyDQo+ICAgICDigKYNCj4gICAgIFsgICAxNi41NDEzMzldIGludGVs
LWlwdTYgMDAwMDowMDowNS4wOiBGb3VuZCBzdXBwb3J0ZWQgc2Vuc29yDQo+IE9WVEkwMUEwOjAw
DQo+IA0KPiBUaGUgZHJpdmVyIGFza3MgZm9yIGFzeW5jaHJvbm91cyBwcm9iaW5nLCBzbyB0aGUg
cHJvYmUgcnVucyBmcm9tDQo+IGFzeW5jX3NjaGVkdWxlKCkuIEJ1dCBkb19pbml0X21vZHVsZSgp
IGNhbGxzIGFzeW5jX3N5bmNocm9uaXplX2Z1bGwoKQ0KPiBmb3IgZXZlcnkgbW9kdWxlIG5vdCBs
b2FkZWQgd2l0aCB0aGUgYXN5bmNfcHJvYmUgcGFyYW1ldGVyLCBzbyBkdXJpbmcNCj4gdGhlc2Ug
MTEgc2Vjb25kcyBldmVyeSBvdGhlciBtb2R1bGUgbG9hZCBibG9ja3MsIHRvby4gV3JpdGluZyBg
d2AgdG8NCj4gL3Byb2Mvc3lzcnEtdHJpZ2dlciB0d28gc2Vjb25kcyBhZnRlciBzeXN0ZW1kIHN0
YXJ0ZWQgc2hvd3MgdGhlIHByb2JlLA0KPiBhbmQgMTQgdWRldiB3b3JrZXJzLCBhIG1vdW50IGFu
ZCBhIG1vZHByb2JlIHdhaXRpbmcgZm9yIGl0Og0KPiANCj4gICAgIHRhc2s6a3dvcmtlci91NDg6
NSAgIHN0YXRlOkQgc3RhY2s6MCAgICAgcGlkOjkzICAgIHRnaWQ6OTMgICAgcHBpZDoyDQo+ICAg
ICAgd2FpdF9mb3JfY29tcGxldGlvbl90aW1lb3V0KzB4OTcvMHgxODANCj4gICAgICBsamNhX3Nl
bmQrMHgxYWMvMHgxZjAgW3VzYl9samNhXQ0KPiAgICAgIGxqY2FfdHJhbnNmZXIrMHgzNi8weDQw
IFt1c2JfbGpjYV0NCj4gICAgICBsamNhX3NwaV90cmFuc2Zlcl9vbmUrMHgxNzkvMHgzMDQgW3Nw
aV9samNhXQ0KPiAgICAgIOKApg0KPiAgICAgIHZzY190cF9yb21feGZlcisweDE2MC8weDE3MCBb
bWVpX3ZzY19od10NCj4gICAgICBtZWlfcmVzZXQrMHhjMi8weDRhMCBbbWVpXQ0KPiAgICAgIG1l
aV9zdGFydCsweDc1LzB4MTgwIFttZWldDQo+ICAgICAgbWVpX3ZzY19wcm9iZSsweDExZC8weDE4
MCBbbWVpX3ZzY10NCj4gICAgICDigKYNCj4gICAgICBfX2RyaXZlcl9hdHRhY2hfYXN5bmNfaGVs
cGVyKzB4NjAvMHhmMA0KPiAgICAgIGFzeW5jX3J1bl9lbnRyeV9mbisweDM0LzB4MTUwDQo+ICAg
ICB0YXNrOih1ZGV2LXdvcmtlcikgICBzdGF0ZTpEIHN0YWNrOjAgICAgIHBpZDo0NDUgICB0Z2lk
OjQ0NSAgIHBwaWQ6NDIwDQo+ICAgICAgYXN5bmNfc3luY2hyb25pemVfY29va2llX2RvbWFpbisw
eDExNC8weDE2MA0KPiAgICAgIGRvX2luaXRfbW9kdWxlKzB4MWMyLzB4MjkwDQo+ICAgICAgaW5p
dF9tb2R1bGVfZnJvbV9maWxlKzB4YzgvMHgxODANCj4gICAgICBpZGVtcG90ZW50X2luaXRfbW9k
dWxlKzB4MjNlLzB4MzYwDQo+IA0KPiBTbyB0aGUgdmZhdCBtb2R1bGUgZm9yIC9ib290L2VmaSwg
ZGVsbC13bWksIGJ0dXNiLCB0aGUgc291bmQgZHJpdmVycyBhbmQNCj4gdGhlIG90aGVyIGNvbGRw
bHVnIG1vZHVsZXMgd2FpdCBmb3IgdGhlIElWU0MsIGFuZCBib290LWVmaS5tb3VudCB0YWtlcw0K
PiAxMi41IHNlY29uZHMuDQo+IA0KPiBUaGUgbW9kcHJvYmUgb2YgbWVpX3ZzYyBpdHNlbGYgd2Fp
dHMgZm9yIHRoZSBwcm9iZSBhbnl3YXksIGZvciB0aGUgc2FtZQ0KPiByZWFzb24sIHNvIGFzeW5j
aHJvbm91cyBwcm9iaW5nIGdhaW5zIG5vdGhpbmcgZm9yIHRoZSBtb2R1bGUsIGJ1dCBjb3N0cw0K
PiBldmVyeSBtb2R1bGUgbG9hZGVkIGluIHBhcmFsbGVsLiBEcm9wIFBST0JFX1BSRUZFUl9BU1lO
Q0hST05PVVMsIHNvDQo+IHRoYXQgb25seSB0aGUgY29udGV4dCBiaW5kaW5nIHRoZSBkZXZpY2Ug
d2FpdHMgZm9yIHRoZSBmaXJtd2FyZQ0KPiBkb3dubG9hZC4NCj4gDQo+IERlYmlhbuKAmXMgY29u
ZmlnIGJ1aWxkcyB0aGUgSVZTQyBkcml2ZXJzIGFzIG1vZHVsZXMuIFRoZSBwcm9iZSB0aGVuIHJ1
bnMNCj4gZnJvbSB0aGUgbW9kcHJvYmUgb2YgbWVpX3ZzYywgb3IsIGlmIG1laV92c2MgaXMgbG9h
ZGVkIGZpcnN0LCBmcm9tIHRoZQ0KPiBtb2Rwcm9iZSBvZiB0aGUgZHJpdmVyIHJlZ2lzdGVyaW5n
IHRoZSBTUEkgY29udHJvbGxlciAoc3BpLWxqY2EpLiBXaXRoDQo+IGV2ZXJ5dGhpbmcgYnVpbHQg
aW4sIHRoZSBwcm9iZSBub3cgcnVucyBpbiB0aGUgY29udGV4dCByZWdpc3RlcmluZyB0aGUNCj4g
TEpDQSBkZXZpY2UgaW5zdGVhZCBvZiBhbiBhc3luYyB3b3JrZXIuDQo+IA0KPiBPbiB0aGUgRGVs
bCBYUFMgOTMxNSwgZnJvbSB0aGUgc3RhcnQgb2YgdGhlIGtlcm5lbDoNCj4gDQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBhc3luYyBwcm9iZSAgICAgc3luYyBwcm9iZQ0KPiAgICAg
Ny4zLjUsIG9ubHkgbWVpLXZzYy5rbyByZWJ1aWx0IChvbmUgYm9vdCBlYWNoKToNCj4gICAgICAg
L2Jvb3QvZWZpIG1vdW50ZWQgICAgICAgICAgMTcuNTIgcyAgICAgICAgIDUuNzYgcw0KPiAgICAg
ICBncmFwaGljYWwudGFyZ2V0ICAgICAgICAgICAyMS44OSBzICAgICAgICAxMS4zNyBzDQo+ICAg
ICA3LjQuMC1yYzMsIHNhbWUgY29uZmlnICh0d28gYm9vdHMgZWFjaCk6DQo+ICAgICAgIC9ib290
L2VmaSBtb3VudGVkICAgICAgIDE2Ljg0LzE2LjUxIHMgICAgNS4zOS81LjI0IHMNCj4gICAgICAg
Z3JhcGhpY2FsLnRhcmdldCAgICAgICAgMjEuMTYvMjAuNzUgcyAgIDEwLjg1LzExLjMwIHMNCj4g
DQo+IFdpdGggc3BpLWxqY2EgbG9hZGVkIGxhc3QgYnkgaGFuZCwgaXRzIG1vZHByb2JlIHRha2Vz
IDkgcywgd2hpbGUNCj4gbG9hZGluZyBvdGhlciBtb2R1bGVzIGluIHBhcmFsbGVsIHRha2VzIGFz
IGxvbmcgYXMgdXN1YWwgKGR1bW15IDAuMDIgcywNCj4geGZzIDAuNDUgcykuIEluIGFsbCBjYXNl
cyB0aGUgSVBVNiBmaW5kcyBib3RoIHNlbnNvcnMsIGFuZCB0aGUNCj4gb3YwMWExMCBkcml2ZXIg
YmluZHMgdG8gdGhlbS4NCj4gDQo+IFRoZSBmaXJtd2FyZSBkb3dubG9hZCBpdHNlbGYgaXMgbm90
IGZhc3Rlciwgc28gdGhlIDEwIHNlY29uZA0KPiBkZWZlcnJlZCBwcm9iZSB0aW1lb3V0IGNhbiBz
dGlsbCBleHBpcmUgZm9yIHRoZSBJUFU2LCB3aGljaCB3YWl0cyBmb3INCj4gdGhlIElWU0M6DQo+
IA0KPiAgICAgcGNpIDAwMDA6MDA6MDUuMDogZGVmZXJyZWQgcHJvYmUgcGVuZGluZzogaW50ZWwt
aXB1NjogSVBVNiBicmlkZ2UgaW5pdCBmYWlsZWQNCj4gDQo+IEFuIGFsdGVybmF0aXZlIHdvdWxk
IGJlIHRvIGtlZXAgdGhlIHByb2JlIHNob3J0IGFuZCBydW4gbWVpX3N0YXJ0KCkgZnJvbQ0KPiBh
IHdvcmsgaXRlbSwgc28gdGhhdCBhbHNvIGEgYnVpbHQtaW4gY29uZmlndXJhdGlvbiBkb2VzIG5v
dCBibG9jayB0aGUNCj4gY29udGV4dCB0aGF0IHJlZ2lzdGVycyB0aGUgZGV2aWNlLiBHbyBmb3Ig
dGhlIG9uZS1saW5lIGNoYW5nZSwgYXMgdGhlDQo+IGFzeW5jaHJvbm91cyBwcm9iZSBhbHJlYWR5
IGJsb2NrcyB0aGUgbW9kcHJvYmUgb2YgbWVpX3ZzYy4NCj4gDQoNCkFja2VkLWJ5OiBBbGV4YW5k
ZXIgVXN5c2tpbiA8YWxleGFuZGVyLnVzeXNraW5AaW50ZWwuY29tPg0KDQo+IEZpeGVzOiAzODZh
NzY2YzQxNjkgKCJtZWk6IEFkZCBNRUkgaGFyZHdhcmUgc3VwcG9ydCBmb3IgSVZTQyBkZXZpY2Ui
KQ0KPiBTaWduZWQtb2ZmLWJ5OiBQYXVsIE1lbnplbCA8cG1lbnplbEBtb2xnZW4ubXBnLmRlPg0K
PiAtLS0NCj4gDQo+IE5vdGVzOg0KPiAgICAgVGhlIGFuYWx5c2lzIChzeXNycS13IGR1bXAsIHRp
bWluZ3MpLCB0aGUgcGF0Y2ggYW5kIHRoaXMgY29tbWl0IG1lc3NhZ2UNCj4gICAgIHdlcmUgZHJh
ZnRlZCB3aXRoIGNsYXVkZS1vcHVzLTUtNSAoQ2xhdWRlIENvZGUpLCBhc2tlZCB0byBmaXggdGhl
IGVycm9ycw0KPiAgICAgYW5kIHdhcm5pbmdzIGluIHRoZSBib290IGxvZyBvZiB0aGlzIGxhcHRv
cCwgc2VlDQo+ICAgICBEb2N1bWVudGF0aW9uL3Byb2Nlc3MvZ2VuZXJhdGVkLWNvbnRlbnQucnN0
LiBUaGUgdGVzdHMgYXJlIGluIHRoZSBjb21taXQNCj4gICAgIG1lc3NhZ2U7IHRoZSBJVlNDIHdh
cyBvbmx5IHRlc3RlZCB3aXRoIERlYmlhbuKAmXMgbW9kdWxhciBjb25maWd1cmF0aW9uLA0KPiAg
ICAgbm90IGJ1aWx0IGluLg0KPiANCj4gIGRyaXZlcnMvbWlzYy9tZWkvcGxhdGZvcm0tdnNjLmMg
fCAxIC0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9taXNjL21laS9wbGF0Zm9ybS12c2MuYyBiL2RyaXZlcnMvbWlzYy9tZWkvcGxh
dGZvcm0tdnNjLmMNCj4gaW5kZXggZWY2ZGNjMDQzODYyMC4uMDMwMjkxZTdjZDc0NCAxMDA2NDQN
Cj4gLS0tIGEvZHJpdmVycy9taXNjL21laS9wbGF0Zm9ybS12c2MuYw0KPiArKysgYi9kcml2ZXJz
L21pc2MvbWVpL3BsYXRmb3JtLXZzYy5jDQo+IEBAIC00NDcsNyArNDQ3LDYgQEAgc3RhdGljIHN0
cnVjdCBwbGF0Zm9ybV9kcml2ZXIgbWVpX3ZzY19kcnYgPSB7DQo+ICAJLmRyaXZlciA9IHsNCj4g
IAkJLm5hbWUgPSBNRUlfVlNDX0RSVl9OQU1FLA0KPiAgCQkucG0gPSAmbWVpX3ZzY19wbV9vcHMs
DQo+IC0JCS5wcm9iZV90eXBlID0gUFJPQkVfUFJFRkVSX0FTWU5DSFJPTk9VUywNCj4gIAl9LA0K
PiAgfTsNCj4gIG1vZHVsZV9wbGF0Zm9ybV9kcml2ZXIobWVpX3ZzY19kcnYpOw0KPiAtLQ0KPiAy
LjU0LjANCg0K
