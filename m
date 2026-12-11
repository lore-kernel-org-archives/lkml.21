Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977204;
	b=IoFpJA7JfQg7wut5jIaOtlHfI8Yl/x9WUynlD39/dGUIav1KUqTzEt3c/GhtJSgZjTwT
	 k3Rq9FWhKyGTQXPCeUUHN22dm63gx/ZjpozOw5PBQjo1du8naR19xvQg/1wlIZOTfz3EI
	 t9goz2QEzmxbYzPXjpeV6eNirEFnVj5x88FBLjtMMg2kWb6UGL44/Qq5vkrQbucFYvzY+
	 J1orpmUVISKAfnSwcc3LJBZmcptXooDiBZjFFaKZVXxb1ZLsz5aa4+koi0l4nY/UgjQnG
	 XYgxBHB/C0S5vmvHqoBBYsE1/jcxKHW07KqS4DY0K0c2MmjKQZeNY71+c6oJivvZwHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977204;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=n0c14FHjZ0tokHt3k+QYATU5tZGSdICcGCJTlcxwxTo=;
	b=yBYTTvlZN9sdu9eHYoZm/z1Dy7hFBDMlfNoOQ0ojFnaf7E5xgIfHhlK5zR4mfve758oI
	 xB3zvBhtL4zLBLRp648Csl9IlzxX2+RuBnpiRr/uoNAKEGcxPQdbdZoUtM02p4NJxFQHm
	 OAP3EN/WYT/FqfkOd69dtOzy60SCXDovoSbTlobs78y4uic+8xvuzl/mrebhBuY/vbOTn
	 cGYinzposudyNhGz0fCgkSOyyzsFVmBMyMvlOR0onm479WDMD+4B/b5s0neyT++c52u9e
	 4AsZd+h/pDpIHTLO7gVFFiHDbHv+aBtH75tv8SuaE2XPLtSS8+gJXmNobYRvLZsFU6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=HTwCIwvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.19
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010019.outbound.protection.outlook.com [52.101.229.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1096F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1096F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=HTwCIwvK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i/yrehWBCNYuyX72bd1B107VqGjctzFUnvpGo1ipt/cfVNMtMa05o0IbMIC8Qqe6K9cwXV1Xp8d6ayY3t1aWeEq+usKtqcTswwZK81cOdvTkL7uV/sm5Q1as/8mYy1EDFp9HP7otMPN+Vku9kwDYgbf4P/vXyDr7+obUHPnCXV597s7NJdf8Xo3fD87i3SLONBGZ06FnDfK3mgp6eWU6DXXwWky9JOFg1aCMBDWqdvZMcE8mDX43tgnx4oCJmyPlezvKgFxMKzWmQx0WopffwSCBEyF3qal8iyMA+D6s4aUSIz6EXakX/F4sXtGeoETUPtyIZCLMwDOkDLmv+AEs9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n0c14FHjZ0tokHt3k+QYATU5tZGSdICcGCJTlcxwxTo=;
 b=x8OVG+aZaFEYWfkZdG66G3+HpU08PClepxZddoe9C0jP2mLRTJAbGnfz+S1HGY9hrEaOw4f5vA7yL6hzNWR4zGBNdIo549lmWpQ0ZKK/Z1kry2kKI8lOBHAPvz5NIwiJSldtEGiDmZvw39KPGI72mhKjlcH3jBpOL2QnJnkQs0cFv2waDE6YCsl2kIb4FCeWZChoItaCPJnT5OYa9Q8xH7vUa9796LAuF9LHxxO1IHaO0vvX4tlOSgTHedTkp9OAd+hs2RevjZpNiP2KK3awBy04wFiq2sAQv49lLWnlHDS8C6bR5oTYHFIG08GOZu6lQ6UAuMFZhbkgfGl48H9fdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=fujitsu.com; dmarc=pass action=none header.from=fujitsu.com;
 dkim=pass header.d=fujitsu.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fujitsu.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n0c14FHjZ0tokHt3k+QYATU5tZGSdICcGCJTlcxwxTo=;
 b=HTwCIwvKdh75XAMhXwXdkFv4ALqmHAaSc4UYlIuiMB50zoqKy2SGp+Klkh8gdmqOvDGZK4CSgtO6ZLs8+4CaB3N9FD6KT9oPXCx2v0S6+YFbp4IaEUG4vdA14K7oPsX+4bXtR+oO5u7164uucMZXiDHjRkxrjdgUIfYmEOSBJdsiFNTQ4VCTNiLEff6nAND3QgtVnBwErqGMcsCBBCF7XQDoCzpOuYWahEksgGMgP8LGlA0zFLD9PeWbneKfQ2hl1f8FAf5h/8L2a3GtL3214b838J4GzfRFUE1bP1G9an5Hn3/jYDkxXu6kazYWXVhv/eDKGIggCyhzc7IXCCglJQ==
Received: from TY4PR01MB16930.jpnprd01.prod.outlook.com
 (2603:1096:405:338::19) by TYCPR01MB9491.jpnprd01.prod.outlook.com
 (2603:1096:400:193::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 08:19:59 +0000
Received: from TY4PR01MB16930.jpnprd01.prod.outlook.com
 ([fe80::38bc:7870:6f23:a957]) by TY4PR01MB16930.jpnprd01.prod.outlook.com
 ([fe80::38bc:7870:6f23:a957%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:19:59 +0000
From: "Shaopeng Tan (Fujitsu)" <tan.shaopeng@fujitsu.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>, Zeng Heng <zengheng@picoheart.com>,
	"tony.luck@intel.com" <tony.luck@intel.com>, "reinette.chatre@intel.com"
	<reinette.chatre@intel.com>, "Dave.Martin@arm.com" <Dave.Martin@arm.com>,
	"james.morse@arm.com" <james.morse@arm.com>, "babu.moger@amd.com"
	<babu.moger@amd.com>, "tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com"
	<mingo@redhat.com>, "bp@alien8.de" <bp@alien8.de>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "ben.horgan@arm.com" <ben.horgan@arm.com>,
	"fenghuay@nvidia.com" <fenghuay@nvidia.com>, "x86@kernel.org"
	<x86@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v9 0/9] arm_mpam: Introduce Narrow-PARTID feature
Thread-Topic: [PATCH v9 0/9] arm_mpam: Introduce Narrow-PARTID feature
Thread-Index: AQHdYaoTFl99kBy38EazIQLq1qR3Q7cIq2QCgADhdYCAAN6eboAADUYAgEzvWis=
Date: Fri, 11 Dec 2026 08:19:59 +0000
Message-ID:
 <TY4PR01MB169304164A84A8542C78B047B8B532@TY4PR01MB16930.jpnprd01.prod.outlook.com>
References: <20261012082337.822258-1-ruanjinjie@huawei.com>
 <TY4PR01MB16930CE9AD3B1D0AF7BEE6C208B662@TY4PR01MB16930.jpnprd01.prod.outlook.com>
 <88c6c8cd-5da7-4c28-8d5c-7d6489e5913f@picoheart.com>
 <TY4PR01MB16930C19CEFB050B742F74AF68B642@TY4PR01MB16930.jpnprd01.prod.outlook.com>
 <894e51bb-c511-4fa1-90fb-055360cf1f65@huawei.com>
In-Reply-To: <894e51bb-c511-4fa1-90fb-055360cf1f65@huawei.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_Enabled=True;MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_SiteId=a19f121d-81e1-4858-a9d8-736e267fd4c7;MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_SetDate=2026-12-11T08:19:48.099Z;MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_Name=FUJITSU-RESTRICTED;MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_ContentBits=1;MSIP_Label_a7295cc1-d279-42ac-ab4d-3b0f4fece050_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=fujitsu.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY4PR01MB16930:EE_|TYCPR01MB9491:EE_
x-ms-office365-filtering-correlation-id: f23d1417-4a69-4ea8-d679-08df575f8c31
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|921020|38070700021|10067099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|4143699003|56012099006|11063799006|6133799003|1580799027;
x-microsoft-antispam-message-info:
 8zV2D27LqPl+T4zVtRqoYL4FwFloQ5iABnHvRjsvIiYujTBT4LZB9AoyvIPWRQCEjpk3bL7AVntUhhUC07d5Si8Q8u+bdpXe+Y+iIAC1+stcIK69Y61luKbMkrOcU+lKNSNhax1uJyFlzMPNfEqHNhNL9K49XP9SDnn3da9KVI3e2KT4R6VJpTUSoxaaeLJJN3tORZUCJ41mwvi/v6N7DrrU8qRHUTCATTW9EF32We5XVcacpGAPWyoo1A2RQt7aGJdSyrG/BNiDoevejWIcanzzkoTAn79ujocq2HoeZrc0zLieoD8KhF9ecrDp7y9axhgZiPPXJmUv9ZnmP++CImiqjTUhLA89TyFs+BjJhjV6Up2ZwAQQ1FwMDILQA6hRQdpfBSiLOmyF6bsiZX4HMtlBw8c2LKbmV6aUIW0o4kJzg3pMqKoKQUecI08wlFX3nqUBHvlsoCthFB7vKYCsYGtspEMb3vhnHewi+f70PJwVO0eB4RKle1RsxFAFaRsRyVbOLtStpGw2sT3dVtKFXpOJ9QKSqYF9doY+DGTO0f66b7RjU3/T3RjU1Hg1eK1CLAhL9D9ItEj0Ig0Dbpvtr6MVR4dSBwAEpLOWqt+Tw/++dATy5Ncs7j8olvMwUc9mKGSI6GIqUh5mcfGdyqV8sN/8mCXL5+LByWdqhKGtAbuJgaSLACcsyg/8g9sQ22P/15coPoG2oLxTKigMEjodXi1hDNO05G3m1XRY4wKQ+N0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY4PR01MB16930.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(4143699003)(56012099006)(11063799006)(6133799003)(1580799027);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?bmFHamhnSnFDY3lmWlFmdXVpcDVLVStOUkQzY1N4QjB6OGI1UnluWVc3?=
 =?iso-2022-jp?B?STRzb3VpZ2VDNkE1Qm9vVXpIdGhCRnFHc1p4VDZHd2xoSThBNU9kUmda?=
 =?iso-2022-jp?B?dmtLZUQvV0NlZG5ycDlwazBaeWRjR2RYeDl3N3ZxU2loWXpOdE1BTEZx?=
 =?iso-2022-jp?B?eWVybDk0dS9TV1B0RnFxMUNncWVuRFJweVkrQnoxWEI5ZzYzZ0w5d0Va?=
 =?iso-2022-jp?B?MU9vOWxyeVVzMjduRHdPR3Q0bkltZ1ltUHBMZ3orZjV5SXFnV2plZDJv?=
 =?iso-2022-jp?B?c3J6MFhiS29ITnFZUnorak9jcHdxbDRZMVZYczJIYTA0Tit0S2F6akFE?=
 =?iso-2022-jp?B?bGVnYVBCeGh6T0E5UUwrVHJKNzdBaERNT3hZMUdMVUtpUHR1djU1dXpE?=
 =?iso-2022-jp?B?cC9sTVU0Yk8ybEtMSEJSbG5nMnhTTzBEdml3bVV3ZGE4MnY5am1JZUxi?=
 =?iso-2022-jp?B?clZsdXA0OUVHMVRtbTMwQXVmeWdnY3NaTGkxUzNrY3ZoUk9SdWc0YVZM?=
 =?iso-2022-jp?B?V2wxUHdDUncxNHNxWFFabWJkWUJSOVZtWUxDMDFmNjRPelFEOWh5Y2Ew?=
 =?iso-2022-jp?B?U0E4Z1J5ZS9aay95Uk9GbkY2N212cWIrT2dtMTVWUVhTUzVTeU84UzZN?=
 =?iso-2022-jp?B?Q2tRS3E3RHY0T3Y1Mit0MUF4MlhhUEZEVkh6RTNGUDV5cVBab2JxN1dH?=
 =?iso-2022-jp?B?enZEMGNnV0QxSVhBTEc3Z2hnWUU4ayt6aU5COVU4dTJEbWRPbkNRcmJS?=
 =?iso-2022-jp?B?SEZFcHVlMkhKSGlXTm9KTnhZYlkwUVVuVWhsUTB3by9iVGlHN1Q5QWpo?=
 =?iso-2022-jp?B?eEZFZ051bldJNFpNRVovcWNBUnBFdEQzdTZRSzZ5N291QVRIbkR0MjE0?=
 =?iso-2022-jp?B?VldGbXVhdGhQUFg2Y3I0ellYWnEzUk03VHJreXN4eWlnUUNWV2VoYktM?=
 =?iso-2022-jp?B?ajkwdDZwaks0ZzEwRFU4UXdhdHhuTEM3N1VGZURtTnhpaDBQMHJhTTBx?=
 =?iso-2022-jp?B?K0JZdUFBV3dscDBOR1o2Zis2cGJOQ3pYb3ExcklLejVuNDUybm40L2Rv?=
 =?iso-2022-jp?B?aUgybnR3ZXFpQWtMNGFkVlIvU3FyTUxQZlZiYmhKWVlsZWZGbXZnRFVW?=
 =?iso-2022-jp?B?RmN6aDdhUUNLM0c2WGJNd0dyYWFtR2VEQllXQ2NhbEttNFpEcFNBblZV?=
 =?iso-2022-jp?B?UEdWQWFzdllqRDBmVzBPVG1GWklIMTMyZVMxcHBGUTJqZkdUcVZHQVJD?=
 =?iso-2022-jp?B?azZUSGducXBVamYrR1AzMnZJaFZNZkNRblhIcCtQZnZPR1lySnZ4djhv?=
 =?iso-2022-jp?B?VlcxRjRIN3I5cU1zbWlBZUlzMW13dDhONVdFdHlpNTRwc3NTazRUUUk5?=
 =?iso-2022-jp?B?bFZNNHVrdkxwQmloT3IvTWJZb3FjNnZMdDlnZ0UwZFRERTZDVGd1cHJz?=
 =?iso-2022-jp?B?Q044bDU1bldvUUdZYUczYlVuQ0tRWGE0YWpaOGIvRzdhQkNoNThwVEph?=
 =?iso-2022-jp?B?S25ibTJSK1hqVWhIUXBiWUt2WmNCdjYzVVdqY0dFUmE5SkRuR3VOOUg1?=
 =?iso-2022-jp?B?NnBOaFVCNHhwU1hEYWo2ZlVycGxBR1RxNmRtb3VHekN4cEczNjlsSkxQ?=
 =?iso-2022-jp?B?QzZaSW5vZnNENHlnVmF2aEU5MTJURDA0K3V2cGFhbmNzNnRZRDJmMFpR?=
 =?iso-2022-jp?B?MHBmUTc0aCtIbmkvQ2xhMWJNVmFnSHRTYzlhUTdkc2hFSFBVWWhhUFNN?=
 =?iso-2022-jp?B?RkQwT1A0UmcrYyttRDhDbDJnV1RkajRHUlRlZ1JVTFV0MlZXaHJ1QVAx?=
 =?iso-2022-jp?B?bTFKaTcxa3A4UUxIM1RLSENKdXVENHhUaE5sTTJlV0xMV0tHZ3pITVFL?=
 =?iso-2022-jp?B?eTY2cGdnNTlMTG1CN2ZGUXMzL3lFdzBvSmtsZWlhSytRaGprYXIzSldx?=
 =?iso-2022-jp?B?SDlPeG96bHN0QVBSOFJCWmhONTFtSVhlOU5uTEUxeVZnUUxVZktqd1B3?=
 =?iso-2022-jp?B?UGF0UHdXZVRWakxzcWpaUENtTHFlZHUzWlF5K3pQL0M0OHRxQkRkd0Rh?=
 =?iso-2022-jp?B?SFlOUSs3YjdOVjdYcm5PbE9MU0VwdkZzWFpPOU8ycUpQWnBLUWVwTEtm?=
 =?iso-2022-jp?B?ZS9JK0xPV202S1JmSStmM2QyaDNNWnR2Nnl1RUxZeEVnRVBFYmNzcld6?=
 =?iso-2022-jp?B?SEd3TkUzanNwRWhzekU1TFBkdXRvTE85djlKTkZiaHdVQWNvaHAxVFhS?=
 =?iso-2022-jp?B?ek1zdEphVzY2TEhVNG1RWVNkUlN2NWk5Y2RVa2ZzY2tnb2VZQ05ScTds?=
 =?iso-2022-jp?B?bFU0SzVkM1BaUjluNWZ0SGlESGhEaC8zV2RNSkJLaFhCL3RyRzA5NDhv?=
 =?iso-2022-jp?B?RVBkU1FCY1ZKRk5EVmY3ODJ0ZUsrSDdrdFJ0MHlPckJNOENyZ0Q4Y3dI?=
 =?iso-2022-jp?B?Z01qWnpkRjFCeGxreDd3bkYyOE5nRVlBb1NPZlBJMXRVeThKV2FhODAr?=
 =?iso-2022-jp?B?R1BjaGFBZmRSY3hWclNjSkJEWmRHNHBncHdBK0VIaHFYK3VlU3N3UU9u?=
 =?iso-2022-jp?B?clUrWklTcz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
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
	Ehv+jFDxMP1AlPA4ShsH+KrQdV9Ctu6c62K21frjnbt2GS3IP93S3K57xurCa0Oa9krkWHoLN2DPe/xMaKWVchtMWZDenbvyDasxXWRx76gAOv4BZpIzblB36CrVVu4mCyUdggFTluCCvPQWhRS1w59dcK3Vl/kgLtCIrUSjjQanBWYm7UhnDdk+vcotRAfpvgI/9KCm7kHx/oSOqUsCxoJ/PNXaR3Tq3BGkN1taki97DUI/Y82kInKrtoZrHZ0StAULQmIjjilzOIhPVuSnI2eSLLEqA+G0GrsbWrBN2btqaJhM+HYsU9Ahnx4VTDUKiMZHn1PCS7wmQACq44ejLg==
X-OriginatorOrg: fujitsu.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB16930.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f23d1417-4a69-4ea8-d679-08df575f8c31
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:19:59.5047
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a19f121d-81e1-4858-a9d8-736e267fd4c7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wvapJjvpfe14MGhxB1Xx98VDW7FuqNnR4Js9xDHB5BOFn3QKdElKCBbXhNlQAVaQwUJd9aM0gqqizQCGgps5w62Mzr9Ap1vFeyVc7PT1SFo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9491

Hi Jinjie,=0A=
=0A=
>> Hello Jinjie, ZengHeng,=0A=
>>=0A=
>>=0A=
>>>>=0A=
>>>> I would like to confirm the following points.=0A=
>>>>=0A=
>>>>  - Is the number of reqPARTIDs per intPARTID dependent on the total nu=
mber of intPARTIDs and reqPARTIDs?=0A=
>>>=0A=
>>> Hi Shaopeng,=0A=
>>>=0A=
>>> You are right,=0A=
>>>=0A=
>>> reqPARTID % mpam_num_closid(the total number of intPARTIDs) -> intPARTI=
D=0A=
>>>=0A=
>>> so reqPARTIDs per intPARTID =3D Total number of reqPARTIDs / Total numb=
er=0A=
>>> of intPARTIDs=0A=
>>>=0A=
>>>>  - Given that requirements for the number of control and monitoring gr=
oups vary by user,=0A=
>>>>    would dynamic configuration of the mapping ratio between intPARTID =
and reqPARTID be a more suitable approach?=0A=
>>>=0A=
>>> No, in v8 James has suggested "static first" and avoid exposing user AB=
I=0A=
>>> in multiple places below:=0A=
>>>=0A=
>>> "I think we should leave anything dynamic here for the further future,=
=0A=
>>>  lets get static partitioning working first"=0A=
>>>=0A=
>>> "I'd prefer we get the static grouping working first, before we work ou=
t=0A=
>>> what needs changing in resctrl to do it dynamically"=0A=
>>>=0A=
>>> "I'd like to avoid exposing user ABI to control this until we get it=0A=
>>> working, then we can talk about whether to try making the grouping=0A=
>>> dynamically managed by resctrl."=0A=
>>>=0A=
>>> Link:=0A=
>>> https://lore.kernel.org/all/2944b506-a462-42f8-95cf-404241fb27f0@arm.co=
m/=0A=
>>> Link:=0A=
>>> https://lore.kernel.org/all/ec8bc617-9e74-4749-ab33-39d1079415cc@arm.co=
m/=0A=
>>>=0A=
>>>=0A=
>>>>  - Regarding the mapping logic, some reqPARTIDs may remain unused. Is =
this the expected behavior?=0A=
>>>=0A=
>>> As mentioned above, we are implementing the static solution first, so i=
t=0A=
>>> is expected behavior that some of the reqpartids are not used.=0A=
>>>=0A=
>>>>  - Considering that Arm has previously implemented this,=0A=
>>>>    are there any gaps between their implementation and Huawei=1B$B!G=
=1B(Bs requirements?=0A=
>>>>    https://lore.kernel.org/linux-arm-kernel/20241212154000.330467-1-Da=
ve.Martin@arm.com/=0A=
>>>=0A=
>>> I haven't looked at the ARM implementation yet (I'll refer to it later)=
,=0A=
>>> but currently the code is being gradually aligned with the maintainer's=
=0A=
>>> review comments.=0A=
>>=0A=
>>=0A=
>> My understanding is that if hardware supports PARTID Narrowing,=0A=
>> the feature is automatically enabled in the current driver implementatio=
n.=0A=
>=0A=
>Hi Shaopeng,=0A=
>=0A=
>Yes, You=1B$B!G=1B(Bve got it right=0A=
>=0A=
>> This implies that users cannot disable it even if they wish to do so.=0A=
>=0A=
>Right.=0A=
>=0A=
>> Could you please confirm if my understanding is correct?=0A=
>>=0A=
>> If so, I believe we need a mechanism to explicitly enable or disable thi=
s feature. In Dave Martin's proposal,=0A=
>> a partid_per_closid switch was introduced, where partid_per_closid =3D 1=
 effectively disables the feature,=0A=
>> while setting it to `N` allows for customization to meet individual user=
 requirements.=0A=
>>=0A=
>> It would be ideal if we could configure the partid_per_closid value duri=
ng the MPAM driver load time,=0A=
>> avoiding the need for dynamic changes while the driver is in use. What a=
re your thoughts on this approach?=0A=
>=0A=
>I agree with the idea of having a switch at initialization time.=0A=
>=0A=
>But I think it can be added later as an additional feature, and it=0A=
>doesn=1B$B!G=1B(Bt conflict with the current implementation.=0A=
=0A=
I think we should include it now rather than waiting for a later patch.=0A=
=0A=
Forcing this feature without an "off" switch =0A=
would deprive users of the ability to optimize their systems and =0A=
would make troubleshooting much harder when bugs arise.=0A=
=0A=
We should prioritize a design where users can toggle the feature on or off.=
 =0A=
This would be much safer and more aligned with Linux standard practices.=0A=
=0A=
What do you think?=0A=
=0A=
Best regards,=0A=
Shaopeng=0A=
=0A=
=0A=
>> Additionally, could you please let me know which branch this patch serie=
s is based on?=0A=
>=0A=
>I rebased on v7.3-rc6.=0A=
>=0A=
>This series is also available at:=0A=
>=0A=
>        https://github.com/ruanjinjie-eng/linux/tree/narrow_partid_v10=0A=
>=0A=
>>=0A=
>>=0A=
>> Best regards,=0A=
>> Shaopeng TAN=0A=
>=0A=
>--=0A=
>Best regards,=0A=
>Jinjie=
