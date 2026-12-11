Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029314;
	b=VT7zqUgaEDvKvhQrJ1ZvRpGTrIbL8jz9BLpXwVI1pI0WEDNNwkwug5P3ce4FjHIpVhjQ
	 YAuDRtLr7ix8iCNMEAaI2OWx4RVEVluCFqU+pl6ViF+0d8gKqqPW2aDn4T+Ie/cN+0vN6
	 vepH3IsHR4eqmVzKOEjxDm2WP+ZNU1KSTIHqAZgrcbmWU8ZXnaxpe5slpVOtNRpfaOtQ5
	 2mpIm0iAnvI/gQYRmC0d+5bchCu1K7TF0JnaS2fct+J/0QQqBohJpcA+kWtgxNy/gX7Ky
	 GOlWjf/u7hZ1zzmBX7FMx3ow6nkc2uqsQS3OoYYPTwRkv3Y/R209I8mcLGBGJCuGbeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029314;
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
	bh=B8OLIw2nrZHdRA3pyGG7Vrs1JTe8XIe/+8lYtSI1hPg=;
	b=B/fl+BtKYXO7myAfAtJZMyFdkLQx9ArxPIW5zT0XubG5DjyZbpVai9Bpi7N5XoU0h/cp
	 vUXuqpYanGEvlMA+p9R7RIIj8zc/qxwmgjnZ8SZniwqDwLCs52ZIL6IUDq30u27sX87dS
	 1RnC4rZI2Dqiejo3Moj1pSWZg+cE8F2SmzbfJeT7OpariQgh3dsx6vUDbeiV+Uq7ZhITp
	 oKQZ9JFo61qsdeqfyUFJJ87Sd3IMwi6XMLoiDfItT1Ntiu97C9pLmptpTIzfrJy9998SF
	 BcH1YNDgKdtNKv2JZ5mdd13m/SQLO0WcPgU+p+xUisRyLiu6bHMR1XjzS5RZ8H6H2sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=BgCTaMVL;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=TU2SmNDM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E55606A692;
	Fri, 11 Dec 2026 22:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E55606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=BgCTaMVL;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=TU2SmNDM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=B8OLIw2nrZHdRA3pyGG7Vrs1JTe8XIe/+8lYtSI1hPg=;
 b=BgCTaMVL5V+z1aqUcJrce8tGc8gWySDhvWNVYFQU5iz1Sbs20L4tzWoWLyA5bZT9wBFI44x8cbUFfwKFexMhRgdzQl6AWRcnlCSY56MUc/tNRvoItytwodgjZT/pC1qUEYC0fg0WIg5m2CkqFiaSPi6p5+X7J167TIcjkYwfEbbqPEEbxnCmN/0JQx03g5nRjbbffC5lxHaG1GR/lnp+lKr15dG00uGB80n14fv7mqjTtlXGA2mqOQ57Xbi/HP4lSnr82/DbX8mbEnoBQqypVU+zAIEod5L6Jv+qolMBUGvqLjAKnL2Rqh7s+YjjSioWzj9Y3nswSReofeZCXos25w==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022087.outbound.protection.outlook.com [40.93.195.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 45EBEB8006C;
	Fri, 11 Dec 2026 22:48:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywZfTU6jKM1NbrgIbgkUR9m2m98L7xnKz8ipoPWAKfzMeAARHQTNf/XFqHR9PkWFhyRSXNN3Lrhr/vaJEi4qisMnCpDwfPe0MtcO7kVw7eLehN0ou0rOGWHpw2R3CpzXzhhipbyHk06OwjM5KvBnZ2tgqJgtNzwh1Klt1KHDl0OXg7F927PcZaDEy0oyYtOncaklx7t9eRXb1nfCked23CCXYa5C/TWnoDWQleZ046kIazslmfz9LrGNQdidGpwLPe92A/WSMuwGqQj2rpxbpp3I4IM2jlJ2HNLV97YqXVR9rqzBM8reBQE5hO9J0XBDvOiftOvekdBJZ3tN44ceGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B8OLIw2nrZHdRA3pyGG7Vrs1JTe8XIe/+8lYtSI1hPg=;
 b=v94KBUZ6K8BkTA7i3GMhiCxYFvL7tkbKDHJP6H9bCVZmTWP12RTcQIGzn0mv+4puZU4YSflgoNCdzvWQk7/ItcWmE9fQiOIeCF1GtLBqRQeFvwITR4/khZe+KC2BINJJgivHZbnPHQuaE3D+8zAEO7fiPTlIPhnhUGpF6nMCXANbyuoRc3ZEeHFOr5aJrbozTBt4nswV06/cVF7eUsE13DBKP+rpVUmhLQcG1J09+UFfBr39VMXMLROlmPxUeAb6eZnOX/kVXf/mEirl0+ZJcWxZ41rnNOvHuZmNPmu6M4vvL89Euw5/5xGiWnrlS52FaC+SEW/0NvPeeWcvtClUFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B8OLIw2nrZHdRA3pyGG7Vrs1JTe8XIe/+8lYtSI1hPg=;
 b=TU2SmNDMWV/XKy3l+Pql/wbwOVxEt2iZVpU/XszbOnPVeN+VsbbX/U0b7OqHjcNbUDCIzr2vWVerFLPBS0PBuPVkyo1Q7seHMuQ72TZNxyZbl55tNBVFLDPxxmU0Pq7OkjST9+z+g46FHoUkbBUhezQcdPK2IsvD2AS+CobGQBvlXzvHervFCpuBepg0gtyV/kaJEIfo39/b8Gv3tkgyR5zRP+sEH52cSW2zSGPk+OkL1WxHDIFQ7GcStkeXbxMee0lvGBHePBT8NdkHaoJWmth9rQzZVHTan1luZ50pTu1EPj63XbTZz/vdl40IYIStBVOQTnLeUqrORnU77O4LpQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:30 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:30 +0000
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
Subject: Re: [PATCH net-next v17 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v17 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdge75brdbhxb4Ck+TMkoSTxoKHLdKeY+AgA4GBQA=
Date: Fri, 11 Dec 2026 22:48:30 +0000
Message-ID: <20261211224825.7538-8-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-11-arouhi@sitime.com>
 <179625835133.3146.1308915527518454647@kernel.org>
In-Reply-To: <179625835133.3146.1308915527518454647@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 70360da2-fcff-4990-927b-08df57d8e0bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261022113327099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|4143699003|10067099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 HrFVi8qiurCZ/FbKKyHQq2YslqM4P1PvG5Jaeqv2OIoynA6NtpyFtQ4P5kAHh+HukU381wpgVPAY6JFWa3LKBMhSmYncyNEm15ZfC33LRUxWoAMwWipYUgK/TErsXkmAL1eLhpwdui/PMJVqJar2UMnUP0QKVXvlSWHAgqwcJyZ39cw0cfuUj8LkzoRVnEJYKZu1/hHa26/bbOtHaEt09k9PuuHJB8ZonxK0i2asTvOqruH+Ed6ZpDXDLjQ/cSkYeHfDzpc3MlmpkozHfxNnOFR6dsqhiU1YZX3aUXnEZnmXcEOXBbR4jrdPorKbSNtIe1QPKcWbu/hiTj0AXiMa2X9cTsKg2Yf4XCc5qEYUvDpjumQwSQbAE7BvxGwSWrUHVP1Bgh3v0Asjo1iudqKXvxYhwFL+bKzx0/L34tBtGT8I/0jOnS2ydJlVjNLcppm/nMXAKocSbdp01TrvEE6JuPXuuI4KoSWcmyfDBqROi1LyLbSOpU3+4JclyKtoUafWhQYoCh0NXoMgt2z8UCLgtYfZrqxEtTgwxJL8tTCq81Qi95CXj9BHX3kJorCwIcuTas/ye0SkiKABzs9OVJQZPQUSgu7Rvs/EqAFgIeHBpx3pFWlPaoHBjmqBJxHtKZOZ7SVvEW84Wf2OCwx0qoOt5Ub2kFmMEbh1gSzv+orhqtURIsUjOjQWtXlPWJA8jz+hVYQUtOpBuoPM/Nlq59z3DrjI9MwTnS5FnRCpeIbVVd8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261022113327099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UWM4TS8yM0dzSlk4bUc0UUJnU2NxZ2dnQkFKVE9lVGt6Q0d6M3RsMGthM2dU?=
 =?utf-8?B?TE05MHBBWVJZMjlBUEdjTnhVNEVyems2S0xPOGxUSksxRHVncmlYTHRqOVlN?=
 =?utf-8?B?R0FkV2VVdXVVUGgzVjA0djlVbXdnQlJkaGF1aEdTMzk5NElsZFExUEJuZ1lZ?=
 =?utf-8?B?bVYxbm85aVRSc1FRZ2NVTlpEdW5XQkNTZDBKZTJvbDl6bXFXNVc2dXhtdlJY?=
 =?utf-8?B?WTMweUxUa0R6VTFuc3lOZ0U0clNEZmk3Uk1FbWlRSjBZQkI4a0NMNThMaGpG?=
 =?utf-8?B?OXE3c1hid3ZwS21oR2VVQnd2b21TZ2pqMW5HWHQ1U05QN2JISC94Z3RDVkdv?=
 =?utf-8?B?eHJjdDZUbjFDWXRuZnJqaUh6c3JLYlNjQTJyQm96Y2oyYXBKYlUxK1BZK2Vm?=
 =?utf-8?B?NmlRK1dvOWFjcXFnbFpGdGd6SVRiM2lsR3VPWkRaNXdkRXBrdkZNaG5QSTlH?=
 =?utf-8?B?VWIzNEFhVEoxbFlaRkl4Z1c5eUY1d0hEZm9jK3FKalRra1h3OFhTS0x2S2JH?=
 =?utf-8?B?ZnJKbG9DaFV3dE12Z240c09KbDRNMFFIRE8rcWprUHZCQWpFRlR0NTFRUjJy?=
 =?utf-8?B?aHVJVWk2VFB4TnBqUVVtWklCTmkzQTQ5cVpyRHdBL3dFVnlFR3AxNEhYWU1r?=
 =?utf-8?B?dVlJZHdEOWhNZVArMHFwRGxQMGNEZWphSS9zRGkxbnB4cCtkTkZWL2VrSkc4?=
 =?utf-8?B?bXBpdmxUNkpVMjdHMzlBbU4walpGZVB5dFEySUpWcG51ZlZwUlpHeUhEZFI2?=
 =?utf-8?B?L3lndjU0dmt4OG1ZZWFmekZnODNLTWl2VmlUT2ErRWExRXVsL0swUDluemdJ?=
 =?utf-8?B?c0hNdDMwTDBzeTRROVA3dEJKdFQwWE9xSlZOaUVMc3k0S2ovamFqRlNZYjly?=
 =?utf-8?B?WVN3dkIrMjExdElyZWk4WE9ndmdQaG1JWENXTnBndTJoS0pQSDM4ZGRlbXla?=
 =?utf-8?B?MndxakZvZTVTY0l3N1Y4QXZqNG1FZVdPMFhOOGY2WmluTlozOXVkeTdlWFlz?=
 =?utf-8?B?SWVUa3ZZYVlod3ljSHdTYlRtanNpSmlCdHJtQklWaGZsYkFjTzRuZmtFUW44?=
 =?utf-8?B?dUU2TmR0RmdXSFU4RXpQT3Bjc3dMN29EL28rNFI5RzdDVWdwVWQxeEZKeUJ5?=
 =?utf-8?B?bjRDN1NVM1hNTWFZNUgyQ2RmSUFobktGbm45MFkzb1FOeGJLdk1NcXhiM2ZK?=
 =?utf-8?B?Wkt6b1BUdHFWeHpNZHd6a3huY0gyWDlhMW1EcW9hS2JEN3BkKzg1UHJ2TWho?=
 =?utf-8?B?NkZEVW1DQ29ic2FXaEVFZUYzejZadVJLQm5oNkZsN0pDSnF2OU0waTNrUkV4?=
 =?utf-8?B?SG01NW1TYWphZkdsd0FUV0lWYjhBN2hpRGhGYU0xdW95bHBocGV4bm1CKzYx?=
 =?utf-8?B?NFUyR0RuMXlrWjJobkVVVktMZG1jRy83b3NnbGNLSVAxQWpFaSswSlRyN0tq?=
 =?utf-8?B?OURVM0VLajIzaWgzZWcrY3ljS3hnc3BGd1JpOUd1cGh6UUdVMUl3U2JoeHl1?=
 =?utf-8?B?OWgrY3JTTEdWRjJ2TTJxbFRSZHNaWUp6OUNzUC8rRUl3QnlnN081aTY1MDJl?=
 =?utf-8?B?M011Rk5GWUlzNld4RndJSHE0ME5zSFZiVS92dXd0T1FGYmc1STZ2L0R4Z0Mx?=
 =?utf-8?B?RHFXcTlwSnNubTNOSm9CQW5CTDlKQ1FhemcyWWlUODJ0Y0RoazFTbnlpRldI?=
 =?utf-8?B?WmhzVWVXWFZLeWxRUFA3Q1AwM2Fjc0ZTMVhSei9QQm1UYWFud0dDYktmaEZy?=
 =?utf-8?B?VFBndDM4Z3c0ZEVTWmNKMDI0dUVnRUpQV3BkZ0hWYkdFZitVSWJ6ZVp0Q2RV?=
 =?utf-8?B?NnZPczIrMzF6K3YwMmdUY3BmWW4weGk0dkl4Y3puam5NVjJYNnRqL1NBQTBi?=
 =?utf-8?B?eEFtbTZEYW10OFE3T3lPUVltQzZWN0UvNzZ1akRPbGRnakhFZGdxSmV2aUQy?=
 =?utf-8?B?OWFWdWNDZnpEU2V0RTFneWYxK21DaDV4NGNGeU1tSUtlSWNUaThEWVo4OE9x?=
 =?utf-8?B?VXJtdmR5UzRiU3FuKzJSWld4OWhjSW1Wb1NRa3U4L3BhdjkwREN2Q3FOT25l?=
 =?utf-8?B?Y2lna2FWczBwT0s3VW9FMTdUZVVHQndXby8vWVdudVJrVHYvTzZwcGJEeHBn?=
 =?utf-8?B?eXJwMFh4dWY5dkp4RUZObys1THVQQlZYKzdHN2tZNGw3WVo5ZmMzbzREMFNn?=
 =?utf-8?B?NmpJTWxnSFE5TlJDUDlsZ1FqZFhVYjBLWTlRSlc1YlNqeFRyTStNc0pTUXRF?=
 =?utf-8?B?czZFM282SjNNaUJpUHMrOTlLUGFacGgxczltdTBIZWd1L3lyVUc5QjlDSEN0?=
 =?utf-8?Q?fJHWYEFrxTVwYQcrVr?=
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
	TXgq3KSeofgwTWSIVAU9n4tCcnydvviC7RrdplgkIRksb9bvs8EmtElCK9gJlIpmLnWJM8bhEhcl0eex774QUEs09WfGafz86KthduXnLjgFT3TPCKTnY61Yyl3PmxpYLitBImR6zwbUkU5Tiz3ZJ8059XCyQBitctfZh8cpYYAStIHEmfqdkIcS6QkbFkaoAeiVo9n3cMKVRuZrL0GJuLdiC9/1BDvRQzN1MZCD4aTla6OYfTq6mu7AFXBthMdyYOT0kx2lxLmE93vu8qN5EJhdtoAdiRq8KxYfetKdKD8O484vNqpC294x/1SAfPcHjyewqySxcNJ4EBQDXUZ7Uw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70360da2-fcff-4990-927b-08df57d8e0bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:30.4514
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fzDm/v1QFit+/UUp/P1UcO/heyKhwwv4kzFDqQq0mzIRRWO43Z316ap0DjYpsqoGljRULsbxxADuOUk3wFGDMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029313-YKpoetp28iZ3
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797029313;YKpoetp28iZ3;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOToxMSArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwlrZWVwID0gb3V0LT5oaXpfbWFzayAmIH5vdXQtPmhpel9z
dGF0ZTsKPiA+ICAJKm11dGVkID0gcGFkX3AgJiYgcGFkX247Cj4gPiAtCSpwYXJ0ID0gcGFkX3Ag
IT0gcGFkX247Cj4gPiArCSpwYXJ0ID0gcGFkX3AgIT0gcGFkX24gJiYKPiA+ICsJCSEoa2VlcCAm
IEJJVChwYWRfcCA/IFNJVDk1MzFYX0hJWl9DTU9TX1AgOgo+ID4gKwkJCQkgICAgIFNJVDk1MzFY
X0hJWl9DTU9TX04pKTsKPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiBhIENNT1Mgb3V0cHV0
IHRoYXQgdXNlcyBvbmx5IG9uZSBwYWQgYmUgcmVwb3J0ZWQgQ09OTkVDVEVEIHdoaWxlIHRoYXQK
PiBwYWQgaXMgdHJpLXN0YXRlZD8KPgo+IHNpdDk1MzF4X291dHB1dF9tb2RlX2ZldGNoKCkgbWVy
Z2VzIHRoZSB0d28gcGFkIGVuYWJsZXMgaW50byBvbmUgYm9vbDoKPgo+ICAgICBzaXRkZXYtPm91
dFtvdXRfaWR4XS5jbW9zID0gISEodmFsICYgKFNJVDk1MzFYX09VVF9DTU9TX0VOUCB8Cj4gICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgU0lUOTUzMVhfT1VUX0NNT1Nf
RU5OKSk7Cj4KPiByZWdzLmggZG9jdW1lbnRzIGEgc2luZ2xlLXBhZCBDTU9TIG1vZGUgKCJFaXRo
ZXIgc2V0OiBzaW5nbGUtZW5kZWQgKG9uZQo+IHBhZCwgb3IgYm90aCBhcyBDTU9TKSIpLiBIZXJl
LCBtdXRlZCBuZWVkcyBib3RoIHBhZHMgZm9yY2VkLiBTbyBhbiBvdXRwdXQKPiB3aXRoIEVOUD0x
IGFuZCBFTk49MCB3aG9zZSBPdXRQIHBhaXIgaXMgZm9yY2VkIChNQVNLPTEsIFNUQVRFPTApIGdl
dHMKPiBtdXRlZD1mYWxzZS4KPgo+IHNpdDk1MzF4X291dF9zdGF0ZV9mZXRjaCgpIHRoZW4gc2Vl
cyB0aGUgb3V0cHV0IGFzIG5vdCBtdXRlZCBhbmQgcmVjb3Jkcwo+IHRoZSBPdXRQIE1BU0sgYml0
IGluIGhpel9tYXNrIGFzIGEgY29uZmlndXJhdGlvbiBmb3JjZS4ga2VlcCB0aGVuIGNvdmVycwo+
IE91dFAsIHNvIHBhcnQgaXMgZmFsc2UgdG9vLgo+Cj4gQXMgYSByZXN1bHQsIGEgQ09OTkVDVEVE
IHJlcXVlc3QgdGFrZXMgdGhlIGVhcmx5IHJldHVybiBpbgo+IHNpdDk1MzF4X2RwbGxfb3V0cHV0
X3Bpbl9zdGF0ZV9vbl9kcGxsX3NldCgpOgo+Cj4gICAgIGlmICghc2l0OTUzMXhfb3V0cHV0X3N0
YXRlX3JlZnJlc2goc2l0ZGV2LCBkcGluLT5pZCkgJiYKPiAgICAgICAgIHNpdGRldi0+b3V0W2Rw
aW4tPmlkXS5lbmFibGVkID09IGVuYWJsZSAmJgo+ICAgICAgICAgIXNpdGRldi0+b3V0W2RwaW4t
PmlkXS5wYXJ0X211dGVkKSB7Cj4KPiBBIERJU0NPTk5FQ1RFRC0+Q09OTkVDVEVEIGN5Y2xlIGRv
ZXMgbm90IGhlbHAgZWl0aGVyLiBPbiB1bm11dGUsCj4gc2l0OTUzMXhfb3V0cHV0X2hpel93cml0
ZSgpIHdyaXRlcyB0aGUgcmVjb3JkZWQgZm9yY2UgYmFjayBvbnRvIE91dFAuIElzCj4gdGhlcmUg
YW55IHdheSB0byBtYWtlIHN1Y2ggYW4gb3V0cHV0IGRyaXZlIHRocm91Z2ggdGhlIERQTEwgQVBJ
Pwo+Cj4gQW4gZXh0ZXJuYWwgdG9vbCB0aGF0IHRyaS1zdGF0ZXMgb25seSB0aGUgdXNlZCBwYWQg
Y2FuIGxlYXZlIHRoZSBvdXRwdXQgaW4KPiB0aGlzIHN0YXRlLiBTbyBjYW4gdGhpcyBkcml2ZXIn
cyBvd24gbXV0ZTogaWYgdGhlIENNT1NfTiB3cml0ZSBmYWlscywgdGhlCj4gdW5kbyBvZiBDTU9T
X1AgYWxzbyBmYWlscyAoIkhpLVogb3ZlcnJpZGUgbGVmdCBwYXJ0IGFwcGxpZWQiKSwgYW5kIHRo
ZQo+IGRyaXZlciBpcyB0aGVuIHJlYm91bmQuCj4KPiBDb3VsZCBFTlAgYW5kIEVOTiBiZSB0cmFj
a2VkIHNlcGFyYXRlbHksIHNvIHRoYXQgbXV0ZWQgaXMgZGVjaWRlZCBmcm9tIHRoZQo+IHBhZHMg
dGhhdCBhcmUgYWN0dWFsbHkgZW5hYmxlZD8KPgo+IHNpdDk1MzF4X291dHB1dF9tb2RlX2ZldGNo
KCkgYW5kIHNpdDk1MzF4X291dHB1dF9mb3JjZWRfaGl6KCkgbG9vayB0aGUgc2FtZQo+IGF0IHRo
ZSBlbmQgb2YgdGhlIHNlcmllcywgaW4gImRwbGw6IHNpdDk1MzF4OiBtb2RlbCB0aGUgaW50ZXIt
UExMIHN5bmMgbGluZQo+IGFzIGEgcGFpciBvZiBwaW5zIi4KClllcywgdGhlIHNhbWUgYXMgdGhl
IGZpbmRpbmcgb24gcGF0Y2ggMDYuIEluIHYxOCBAY21vcyBrZWVwcyBib3RoIHBhZAplbmFibGVz
LCBhbmQgYSBzaW5nbGUtcGFkIG91dHB1dCBpcyBqdWRnZWQgb24gaXRzIGxpdmUgcGFkIG9ubHku
Cgo+ID4gLQkJaWYgKHJjKQo+ID4gKwkJLyogQSBtdXRlZCBvdXRwdXQga2VlcHMgdGhlIEhpLVog
cmVjb3JkIHRha2VuIGJlZm9yZSB0aGUgbXV0ZSAqLwo+ID4gKwkJaWYgKHJjIHx8ICghZW5hYmxl
ZCAmJiAhb3V0LT5lbmFibGVkKSkgewo+ID4gKwkJCW91dC0+aGl6X21hc2sgPSBoaXpfbWFzazsK
PiA+ICsJCQlvdXQtPmhpel9zdGF0ZSA9IGhpel9zdGF0ZTsKPiA+ICsJCX0KPgo+IFtTZXZlcml0
eTogTWVkaXVtXQo+IFNob3VsZCB0aGlzIGNvbmRpdGlvbiBhbHNvIGNoZWNrIG91dC0+c3RhdGVf
c3RhbGU/IGVuYWJsZWQgaXMgdGhlIHZhbHVlCj4gY2FjaGVkIGJlZm9yZSBzdXNwZW5kLCBhbmQg
aXQgY2FuIGJlIHN0YWxlLgo+Cj4gc2l0OTUzMXhfb3V0cHV0X2Rpc2FibGUoKSBjYW4gd3JpdGUg
dGhlIEhpLVogcGFpcnMgYW5kIHRoZW4gZmFpbCB0aGUKPiByZWFkYmFjay4gSW4gdGhhdCBjYXNl
IGl0IG9ubHkgc2V0cyBzdGF0ZV9zdGFsZSwgYW5kIGVuYWJsZWQgc3RheXMgdHJ1ZToKPgo+ICAg
ICB9IGVsc2Ugewo+ICAgICAgICAgc2l0ZGV2LT5vdXRbaW5kZXhdLnN0YXRlX3N0YWxlID0gdHJ1
ZTsKPgo+IFRoZSBlcnJvciBwYXRoJ3MgX19kcGxsX3Bpbl9jaGFuZ2VfbnRmKCkgY2FuIGZhaWwg
YXMgd2VsbCwgb3IgdGhlIHBvbGwgbWF5Cj4gbm90IGhhdmUgcmVmcmVzaGVkIHRoZSBjYWNoZSB5
ZXQuIHNpdDk1MzF4X3N1c3BlbmQoKSB0aGVuIGNhbmNlbHMgdGhlIHBvbGwKPiB3aXRoIGt0aHJl
YWRfY2FuY2VsX2RlbGF5ZWRfd29ya19zeW5jKCksIHNvIHRoZSBjYWNoZSBpcyBzdGlsbCBzdGFs
ZSBhdAo+IHN1c3BlbmQuCj4KPiBPbiByZXN1bWUsIGVuYWJsZWQgaXMgdGhlIHN0YWxlIHRydWUs
IHNvIHRoaXMgY29uZGl0aW9uIGlzIGZhbHNlLgo+IHNpdDk1MzF4X291dF9zdGF0ZV9mZXRjaCgp
IGhhcyBhbHJlYWR5IGNsZWFyZWQgaGl6X21hc2sgYW5kIGhpel9zdGF0ZS4gSXQKPiBmaW5kcyB0
aGUgb3V0cHV0IG11dGVkIGFuZCBza2lwcyB0aGUgTUFTSyBiaXQgb2YgZXZlcnkgcGFpciB3aXRo
IFNUQVRFCj4gY2xlYXI6Cj4KPiAgICAgaWYgKHN0YXRlX3ZhbCAmIEJJVChwW2ldLmJpdCkpCj4g
ICAgICAgICBvdXQtPmhpel9zdGF0ZSB8PSBCSVQoaSk7Cj4gICAgIGVsc2UgaWYgKG11dGVkKQo+
ICAgICAgICAgY29udGludWU7Cj4KPiBUaGF0IGRyb3BzIHRoZSBwcmUtbXV0ZSByZWNvcmQsIGlu
Y2x1ZGluZyB0aGUgYml0IGZvciBhIHBhZCB0aGUKPiBjb25maWd1cmF0aW9uIGZvcmNlZCwgc3Vj
aCBhcyBvbmUgT3V0TiBwYWQgb2YgYSB0d28tcGFkIENNT1Mgb3V0cHV0LiBXb3VsZAo+IHRoZSBu
ZXh0IHVubXV0ZSB0aHJvdWdoIHNpdDk1MzF4X291dHB1dF9oaXpfd3JpdGUoKSB0aGVuIHJlbGVh
c2UgYW5kIGRyaXZlCj4gdGhhdCBwYWQ/Cj4KPiBJZiBfX2RwbGxfcGluX2NoYW5nZV9udGYoKSBz
dWNjZWVkcywgdGhlIHN0YXRlX29uX2RwbGxfZ2V0IGNhbGxiYWNrCj4gcmVmcmVzaGVzIHRoZSBz
dGFsZSBzdGF0ZSB3aGlsZSB0aGUgbWVzc2FnZSBpcyBidWlsdC4gU28gdGhlIHdpbmRvdyBpcwo+
IGxpbWl0ZWQgdG8gdGhlIGZhaWxlZCBvciBub3QgeWV0IHJldHJpZWQgbm90aWZpY2F0aW9uIHBh
dGguCj4KPiBUaGUgZmluYWwgdmVyc2lvbiBvZiBzaXQ5NTMxeF9yZXN1bWUoKSBpbiB0aGUgc2Vy
aWVzIHNlZW1zIHRvIGtlZXAgdGhpcy4gSXQKPiBjb21wdXRlcyBvdXRzX3VucmVhZCBmcm9tIHN0
YXRlX3N0YWxlIGJ1dCBzdGlsbCB1c2VzCj4gIiEob3V0c193YXMgJiBCSVQoaSkpICYmICFvdXQt
PmVuYWJsZWQiIGFzIHRoZSByZXN0b3JlIGNvbmRpdGlvbi4KClllcy4gSW4gdjE4IHJlc3VtZSBr
ZWVwcyB0aGUgc2F2ZWQgcmVjb3JkIG9mIGFuIG91dHB1dCBmb3VuZCBtdXRlZCBub3QKb25seSB3
aGVuIGl0IHdhcyBub3QgZHJpdmVuIGJlZm9yZSB0aGUgc3VzcGVuZCwgYnV0IGFsc28gd2hlbiBp
dHMgc3RhdGUKYmVmb3JlIHRoZSBzdXNwZW5kIHdhcyBub3QgY29uZmlybWVkLCBhbmQgd2hlbiB0
aGUgZmV0Y2ggZmFpbHMuCgo+ID4gKwkvKiBBbiBvdXRwdXQgaXMgcm91dGVkIGV4cGxpY2l0bHks
IG5vdCBhIHNlbGVjdGlvbiBjYW5kaWRhdGUgKi8KPiA+ICsJaWYgKCFlbmFibGUgJiYgc3RhdGUg
IT0gRFBMTF9QSU5fU1RBVEVfRElTQ09OTkVDVEVEKQo+ID4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4K
PiBbU2V2ZXJpdHk6IExvd10KPiBUaGlzIGlzbid0IGEgZnVuY3Rpb25hbCBwcm9ibGVtLCBidXQg
Y291bGQgdGhpcyByZWZ1c2FsIHNldCBhbiBleHRhY2sKPiBtZXNzYWdlPyBUaGUgRFBMTCBuZXRs
aW5rIHBvbGljeSBwYXNzZXMgU0VMRUNUQUJMRSB0aHJvdWdoIHRvIHRoZSBkcml2ZXIsCj4gYW5k
IHVzZXJzcGFjZSBnZXRzIGEgYmFyZSAtRUlOVkFMIGhlcmUuCj4KPiBUaGUgSU5UU1lOQyBzb3Vy
Y2UgcGluIGNhbGxiYWNrLCBhZGRlZCBsYXRlciBpbiB0aGUgc2VyaWVzIGluICJkcGxsOgo+IHNp
dDk1MzF4OiBtb2RlbCB0aGUgaW50ZXItUExMIHN5bmMgbGluZSBhcyBhIHBhaXIgb2YgcGlucyIs
IGV4cGxhaW5zIHRoZQo+IHNhbWUgcmVmdXNhbDoKPgo+ICAgICBOTF9TRVRfRVJSX01TRyhleHRh
Y2ssCj4gICAgICAgICAgICAgICAgICAgICJBIFBMTCBkcml2ZXMgSU5UU1lOQyBvciBub3Q7IHVz
ZSBjb25uZWN0ZWQgb3IgZGlzY29ubmVjdGVkIik7Cj4KPiBUaGUgaW5wdXQgcGlucyBhbHNvIGV4
cGxhaW4gd2h5IHRoZXkgcmVmdXNlIENPTk5FQ1RFRCAoIkRldmljZSBzZWxlY3RzIGl0cwo+IHJl
ZmVyZW5jZSBieSBwcmlvcml0eTsgdXNlIHNlbGVjdGFibGUiKS4KClllcy4gSW4gdjE4IHRoZSBy
ZWZ1c2FsIHNldHMgIkFuIG91dHB1dCBpcyBkcml2ZW4gb3Igbm90OyB1c2UgY29ubmVjdGVkCm9y
IGRpc2Nvbm5lY3RlZCIuCg==
