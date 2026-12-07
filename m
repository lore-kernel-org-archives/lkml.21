Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.26.1.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644962;
	b=Opf+UZEOaMynahTIvJmfp6zWM1ujgEWQ66uvScx8CHNwo1xiWDLyAanZnKz2nKFBAhlm
	 XiXXvcA81T1np6C+m4yRVMz3Z/PrjHKQb4CrzN7jJ9UAgTmrRxgJ1PAQnelsSi0LAz04+
	 TFwXmYC0TvfepFeHqXsCnmsohU1VY8oTZVc9peWfs9ie5b581r2vjhSf3ai8bPLgOfyuq
	 VR66QOeh/CTxV+yx/JZ2s42XFP6R0zvMQDn7WpNkN3hx8QcbqtGcYezKZ4IBUKGbXRymx
	 MWPptupT/4Hx4vbrzg6nR0ZX7kpeETH0rTOEB7xmMPXkXbWOt+sXmy/Fa4DVCN3r30Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=CY5eBzC4lweMD5nt6FyjNy2S0pB9DAkuRYmx4NPknZA=;
	b=EiC8RniCsfOE77xGoDXU+v8luMq4vM+/0moMC9Cf4AkHT+W3MHM/L3KoFgMXq2TtHyxH
	 L9HtwfOqxDRCl/eRb9c8i658bzNxKQyUCECtinauff0+NJSOKN2m6AIxiA31w3PxrRG6o
	 9Tclm6zcB8qIwK10nehlm8zFrRHYsCD3Wl8RdQXJOhJvSC59IWn6fYX3WX+8dH1sLEHs7
	 tr4Yke2USzEB/ZetJDP66qQyfYsb0EMhMPxLWeideH82pEDbBW4didw68B6tZWEjKySIR
	 JN/CNc2UUFqIQq3vPjKz+2Y8YfCuwYP2U/bHVimK716uvVVWCbLUpMqrQhU2gFblutQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XY8DjdK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45467606A31D;
	Mon,  7 Dec 2026 12:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45467606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XY8DjdK9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796644962; x=1828180962;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=CY5eBzC4lweMD5nt6FyjNy2S0pB9DAkuRYmx4NPknZA=;
  b=XY8DjdK9JuqnaxrBWqFBqvTdPy6/WBGHY7XRKCcMyxoZSOHZN9Dmflos
   +aFD7xE5m9/Ju34+K0AEElGjyfAahO72xwOQMChDRCarZitU/sTGOa0NK
   EVt2yyRyR+1TdGgfrZWxJxmjwnIBkEWcJ05BpvTq2GJMWJbNlYDOQgRq8
   4AwHPLSv/8eRkjUfJIvpQn5edp8c2QLOmY8EWaOPBFeYMDTlSg9rceAdW
   DbyN29S1paqM96sN4lnbT4YPYztsWtPr7+3lIpnzOVRH2EbfIhCNtnWxL
   GlPiXVJ9gfPKQD12p9IlmAi1Ei5KMvH1B0Yu3KCnSyphIajWtHaa8Qn3p
   Q==;
X-CSE-ConnectionGUID: MwsfKT1fRgS+VLPYraJNqw==
X-CSE-MsgGUID: 72/kHf5ES6OXCtgcT8bnZA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="36241152"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:02:39 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:27414]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.100:2525] with esmtp (Farcaster)
 id c2782e37-dee5-4c77-b880-3359eb2cd876; Mon, 7 Dec 2026 12:02:38 +0000 (UTC)
X-Farcaster-Flow-ID: c2782e37-dee5-4c77-b880-3359eb2cd876
Received: from EX19EXOUWC001.ant.amazon.com (10.250.64.135) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 12:02:38 +0000
Received: from EX19EXOUWB002.ant.amazon.com (10.250.64.247) by
 EX19EXOUWC001.ant.amazon.com (10.250.64.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 12:02:38 +0000
Received: from SJ0PR08CU001.outbound.protection.outlook.com (10.250.64.168) by
 EX19EXOUWB002.ant.amazon.com (10.250.64.247) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Mon, 7 Dec 2026 12:02:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fzipls5HkNtg75z6s/ids16qxN458GLKnwmUXGS2Ap4TNBtoIqJQFD7A01jUnL/Vv6NIHFZJBhE5h+HE6iTkB/NAvH+w3jaxADabHKMt8rBzY7Ry46sWwO2GN32tY7IUdxNTXfaZcyOErEmhWkfXoCa9NPAkzCA9kRz23iJ5zFGVreYyfqM+OxdzEU3XKUc0DZq5MdsfUxZ66IK8hWi/oRZZ0spvGZzEFl5ENryoui+1jIWWalLbI9q56zP7yHusmWWT5TUUS0sKTOYWGRjQ+QVHc5GQWi3j5Mbn6dBL/sWpE1mQOVveL92U2ttyRZAYf79b2/Kj+QTmtS2maRcvjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CY5eBzC4lweMD5nt6FyjNy2S0pB9DAkuRYmx4NPknZA=;
 b=LuVgkmk4fEegcRTkFPU85fTPZfftFnhcsNnX4F4fJVbNSEOy4YlUbgiPQa3ZLEwghWDwjySjfen96oIM++XgoUAF2C/gvkjINrUMldULqIFOVo3mpV+sG6XNWJGag8ff785LDF9X6qInC39AWIPjsx/oL8kcm98fmRnLYOfl9HQhvHKpnsiswIGx4tfSqypsBgjU7hcX/5vsvipsjWkQvmgmhIlJ+ZNZbl+PZpuUYQASQBoI73eR6xgp+1a4kruYZVsmR0C22tgfft4TRicDU0baA9KEiSKIszDILLBbqZMDpWbBtWg4gu6jg49SQ1p+Vk3piAXUn2mfpnOOgFjHbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by IA0PPF78F44AE56.namprd18.prod.outlook.com (2603:10b6:20f:fc04::c27) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:02:35 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:02:35 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra
	<manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>,
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: =?utf-8?B?UkU6IFtQQVRDSCAzLzRdIG5ldHhlbl9uaWM6IGFkZCBETUEgYmFycmllcnMs?=
 =?utf-8?B?IGNhY2hlbGluZS1hbGlnbiBzdGF0cywgYW5kIMKgZml4IE5BUEkgcmVhcm0=?=
Thread-Topic: =?utf-8?B?W1BBVENIIDMvNF0gbmV0eGVuX25pYzogYWRkIERNQSBiYXJyaWVycywgY2Fj?=
 =?utf-8?B?aGVsaW5lLWFsaWduIHN0YXRzLCBhbmQgwqBmaXggTkFQSSByZWFybQ==?=
Thread-Index: AQHdhkLY1ZNQ9BCLJk+mNbbX6RA0lQ==
Date: Mon, 7 Dec 2026 12:02:35 +0000
Message-ID: <DS4PR18MB988372AF07FE105B0F0CBC10FFB7572@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
In-Reply-To: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|IA0PPF78F44AE56:EE_
x-ms-office365-filtering-correlation-id: 9885969e-3dfc-4ff1-8d32-08df5459fb4a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|921020|38070700021|10067099003|56012099006|261021121427099003|261009223027099003|261021135927099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|18002099003|22082099003|11063799006|6133799003;
x-microsoft-antispam-message-info: mBAcmdNpT2Ira1C7bmjX7282Qif++v1q/ryARg1FYbbzEqANjAC0LzrligveaLzqkGvb2zDfYOG5IAYWcNkBXi6TzWfYGPQCesprrWePc9cHaLgtGwPihaPadMtcLu4fi+BstCo4UTEHufw1AkYRPUWvTHQ7mQXfj51KTGtZDl/drutCQHLDRmhXTaLAqMhFaSsR00YD7D67V+EYd6+R7xrY00YcGdA1WDHesi3l8djDxufw7ryF2hAE1JqDJG6Lyj1GtaomAWKyiwBt/jtQCQMMqFrES3zOLaHz6LnLPRX2qREopD5DMs66LOQZMdOGVTne4WyAzRqC/2iTDh58jYINWCbOU7Stf2BUfhjaCM67VN9AA3T5vXKEud1oPDJOdXNnpbwykZoa6aeIWpbeQgZ3y/SzgfoXzbb47RuKizVHvh/0ar0oEsaQNZTlPB6+TWHVwyGxUE5bwqiiY2H8n5S2wfEEx1ejB24OTb6gm54nCQe/wjiKFHGgwggG7H5OR8X0qMqRWjm6/SmbT3YT9y7LhO75Msl935k4XKHIlfKmG0dQF8dGRDHvzys7FNbFuqAkaDFAlaOl244GRo1tfwT7zn+6rryAhs430fCdhYmrlIOonEiTc/ue9SB7wdpigEV61VcIL6aHFlg+eWm9uw+UxjDrTzKnpR0+JRqDingR/0i51RtUFZGkfI0XqR4w53VBjBDATgim4x+3jdAhRxHajr/cYtB+WZK9L+M4B5AWLJHd+9nOUTbussmIwe23
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(921020)(38070700021)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261021135927099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eTdKVzVDOTRtcmNEZmxCTjZxdXE2QTV4WWlzOHYveG12WFpObUE4U2V5MGlv?=
 =?utf-8?B?MWlPQXVVcmdrL0x3WHRObmhzUCtOdTRTSzE2bGo5UFZqYjR6ejBnSWowakts?=
 =?utf-8?B?V3dtRXIxeDA2c0lJRWd5a2VZckp0dXd2Zy9jT2F6QWhJTTNqM0hDdURzVUlx?=
 =?utf-8?B?R0QvUlhYbnNmOHhGOFpLdE5VQkJyeW04KzJWbVExWG1GWTNUcDlNWFBHY0dQ?=
 =?utf-8?B?UFd6MkVUR3BKWHF0YUJ0UmZkeExUeHpELzdxampBOWlZQWh1eTBvTUMwbE03?=
 =?utf-8?B?YVU2UUpPUU1hMWF3ckhVOXNvNzVkWEp5R2lHemF2M1NUc0dsNS9NbEZWMzJr?=
 =?utf-8?B?UmRrZ3ovRjZMSlMxTHhLbTRhOUtpSEMrcVRaYXljdHZoeGIxb055SmQ5M3d5?=
 =?utf-8?B?WXFGRkxoNkp1S2F4VmdsaktoVm80cWFLTUk3b0NOWDBITzhYenRIWHRWQkkw?=
 =?utf-8?B?Q25Ra0V1cFlQOGRRVjU3Sko0TzUycDdHZjVNREtrQ2lPK21rcVk1SzM4WHp1?=
 =?utf-8?B?TjRhcDZ1amQ1VlNUZG5GTEVKLzQwNlZyYjZMWm9GazZzWnBIRmE4dTk4L0Er?=
 =?utf-8?B?bFdGYzU3S1lmZ1NuSmtxYVJQdTR5a0owd01iYUdiajhQYm9EYkc3V0xBaCt2?=
 =?utf-8?B?amVTRnNpbHdIOFhVSUhuL21VTndwYW03b3Jta0JNbmFGb2o4ODN2LzNobW1V?=
 =?utf-8?B?dFJ4amQ0RnRERXZ6cDcwcUNTaG1wbk9pY01hNW5xSzExdDE5Vjc0SGJneWho?=
 =?utf-8?B?Y3dxaXJ4ZjYvUHIxZnplazZzQm5pZlRMVVBVV0Q1cUM5Mk4vR0NTbExUenZI?=
 =?utf-8?B?S1hNc1l2d3ZDTGNvdk5mdnhOUDBSdlBidmJNVnk5WG1Lb0NaN2ZJbEk1VmNP?=
 =?utf-8?B?RXRwcEwwNmZaUkFuTFhXeVZXWTMvYkZ0OVZDekdTaW5pRGhpWCtuMFcyTzM2?=
 =?utf-8?B?YzFTN2JnQTNXaDNTQjQwdUlXM3h0d2Y1RDJUR2ZJZ1lxeDBnbDl0SzZEUEZR?=
 =?utf-8?B?dTJtNkRONWtkV042eU9xeE03Z1RiMUxUSzNWb2h5RWJzdXV1K0xRSFp5aWla?=
 =?utf-8?B?eFJ4N0FMRnU0SkZnWVR0c3VwY3cyeXVGOE9vQzZNOVdMSnlBUy9reTRBSG43?=
 =?utf-8?B?ZmtnVEZDUlZ0SitlSDR1Q21iN0xBUzVOUHZVRk9LSElORDFVMVpoaXhuT2JQ?=
 =?utf-8?B?eS81OWxwbTUrb0U0YXZGYm5ZdVQ0MWtPR2htdXZOV1BHemlobnV3STh4VGp6?=
 =?utf-8?B?VitrMlNEQ3p6cGJzQ1lGcU5ZdTJnZkEvZ1pJQTdyRWgyMDBCNnRUbDA1RTVM?=
 =?utf-8?B?WUNvQ3ZWUmJmMUNvRndjVWlsUFQreFZSam5qK1UybEJMakdBTGFGK3FGSmhC?=
 =?utf-8?B?UEpFRXJtckVZSFNzd093cWtjMUZFZWVBTXZBSmErUXF1K0ZwYkZWOXhXNGI1?=
 =?utf-8?B?UTQrSDNIdEZDM2lvMkluZDgvTlMxVWg4Z25RUWNDNWdFNWJzUW5HR1BmS0xl?=
 =?utf-8?B?Z0cxOU92Wmp2QmxzZCtEb21zaXFJTkZkcE9NQ3podGVwcXh0aEc2RFNwZ1d6?=
 =?utf-8?B?T3J3LzFXOVFLSWwyTWdua0hkWUJzT2kwb3dnT2w3bVl1clI0YmllWmVKNmd1?=
 =?utf-8?B?ekdHTHA1RTBSckJ2VWs3MVNBMnpDT0dXaW56d2VvWVQ3ZlhBM1gzWEZzVzF5?=
 =?utf-8?B?azRNeVUxb3ptTXdPMmtPT2psZDhkL1NKVTFqMU1XcCtFSDBsZkR1Uzl6L3ZF?=
 =?utf-8?B?UlFoQmVacDl4MzN2aG9FMkFXWnBxczVSR0kyclFGL0IwaFBEWW1KVkhiaWVO?=
 =?utf-8?B?d2RBM3ZKSzEvVnVtc0QxTDJrWTB0V1RCd2hHQ2hKVmxUSDl5VFNnTGFhakZR?=
 =?utf-8?B?SFJrbUVnbXE4UkdXUUcxQWNIRG5TbjAxeHlxcnE2WkhTeVVtNmtJSVB5Z0h3?=
 =?utf-8?B?NWpHNVdBUFM5dHRPallnaU1iMmF0TXpTOUZOTWwwMkUxQlBIanZxNWN1L25W?=
 =?utf-8?B?MHB2NUNMWXVyRTQvNVVOcjM5SENvQmZ0RzJ2YnFlRDVlcncrYjljMHRScUZs?=
 =?utf-8?B?MnN6dGUrSG0zNjZzdk93ZEJ2eElyMCtiNVE4NURSNVhOMXp1NDRtSkZLY0ov?=
 =?utf-8?B?MmM4dzk4QmRVTG9YcVZRaVJrekI1TERkTEc1MG5CMnRKNk5aRFlWRlV1VEh0?=
 =?utf-8?B?UjlnREVEN2FFdU1ibUJuM0g2RjJrSEI5SU40cmZIc21JbllETExWeDBUTEFM?=
 =?utf-8?B?OG9PQmRKU1JWQ1lsTmFQZmRsWTB5clo0VE9kSlNxTGtvbTlDeVUvcVl0ejZa?=
 =?utf-8?Q?olwSG715GYi90Oj7QJ?=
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
X-Exchange-RoutingPolicyChecked: iECE6m/27u+RCpWVrkuS/5RABKgGNroX0ZVWmeOiw41TG+sWOdKyYaSVYbVCfdCHBtH7r82tOxHs744HHF3QIT3Gp6Yx/s90bm7iejraFpRZdZ4zhtRQsGRGp21UgY4ekeQAYakh2wK4h8Xk6dVsGdUNMo2Y7Yd9A4feyWKrxXf26k5L96yK752NA5lAGw1KbO+jLGWajV6omcKEeN/aY5AGSx+hWLG2e71Z9WBwIrTVr7pDGuPDYAQMHLWAok34ppqcLm+T+KimTjxPQhuAU7mb440dJu8opTdlClpH7vDBN79bldwumOFUbQmow3n7czac02fJYm8o9r02c2N/sw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9885969e-3dfc-4ff1-8d32-08df5459fb4a
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 12:02:35.4154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /FjUuXi64YMGHnGPcQlEqaiG/zkWLTxZfXxz9xSVRfYYTCbwiySRYTVTWm/eo/zgjdG6GKBO7MIOmt1ZbGV1Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF78F44AE56
X-OriginatorOrg: amazon.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSGVybWFuIFNlbWVub2Zm
IDxnZXJtYW5haXplazBAZ21haWwuY29tPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDcsIDIw
MjYgMTI6MzkgQU0NCj4gVG86IE1hbmlzaCBDaG9wcmEgPG1hbmlzaGNAbWFydmVsbC5jb20+OyBS
YWh1bCBWZXJtYQ0KPiA8cmFodWx2QG1hcnZlbGwuY29tPjsgR1ItTGludXgtTklDLURldkBtYXJ2
ZWxsLmNvbTsgQW5kcmV3IEx1bm4NCj4gPGFuZHJldytuZXRkZXZAbHVubi5jaD47IERhdmlkIFMu
IE1pbGxlciA8ZGF2ZW1AZGF2ZW1sb2Z0Lm5ldD47IEVyaWMNCj4gRHVtYXpldCA8ZWR1bWF6ZXRA
Z29vZ2xlLmNvbT47IEpha3ViIEtpY2luc2tpIDxrdWJhQGtlcm5lbC5vcmc+OyBQYW9sbw0KPiBB
YmVuaSA8cGFiZW5pQHJlZGhhdC5jb20+OyBuZXRkZXZAdmdlci5rZXJuZWwub3JnOyBsaW51eC0N
Cj4ga2VybmVsQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBbRVhURVJOQUxdIFtQQVRDSCAz
LzRdIG5ldHhlbl9uaWM6IGFkZCBETUEgYmFycmllcnMsIGNhY2hlbGluZS0NCj4gYWxpZ24gc3Rh
dHMsIGFuZCDCoGZpeCBOQVBJIHJlYXJtDQo+IA0KPiBIYXJkZW4gZGVzY3JpcHRvciBvcmRlcmlu
ZyBhbmQgcmVkdWNlIGZhbHNlIHNoYXJpbmcgYW5kIHNwdXJpb3VzIElSUXM6DQo+IC0gVXNlIFJF
QURfT05DRSgpICsgZG1hX3JtYigpIHdoZW4gcmVhZGluZyBkZXZpY2Utd3JpdHRlbiBSWCBzdGF0
dXMNCj4gICBkZXNjcmlwdG9ycyBhbmQgVFggaHdfY29uc3VtZXIgcG9pbnRlcnMsIGFuZCBkbWFf
d21iKCkgYmVmb3JlIHdyaXRpbmcNCj4gICBSWC9UWCBwcm9kdWNlciBhbmQgc3RhdHVzIGNvbnN1
bWVyIGRvb3JiZWxscy4NCj4gLSBTZXBhcmF0ZSBUWCBhbmQgUlggY291bnRlcnMgaW4gc3RydWN0
IG5ldHhlbl9hZGFwdGVyX3N0YXRzIG9udG8NCj4gICBkaXN0aW5jdCBjYWNoZSBsaW5lcyB2aWEg
X19fX2NhY2hlbGluZV9hbGlnbmVkIHRvIGF2b2lkIGZhbHNlIHNoYXJpbmcNCj4gICBiZXR3ZWVu
IG5kb19zdGFydF94bWl0KCkgYW5kIE5BUEkgcG9sbGluZy4NCj4gLSBDaGVjayB0aGUgcmV0dXJu
IHZhbHVlIG9mIG5hcGlfY29tcGxldGVfZG9uZSgpIGJlZm9yZSByZWFybWluZw0KPiAgIGludGVy
cnVwdHMgaW4gbmV0eGVuX25pY19wb2xsKCkgc28gYnVzeS1wb2xsaW5nIGRvZXMgbm90IHJhaXNl
IGV4dHJhDQo+ICAgSVJRcy4NClRoZXNlIGFyZSB0aHJlZSBkaWZmZXJlbnQgZmVhdHVyZXM7IEkg
dGhpbmsgeW91IGJldHRlciBoYXZlIHNlcGFyYXRlIGNvbW1pdCBmb3IgZWFjaA0KPiANCj4gQEAg
LTE3OTksNyArMTgwMSw4IEBAIGludCBuZXR4ZW5fcHJvY2Vzc19jbWRfcmluZyhzdHJ1Y3QNCj4g
bmV0eGVuX2FkYXB0ZXIgKmFkYXB0ZXIsIGludCBidWRnZXQpDQo+ICAgcmV0dXJuIDE7DQo+IA0K
PiAgIHN3X2NvbnN1bWVyID0gdHhfcmluZy0+c3dfY29uc3VtZXI7DQo+IC0gaHdfY29uc3VtZXIg
PSBsZTMyX3RvX2NwdSgqKHR4X3JpbmctPmh3X2NvbnN1bWVyKSk7DQo+ICsgaHdfY29uc3VtZXIg
PSBsZTMyX3RvX2NwdShSRUFEX09OQ0UoKnR4X3JpbmctPmh3X2NvbnN1bWVyKSk7DQo+ICsgZG1h
X3JtYigpOw0KDQpkbWFfcm1iKCkgd2lsbCBiZSBjYWxsZWQgZXZlbiBpbiBjYXNlIG5vIHR4IGNv
bXBsZXRpb24gZGVzY3JpcHRvcnMgZm91bmQsIEkgYmVsaWV2ZSBpcyB2ZXJ5IGNvbW1vbiBjYXNl
IChpbnRlcnJ1cHQgcmFpc2VkIGR1ZSB0byByeCksICBzbyBtYXliZSB5b3Ugd2FudCB0byBvcHRp
bWl6ZSBpdCBhIGxpdHRsZSAgDQo+IA0KPiAgIHdoaWxlIChzd19jb25zdW1lciAhPSBod19jb25z
dW1lcikgew0KPiAgIGJ1ZmZlciA9ICZ0eF9yaW5nLT5jbWRfYnVmX2Fycltzd19jb25zdW1lcl07
DQo+IEBAIC0xODUzLDcgKzE4NTYsNyBAQCBpbnQgbmV0eGVuX3Byb2Nlc3NfY21kX3Jpbmcoc3Ry
dWN0DQo+IG5ldHhlbl9hZGFwdGVyICphZGFwdGVyLCBpbnQgYnVkZ2V0KQ0KPiAgICogVGhlcmUg
aXMgc3RpbGwgYSBwb3NzaWJsZSByYWNlIGNvbmRpdGlvbiBhbmQgdGhlIGhvc3QgY291bGQgbWlz
cyBhbg0KPiAgICogaW50ZXJydXB0LiBUaGUgY2FyZCBoYXMgdG8gdGFrZSBjYXJlIG9mIHRoaXMu
DQo+ICAgKi8NCj4gLSBod19jb25zdW1lciA9IGxlMzJfdG9fY3B1KCoodHhfcmluZy0+aHdfY29u
c3VtZXIpKTsNCj4gKyBod19jb25zdW1lciA9IGxlMzJfdG9fY3B1KFJFQURfT05DRSgqdHhfcmlu
Zy0+aHdfY29uc3VtZXIpKTsNCj4gICBkb25lID0gKHN3X2NvbnN1bWVyID09IGh3X2NvbnN1bWVy
KTsNCj4gICBzcGluX3VubG9ja19iaCgmYWRhcHRlci0+dHhfY2xlYW5fbG9jayk7DQo+IA0KPiBA
QCAtMTg5Niw2ICsxODk5LDcgQEAgbmV0eGVuX3Bvc3RfcnhfYnVmZmVycyhzdHJ1Y3QgbmV0eGVu
X2FkYXB0ZXINCj4gKmFkYXB0ZXIsIHUzMiByaW5naWQsDQo+IA0KPiAgIGlmIChjb3VudCkgew0K
PiAgIHJkc19yaW5nLT5wcm9kdWNlciA9IHByb2R1Y2VyOw0KPiArIGRtYV93bWIoKTsNCj4gICBO
WFdSSU8oYWRhcHRlciwgcmRzX3JpbmctPmNyYl9yY3ZfcHJvZHVjZXIsDQpOb3QgbmVlZGVkLCB3
cml0ZWwoKSBhbHJlYWR5IG9yZGVycyBwcmlvciB3cml0ZXMgdG8gY29oZXJlbnQgRE1BIG1lbW9y
eQ0KYmVmb3JlIHRoZSBNTUlPIHdyaXRlLiBGcm9tIERvY3VtZW50YXRpb24vbWVtb3J5LWJhcnJp
ZXJzLnR4dDoNCg0KICBBIHdyaXRlWCgpIGJ5IGEgQ1BVIHRocmVhZCB0byB0aGUgcGVyaXBoZXJh
bCB3aWxsIGZpcnN0IHdhaXQgZm9yDQogIHRoZSBjb21wbGV0aW9uIG9mIGFsbCBwcmlvciB3cml0
ZXMgdG8gbWVtb3J5IGVpdGhlciBpc3N1ZWQgYnksIG9yDQogIHByb3BhZ2F0ZWQgdG8sIHRoZSBz
YW1lIHRocmVhZC4gVGhpcyBlbnN1cmVzIHRoYXQgd3JpdGVzIGJ5IHRoZQ0KICBDUFUgdG8gYW4g
b3V0Ym91bmQgRE1BIGJ1ZmZlciBhbGxvY2F0ZWQgYnkgZG1hX2FsbG9jX2NvaGVyZW50KCkNCiAg
d2lsbCBiZSB2aXNpYmxlIHRvIGEgRE1BIGVuZ2luZSB3aGVuIHRoZSBDUFUgd3JpdGVzIHRvIGl0
cyBNTUlPDQogIGNvbnRyb2wgcmVnaXN0ZXIgdG8gdHJpZ2dlciB0aGUgdHJhbnNmZXIuDQoNCg0K
DQo=
