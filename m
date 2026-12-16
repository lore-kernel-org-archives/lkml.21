Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=13.216.54.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434413;
	b=C/nA2urDVvi8EZ0I0VRX+BN6VjQckaRnlUhrJerQmWUigIiW8zH0H8rHg15AFSD7Dt40
	 4EHVtB/5J/8drcpSqJFh3PG3vYhmqNE0zwC34zDWJ6HRU2LhOC0VIBrszdQBi7aAyMtSi
	 EM3RE1xRsDpXOzeb9MnzpIeJ7FqCnh9rRaIgqUr6y5kyWCZf4ZoCy3btJMuE9mj+lGzp9
	 GWqXbLjl3JEFRbVl58rQGj+z3Yh5TwlaM94VNdbtVbGpDQo0vblpwbayaJh+ImM/3ruZv
	 zJxG7UL1p4TAsA+ElWYPfQMvsvNMwQ9H0u/cUOnE7Oe4q3F25gPkdnoeELMzWPSClYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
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
	bh=rEvPg1ofp/Wl6KHL/5NcuH5G4u0rTp1WOa7sERED6Wc=;
	b=fu2qrm3WGmWdQDeQmFgzx3tpRQ07wvohRGIQ0xy+xMOoTAgXAA3i/GC9OfZs26KBeZap
	 MXcZSVk4Ir4ABIVKpmOkgikU7cMiQ4aYU1WzK3p8rHObE5rC1knHvkrd+iBo1hgABD81W
	 bGsCR/YQUPrq9bshSq7afsTBNOsTMXC70qmj6F8NDY632thqOx7mPa5TCD8VXHS/SgfeP
	 u8jTNY3nGJ1D5t0LC7LekSlYfY16knfjCy0fso2ajv/N+NFIcecLApaF4bNsJrG1jAGw+
	 iO2fORCPo5OcKB+MdPkpm3RhFWIyPgvhCg31Bu5UR3PKAJtT2xbHlLQ+MJq87X8XxQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Gee3MNTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=13.216.54.180
Received: from iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com [13.216.54.180])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE275606A320;
	Wed, 16 Dec 2026 15:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE275606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Gee3MNTX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797434413; x=1828970413;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=rEvPg1ofp/Wl6KHL/5NcuH5G4u0rTp1WOa7sERED6Wc=;
  b=Gee3MNTXP2ebyKB6hSoCaq9Tc2+3X08p+P6oQ4s/5t6Yg4OHtErrQB89
   XF905VMH/evYUQYZvPvplShmKFsg9lcN1rGkn13d2GVfwKuJKGrgS4LBP
   575mkBwUGVBNCznt9/qDJYWJRr9O1pur9LLZLDpwMa7mbHnRBi1tKiKIR
   /99wbjV3/nw50melVGVrI7494+a+YF5B78zaEhzBX/RfLA9cuicyyA9pD
   lQG8Aiekyw3zgPL3R0vDHsR2WbFVmP7GHEkGCf1bC5/eBqErlS94/cKQy
   d89hg1LVyiyGm/tpTWlR88keeQZPGkNrq78nFA0cfPnmTT6hTK3w7rqZt
   Q==;
X-CSE-ConnectionGUID: NtCT1tUIShS9Q+3NbPUQ5w==
X-CSE-MsgGUID: P6jjjzBVQe+Q+UwzALaSBw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="34641047"
Received: from ip-10-4-17-41.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.17.41])
  by internal-iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:20:08 +0000
Received: from EX19MTAUEB001.ant.amazon.com [52.94.133.139:12670]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.0.144:2525] with esmtp (Farcaster)
 id 06112744-f65d-42cd-9b3b-88641c1587a5; Wed, 16 Dec 2026 15:20:08 +0000 (UTC)
X-Farcaster-Flow-ID: 06112744-f65d-42cd-9b3b-88641c1587a5
Received: from EX19EXOUEA001.ant.amazon.com (10.252.134.47) by
 EX19MTAUEB001.ant.amazon.com (10.252.135.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:20:07 +0000
Received: from EX19EXOUEB001.ant.amazon.com (10.252.135.46) by
 EX19EXOUEA001.ant.amazon.com (10.252.134.47) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:20:06 +0000
Received: from DM2PR0701CU001.outbound.protection.outlook.com (10.252.135.42)
 by EX19EXOUEB001.ant.amazon.com (10.252.135.46) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Wed, 16 Dec 2026 15:20:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqIT8UV2eN9HMz9adFkslpbmQ35ZiamnvdxuOvPbE7kQEKucWPdi8MCVEshaFeYSecO/RZgFsD1rHAUQvA6ujsngHxjOvj7Ngm4YTs12YO2QxeV/xgn4Y0OoXqwL9oXeoP8UladO4/Gy56NtidSEPHjp42hhp/bsmmI24gdpElE+oeGpxw7EPkBpXkq9pqRIWZhv0LiM0Td80MLQdu31NwYOdQOqDAoSFKn6JviZEJ4yZkZ2AEBf1h6K/WfuH+YdtG0Vnrj8/rbDv6t3052irccNdgeofgmKQHcbrr5bwc6eDc3cU8jm67iLbEVCe1f/cLx2YuJ7oERUlSCEacHgXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rEvPg1ofp/Wl6KHL/5NcuH5G4u0rTp1WOa7sERED6Wc=;
 b=VY7qQAphhAwyevdfTfbg/qb4CRQEIWcowXSinqedUngnL8V5Xhx+nEkMs3xOTGA0qxwkINLDAySm3m+7fvvdhMWTil8lkpoPHklF4hFHKrbkE4Uy+fo5L9rpRUy3KnqjMbE3S7Odk2g3vnfOHfMxFdVfjWAVYdEjDzq8/9zpHWntNBQsVs3WpAQieMP146GqI/j0gA4+TPBDSGYs3/JYKYUTj/CAm4gBaejrO5pLgrBHWaSdc5S4M4UUapg7CvVa2zB+Mdhve+ZO0HZq4uLJHpKPznBvjl6l87TvSoiim2Y6FQUJd7Cnf5DeHCAeapWJp5tVleTyHCGDCyaq7bKPPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by DM4PR18MB5123.namprd18.prod.outlook.com (2603:10b6:8:4b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 15:20:00 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 15:20:00 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Imran Shaik <imran.shaik@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Bjorn Andersson
	<andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>
CC: Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Taniya Das
	<taniya.das@oss.qualcomm.com>, Jagadeesh Kona
	<jagadeesh.kona@oss.qualcomm.com>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH v3 04/10] ptp: qcom: Add PTP driver for the Qualcomm TSC
 hardware
Thread-Topic: [PATCH v3 04/10] ptp: qcom: Add PTP driver for the Qualcomm TSC
 hardware
Thread-Index: AQHdjXDqRxCBjs3Vi0aNE4Tk2CBK8g==
Date: Wed, 16 Dec 2026 15:20:00 +0000
Message-ID: <DS4PR18MB988372D3CBDF23771E7A76B04FB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-4-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-4-28cc093b4321@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|DM4PR18MB5123:EE_
x-ms-office365-filtering-correlation-id: bdc445e9-ec91-4a74-82d5-08df5b880d24
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|22082099003|18002099003|921020|38070700021|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: S4LayAhUhuC9PQDy8brnYE6EZY4oGWR4jpusCpCjeLBkiR1ajwTKFmPl/oXmNyzf5Q12qEP2JuZYlajrGfmrzZqf8aItyos58POYX7bJGwwjtUwVmHzuQyC/gXGuL2s82wmGBAC7ArsYpM+Q8zutfqQSTjjEtp1hijYH0YxPUVuGM2HHV3S38elL0akKqPoY8Anza4J/Bd7N9dOh/IJHwCqW72OY2uaH50qVwpCXvJdPKN3KNiy/dZJ/4Zru+1pAgP8/VkD2WQMY6X9G5zahHcSYiynUYfb/skm6hDbve2PYT1ebZan9rtEjcmTZc/BtZLAJPxNrD8C9eC6LlBD+ntspHSWNjEn0YRw7q3EibXrU+5She2tS/vqqN6UohaCnWqInSAVxu72HC6Bgb1kXLZI1z5KIZMMVpQB3YBDko+R9+Sg+JxrbJKWp1hzvRKFbHqpgLWUiJLZXqWXyJ1BFjGb87S6Ah/biwsWV+qnHA4xlof6wGEmd8wsu7xWnMsyJ0PFDUJ4EUo+Jesd+QZ1c0heJ2Gz7OisXNiEaQWev3UgTniIzWhyvqMGQ9DvjTb6YvMcTk9kp8HPxQagCeTvYjDXKKeqWQ2C/1lAGPey3YnuzZ6hxPdu3Ro0YOjkDHO02/L5ALA/7ZEDl4nGEnOQ5BJ3LK4O/HZGgbXtRdoAWA3hOA0EqCmfryOQLYVVD4JMaEGo81lkfX/AWkORBxPG4qznb66QJ6tgeo029EUPXEqF3E94agj2thMk9oeY7TCrL
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cUFqQy8yQmFTVzZsU1R6dnF6VVVYZWpTYnJjRkVIM202ZHZpNndlUmtvNGUr?=
 =?utf-8?B?VUNZRVg0SW9QUlp5MEhpN3pmR2FLUkwzQ0FqZFBkbW5lWnJvQ2YrL0JJOVpa?=
 =?utf-8?B?OWNZYjVPbzRXWklzc3VGU25WcFM0aXgrWnBwKzBPZmY2SzloTisrY0tVKzNm?=
 =?utf-8?B?aFhRblVtVUlIK05DNEkxdUtpRFU4SENTbEg3d0drMDIrMjZ0Y1hOcEI4czI5?=
 =?utf-8?B?M3ZXajNMTWZiaTZCenRwbXdKU09tVVArZnExNFI1VHMzM3J3RjVCL1Rxam81?=
 =?utf-8?B?ek5MTzN1L1E5SHRQQmJXZm55ZG1rOGo0SDVQaDNCdnV3bXJiY1ZNczVvUVps?=
 =?utf-8?B?Si9UdEppTWMwMkRaeGVJaXpET1VhcE5uL0tCOWVVcjdydFdCQXpJVVV4QnRT?=
 =?utf-8?B?MElXcWJCYnRJS3J2Q3RSQWNwa1lBdW5HeVpzWUEwL1R5NHVZMXJpSzNJQXJ2?=
 =?utf-8?B?SFhxOG9Sb0dYSTR5ZXB0SkNLU040SGdQUHRxNXRJMG5lYnBnRWpQSmpIUEYx?=
 =?utf-8?B?ZFl2TnhTTjBFeEtEaTJwbG9zTmNaNUhFdUg4cWtyRjdsMlJBdk81ODRranhC?=
 =?utf-8?B?RUViWTcwKzN2a21VZzBHL0MxQzEwajlNYTVTbnNYazRpSDNjWTMxQUZvMzBH?=
 =?utf-8?B?bnV4THFkTm9XTjdOUVJtM2h5VTZWbm9JdFdWd0hObllVY2Q2WE9wR2VjbElJ?=
 =?utf-8?B?WFoxTDFjZWdnQmN4VDVPYnp1YnZlZmJjZk5wUzVZaVFPSGEyNldLcElSb0hG?=
 =?utf-8?B?UGIrZWFCTWxWckxDUmRaSXZoT1NtOHFlK2hJUStUZzN4QTlidzZIbjBEOWls?=
 =?utf-8?B?QUZwMVBDNjBxTmcvY2JRUEEvdjBVUEZ2UkFnR1hJT29wdTZFdHlXYmZyTXJP?=
 =?utf-8?B?akp6K1BlWHJXcTRwNFVXR0FxVEhxVHlZSWZ5YkUzaGJYdjZKYk1aVElwUXZD?=
 =?utf-8?B?dFU5WkVpbzNGNW0xV3hWUnZ5RlNSc1IxUmdtd0Z4VmlhRTd5a3BHckljbTIw?=
 =?utf-8?B?MEJKcFR5ZVFCb1VrMXZIbkhvZlVVdEdsU3RXMFVscTZyVTFXWjdadnNBNEt1?=
 =?utf-8?B?Y1dtTFZWSVdkWDdXb3lVbWxSMy9wbzFYelFnMUE1NHpxRGpHamFaZy9zeERF?=
 =?utf-8?B?V1FOU0tybEwrbWxOUHl0ckU2UmZsTWNQdU50Y21ndFFaNkJIK1paL1I0MW5q?=
 =?utf-8?B?eUY3blQvQUZzOVpqMUxGdXBPN2VlSmVTNHpjcjM5L1NKSU9FSlNJaW00QUdy?=
 =?utf-8?B?Y1J1eVQzLy9CaUxScm53b1Q2Mm5OeG4yVVhjajhqNG95djdKZzVCdzZtUnp0?=
 =?utf-8?B?eEJnaXhPaERYMlJsY1Ira0pwRkR5Nk91UUtucDNMRGNJQmo4NWZncml6TURw?=
 =?utf-8?B?VmZ6blJhMTZEb0NrQncwTDRxTXNsbWJGRStvSjJKaURxR1h0KzQya25yTklF?=
 =?utf-8?B?Ylg1c0NMaE9OUGkzcGp6aWpJMG5zNEUrTG1YQ2dqSC9selM0b1VEMmlFelhi?=
 =?utf-8?B?c1lXN2E4SFA4K1lHdHdWcER0bzB0c0tSOWZVL1h1RWFQdUdZMlZBOTk0NjlM?=
 =?utf-8?B?ek9FTVpzeGFiTjF1cm9YWHY1bW94ZGlKS0pWZmhnUzBOSnhyRzZ1QXg1QStP?=
 =?utf-8?B?ZjJ4em1OOXBxY05Qckd5Mno5SXpOV0dSbXFNaVBYaVhNb3djOXlkcGNaS0to?=
 =?utf-8?B?ZXcwUzlKTnV4dHpqWFpxckNNMTZJa0p6VHNRSWhNcWIrWnlNb0cxTU5ha2ox?=
 =?utf-8?B?NkdDcVkxc0s3dTFPZUw5eW11L0lEMFpxOUIzbmVGR3NRTmxONzl6QTRBM3g4?=
 =?utf-8?B?S0NhcTFzNjNRZmUxTlVRakxIcmhNY3lseFRsWENjWEp1Ni9PbVBuVU9kZEpn?=
 =?utf-8?B?MWlJQStheFdsV0paQmlubHY4WGszNWlQM1RWdmFjTXRRbk5jYnM3cVhZREc2?=
 =?utf-8?B?YmV5dFlFclpMOWY0ZEMwckhXODUvdUZuNGFaNytrc0h2eERJdnBhNkNzZXp5?=
 =?utf-8?B?N3pFRk96elhSQjBDenlWU1NwZnI2MGMvbjdPc3BpeFNVWUh5UGo2Mno3ZGVr?=
 =?utf-8?B?amk5TExlZW5QbXAvZWlDSm9kUUZ2NWVtRlBFM3Zvd3BxRFhVT1U4RTk4Y3pD?=
 =?utf-8?B?aVdlVmhHWHVXemtVcS9WR3ZwdC9oOUFHZW1rNDBjc2xDd0xvUVJxK05Od3ky?=
 =?utf-8?B?MzQ1dHVmUnVWYVNQZnVCTXBaa3Z5YXhuT25pam1KMHlNV2FpRVlIYVZpT0Vp?=
 =?utf-8?B?VmsyVkxUYkZ4ZTRPUWVmZUQyMUZSeW5QK0UvK0hhV3NyS2xNS3BNbUNqaXl6?=
 =?utf-8?Q?nr60EgWgaTurWOEmlQ?=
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
X-Exchange-RoutingPolicyChecked: BSsOvXGn34UNe/85xMjfQFfuWf/diHHEKXwOXgRp8gPfO185DNjCBVAcPEW13S2ZrFQsChvaUe9eiglK+xaBAKl+TqmKg3OducjpncspUroln9NuWonBnlSlsjnHaeCwiE88tUPPRTxa5HCj2nxjjlm5r9lOpCKpsowcTR1BBRFgdAeJPfkhuupamqijMcFLVmpKr5gsNZPCpIYZY1vZ1rOBYG9cvQPhD03QEvZkJW/lgMloklVDFC6GFMe7EBMOD42y8bQE6kmif9kZiXSe716AI2+n83Acm7HYuHCufWmnqCLBacqsIJhnZsOfEgiyCWJxrTrKnFl3SizrD/rnzQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdc445e9-ec91-4a74-82d5-08df5b880d24
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 15:20:00.3800
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JlgVIQWAjxr5gR3PQ1X9ipw4P6ct4vNCaFIsmZd1mJoQXnKd6enwVXTsqKeMxqxZs79VddWlicLdmQTG+t5jyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR18MB5123
X-OriginatorOrg: amazon.com

PiArc3RhdGljIGludCBxY29tX3RzY19yZWFkX3RpbWUoc3RydWN0IHFjb21fdHNjICp0c2MsIHN0
cnVjdCB0aW1lc3BlYzY0DQo+ICsqdHMpIHsNCj4gKyAgICAgICBjb25zdCBzdHJ1Y3QgcWNvbV90
c2NfcmVncyAqcmVncyA9IHRzYy0+c29jLT5yZWdfbGF5b3V0Ow0KPiArICAgICAgIHUzMiBoaSwg
bG87DQo+ICsNCj4gKyAgICAgICBpZiAoIXFjb21fdHNjX2lzX2VuYWJsZWQodHNjKSkNCj4gKyAg
ICAgICAgICAgICAgIHJldHVybiAtRUlOVkFMOw0KPiArDQo+ICsgICAgICAgaGkgPSByZWFkbF9y
ZWxheGVkKHRzYy0+YmFzZSArIHJlZ3MtPnJlYWRfY250Y3ZfaGkpOw0KPiArICAgICAgIGxvID0g
cmVhZGxfcmVsYXhlZCh0c2MtPmJhc2UgKyByZWdzLT5yZWFkX2NudGN2X2xvKTsNCkRvZXMgdGhl
IEhXIGd1YXJhbnRlZXMgdGhhdCByZWFkX2NudGN2X2xvIHdvbid0IG92ZXJmbG93L3JvbGxvdmVy
IHNpbmNlIHRoZSBoaSBwYXJ0IHdhcyByZWFkPw0KSWYgeWVzLCB0aGVuIHdvcnRoIGFkZGluZyBj
b21tZW50IGV4cGxhaW5pbmcgdGhhdCwgaWYgbm90LCB5b3UgcHJvYmFibHkgd2FudCB0byBkZXRl
Y3QgdGhhdCBjYXNlLg0KDQo+ICtzdGF0aWMgaW50IHFjb21fdHNjX3VwZGF0ZV9vZmZzZXQoc3Ry
dWN0IHFjb21fdHNjICp0c2MsIGNvbnN0IHN0cnVjdA0KPiArdGltZXNwZWM2NCB0cykgew0KPiAr
ICAgICAgIGNvbnN0IHN0cnVjdCBxY29tX3RzY19yZWdzICpyZWdzID0gdHNjLT5zb2MtPnJlZ19s
YXlvdXQ7DQo+ICsgICAgICAgc3RydWN0IHRpbWVzcGVjNjQgdG9kOw0KPiArICAgICAgIHUzMiBy
ZWd2YWwsIGhpLCBsbzsNCj4gKyAgICAgICBpbnQgcmV0Ow0KPiArDQo+ICsgICAgICAgaWYgKHRz
Yy0+c29jLT5vZmZzZXRfY29ycmVjdGlvbikgew0KPiArICAgICAgICAgICAgICAgcWNvbV90c2Nf
c3BsaXRfdHModHNjLCB0cywgJmhpLCAmbG8pOw0KPiArDQo+ICsgICAgICAgICAgICAgICB3cml0
ZWxfcmVsYXhlZChsbywgdHNjLT5iYXNlICsgcmVncy0+b2Zmc2V0X2xvKTsNCj4gKyAgICAgICAg
ICAgICAgIHdyaXRlbF9yZWxheGVkKGhpLCB0c2MtPmJhc2UgKyByZWdzLT5vZmZzZXRfaGkpOw0K
V2lsbCB0aGlzIGJlIGF0b21pYyBvcGVyYXRpb24/IElmIG5vdCwgd2hhdCB3b3VsZCBiZSB0aGUg
aW1wbGljYXRpb24gb2YgaGF2aW5nIGxvdyBwYXJ0IGdldCB2aXNpYmxlIGJ5IEhXIHdoaWxlIGhp
IHBhcnQgc3RpbGwgIG5vdD8NCj4gKw0K
