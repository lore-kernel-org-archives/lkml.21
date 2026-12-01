Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169130;
	b=h45PYR/71t0HB5mFTePzL8JJNb+rzIBen2FWkqT4j1FDbfjrejg3LSPrr37QlqQh+EUU
	 UWAJDkdPXxs1AKWr/TRA2oz2FtPS34dSyd7u849Dvbl+Nuwa/HbPGz1DK0jDoLy0Ij6pa
	 MjjWCeH0G0zN2jbz4FnHqtvaQo8VeAvSbSIa52R/YMqpRmjLV/g09IaQ4gs30+E0hmhIX
	 CMerP3Nkp9uYxVTjYD1T3Shg5BKwxEuDpd4Rwrjfx4nDB33EVfXoHGpFutsA40qZXIVA3
	 N2ZI99egtEEk6ThdOZWojzZYAUlqf15KLHyKR8WBL93HyerqQeQ7nquRewz13lAqbWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169130;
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
	bh=Tw+JJotOqI/RpbC5fLfcc8HtJODiQNbkp46ufJhEKNs=;
	b=XQRK7QYrHtGvW4Ie6XQrmjil3Yz+b3WM4hvw1zB8Xq1zHxowxOIMKSOhMDSV01CX29yk
	 zQjySABkvgTzobpjEAF2xBA559x6NxVZiAmCnoUV+ayPtLTqeH9bBvOpkxTU57Pt/FzTN
	 FNpdSBQ3BiJa3b+Jh3IZf7BMq3jlvMWN5ViGriGIJrWi2FO214ih2wsOuqMLQqVLnu5OU
	 z9TF9D/qIqWWffmAfiMTKa+vok9oeHMN4QhIUI9HAjwM4rQxhnQbGM//xp+hjTeVziiBd
	 Kqh5bttJAaUKJqXNZgT6YMjR2d0TirVPkBaxTA6hb1MO+mOHy7t8RQmfPLt5/SB+Aeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=i2IbUsc9;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=oT3ZQ4bT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D179460A2633;
	Tue,  1 Dec 2026 23:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D179460A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=i2IbUsc9;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=oT3ZQ4bT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Tw+JJotOqI/RpbC5fLfcc8HtJODiQNbkp46ufJhEKNs=;
 b=i2IbUsc9coVceVgKvDU+Z2/qh8DnCA5s4qSRuh6KNT9EqfuIlFtFGkicd3dxSN87qi5HshNLbP8nKbpl2mbDbPhmm5exJyNw4ynlxZPGJLdZWm+M5rABQnNhmmPhSA9cIYUWKQFf7+DpYTNteeHhElFbW+N/IZgY0cN9yP34T0xeN9QD/UGPxNPLK0hw4TMQSEA7RUZqoJaubXP7W5Uz4tBWf7gIhMXNdxhf2vtjFu1U0EbTfrd1MBWGk16t3CW4VTNjkJwwqcn6zR9+i7nr4R0zoMy0/Xllsnq/xcE/m0+JAh45NvbaJ4eFD2ZH5RGIrN5T5is0SwzeC3WOhIyWDw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020102.outbound.protection.outlook.com [52.101.56.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 269071C007C;
	Tue,  1 Dec 2026 23:52:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W9wnw7ejkuDSRT+AML5/zk3HUR0XMZEgZJ4wDR5V2Juje9WDfZQYybIIuL9/z0RKJS5PohRewUNuYdhri6Mfb0sOIjoMzdDLTwR8E3AGugn9BP5D21Ay0cDQhdscJE4BQkCtYd2X4XNTr0pHmLgJW7lMKGtJqxtx99ETgRwy92GgnPtYUD4kaG31nMdfz7dliTLeRGPfzbTL5lvUQdIZkuobYrBhVxIpkeeT5Fk3KD3LL5k6w52HpL39GMbnGq/B3I6FswvGzngZz0jeFwZiYE1lYv52psIMw+uzJdGPY+QChx6Q4Kw7xflQz3RA6naATdS9K1fKRJEBHwWUsO2zCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tw+JJotOqI/RpbC5fLfcc8HtJODiQNbkp46ufJhEKNs=;
 b=grHxNaNGXaKuBsaLUFGdjvpY0y34nX1GPn18p/p0b+2t2RmWzfhktUJVFpIW7CchWuMc4RhmQhnGLyOvikJUAHzAWLVaRzZX3auIahKuBi/psTYWAm9OsiHDJs2zv0A5akIqcVFAgevvKWKt5u1YF1F9U9ymZIESc209y5M/9xBK5vCRmwm7uiL3WOt/sDNV4UPkMRKLglfU7SgYrzvprbTk9CU6QxTZjiDCaH54uK9XEk4MRg7S2PuNtwbQf1+hM0a4Cjh8r/pWiHTknqvYg+9/L3s7vVtw17opS4huOenR8XwDBAz6YLPK8zr0aiA9bv8fPXtB0xatqZ9ZejSSFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tw+JJotOqI/RpbC5fLfcc8HtJODiQNbkp46ufJhEKNs=;
 b=oT3ZQ4bTLsGEURs+yWE5rwmhQCg6vVZJadnoEO1fUquv1XmuH7lAghiKRmpzveK8pjv8Q6AEgE/s6s0iwvUqk8PqYjg9UhbBXjYjaJ91wsUo+t472nnsAa3Uizyzu8sVJpdKTCxvmENq5sYSGBVwUnjJaJg7ApJq7Yb7mxZatgohiA47suK9/9nMIGJxgzzuSnrfQ0O1nmd6hBxEv0G8lHDnAbnqUgREg410mzDKEWdl8M0Pop+53sBgbuo+3K4vihpORzBfKeZjaX1J3l8RuMVoMj8WQK663csMC5JADXytRsd+AakL9F+6wU4jiwS7iUL28UqPFqTgBiRtKbSPzg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:52:04 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:52:04 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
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
Subject: [PATCH net-next v17 04/13] dpll: add basic SiTime SiT9531x support
Thread-Topic: [PATCH net-next v17 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Index: AQHdge73EjfP8yx8JEeUF1g95Ucq9g==
Date: Tue, 1 Dec 2026 23:52:04 +0000
Message-ID: <20261201235202.97645-5-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
In-Reply-To: <20261201235202.97645-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: 71699fa7-7bea-496b-8eda-08df50061a1d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261022075727099003|261026121527099003|261022113327099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 1SMOGXtnfFjENOtl+EdU5X/inplI2UvEU/O5Oe1CnH1uOcRd1xE6FNRDdz+AKoebpuaIs56gCluK2hL5QkU3Ynni1EmMwMQFO8jYaerTc4XEALVAvNvNCIsRyajWTI6cPg97YEB5a8pNQrxzLo8z/R+H/JSuOY0hm/4tmeC66pSyazqERCyX9klFmTup28T2X5OhlVB3n078712skeZ9TjqLXPo9eNH6C/WYhHc8KkB5iXDqgPBnvTSof8ySTMjZOL1QiX5FDJJtBjbOPnUiz38JhtHZvcobvO5gePSF2A5OJLuxauhq7KNKTtJOPnfkI8YXGOQ0OfqWNJLLiqHNexQa2EQrBrSEHeCfYS7lx+r+HknWlzr8oj07Q5OFZvp1nYUZgNOxYtE8ni4FwA9h7hWq+rt+U9mHHpVfoheJRr5H4Ns+uMx6QgVCeBCPGvL4n8KyagQspi18q+a1L1oJkVfHz8rxrOu4wk5NbblcxB6NQq07JBuX6NpbUlKgsAwd+GQZzYO0Wu7lnvBgwq3tNP1KPY4rHV6EFxEUWfkKw04uUMnfY5KaNZP5dh7E6qVhTYfCF6klhXvmBTsrQYQqHIelKzfkPXn+0fDMA8ZBud4rFtdQzLtle5yexOyVPrj8e94GhzC139UUIxIrPTysIbNXNm1iul9RAzbvtUsBa7xZ3SQrUpzP6sQTPe/kTI0Yk3ACc1Mkb3An7x6ApCltKiLm6ESQXwW33oUX5uhqjSk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261026121527099003)(261022113327099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?94zH6VWZIQxTrh2VDd1EEDdbRUp9u/HqduxcKx47VeBxTWhX58qyqFuX4Z?=
 =?iso-8859-1?Q?/KoWlFGgSguEL+bXhU7F3nE9Ht4zcSEwwH2AI5p4CVJEvjIScsOaqF3Oqk?=
 =?iso-8859-1?Q?BgxpWOQs3QMd0IRXzBMr3PEUaJ16E5kjkr0tjnJBXg6WPBSixEJj35dT8d?=
 =?iso-8859-1?Q?bE3U3/7OjQ6XPUcUIdP0GJvzxyjs/664zTzdBVecxWJDflemGwxP11AS7Z?=
 =?iso-8859-1?Q?LN9xWHor+11bE7P6Sj63fozObe1dXYtBrnmquJgqxJmanv3nJcQF+9uqM7?=
 =?iso-8859-1?Q?wTWNlxWM/0Dl9O7qn5w7fADYIONJ+DMkRUjjo70sJwzUrOWYtfQd11l7U7?=
 =?iso-8859-1?Q?/3ElYQDv3ZtaeJ7gDMfF1qtxVSiRWh2v3E04H7P77tKNEJ2syJqTx1ZkYh?=
 =?iso-8859-1?Q?JJiJgzSh1srSyb5StOx/AvinuLxXPl2iM1gdbWozP/P8bMU893oYITX+nx?=
 =?iso-8859-1?Q?zvqRaah9vnmJcwbTZFU3T9eNkCsUXGXUckMWcFGl0DKniHre+1aOtesPGK?=
 =?iso-8859-1?Q?vxn/shsOEhqYyrMTTekEq+XmrcouCZJ0xVxO0zzEcLb3II8WSlu+M0hFFa?=
 =?iso-8859-1?Q?ZJM21XUzoV7igo9ohgYPFPkORTwb1spl67f3mRL37M+HpL+FbDlalOpjRc?=
 =?iso-8859-1?Q?OrXzjLUX4+3AIDF8ZxEnoEWAnPc3xa2cP4BVS1nMbLvRpLFc0OFo2gzPVh?=
 =?iso-8859-1?Q?JRVxpv6aGrSGte5hPCe5rOpMR6+2LWZfHBnjkeQWFF/Tkfbzm0LKRUJv+/?=
 =?iso-8859-1?Q?sP1bF+AfWV6SFdjP+oL3u1QfKqzZc/yGjqk79EtJJn4eEYE29Kp9cpgph7?=
 =?iso-8859-1?Q?wmSM9ifvKcwK0F/urEkAjGttACoFDDI5Ffqh9LRrBHw/Hg+6GBpR0ClNfN?=
 =?iso-8859-1?Q?wld3rxyDoqyTwAPJQGm6nW31EvdpZuvtP/fV9Nnxs+psfugqcyKVCVLKt2?=
 =?iso-8859-1?Q?e5VN4EC5ASMCpDVDapG+5x/niizyYjPfrv2ROT9nzELJhhE/lCJdScAvrl?=
 =?iso-8859-1?Q?G3g0pwmptdLMKi0eFeDxJRhfnFv3P7Ss0P5xWYUkUkuo4kgDl6FhfMgKoZ?=
 =?iso-8859-1?Q?f+P1UvN3U7mBkGwi6MzmlDak9WBcthEPGvKJ4nD5JE664o0zbR96GZ6M04?=
 =?iso-8859-1?Q?pFjNJg/ujMgkju4vl5MIsGs8jdc0hpkY94nyOpX8gU0OmnpdRTHLUfeexI?=
 =?iso-8859-1?Q?tebYEVOYWHoigPg1Zg4ZdtTetxt77NGMu61cjSccBvGa66WKQKcV4to+hw?=
 =?iso-8859-1?Q?5tFd5/XswhfcQmo39dR065+bkkehR3IxSYAJm2RqR1TVAhUXE6ggBvbnEI?=
 =?iso-8859-1?Q?D2ULFmYHUVguCaB8Th8vJzwgLSU71aPRp2eHKuuvlwqqwhz7JwzJjbbpSO?=
 =?iso-8859-1?Q?gvssVR4CtHYTDZM1F4MFwgRiS9MEcf0C+cnW2ushOkHwZHYN8tqQl1PIGl?=
 =?iso-8859-1?Q?bk8ocNMkFpozuuaXkSypbmY6+onKhUSEf3JZj4NYWASjCNvdsmkpvOE5Tt?=
 =?iso-8859-1?Q?g6rTnrihwux8bOo/hocplp/wVDjNdTKl95LdpRSWfLoGg9SsQfpqHHlX/9?=
 =?iso-8859-1?Q?FY4PL9sslx7Z89qjI8SoVe86IztxtyvkpT8Bpfbz8C54EzVbs+lSt3iBmq?=
 =?iso-8859-1?Q?Wuf2WDU+9/BIan/DF+d66485yMSQUE/O46DlEUEXTjE3coAlIVB5x8ZRKh?=
 =?iso-8859-1?Q?xaDtlKes6LbyElvfvyUd27lcab0nYAsTKSF9dERSp16ufdXz+SozjSxC9W?=
 =?iso-8859-1?Q?kxA8DzzNnWBTMbMs2+/WlsSAcUs6U8DEsNJ6WcHRVfenVM?=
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
	OfQVp8WfBoyk9j3/W3LC1ZSWGmfn8JXHF5oe8FOw237ZQj4X1dV+UVKpguBhBWWsoi30dMfez2y52o4hxW+zIODdv9pgvYOzaLYPWk+B2cJ3Qtw7CxDFiNXIHX2pdw1nM1+M23cnnylK5J5/K6c06v4hOiefRYgelw8fjX6u58Ua7VZ8tfwf8AxEl93KwsI5fOiT1AOycVLOZFtgkQsoKsbYQ+KEhu/1/xMXwINxd8aP1Ri8GwJNQAADMK1U76OLh2rC6Lst3DfK6WBBZYWceqc+OFt4Mv2xiEzeYxyZDhlW7W3UInYUb+mmAuvHcpCthh8wtunQHupXEjFvFljoVA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71699fa7-7bea-496b-8eda-08df50061a1d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:52:04.8033
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eVuZRP2UT5JeINWrKWrsG8UFZcucC1nXbXPVhQ6WuaZ6Iy6RozMSpjFHG3iOL+pPJEZw5jVHrZecEcdDYCrwdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169128-rZlPIzrVnmEK
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169128;rZlPIzrVnmEK;<arouhi@sitime.com>;ba04557de9d2da8490f5f1e6de07b967
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Add the I2C probe for the SiTime SiT9531x family: four PLLs, up to eight=0A=
inputs and twelve outputs, configured from efuse or a blob applied=0A=
before the driver binds. Later patches register the PLLs with the DPLL=0A=
subsystem.=0A=
=0A=
The register space is 32 pages of 256 registers, selected through offset=0A=
0xFF of any page. The regmap is the flat 256-byte window, and the=0A=
accessors select the page under a lock. A regmap paged range would read=0A=
the selector back on each access, doubling the bus traffic. A debugfs=0A=
dump of the map reads the page the driver selected last.=0A=
=0A=
Probe requests the optional reset line before it enables the supplies=0A=
and the XO, so a deferred probe does not gate the clock of a running=0A=
part. It enables the described supplies, reads the XO rate and releases=0A=
reset without pulsing it, keeping the configuration the part holds.=0A=
It waits the 10 ms power-up to I2C-ready time of the datasheet (TSTART),=0A=
then identifies the variant from the ID register. Devres releases the XO=0A=
clock and supplies on a probe failure and at unbind; a clock or rail the=0A=
part needs with no driver bound is marked always-on by its provider.=0A=
=0A=
Suggested-by: Ivan Vecera <ivecera@redhat.com>=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 MAINTAINERS                    |   1 +=0A=
 drivers/dpll/Kconfig           |   2 +=0A=
 drivers/dpll/Makefile          |   1 +=0A=
 drivers/dpll/sit9531x/Kconfig  |  13 ++=0A=
 drivers/dpll/sit9531x/Makefile |   4 +=0A=
 drivers/dpll/sit9531x/core.c   | 291 +++++++++++++++++++++++++++++++++=0A=
 drivers/dpll/sit9531x/core.h   |  74 +++++++++=0A=
 drivers/dpll/sit9531x/regs.h   |  29 ++++=0A=
 8 files changed, 415 insertions(+)=0A=
 create mode 100644 drivers/dpll/sit9531x/Kconfig=0A=
 create mode 100644 drivers/dpll/sit9531x/Makefile=0A=
 create mode 100644 drivers/dpll/sit9531x/core.c=0A=
 create mode 100644 drivers/dpll/sit9531x/core.h=0A=
 create mode 100644 drivers/dpll/sit9531x/regs.h=0A=
=0A=
diff --git a/MAINTAINERS b/MAINTAINERS=0A=
index 6c831bf9e812..936996cef03a 100644=0A=
--- a/MAINTAINERS=0A=
+++ b/MAINTAINERS=0A=
@@ -25875,6 +25875,7 @@ M:	Ali Rouhi <arouhi@sitime.com>=0A=
 L:	netdev@vger.kernel.org=0A=
 S:	Maintained=0A=
 F:	Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
+F:	drivers/dpll/sit9531x/=0A=
 =0A=
 SL28 CPLD MFD DRIVER=0A=
 M:	Michael Walle <mwalle@kernel.org>=0A=
diff --git a/drivers/dpll/Kconfig b/drivers/dpll/Kconfig=0A=
index be98969f040a..f8f7ca121b93 100644=0A=
--- a/drivers/dpll/Kconfig=0A=
+++ b/drivers/dpll/Kconfig=0A=
@@ -23,6 +23,8 @@ config DPLL_REFCNT_TRACKER=0A=
 =0A=
 	  If unsure, say N.=0A=
 =0A=
+source "drivers/dpll/sit9531x/Kconfig"=0A=
+=0A=
 source "drivers/dpll/zl3073x/Kconfig"=0A=
 =0A=
 endmenu=0A=
diff --git a/drivers/dpll/Makefile b/drivers/dpll/Makefile=0A=
index 9e7a3a3e592e..4adc50d748d4 100644=0A=
--- a/drivers/dpll/Makefile=0A=
+++ b/drivers/dpll/Makefile=0A=
@@ -8,4 +8,5 @@ dpll-y                  +=3D dpll_core.o=0A=
 dpll-y                  +=3D dpll_netlink.o=0A=
 dpll-y                  +=3D dpll_nl.o=0A=
 =0A=
+obj-$(CONFIG_SIT9531X_DPLL)	+=3D sit9531x/=0A=
 obj-$(CONFIG_ZL3073X)	+=3D zl3073x/=0A=
diff --git a/drivers/dpll/sit9531x/Kconfig b/drivers/dpll/sit9531x/Kconfig=
=0A=
new file mode 100644=0A=
index 000000000000..ac5b7f31a034=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/Kconfig=0A=
@@ -0,0 +1,13 @@=0A=
+# SPDX-License-Identifier: GPL-2.0-only=0A=
+=0A=
+config SIT9531X_DPLL=0A=
+	tristate "SiTime SiT9531x DPLL driver"=0A=
+	depends on I2C && NET=0A=
+	select DPLL=0A=
+	select REGMAP_I2C=0A=
+	help=0A=
+	  Driver for SiTime SiT9531x family clock generators=0A=
+	  (SiT95317, SiT95316).=0A=
+=0A=
+	  To compile this driver as a module, choose M here: the=0A=
+	  module will be called sit9531x.=0A=
diff --git a/drivers/dpll/sit9531x/Makefile b/drivers/dpll/sit9531x/Makefil=
e=0A=
new file mode 100644=0A=
index 000000000000..a221fe55386a=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/Makefile=0A=
@@ -0,0 +1,4 @@=0A=
+# SPDX-License-Identifier: GPL-2.0-only=0A=
+=0A=
+obj-$(CONFIG_SIT9531X_DPLL) +=3D sit9531x.o=0A=
+sit9531x-y :=3D core.o=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
new file mode 100644=0A=
index 000000000000..6b9f3609f61c=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -0,0 +1,291 @@=0A=
+// SPDX-License-Identifier: GPL-2.0=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL core driver=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * I2C probe, paged regmap configuration and register access helpers.=0A=
+ */=0A=
+=0A=
+#include <linux/bits.h>=0A=
+#include <linux/clk.h>=0A=
+#include <linux/delay.h>=0A=
+#include <linux/dev_printk.h>=0A=
+#include <linux/device.h>=0A=
+#include <linux/gpio/consumer.h>=0A=
+#include <linux/i2c.h>=0A=
+#include <linux/kernel.h>=0A=
+#include <linux/module.h>=0A=
+#include <linux/property.h>=0A=
+#include <linux/regmap.h>=0A=
+#include <linux/regulator/consumer.h>=0A=
+=0A=
+#include "core.h"=0A=
+#include "regs.h"=0A=
+=0A=
+#define SIT9531X_CHIP(_id, _nin, _nout, _name, _map) \=0A=
+	{ .id =3D (_id), .num_inputs =3D (_nin), .num_outputs =3D (_nout), \=0A=
+	  .name =3D (_name), .clkout_map =3D (_map) }=0A=
+=0A=
+/* Per-variant output index -> physical slot mapping */=0A=
+static const u8 clkout_map_95317[] =3D {0, 3, 4, 5, 7, 8, 9, 11};=0A=
+static const u8 clkout_map_95316[] =3D {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, =
11};=0A=
+=0A=
+static const struct sit9531x_chip_info sit9531x_chip_ids[] =3D {=0A=
+	SIT9531X_CHIP(SIT9531X_VARIANT_ID_95317, 8, 8, "SiT95317",=0A=
+		      clkout_map_95317),=0A=
+	SIT9531X_CHIP(SIT9531X_VARIANT_ID_95316, 8, 12, "SiT95316",=0A=
+		      clkout_map_95316),=0A=
+};=0A=
+=0A=
+/*=0A=
+ * One 256-register page is visible at a time, selected by offset 0xFF on =
every=0A=
+ * page. The map covers that window, uncached; the accessors select the pa=
ge.=0A=
+ */=0A=
+static const struct regmap_config sit9531x_regmap_config =3D {=0A=
+	.reg_bits	=3D 8,=0A=
+	.val_bits	=3D 8,=0A=
+	.max_register	=3D SIT9531X_PAGE_SEL,=0A=
+	.cache_type	=3D REGCACHE_NONE,=0A=
+};=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_page_select(struct sit9531x_dev *sitdev, int page)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	if (sitdev->page =3D=3D page)=0A=
+		return 0;=0A=
+=0A=
+	sitdev->page =3D -1;=0A=
+	rc =3D regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, page);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	sitdev->page =3D page;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_read_locked(struct sit9531x_dev *sitdev, unsigned int =
reg,=0A=
+				unsigned int *val)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_page_select(sitdev, SIT9531X_REG_PAGE(reg));=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D regmap_read(sitdev->regmap, SIT9531X_REG_OFFSET(reg), val);=0A=
+	if (rc)=0A=
+		sitdev->page =3D -1;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* @reg is a SIT9531X_REG(page, offset) value. */=0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		     u8 *val)=0A=
+{=0A=
+	unsigned int tmp;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_read_locked(sitdev, reg, &tmp);=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+	if (rc) {=0A=
+		dev_err_ratelimited(sitdev->dev,=0A=
+				    "Failed to read page 0x%02x reg 0x%02x: %d\n",=0A=
+				    SIT9531X_REG_PAGE(reg),=0A=
+				    SIT9531X_REG_OFFSET(reg), rc);=0A=
+		return rc;=0A=
+	}=0A=
+	*val =3D (u8)tmp;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_read_variant_id(struct sit9531x_dev *sitdev, u8 *id)=
=0A=
+{=0A=
+	return sit9531x_read_u8(sitdev, SIT9531X_REG_VARIANT_ID, id);=0A=
+}=0A=
+=0A=
+static const struct sit9531x_chip_info *sit9531x_match_variant(u8 id)=0A=
+{=0A=
+	unsigned int i;=0A=
+=0A=
+	for (i =3D 0; i < ARRAY_SIZE(sit9531x_chip_ids); i++) {=0A=
+		if (sit9531x_chip_ids[i].id =3D=3D id)=0A=
+			return &sit9531x_chip_ids[i];=0A=
+	}=0A=
+=0A=
+	return NULL;=0A=
+}=0A=
+=0A=
+static const char * const sit9531x_core_supplies[] =3D { "vdd", "vddin" };=
=0A=
+=0A=
+static const char * const sit95316_out_supplies[] =3D {=0A=
+	"vddo0_1", "vddo2", "vddo3", "vddo4", "vddo5", "vddo6", "vddo7",=0A=
+	"vddo8", "vddo9", "vddo10_11",=0A=
+};=0A=
+=0A=
+static const char * const sit95317_out_supplies[] =3D {=0A=
+	"vdds", "vddo0", "vddo1", "vddo2", "vddo3", "vddo4", "vddo5", "vddo6",=0A=
+	"vddo7",=0A=
+};=0A=
+=0A=
+/*=0A=
+ * Enable the supplies the binding names. VDD and VDDIN power every part a=
nd=0A=
+ * take a dummy regulator when the board does not describe them; VDDS and =
the=0A=
+ * output rails are optional.=0A=
+ */=0A=
+static int sit9531x_supplies_enable(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	unsigned int i, n =3D ARRAY_SIZE(sit95316_out_supplies);=0A=
+	const char * const *names =3D sit95316_out_supplies;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D devm_regulator_bulk_get_enable(sitdev->dev,=0A=
+					    ARRAY_SIZE(sit9531x_core_supplies),=0A=
+					    sit9531x_core_supplies);=0A=
+	if (rc)=0A=
+		return dev_err_probe(sitdev->dev, rc,=0A=
+				     "Failed to enable the core supplies\n");=0A=
+=0A=
+	if (device_is_compatible(sitdev->dev, "sitime,sit95317")) {=0A=
+		names =3D sit95317_out_supplies;=0A=
+		n =3D ARRAY_SIZE(sit95317_out_supplies);=0A=
+	}=0A=
+	for (i =3D 0; i < n; i++) {=0A=
+		rc =3D devm_regulator_get_enable_optional(sitdev->dev, names[i]);=0A=
+		if (rc && rc !=3D -ENODEV)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to enable %s-supply\n",=0A=
+					     names[i]);=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_dev_probe(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct clk *xtal_clk;=0A=
+	u8 variant_id;=0A=
+	int rc;=0A=
+=0A=
+	/*=0A=
+	 * Request before enabling the XO: a probe deferral would gate the XO=0A=
+	 * and remove the reference of a running part.=0A=
+	 */=0A=
+	sitdev->reset_gpio =3D devm_gpiod_get_optional(sitdev->dev, "reset",=0A=
+						     GPIOD_ASIS);=0A=
+	if (IS_ERR(sitdev->reset_gpio))=0A=
+		return dev_err_probe(sitdev->dev, PTR_ERR(sitdev->reset_gpio),=0A=
+				     "Failed to request reset gpio\n");=0A=
+=0A=
+	/* Before the XO as well, for the same reason */=0A=
+	rc =3D sit9531x_supplies_enable(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* Every rate the driver derives starts from the XO feeding XIN. */=0A=
+	xtal_clk =3D devm_clk_get_optional_enabled(sitdev->dev, "xtal");=0A=
+	if (IS_ERR(xtal_clk))=0A=
+		return dev_err_probe(sitdev->dev, PTR_ERR(xtal_clk),=0A=
+				     "Failed to get xtal clock\n");=0A=
+	sitdev->xtal_freq =3D clk_get_rate(xtal_clk);=0A=
+	if (!sitdev->xtal_freq) {=0A=
+		u32 freq;=0A=
+=0A=
+		if (!device_property_read_u32(sitdev->dev, "clock-frequency",=0A=
+					      &freq))=0A=
+			sitdev->xtal_freq =3D freq;=0A=
+	}=0A=
+	if (!sitdev->xtal_freq)=0A=
+		return dev_err_probe(sitdev->dev, -EINVAL,=0A=
+				     "no xtal rate: provide clocks=3D<&xo> + clock-names=3D\"xtal\", o=
r a clock-frequency property\n");=0A=
+=0A=
+	/*=0A=
+	 * Keep reset deasserted, never pulse it: a reset discards the=0A=
+	 * configuration from efuse or a pre-probe NVM blob. Release it before=0A=
+	 * the first I2C access.=0A=
+	 */=0A=
+	if (sitdev->reset_gpio) {=0A=
+		rc =3D gpiod_direction_output(sitdev->reset_gpio, 0);=0A=
+		if (rc)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to release the reset line\n");=0A=
+	}=0A=
+	/* Datasheet TSTART; RSTb release to I2C ready takes 1 ms of it */=0A=
+	fsleep(SIT9531X_START_US);=0A=
+=0A=
+	rc =3D sit9531x_read_variant_id(sitdev, &variant_id);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sitdev->info =3D sit9531x_match_variant(variant_id);=0A=
+	if (!sitdev->info)=0A=
+		return dev_err_probe(sitdev->dev, -ENODEV,=0A=
+				     "Unknown variant ID: 0x%02x\n",=0A=
+				     variant_id);=0A=
+=0A=
+	rc =3D devm_mutex_init(sitdev->dev, &sitdev->multiop_lock);=0A=
+	if (rc)=0A=
+		return dev_err_probe(sitdev->dev, rc,=0A=
+				     "Failed to initialize mutex\n");=0A=
+=0A=
+	dev_dbg(sitdev->dev, "%s detected, %u inputs, %u outputs\n",=0A=
+		sitdev->info->name, sitdev->info->num_inputs,=0A=
+		sitdev->info->num_outputs);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_i2c_probe(struct i2c_client *client)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev;=0A=
+	struct regmap *regmap;=0A=
+	int rc;=0A=
+=0A=
+	regmap =3D devm_regmap_init_i2c(client, &sit9531x_regmap_config);=0A=
+	if (IS_ERR(regmap))=0A=
+		return dev_err_probe(&client->dev, PTR_ERR(regmap),=0A=
+				     "Failed to initialize regmap\n");=0A=
+=0A=
+	sitdev =3D devm_kzalloc(&client->dev, sizeof(*sitdev), GFP_KERNEL);=0A=
+	if (!sitdev)=0A=
+		return -ENOMEM;=0A=
+=0A=
+	sitdev->dev =3D &client->dev;=0A=
+	sitdev->client =3D client;=0A=
+	sitdev->regmap =3D regmap;=0A=
+	sitdev->page =3D -1;=0A=
+	rc =3D devm_mutex_init(&client->dev, &sitdev->page_lock);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	i2c_set_clientdata(client, sitdev);=0A=
+=0A=
+	return sit9531x_dev_probe(sitdev);=0A=
+}=0A=
+=0A=
+static const struct of_device_id sit9531x_of_match[] =3D {=0A=
+	{ .compatible =3D "sitime,sit95316" },=0A=
+	{ .compatible =3D "sitime,sit95317" },=0A=
+	{ }=0A=
+};=0A=
+MODULE_DEVICE_TABLE(of, sit9531x_of_match);=0A=
+=0A=
+static struct i2c_driver sit9531x_i2c_driver =3D {=0A=
+	.driver			=3D {=0A=
+		.name		=3D "sit9531x",=0A=
+		.of_match_table	=3D sit9531x_of_match,=0A=
+	},=0A=
+	.probe		=3D sit9531x_i2c_probe,=0A=
+};=0A=
+module_i2c_driver(sit9531x_i2c_driver);=0A=
+=0A=
+MODULE_AUTHOR("Ali Rouhi <arouhi@sitime.com>");=0A=
+MODULE_AUTHOR("Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>");=0A=
+MODULE_DESCRIPTION("SiTime SiT9531x DPLL subsystem driver");=0A=
+MODULE_LICENSE("GPL");=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
new file mode 100644=0A=
index 000000000000..8ebda010ed08=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -0,0 +1,74 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL core driver=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * Device structure, register access helpers, and core function=0A=
+ * declarations.=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_CORE_H=0A=
+#define _SIT9531X_CORE_H=0A=
+=0A=
+#include <linux/gpio/consumer.h>=0A=
+#include <linux/i2c.h>=0A=
+#include <linux/mutex.h>=0A=
+#include <linux/regmap.h>=0A=
+#include <linux/types.h>=0A=
+=0A=
+#include "regs.h"=0A=
+=0A=
+/* TSTART: no I2C access is valid until 10 ms after the supplies are up */=
=0A=
+#define SIT9531X_START_US		10000=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_chip_info - chip variant identification=0A=
+ * @id: variant ID byte read from the device=0A=
+ * @num_inputs: number of input clock pins=0A=
+ * @num_outputs: number of output clock pins=0A=
+ * @name: variant name=0A=
+ * @clkout_map: physical slot of each output index=0A=
+ */=0A=
+struct sit9531x_chip_info {=0A=
+	u8		id;=0A=
+	u8		num_inputs;=0A=
+	u8		num_outputs;=0A=
+	const char	*name;=0A=
+	const u8	*clkout_map;=0A=
+};=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_dev - SiT9531x device instance=0A=
+ * @dev: parent device=0A=
+ * @client: I2C client backing @regmap=0A=
+ * @regmap: the 256-byte register window=0A=
+ * @info: chip variant info=0A=
+ * @multiop_lock: serializes multi-register operations=0A=
+ * @page_lock: held across a page select and its transfer; nests inside=0A=
+ *   @multiop_lock=0A=
+ * @page: current page, -1 when unknown=0A=
+ * @xtal_freq: crystal frequency in Hz=0A=
+ * @reset_gpio: optional reset line, NULL if absent=0A=
+ */=0A=
+struct sit9531x_dev {=0A=
+	struct device			*dev;=0A=
+	struct i2c_client		*client;=0A=
+	struct regmap			*regmap;=0A=
+	const struct sit9531x_chip_info	*info;=0A=
+	/* Serializes multi-register sequences */=0A=
+	struct mutex			multiop_lock;=0A=
+	/* Serializes a page select and its transfer */=0A=
+	struct mutex			page_lock;=0A=
+	int				page;=0A=
+=0A=
+	u32			xtal_freq;=0A=
+=0A=
+	struct gpio_desc	*reset_gpio;=0A=
+};=0A=
+=0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg, u8 *va=
l);=0A=
+=0A=
+#endif /* _SIT9531X_CORE_H */=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
new file mode 100644=0A=
index 000000000000..ff2ba0aeda82=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -0,0 +1,29 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x register definitions=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_REGS_H=0A=
+#define _SIT9531X_REGS_H=0A=
+=0A=
+/*=0A=
+ * The page select is at offset 0xFF in every page; some pages are paired,=
 e.g.=0A=
+ * 0x0A/0x1A for PLLA.=0A=
+ */=0A=
+#define SIT9531X_PAGE_SEL		0xFF=0A=
+=0A=
+#define SIT9531X_REG(_page, _offset)		(((_page) << 8) | (_offset))=0A=
+#define SIT9531X_REG_PAGE(_reg)		((_reg) >> 8)=0A=
+#define SIT9531X_REG_OFFSET(_reg)		((_reg) & 0xFF)=0A=
+=0A=
+/* Reg 0x03 holds an unrelated revision byte, not part of the variant ID *=
/=0A=
+#define SIT9531X_REG_VARIANT_ID		SIT9531X_REG(0x00, 0x02)=0A=
+=0A=
+#define SIT9531X_VARIANT_ID_95317	0x17=0A=
+#define SIT9531X_VARIANT_ID_95316	0x31=0A=
+=0A=
+#endif /* _SIT9531X_REGS_H */=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
