Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029313;
	b=aNSsEmAsmu3CHk1PUlhhXgl3gzxMl+M5oRDFBWSVDm/DVgu5u+DK1qb6p2IXJ2+adp/f
	 qA6bdpPMEtzgYEBUhctolmUSL+j9Pal/o4eXrCDWuB38RsVxzxLLWBYuBiIP8CGO/6l2y
	 tyq7mEdrW1f1PpSGk6lQv/bU3Q9k0ycbiivWm3+3A4hMUtEmeTfUJzRguLnoxXZyXH7fN
	 UtypVNHx7mzfp2OPMbZlFtFtjMfd0xXHzJq7q7SLwd4d4K82ad48To4I1IBssCNmzJro4
	 tEaO8hmU5ZbLtr/6cKh4KdX8iYiH6VL7iXcAtvIlwmZTsSRhP6TiwnqJBAgsUCf8/FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029313;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=mToyejOdo5E8hAG7vg6GxndNcMp+iLzMpUFQa/rwbPQ=;
	b=tJuoTslE2MSjvIHUz7PQa7sV6R91GopseJaK9Se6JDVbCNfudeRm3mK823/6FS6LDTEv
	 ITE1ewAfbU0+avigGPrHootwBCSVRpUeYoPMcH+5TiMCgYclvPOn31YxauKIiM6YTjSWi
	 fmNlykmVAlSDXQkEfvs+cWHL8seMbAuv6rmYAKv/4+WVuVoSP3WmAUiKYVctcizava6W7
	 jmu1/K8Dvw2PLC924bijHtaX2cD7Wln3M1a0HPNeYUBE7bBiaVhoylUuknwKlWaruaKMS
	 RWTBdMOqPFG1uhXsE8/QeaH8u3AWNYvbT4zejOs2+8jBNzCgY4m0Vj9YCUkH8mLIRNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=NX4vibGO;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=LJ+Do38w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818CE606A31A;
	Fri, 11 Dec 2026 22:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=NX4vibGO;
	dkim=pass (2048-bit key, unprotected) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=LJ+Do38w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=mToyejOdo5E8hAG7vg6GxndNcMp+iLzMpUFQa/rwbPQ=;
 b=NX4vibGOlks98rU8TgLhO9uadh/+dATfh9ICFsavwBnt/8nbdkR5bNIgSudyWVhfSwhm2PYmFTu7hndms6s/43RukNcmwNJ7hICs2IeT08ZZ+e75vxLyYJ//4V6yv3o63mb7/qrtjAq4RuvxOVcbfVru7McxzQHW3JjTp3SF6JGJRWm2tOWbeM7FlxcBiHtURGkEXoZWUht9V2vm6RNrkmTucrvsXIlNz6NySlciXgDxaEaXjXIhlg/mgj0jSCBO1W4SPMvMLeHYJsElkudF2soZVxe5wIVh7yO19UUS2L/cSOwFnct0SdjYQuTH/PXo+Hq1SAek7WvYBwy46wr1nQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020126.outbound.protection.outlook.com [40.93.198.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 12530C00078;
	Fri, 11 Dec 2026 22:48:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsgQNMvfMHiVuh96Xh7NwE2Wxa1LKmOjLO1WoKa6zfmBQEg3qzWew2BXJ+Kz1tTgLuh31SAZ2enUdpBQpxum9Po7m41KtZywhA9o+FdkFA2rtF5kCJx0ZCIcTdap7ZZWqIB2DHWyfDIQfp9TFx9OR7d7KWdOxM0n9QGL6bp8kR9abKvOGRfxM182c2ZvOqadbITU9z3rxhPnn/7fQuYEL0Aeq3JOf1EvKIFOJFbsKPiHeFsuJUK9PzP8CcG0kZMTpthNxA9WCnNFJTDdlQSX2VrOkbeU6+1CU7yQxeHlE9xiigy/R6MjOB8Yghg58Lm3ZUSIwxY8Vl1cELUy2mzNzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mToyejOdo5E8hAG7vg6GxndNcMp+iLzMpUFQa/rwbPQ=;
 b=yL6v2h8wvaIleoZeFQx3RZ7gEktXVpsLuDzJBMYEpn/ALkmdY4fyJSD8h0OBYGusDwoSlX9hpVOZoFZkC5f79QToFm5AvmSs8VQ4QH10ytMQ8vYG6yrmKBuniZPrRQQwAafoUmtAuXtYqzAMl4pEcKOhNrFgrpFI37ZeTM5t0q/PbYhOD6ID+hUFScRsiXg5FBKiItkjkvyesIfg9KK0wCWYAX/TAYI9g8OOkXEtQlXR7Ao74hG9iWntbOdCRyP7Ump/JkOnVIntlQqWPSKGYLsuKwcfLRJR8mlJRuHn8ctrLyT8RwQBYD+UeepPlpSYnqjED6+0UBp+w4HH/HpD9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mToyejOdo5E8hAG7vg6GxndNcMp+iLzMpUFQa/rwbPQ=;
 b=LJ+Do38wXgnj6VAJ01KgycUen6bAv6he2czzfSVoMX0ru+4PLh5EHmd6s7cikKnlKK4458iFl8IM7CcCC8Ircz+SRkiDLvGtzyM1vvYITkJC2b3zPb3tQazfhV12vUO2ULouJGSiGDBGeHoKLtXeRqtBKu2dmATEisJ24A5UB7fw5pKF4UHpB4ywyZ1RmIPjIwNVhUFOb1eRBQkxZ2e86LTlr+0bCtYJYOBqgGmI4CjtAozwOzd5Rxa3VIpZihx/Rjwwq/1nVlqp/kGs5rWkbznRYqoyGMCQE0qcFQBvwckDweKmXRBOg1umAZfzvLu/Iw7RVSg8qRAhg6JxqTfUGQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:27 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v17 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Topic: [PATCH net-next v17 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Index: AQHdge73EjfP8yx8JEeUF1g95Ucq9rdKeYYAgA4GBwA=
Date: Fri, 11 Dec 2026 22:48:27 +0000
Message-ID: <20261211224825.7538-2-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-5-arouhi@sitime.com>
 <179625834403.3146.9112631689439856078@kernel.org>
In-Reply-To: <179625834403.3146.9112631689439856078@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: ead6d056-13a1-481a-9053-08df57d8def7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|5023799004|10067099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 fXx8Fm8/dw1MhhaQ18MiYvzhes/sWnB7tGsnquekwzYDWz9mcU41FFTpoGCpdZLv/vmFd7p+oHGs9GGIZmZUVTf004tkMjU2Cuos/5Q3Y3MwtojmrMugF8xa3zRFiMfib9JhR0qqjHOKEEueZmWCsZcPUHMgdxVCqL/xufxOWY+L1raaki7ULm64akSW8GjlTbuQGRlWJa/MDO+DIPPfZgTeMOO+kAx42jdh/QjFshEVVED/WEKSZlZF33x3rjlopuKrlXsZIjn5nIQRuuRG1uuG8FmvDYBFRurP2ISiBtPTPnSSQ7ZaZ7memRtvEf4Ld1w6FoWTBO9bfz+Xd2lKhaNuW0llVsou3m2UbaQDOtKQ3N7lc/P8ulnfehNgsb7MuLBF3ByOO2ytjHHbc5b8J6K0hfl4i8Awkxi4Ijqm3Tscdf/byPLsSkR0SGi1qGUP8xpf9tlkRm1Eg7vS1iz7dC7KlWtl6eBOwEVi9hAP4M7XRb2WRHAhfu76yZsYp4qu1BV/8rDv24mttchIRa0lKwS3X9BY/zRN6Y8GTftJgTBh+mWpxDfrqWazNppFdrSqOzLgLi2jmO8XdY6qfbzCJK0lClD0XmKo1A21lDfOWPpdlEQLOEIx1rpDSHe7QF99vaBKPqQ9D25DFhJoM+2TtQFgHJ3sqEYZWmN6i2+AdmtByOBL2ZuKW7klFJUKZ4gBdA8rGVWx2az7ddr3yOa6w1Ef1HuYrEIF68mH2gaYYIc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(5023799004)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VUh4TlVJSEY3OWdLTGFBZFJwcmZvZWhYNkQrWS8vZzE1TE1sQjVkN1ZmWEtD?=
 =?utf-8?B?dlJ4cjltQkNsUCt5bkZxN0p6aFVKYUNKUjJkQ1BHWXZWdlowR0NQSWkrc2c1?=
 =?utf-8?B?NDk1Vks4MXg0UU85c1FESlJhcWMwN2dDcVJGOHc3ZVp1b1RUZ2ViS0VRZDlY?=
 =?utf-8?B?L0RZVVpYT0h1akw2bGVOTE95WXdkK1ZkRk0xcjErL2p4Mi8vWWVELzNhQWk0?=
 =?utf-8?B?Y0hlS09iemo2L2ZPV3l3a3lYdU9teFFzazlQeW9UMXlTWVRneFQ0THpTN0o5?=
 =?utf-8?B?a3ErV0hndjdTeGpMUVNBdjlubG5oZ0g1ZXVNZXc3UVB3VG0rSTAxU2RmeTVQ?=
 =?utf-8?B?YWY1NzVMdmFYZ1J4ak1uSHdQODB0ZzRlZ3JHMjdpNTAxVHBpUEU5Y1FPaHBl?=
 =?utf-8?B?d211UVlMMTdRay9iVGhZZTZ0cElPMXNZUjcvd2ZHS21Bd0FFRzVLQkt2SGI2?=
 =?utf-8?B?YmxBRVpjbW1oZXVQUHo4cDR4aTd5dlBqbUUrU3ViV1d1Um8xdVM5clhMNG1n?=
 =?utf-8?B?V2x6amZCNUVkcTJWWWl0YnZZZ2IzZjN2VndoL0VNVkhlVXlLejE5SHRJRXdV?=
 =?utf-8?B?ZWNhYUxUYkw5aWNITE5NaDA5RFpCV0I4bWIwY2JLbm5zSC8vK1ZXR0NlQXh4?=
 =?utf-8?B?VWdDY1hIL0hFam55VnlFSlpnd21kaUdHRlN4d0EvazAwOHcwbFhTa0JMeE5X?=
 =?utf-8?B?WnB5SG5UaVdhUUJta25oczV5SHdwZW9CV0JGLzErL1N5VmxrZmsyeEYzQUJn?=
 =?utf-8?B?eDdqQktPMzFZdkRWV2ZqaTB5T2hZQ3hLczlSRGM0aytRZmtZd0kzVk96V09t?=
 =?utf-8?B?cHZEOXAxNk5RZUNIWmgveGJsdy9BZHF2MFpQcUs3WkR2aUFGQ2FUUG5BNlIz?=
 =?utf-8?B?eEYvcWptY0IrTHAzOVlyT1REOTNJb2NPUDgra3FvNmtld3ROcnNvZXQ5M0I1?=
 =?utf-8?B?bkc0YTNiYjNRd000bmdhc3l5QVB3dERBUERKQzcrYWhJc1ZiUHFxd1F3R0xM?=
 =?utf-8?B?WDVWRnBhblNSd24rOHlnOEpMN1RqbHpaSUlsbjJzV2IxVHB2SHg2NlhsNkRv?=
 =?utf-8?B?cFo2K05oL1hjQWV4clJ3SkgvNTdKQlI3bUgxUnN0MVVCWDdkM3dFUkxsKzQv?=
 =?utf-8?B?Y29abjBCTVYrTldndUF0S1FpMGdmZHJBTVFyeFcyL1IvaUFwVGVjdlkxYmJQ?=
 =?utf-8?B?UWJWNGJqUkVqZkFNRXpDNEdHOVUxNXJPM1ZLMWc0NmVPaUs0OVpZUzBYNTNO?=
 =?utf-8?B?Tyt3emk3OXJobVBkZVhDc0cybmk0YmFadUpqZ2lLa1dNMXJ3YjcxZmtnb0Fp?=
 =?utf-8?B?SE5xYTYxQzNQalp5dENINnlPS1JYZ2xTdE5xSVZxTzRJQ3JITEtPTzJxRDMr?=
 =?utf-8?B?YWlzRUJhMkFmVC8xRDFjbFl5K2R2ckIxMjlXTnVZQ2pqTFdFVmd3UWxyV2FG?=
 =?utf-8?B?ZVdMcmRHb1BnUmlZNk9LWUJobGJKM1dBTExtc0FoSXdqbkZQWDlURnpHdTFM?=
 =?utf-8?B?dEVXVGZmaCtJRGY0eUF6Q2l5Q3haakRLbGpBZFFYOVlKWjZCWDY1NE5LZGR2?=
 =?utf-8?B?MDA1ZC9jUUNJRnZmTWptZzVkRkRoRk9yT0RkdVVycXp2d2FmT2R5QVE5bXE3?=
 =?utf-8?B?bTFwK1FqYi9ReGdxcVVoSmd2b09mRFB6RE1PdndsSkVjTVVQd3VZS2tCRTJx?=
 =?utf-8?B?cUVncllFekdoYW51UmgybGZkUWdCRk0rQ25FcDNaTlg3K2gzQlBjSkdKR0dC?=
 =?utf-8?B?eWxIMzVSMWR4RHRJM2xpVXRhdlVaRUdjQ1lkMGlGVG1KOWc4TGNCMms4Ymkr?=
 =?utf-8?B?V3llV2JhNldIMW1hWW82MXF3VEVpZVhZMG1ZallJY2pzQXY5dkZrczdwZHox?=
 =?utf-8?B?VWpuajlVcDliMFgwVHN5eFp3akVraHBBZFlwSXQvSlRZYS9mRjk4b1pQb09F?=
 =?utf-8?B?WGdyZHk5OE5OdXJmNkJURlRhbnEzZG1aNWlJMTQvUE5WK0RZU3F1NzRZdUNj?=
 =?utf-8?B?NUZSTCtlR1pkVnZnUHFXRUVXcWJ0Y1ZSMUVVUkYwSXhJaFlwV0lVNnV0UHVR?=
 =?utf-8?B?WEZuT0UxWCthYmNiRUZWVk51UFJDSENnWC9XUWVhTGE1Sk5yTm9pTkI2dkd0?=
 =?utf-8?B?RE5TUTc2dnM0b1U0bGNsMTY4aERQaWRweXk4bDBSTGMwVDFDeXBwNlgyd3JZ?=
 =?utf-8?B?NW92R0ppSlFXbkhLUEFBOUlzZ1ZzZ0JYa2RJdGNwREV2YUtuWmdDWHN1R3FR?=
 =?utf-8?B?S3Qvc3JMdTNmNWJBV1lBNWkyRWh0anNkZUpBRlJya2JWUWlZa3FVbkhkOUtv?=
 =?utf-8?Q?4d2aQZFFSw0n3UK9+2?=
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
X-Exchange-RoutingPolicyChecked:
	oeZiOEOCz6gUrDV+6QphQLcbWWn6BvbjLCg5SG05jC38Nq9FIJbuLGJok2nHST/8KWXlXBy7jGfbawAQsefhvLcIzfAPH4lz5sKmWMrDhNy/Y0LK1JSqTW9UzXrCdXcfLicE+XGMkf1gz9SNzqQnebORWi8+7wYbCPO5SsPlYKphU6wF0HQSf6BI0IXuE6H4iKn/iX+sWrZIgDnTmHJa+R16et9uBxmcHA0LbKLoIC/Y34T/Rq1m9507X5Ml2YccLDO3WZTVcEAHUNJWkH5c76D+KIMpYLzZ2Ze7We+3/HbMQhyS2xtzcWvjEfjJbGmgFlBmZ8Fw6UhzXNhO6sT29g==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ead6d056-13a1-481a-9053-08df57d8def7
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:27.3709
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kXdkIlm13EK/ZS9JmdNJQb48Hjw0J4djJCgCz64upbh6+Z7FERW8HUqYVGhvmwbauNExK8nz01snkCNaxYu/Yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029310-TMapnGiYdqjN
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029310;TMapnGiYdqjN;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOTowNCArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwo+ID4gKwlpZiAoc2l0ZGV2LT5wYWdlID09IHBhZ2UpCj4g
PiArCQlyZXR1cm4gMDsKPiA+ICsKPiA+ICsJc2l0ZGV2LT5wYWdlID0gLTE7Cj4gPiArCXJjID0g
cmVnbWFwX3dyaXRlKHNpdGRldi0+cmVnbWFwLCBTSVQ5NTMxWF9QQUdFX1NFTCwgcGFnZSk7Cj4K
PiBbU2V2ZXJpdHk6IExvd10KPiBUaGUgY29tbWl0IG1lc3NhZ2UgZ2l2ZXMgdGhpcyByZWFzb24g
Zm9yIG5vdCB1c2luZyBhIHJlZ21hcCBwYWdlZCByYW5nZToKPgo+ICAgQSByZWdtYXAgcGFnZWQg
cmFuZ2Ugd291bGQgcmVhZCB0aGUgc2VsZWN0b3IgYmFjayBvbiBlYWNoIGFjY2VzcywKPiAgIGRv
dWJsaW5nIHRoZSBidXMgdHJhZmZpYy4KPgo+IElzIHRoYXQgYWNjdXJhdGU/IF9yZWdtYXBfc2Vs
ZWN0X3BhZ2UoKSBjaGFuZ2VzIHRoZSBwYWdlIHRocm91Z2gKPiBfcmVnbWFwX3VwZGF0ZV9iaXRz
KCkgb24gcmFuZ2UtPnNlbGVjdG9yX3JlZy4gRm9yIGEgbm9uLXZvbGF0aWxlIHNlbGVjdG9yLAo+
IHRoZSBvbGQgdmFsdWUgY29tZXMgZnJvbSBfcmVnbWFwX3JlYWQoKSwgd2hpY2ggdXNlcyB0aGUg
Y2FjaGUgd2hlbiB0aGVyZSBpcwo+IG9uZS4gVGhlIHdyaXRlIG9ubHkgaGFwcGVucyB3aGVuIHRo
ZSB2YWx1ZSBjaGFuZ2VzOgo+Cj4gZHJpdmVycy9iYXNlL3JlZ21hcC9yZWdtYXAuYzpfcmVnbWFw
X3VwZGF0ZV9iaXRzKCkgewo+ICAgICAuLi4KPiAJCXJldCA9IF9yZWdtYXBfcmVhZChtYXAsIHJl
ZywgJm9yaWcpOwo+ICAgICAuLi4KPiAJCWlmIChmb3JjZV93cml0ZSB8fCAodG1wICE9IG9yaWcp
IHx8IG1hcC0+Zm9yY2Vfd3JpdGVfZmllbGQpIHsKPiAJCQlyZXQgPSBfcmVnbWFwX3dyaXRlKG1h
cCwgcmVnLCB0bXApOwo+ICAgICAuLi4KPiB9Cj4KPiBUaGUgc2VsZWN0b3Igd291bGQgb25seSBi
ZSByZWFkIGJhY2sgb24gZXZlcnkgYWNjZXNzIGJlY2F1c2UgdGhpcyBjb25maWcKPiB1c2VzIFJF
R0NBQ0hFX05PTkUuCj4KPiB6bDMwNzN4IGluIHRoZSBzYW1lIGRpcmVjdG9yeSBhbHJlYWR5IGRv
ZXMgdGhpcy4gSXQgdXNlcyBhCj4gcmVnbWFwX3JhbmdlX2NmZyB3aXRoIFJFR0NBQ0hFX01BUExF
LCBhbmQgZXZlcnkgcmVnaXN0ZXIgZXhjZXB0IFpMX1BBR0VfU0VMCj4gaXMgdm9sYXRpbGU6Cj4K
PiBkcml2ZXJzL2RwbGwvemwzMDczeC9jb3JlLmM6emwzMDczeF9pc192b2xhdGlsZV9yZWcoKSB7
Cj4gCS8qIE9ubHkgcGFnZSBzZWxlY3RvciBpcyBub24tdm9sYXRpbGUgKi8KPiAJcmV0dXJuIHJl
ZyAhPSBaTF9QQUdFX1NFTDsKPiB9Cj4KPiByZWdtYXAgYWxzbyBoYW5kbGVzIGEgc2VsZWN0b3Ig
dGhhdCBzaXRzIG9uIGV2ZXJ5IHBhZ2UgKHRoZSBwYWdlX2NoZyBsb2dpYwo+IGluIF9yZWdtYXBf
c2VsZWN0X3BhZ2UoKSksIHdoaWNoIGlzIHRoZSAweEZGIGxheW91dCB1c2VkIGhlcmUuCj4KPiBD
b3VsZCB0aGUgY29tbWl0IG1lc3NhZ2UgYmUgY29ycmVjdGVkPyBBbHRlcm5hdGl2ZWx5LCBjb3Vs
ZCB0aGUgZHJpdmVyIHVzZQo+IGEgcmVnbWFwX3JhbmdlX2NmZyB3aXRoIGEgY2FjaGVkIHNlbGVj
dG9yPyBUaGF0IHdvdWxkIHJlcGxhY2UgdGhlCj4gaGFuZC13cml0dGVuIHNpdGRldi0+cGFnZSBh
bmQgcGFnZV9sb2NrIHRyYWNraW5nLCBhbmQgdGhlIGRlYnVnZnMgZHVtcAo+IHdvdWxkIG5vIGxv
bmdlciBqdXN0IHJlYWQgd2hhdGV2ZXIgcGFnZSB3YXMgc2VsZWN0ZWQgbGFzdC4KCldpdGggYSBj
YWNoZSB0aGUgc2VsZWN0b3IgaXMgbm90IHJlYWQgYmFjay4gVGhlIHYxOCBtZXNzYWdlIGdpdmVz
IHRoZQpyZWFzb246IGEgcmVnbWFwIHBhZ2VkIHJhbmdlIHdpdGggYSBjYWNoZWQgc2VsZWN0b3Ig
d3JpdGVzIHRoZSBjYWNoZQpiZWZvcmUgdGhlIGJ1cywgc28gYSBmYWlsZWQgc2VsZWN0b3Igd3Jp
dGUgd291bGQgbGVhdmUgdGhlIGNhY2hlIG9uIHRoZQpuZXcgcGFnZS4gVGhlIGRyaXZlcidzIGFj
Y2Vzc29ycyBmb3JnZXQgdGhlIGNhY2hlZCBwYWdlIGFmdGVyIGFueSBmYWlsZWQKdHJhbnNmZXIg
aW5zdGVhZC4KCj4gPiArCQkJCSAgICAgIkZhaWxlZCB0byBlbmFibGUgdGhlIGNvcmUgc3VwcGxp
ZXNcbiIpOwo+ID4gKwo+ID4gKwlpZiAoZGV2aWNlX2lzX2NvbXBhdGlibGUoc2l0ZGV2LT5kZXYs
ICJzaXRpbWUsc2l0OTUzMTciKSkgewo+ID4gKwkJbmFtZXMgPSBzaXQ5NTMxN19vdXRfc3VwcGxp
ZXM7Cj4gPiArCQluID0gQVJSQVlfU0laRShzaXQ5NTMxN19vdXRfc3VwcGxpZXMpOwo+ID4gKwl9
Cj4KPiBbU2V2ZXJpdHk6IExvd10KPiBUaGlzIGlzbid0IGEgYnVnLCBidXQgdGhlIHZhcmlhbnQg
aXMgdGFrZW4gZnJvbSB0d28gcGxhY2VzIHRoYXQgYXJlIG5ldmVyCj4gY29tcGFyZWQuIFRoZSBz
dXBwbHkgbGlzdCBoZXJlIGZvbGxvd3MgdGhlIERUIGNvbXBhdGlibGUuIHNpdGRldi0+aW5mbwo+
IChudW1fb3V0cHV0cywgY2xrb3V0X21hcCkgbGF0ZXIgY29tZXMgb25seSBmcm9tIHRoZSBJRCBy
ZWdpc3RlciBpbgo+IHNpdDk1MzF4X2Rldl9wcm9iZSgpOgo+Cj4gCXNpdGRldi0+aW5mbyA9IHNp
dDk1MzF4X21hdGNoX3ZhcmlhbnQodmFyaWFudF9pZCk7Cj4KPiBzaXQ5NTMxeF9vZl9tYXRjaFtd
IGhhcyBubyAuZGF0YSwgc28gbm90aGluZyBsaW5rcyBhIGNvbXBhdGlibGUgdG8gYW4KPiBlbnRy
eSBpbiBzaXQ5NTMxeF9jaGlwX2lkc1tdLgo+Cj4gSWYgdGhlIERUIG5hbWVzIHRoZSB3cm9uZyBw
YXJ0LCBwcm9iZSBzdWNjZWVkcyB3aXRob3V0IGFueSBtZXNzYWdlLiBUaGUKPiBzdXBwbGllcyBy
ZXF1ZXN0ZWQgYXJlIHRob3NlIG9mIHRoZSBEVC1kZWNsYXJlZCBwYXJ0LCBub3QgdGhlIGRldGVj
dGVkCj4gb25lLgo+Cj4gTGF0ZXIgaW4gdGhlIHNlcmllcywgb3V0cHV0IHBpbnMgb3V0c2lkZSB0
aGUgZGV0ZWN0ZWQgY2xrb3V0X21hcCBhcmUKPiB3YXJuZWQgYWJvdXQgYW5kIGlnbm9yZWQuIFNv
IHdoYXQgcmVtYWlucyBpcyB0aGF0IHRoZSBzdXBwbHkgc2V0IGZvbGxvd3MKPiB0aGUgRFQgYW5k
IG5vIG1pc21hdGNoIGlzIHJlcG9ydGVkLgo+Cj4gV291bGQgaXQgYmUgd29ydGggYWRkaW5nIG1h
dGNoIGRhdGEgcGVyIGNvbXBhdGlibGUgYW5kIHByaW50aW5nIGEKPiBkZXZfd2FybigpIHdoZW4g
aXQgZGlzYWdyZWVzIHdpdGggdGhlIHZhcmlhbnQgSUQ/CgpUaGUgdHdvIHNvdXJjZXMgYW5zd2Vy
IGRpZmZlcmVudCBxdWVzdGlvbnMuIFRoZSBjb21wYXRpYmxlIG5hbWVzIHRoZQpzdXBwbGllcywg
d2hpY2ggaGF2ZSB0byBiZSBvbiBiZWZvcmUgdGhlIHBhcnQgY2FuIGJlIHJlYWQgYXQgYWxsOyB0
aGUKdmFyaWFudCBJRCByZWdpc3RlciB0aGVuIHBpY2tzIHRoZSBjaGlwIGRhdGEuIHpsMzA3M3gg
YWxzbyB0YWtlcyB0aGUKY2hpcCBmcm9tIGl0cyBJRCByZWdpc3Rlci4gTm8gY2hhbmdlIGluIHYx
OC4KCj4gPiArCj4gPiArCS8qIEV2ZXJ5IHJhdGUgdGhlIGRyaXZlciBkZXJpdmVzIHN0YXJ0cyBm
cm9tIHRoZSBYTyBmZWVkaW5nIFhJTi4gKi8KPiA+ICsJeHRhbF9jbGsgPSBkZXZtX2Nsa19nZXRf
b3B0aW9uYWxfZW5hYmxlZChzaXRkZXYtPmRldiwgInh0YWwiKTsKPiA+ICsJaWYgKElTX0VSUih4
dGFsX2NsaykpCj4gPiArCQlyZXR1cm4gZGV2X2Vycl9wcm9iZShzaXRkZXYtPmRldiwgUFRSX0VS
Uih4dGFsX2NsayksCj4gPiArCQkJCSAgICAgIkZhaWxlZCB0byBnZXQgeHRhbCBjbG9ja1xuIik7
Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBDYW4gYSBwcm9iZSBkZWZlcnJhbCBoZXJlIHBvd2Vy
LWN5Y2xlIGEgcnVubmluZyBwYXJ0Pwo+Cj4gQnkgdGhpcyBwb2ludCBzaXQ5NTMxeF9zdXBwbGll
c19lbmFibGUoKSBoYXMgZW5hYmxlZCB2ZGQgYW5kIHZkZGluIHdpdGgKPiBkZXZtX3JlZ3VsYXRv
cl9idWxrX2dldF9lbmFibGUoKS4gU3VwcG9zZSB0aGUgWE8gcHJvdmlkZXIgaGFzIG5vdCBwcm9i
ZWQKPiB5ZXQgYW5kIGRldm1fY2xrX2dldF9vcHRpb25hbF9lbmFibGVkKCkgcmV0dXJucyAtRVBS
T0JFX0RFRkVSLiBUaGUgZGV2cmVzCj4gdW53aW5kIHRoZW4gcnVucyByZWd1bGF0b3JfYWN0aW9u
X2Rpc2FibGUoKSBvbiB0aGUgY29yZSByYWlscy4KPgo+IFRoZSBzYW1lIHRoaW5nIGNhbiBoYXBw
ZW4gZWFybGllciwgaW4gdGhlIG91dHB1dCByYWlsIGxvb3Agb2YKPiBzaXQ5NTMxeF9zdXBwbGll
c19lbmFibGUoKSwgd2hpY2ggb25seSB0b2xlcmF0ZXMgLUVOT0RFVjoKPgo+IAkJcmMgPSBkZXZt
X3JlZ3VsYXRvcl9nZXRfZW5hYmxlX29wdGlvbmFsKHNpdGRldi0+ZGV2LCBuYW1lc1tpXSk7Cj4g
CQlpZiAocmMgJiYgcmMgIT0gLUVOT0RFVikKPiAJCQlyZXR1cm4gZGV2X2Vycl9wcm9iZSguLi4p
Owo+Cj4gSWYgYSB2ZGRvTiBvciB2ZGRzIHN1cHBseSBpcyBkZXNjcmliZWQgaW4gRFQgYnV0IGl0
cyBwcm92aWRlciBoYXMgbm90Cj4gcmVnaXN0ZXJlZCB5ZXQsIHRoZSBjYWxsIHJldHVybnMgLUVQ
Uk9CRV9ERUZFUi4gdmRkIGFuZCB2ZGRpbiBhcmUgZGlzYWJsZWQKPiBhZ2FpbiBvbiB1bndpbmQu
Cj4KPiBfcmVndWxhdG9yX2Rpc2FibGUoKSB0dXJucyB0aGUgcmFpbCBvZmYgd2hlbiB0aGlzIGRy
aXZlciBpcyBpdHMgbGFzdCB1c2VyCj4gYW5kIHRoZSByYWlsIGlzIG5vdCBhbHdheXMtb246Cj4K
PiBkcml2ZXJzL3JlZ3VsYXRvci9jb3JlLmM6X3JlZ3VsYXRvcl9kaXNhYmxlKCkgewo+ICAgICAu
Li4KPiAJCWlmIChyZGV2LT51c2VfY291bnQgPT0gMSAmJgo+IAkJICAgIChyZGV2LT5jb25zdHJh
aW50cyAmJiAhcmRldi0+Y29uc3RyYWludHMtPmFsd2F5c19vbikpIHsKPiAgICAgLi4uCj4gfQo+
Cj4gVGhhdCBpbmNsdWRlcyByYWlscyBlbmFibGVkIGJ5IHRoZSBib290bG9hZGVyIHdpdGggcmVn
dWxhdG9yLWJvb3Qtb24sCj4gYmVjYXVzZSBib290X29uIGRvZXMgbm90IHRha2UgYSB1c2VfY291
bnQgcmVmZXJlbmNlLgo+Cj4gRWFjaCBkZWZlcnJhbCB3b3VsZCB0aGVuIGN1dCBwb3dlciB0byB0
aGUgcGFydCwgYW5kIHRoZSBlZnVzZSBvciBwcmUtcHJvYmUKPiBOVk0gYmxvYiBjb25maWd1cmF0
aW9uIHRoYXQgdGhlIHJlc2V0IGhhbmRsaW5nIHRyaWVzIHRvIGtlZXAgd291bGQgYmUgbG9zdC4K
Pgo+IFRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoZSByZXNldCBsaW5lIGlzIHJlcXVlc3RlZCBm
aXJzdCAic28gYSBkZWZlcnJlZAo+IHByb2JlIGRvZXMgbm90IGdhdGUgdGhlIGNsb2NrIG9mIGEg
cnVubmluZyBwYXJ0Ii4gVGhlIHJlZ3VsYXRvcnMgYW5kIHRoZQo+IFhPIGRvbid0IGdldCB0aGUg
c2FtZSBvcmRlcmluZywgYW5kIHRoZSBjb2RlIGF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcwo+IHN0
aWxsIGhhcyB0aGlzIG9yZGVyLgo+Cj4gV291bGQgaXQgd29yayB0byBnZXQgZXZlcnl0aGluZyB0
aGF0IGNhbiBkZWZlciAodGhlIFhPIGNsb2NrIGFuZCBhbGwgdGhlCj4gc3VwcGxpZXMpIGJlZm9y
ZSBlbmFibGluZyBhbnkgb2YgdGhlbT8KClllcywgdGhpcyBjYW1lIHdpdGggdGhlIHYxNyBzdXBw
bHkgY2hhbmdlLiB2MTggZ2V0cyB0aGUgcmVzZXQgbGluZSwgdGhlClhPIGNsb2NrIGFuZCBldmVy
eSBzdXBwbHkgYmVmb3JlIGl0IGVuYWJsZXMgYW55IG9mIHRoZW07CmRldm1fcmVndWxhdG9yX2J1
bGtfZ2V0X2VuYWJsZSgpIGRvZXMgYWxsIGl0cyBnZXRzIGJlZm9yZSBpdHMgZW5hYmxlcy4gQQpk
ZWZlcnJhbCBub3cgbGVhdmVzIGEgcnVubmluZyBwYXJ0IHVudG91Y2hlZC4K
