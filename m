Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796343286;
	b=GwMVWRtTzBOtvvdWsGRSj8JKrWTA49E4pSfLHRvRxZeR8ITwHpKAriHTBQYaKe+3tU+4
	 aIDa41hTBorV5WCiCammoHbCkChreubstImnzDBkGFFh1B1/7EpNDybwd+njhHpUs5GsJ
	 qrsxqatPoNilpwELfYZ3IK6gFlSz6nrya6KJ/pjEeACpUP+0IlOqTZNGa7Lfu5ZIJfuna
	 UJT+iYvzLMeX7/iQ7jQXk91Gu8yIkWruU7t9QufA57JUXsaVGrdW7SWhRvp0vpwhajJq0
	 v0TMrhB64cjTV23HlcVt9E5gWfANe/GRlupj9WrmMxKz+wfkZtzwb9hj4wggattWhZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tBpodPCYcY8shulSzHVP+g+YF6yKBqUoYy2psAmEfdQ=;
	b=3Z3uAv93iD6sdLPa0hqL7aGlYF+dsQqe3xwmY9lsWZ02bKZZ3l0OLHKlXOP8uEEqVhK8
	 a5bKuZBYDReLYQPhw4dq4y2MeAM95WEg+Z0cqkx+Z1Ph4litNnWDqLXdcSoZGZ4o1zq9/
	 0r/2ilVniGeSz+TIOjjO/uYFIbw+oV00a6ayQxpxWA5GkUR2DT+mTUprPy6kcO5g3r6cq
	 NJvH/jVZ13OkwnCFw31zT4UB8VnKVf5virpbaSHi8ec2YwDW+UAr34dXf6i9bDAZVLprq
	 WlF02gF67fXvbkZ7Xmtj+ayHSr37lTcx6JqPqxIOT9UkXZsBT+w8XwFP/1lwXi0IKfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=i4CNOmzN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.88
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022088.outbound.protection.outlook.com [40.93.195.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79144606A322;
	Fri,  4 Dec 2026 00:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79144606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=i4CNOmzN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rrPYfIM8YlVBfy9BOL9zBqQeW67QzdULpsDRMlM5MGfGikvJSKsEirvWvvb1d53LGIyUfH0X7FWMMJa6XI/1t/TixiBWhu2tVSaKrKx7CgW2OZYkNmdx9oRwrhVqGYV/p8fSrmBJ7aUhS69m1UpTgqarMga3oSb2dFldzOM20qqZtjomAizr6kKahDezp3P+xvUpH/jrsxlBnNsvOPGJ4l91IZWhDQNDyBd38y3UyA1qGYgOM8eXdw3VISSBtqKpMbBONhgTivEPBaHJYJjQM3F6SXPACHznrvHY8HVScOWgL2Frb9gdquQrA8K5A59ncMzOliEogfJZcrJtpEiiqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tBpodPCYcY8shulSzHVP+g+YF6yKBqUoYy2psAmEfdQ=;
 b=dszeKsqhMBytz0VFzEX2m5+NGEAXsLXh5IktKYtF6qBPBVWGRyPN7+mqL6Sh82SNjVvGTT8R81ImBiiprqkh82S58fUn3MOsoEhBao37SQceIXLHouw+NKEIbzZxkN+Iy91DC7GxzB+qGxmgCE3Slh4+qDURY+4pd51IXoiu/1nCr3slUgUAhsWQw+i5Q277QtXH5TLb4G0c1EolWYFYPgVgccPUbFt95UROQT4Ctm0kqX+OSGBB90cts4AWNw3VALFg7GXFg75feZPYBc1H0Tnqc1fiBQDoysEpTKkmEDxNZW443RZb1TE7MuAAn+2CPU59ayZMSgfUC/fZr63KtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tBpodPCYcY8shulSzHVP+g+YF6yKBqUoYy2psAmEfdQ=;
 b=i4CNOmzN0KLZlsKw45ISENC5Vj+AMoQmVgehoPaA4QaB2hJ8sMSHexpBKy40Lm8jwXRE5iwJFuZxnKoVftE4XslMSnmdi5aCPfku+EUtqfUo6mQUu2rf86g6+aj5gA9BLBdlu32BFqNzdE8Y5g21K2aJPp83hJSgHu1CV2+Ae+w=
Received: from LV5PR21MB4874.namprd21.prod.outlook.com (2603:10b6:408:303::17)
 by LV8PR21MB4336.namprd21.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 00:14:39 +0000
Received: from LV5PR21MB4874.namprd21.prod.outlook.com
 ([fe80::8210:5934:4541:474]) by LV5PR21MB4874.namprd21.prod.outlook.com
 ([fe80::8210:5934:4541:474%6]) with mapi id 15.21.0709.003; Fri, 4 Dec 2026
 00:14:39 +0000
From: Dexuan Cui <DECUI@microsoft.com>
To: Borislav Petkov <bp@alien8.de>
CC: "tony.luck@intel.com" <tony.luck@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Kameron Carr
	<kameroncarr@microsoft.com>, Naman Jain <namjain@linux.microsoft.com>, Yazen
 Ghannam <yazen.ghannam@amd.com>, Naman Jain <namjain@microsoft.com>
Subject: RE: [EXTERNAL] Re: [PATCH v2] x86/mce: Report unavailable MCE support
 at informational level
Thread-Topic: [EXTERNAL] Re: [PATCH v2] x86/mce: Report unavailable MCE
 support at informational level
Thread-Index: AQHde7ojhVs88LyMTkqGwV16uOEdebdMCtuw
Date: Fri, 4 Dec 2026 00:14:38 +0000
Message-ID:
 <LV5PR21MB4874944AD14F3ACFE673BADABF4A2@LV5PR21MB4874.namprd21.prod.outlook.com>
References: <20261119185811.565606-1-decui@microsoft.com>
 <20261124021820.GDawTz7EeTyDB6SB8G@fat_crate.local>
In-Reply-To: <20261124021820.GDawTz7EeTyDB6SB8G@fat_crate.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=04e25a38-f4ae-4c91-b6ad-52f401a2b0a2;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-03T23:51:03Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: LV5PR21MB4874:EE_|LV8PR21MB4336:EE_
x-ms-publictraffictype: Email
client-request-id: 2f3d2764-3dc1-473c-ad63-7a826969a530
request-id: db95eb49-5684-44bd-8e2a-08df519b962b
x-ms-office365-filtering-correlation-id: db95eb49-5684-44bd-8e2a-08df519b962b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|1800799024|10070799003|23010399003|38070700021|261009223027099003|6133799003|10067099003|18002099003|22082099003|261021121427099003|3023799007|261028144727099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|11063799006|7146999003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 zB4W+05dc475yeMEEsdlHm01CDzPBxnJygnFpPWI2mDpeoAXMUKMxAqx/kvHS+uCxMRjVJxs9i3xOgdqLUScBMpdsVdlmUM+kNzaexn08edMSShV+7jB7PGcu1BV+i+MItT/la25oNsPpKDdatWzoWdBdgfHkqUxCGKTNZeFPgsjij7+DeJlyEt6OVE16OMsVE2eqe6l1e3pfU7hYvjMRFzPWbHXSbEUD4sAFIzqTemtDROG2glwNkp7oZhTiUNR+pxA5LPOUdz03KqoWCjxVj7/+MmdnxdwYZYmGCW1tg6MxyrdgANiiWYxKuynhsgIZ8ObZVk0XNdYhBCXwoJ5S4i7dHEj9pt5FI+UYnnAvC+uOKM8d6SfKqm+oudL3wrxkeZC0iNn5rg8CW6Thhc3Wl4PPhyNhFa87t9ecHBa3DNDMVFATaZu4gHc57Ew0nbnvg51dcoZYgId/a3JC5m+CY8kgCG9imIz21KfzMx7iBKAYt/XKltSWsGWbBmr1OGxKYJmJAnLkjeeSz4U40RQTpsqeRcT+bwAdAn+Zr6BD8SfCxgUKE6ZM406VaphDwR5QZjbnx4vRhUmlt2bSD4uDuUVIr6ycFUgz8c8BAuwv1velfbFy3sVrY7Kffw/BN+gWEnJyVPBKufsrxyOuLmJjnxv6ymFInTSj3Q+zqXkTXxFKVsKqSEPN3Jp8aPZs+rLAa3kK/OHVZIUJWLdv00Ci2CVKYj53jZ7CVD7kIAX8sI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(10070799003)(23010399003)(38070700021)(261009223027099003)(6133799003)(10067099003)(18002099003)(22082099003)(261021121427099003)(3023799007)(261028144727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(11063799006)(7146999003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Jh+BtRLkqdA1cp4QboB49FlLfl8nUKREypi31UBPtJ+2rzCfksWQS5xLi+mE?=
 =?us-ascii?Q?WKKEyn0gk5VKeTb+f08s8WY+0RyIK2Za27EZZ1OwRMlcLLC9cRRBguPNWaiq?=
 =?us-ascii?Q?stLgZsydM9C0Gq8GiJRTPIBZSyLWZL4BDcyx+u8N0xpoFde5zObTwleCmkT4?=
 =?us-ascii?Q?69QqFoK3yxvPc0BOFUE4j/Yl4l3lwZ3Li0VYyPo6R517EClwN7BKaIjxWmiA?=
 =?us-ascii?Q?FlUqpl1RvR9/NPtGd9EEMKzf0IGCeVDRhCV9+1Nz8sGqf9Peo1WPtYcjHSii?=
 =?us-ascii?Q?4KHEF2sGtYj9fTgrnWIRkPVJt7zdtjK2t0faVdix9zFIfS/p8kRrtShDuaKv?=
 =?us-ascii?Q?kLMHYV3hx9HTDrew+VpNvgd/pj5z9L6X9B4BZOxGJW/3CvSU+PEc2L4sWVfv?=
 =?us-ascii?Q?Ufvy6ObR4soEOhpvWOusDPtRdhhO1B9GSeigQhxb2N0ygg8dfR2iHSrHBEGD?=
 =?us-ascii?Q?rTfewYh+DxX4Ao5uy0iVw4QabZiGuLJiN3ReIHmbhihj05NMf6jR4/vqnemh?=
 =?us-ascii?Q?sWMP8x9sdfyq9VaDCurV+Y3BzSWnI4/BLHlMEH+DnxrRCNJOOEwfHIdUFV0a?=
 =?us-ascii?Q?0AN2O0OKlic8r2jl2BG2efDL1aBb9AhJ0vbJCRBu+yBnKrDuW/M+wmGBIIej?=
 =?us-ascii?Q?GFexN6hYhLVVJklqY7T0wz7bifo6TIbK+rvBxGzr0mUXho4JB585/z2wTmNt?=
 =?us-ascii?Q?CVWPzVaTMmSt58EmxGUB1JQqcVQvut+vqDG9Ccb1J0lLEHJBp4rTS2Nvz4Et?=
 =?us-ascii?Q?idCeG/JEBT6COktQQ8g6mPjV+2XxeJTggCwePk5P7485TsJLHLix68r2HMTh?=
 =?us-ascii?Q?9/0CBduo76Vw4CvTS8ss8PZPIDOuHjw2r7tE9RgkSRqp9TW8Kr3sNlYljxLa?=
 =?us-ascii?Q?gu7utQvAYGNXkzmOPUWqXXnYhcFDo+MX8pi1bo4WsptC8rZqFlPj5UZCnC1F?=
 =?us-ascii?Q?nuKYcJ45B47NxKk+BoHnPxybYUyMMDaIu+9gvzf/U4TW3at+gcar4yeMp3YW?=
 =?us-ascii?Q?DLWxy7mvsvGVMJJIUWmJUKw5XIZcqUtjBUiPi3kADKJLNPZsaMFe9jDSV9hi?=
 =?us-ascii?Q?FoGDHYzijzWXkeZSh0t74LIEzfWfSFV05TzMY+eC4JALGeGCrT1ZOxCIarCZ?=
 =?us-ascii?Q?muP0HhE/Cj4BpmgrVJAP21I+81ibcVQEDd+IxSxZoqDXerHvZmu6+3hmh0So?=
 =?us-ascii?Q?64vOVMqVVYmUbWMNQKlY90qi1syO2j+3XM0fLHJ/1oRe905D5ZK7ikaX8p8C?=
 =?us-ascii?Q?47lNeeb+WDuz4IT7kbTNkfO5yE724YPH6Zt+hmZ5jLRWQEoi3/brmHcFtW6E?=
 =?us-ascii?Q?oIOyLPKyb/bawXTjJFDKYh6/3YLfGcEwAd5HaPTYL9hJKtMcehUxsvminWVP?=
 =?us-ascii?Q?H6XGq9gmh7ReIYVUJpo0R8AEniEWXFrOkYls6ypgFkMP3Fd+yOKSmn8oZezw?=
 =?us-ascii?Q?7QtU6ZYpmD6qB8D6dLDoH9XCmuoKfjUDkDhJTjWXZjPSvgg3LzaTisSzTE3s?=
 =?us-ascii?Q?Db0NjArz1vYbNPcRg5IfkBjHg+0dqTbSPGMxxpjxKlicrWq563qfF4j2CGNP?=
 =?us-ascii?Q?F0up+ihf+ipL7pSnCQS0L8wlmKY0L6mCtYkau87L4DOTDDS1tE3GHFtJYxKs?=
 =?us-ascii?Q?7IMHtMOwmo7SCRf45fQFcE7oqkel7RT8h1UUaG6/HiB7zaYajMy2hMZQno9V?=
 =?us-ascii?Q?qHyktQUB5ewEKZyvcR4eR1Zm55H2v9C3sZVJU1OvaYl+fMbXz8dCkeX5fa3s?=
 =?us-ascii?Q?PX3St9rd9g4lIKGPctTCFy/3GnIxbYTmnl9Y7ZeAGmZ//zVE3yD8?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR21MB4874.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db95eb49-5684-44bd-8e2a-08df519b962b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 00:14:39.0852
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1Sc/H1mkElBfXP0fNzkcbwCWy9QMZs8+Pgk2oF6k8+R5WC9HYok/qXXhg+YlhjG7GYqWpX9jVzS0F9oT5m1jUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR21MB4336

> From: Borislav Petkov <bp@alien8.de>
> Sent: Monday, November 23, 2026 6:18 PM
> ...
Hi Boris, sorry for my late reply!

> > diff --git a/arch/x86/kernel/cpu/mce/core.c
> b/arch/x86/kernel/cpu/mce/core.c
> > index 50b1614968be6..ca7b729b74126 100644
> > --- a/arch/x86/kernel/cpu/mce/core.c
> > +++ b/arch/x86/kernel/cpu/mce/core.c
> > @@ -2815,8 +2815,8 @@ static __init int mcheck_init_device(void)
> >  	MAYBE_BUILD_BUG_ON(__VIRTUAL_MASK_SHIFT >=3D 63);
> >
> >  	if (!mce_available(&boot_cpu_data)) {
> > -		err =3D -EIO;
> > -		goto err_out;
> > +		pr_info("MCE is unavailable\n");
> > +		return -ENODEV;
>=20
> What's the difference between:
>=20
> 	"MCE is unavailable\n"
>=20
> and
>=20
> 	"Unable to init MCE device (rc: %d)\n", err
>=20
> ?
My intention with this patch is to distinguish between two different cases:

* MCE is unavailable in expected scenarios (e.g., certain TDX guests or
   disabled via boot parameters), where pr_info() is more appropriate.

* MCE is available, but an actual error occurs during initialization,=20
  where pr_err() should be used.

> And changing the routing path breaks the readability in this function.

Since if (!mce_available(&boot_cpu_data)) is the very first check at the
beginning of mcheck_init_device(), I thought an early "return -ENODEV;"
wouldn't hurt readability.

> What's the point of this patch at all?
>=20
> --
> Regards/Gruss,
>     Boris.

Some internal monitoring tool flags all pr_err() messages in dmesg as
failures. When I looked into "mce: Unable to init MCE device (rc: -5)",
I felt using pr_info() for the unavailable case made sense. However,
if you don't think this change is worth the effort, I can ask our internal
tool to ignore this message and we can drop the patch.

Thanks,
Dexuan
