Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634774;
	b=QLSA4Xe8aGFvEYomGVZhUj00aze0hWgfjUboPCfCeO50qiQtvVM4BxDLCBdNqLB69vbg
	 aYD34xv5+dzGiid9rEbwlcQO/VSqwXSIRiKMeqrt+E2QNl3M0Bfoul0fsIUUuC57NYqQ5
	 JxFA6Or6HZM1rCPHT7+NahFUBFAv6msSTolJYNC/T3n50pBT0Kuv+aJD3HVoGdzyr9QQZ
	 aYy7Wcg1UYKnoR1oVn5UyZnD7lpfnajQjBtxL/q+3hnQbO1caHwFZzk0djb7o2FKp6w0k
	 4kkJC1sDMhWeWg4PNfJeGGeNsWIaoxx34KqzPzh4T7X3IRfM8ljdtBWE2VwzfhuV88A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634774;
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
	bh=DUN0tHp6FPO/aUyLW7sjbQouCkJhvxxcNiz8kXnIE+I=;
	b=16EYjtvR1EypJf+fqAdavW3wq8cfeXG+k2kStw9VNa6m9+iqE9UYCi/FKuO+5g6PqkW1
	 FamJ6LuiQVTMa8qi01EwVfDqrjsphkto/CBWKzPNvp9FkwGmHIkg2OX1acW9aT4i49l4o
	 eEjPc2et0VtZY+fwJ24hP2zXgNOtP0Age4ZzxFAwY+85ohF2kw90YSgH2pCtVfR5U8yWb
	 85f8oD/1Vt1PpJlervJ+iSxBCaMCyQMoEEKY0ghzNKhTyA/VZXxY4AoN1HGhiAm/t69JS
	 31ztIzl7K+gyE7xyQkzXIU7Ppkt5JOTOUDNkunz4CGXYV90f/5GafaepI0c3Xm83hBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="S3vK/85f";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="D/MCBpfu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B354D606A32E;
	Fri, 18 Dec 2026 22:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B354D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=S3vK/85f;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=D/MCBpfu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=DUN0tHp6FPO/aUyLW7sjbQouCkJhvxxcNiz8kXnIE+I=;
 b=S3vK/85flffmCVvYTCE22BCX3PKk7KXPXLFAzEzYVmBAd/wtQEiAq1SXPncGa72Khc0BkyJY/kHOFO/ZyCKjcigvgyij7/SeBmkFwaUE066EtT0BacGqGQFo7ET4zLI10kF+L6CpYYObFNQZ4ulE0/Uamccl5mCO7mWU1qYjgqScDGIvaziyzVNfjBFLQZ7+Ax5WEC5Qo+JJHyh+e+25rqkAZ8xR1oIsERmbds3c9O+nDuWOU2On/PXKwEmBSIGID/rbB0pxVWFrp4tQ0GooLhEKBlOVW/ICdfUUcFDS5AZscM1/mI/V9ec5cT8Nk5Mm8sooWjRxGLm77fLZlYK9eQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021113.outbound.protection.outlook.com [40.93.194.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 99F04B0006A;
	Fri, 18 Dec 2026 22:59:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SP0tS2ctaGBB/dxvLACwnLNvAT4FZqp2qsLx9KQjZt2jGIjgy+spRVl+qSZlP2VZi3LwiLFkvBCsbthtc9XgfwA9YER+Hj8NbVgII7CVVl+ahmEbAadX35bWdDF7KqzvhE06AOjwFhLJ5/uUHYfLM5Jj3F08CuJv11tuFqvjMhdjEgVHHMZjEJav4srPV3MXhvk3x8+275cJ/QtUZW5rjSU7Jps7ik0tmTSVrkvecsO1QFcLAvnZ8Z6/CL+KuTeF53ikFpTHVgx1d/nRkEJYVm2K7nCdLEclwYaFbFXU4obvjceo5vUmb979R5Qc443xVdbkDdiWIPrHZ8cSIbK2cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DUN0tHp6FPO/aUyLW7sjbQouCkJhvxxcNiz8kXnIE+I=;
 b=SO4tnQS0dtMwsapXDfSt2VbnpCC9r/kUOxq+NCdod8NslMd4cgdrlcnwdEb6e+PJHejAhX3lyhUevHIyHmp4xSC6sci41Np8nIVTaSQnzEj7FgjkrU4mUwkyKZjqXkiZH6tmE9B3gK1g/J1/SWCCeuZ8mmFz++l+0YSvgplZwwITUjeLkjPBPT/XCBXTL4XYhubPNgmx8WfJv+Se74zAa5fTdq2dD2AZ4pWJmYxzKUf5K2RXHURqbKVdDWmKSaL8onr+71DA6pQhRP0tZr0y/huZmx+XxNq730qOK9Pp/ojackoaFFgEMJK/u3KcQPf2jOu2e07OrU6z+e2KX1pWjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DUN0tHp6FPO/aUyLW7sjbQouCkJhvxxcNiz8kXnIE+I=;
 b=D/MCBpfu7fxPs3Cce++pBj1j0R0Eu+zXERgKLrkI7hvj/sQlvAtckF5TiiOONNPe4YItTcUvhHg5uyvRLNBtxk6lQ+fCA0Fa9NTEauJubu3i0hjmBqhT5Lk6g95iQCtVvv0fmeA7AD12Gamy2IZkMDrgpHy6gBepi8VzfAPwZ3guhN7hl0JukJKyIhRg9rfE/WfJa0L71E0Y85607gIz/XyNI4E/HABRxG4DMjPilUa4++2ED88dqRfjiQcGRYVnu2DGDBWl3z9Xfkf7ZFmCCMIf+1KJD461UAFJQzih0Q3wvmrDFdZwJE9joLSPCjn4CQtwzBeqhuab03iIhPxxqQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:28 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:28 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
Thread-Topic: [PATCH net-next v19 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Thread-Index: AQHdj0NvIVfuwM4kiki1Va/omuoa4g==
Date: Fri, 18 Dec 2026 22:59:28 +0000
Message-ID: <20261218225925.63198-4-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: 076ba05f-3a2a-4e6e-df7b-08df5d5a9190
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261009221227099003|261026121527099003|261022075727099003|261009223327099003|261102123227099003|261022105027099003|261009221727099003|261009223027099003|261009220027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 lMQXmMiCNEnnFQJJKCaoq2/XFBGw21vNWKA2ne02MpOFC7pnrd3sIuIXxqEIh1tSGze7z4mRE5bwiGEYGsulM9QqcjP6g21KLuy2RSzVoQ6T7DuCq8rahQv60wnaxQYyB6HcBopI6ESaKWK4EZEtEQ/Ic8AeU6ajgY8h70n+ALAtFKgCpgGAzN60c3w6lXb82nmYW+MIhT9XOt3XFuk/+9JGexKuKyFWF0jWWBh8vpPpSxmV1+WYlCEWS69usqLb3nBiLmvHCiZoHtqr653Qdm5wb7FyUsw80zwtbznQTxRAIppizSDLv6JFCiLwhS5Vymj+ebsJXVPKESW/l39zvy9eCCAJORfDrMjYHtMfqqveRDj1WuEaTHmT5u/reeTHaAMW93YVAp6timy2lXx/Q4aFr75u5zSSt0Co5rj8PP1a8oiQ/RNAEs3IVQgtbyuAq1rm/E5s4mXxzEXDgVJAFSntidieuOMCqf8TvgulblqlwvN9euuew7JY7arV1IGoqDX/0AM7OWqBnPG9vLHpFUm5biHDgwlIMWipCX5cMIj3f9wSYM076DZlmEJFwyqYD7zvxjRNHiKI8qEMXTp3WqP+/86XdRtXN42qgFEbcrfnDzC/UT2nZb2i4zV2sasHC7a5PDbSb5Uwd70f9N+dPoN6v+aJwI2Df6J6KxfiQ7U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261009221227099003)(261026121527099003)(261022075727099003)(261009223327099003)(261102123227099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009220027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ZlXr729Rhpn+D073s78W1ud8WZpQxv/DcD9UMLtfq1tnF+zs6Sa+tQ23TK?=
 =?iso-8859-1?Q?NL+R793GUj2J1qEwB+mTaaDV5mRMeNpij3xeuHXfFrVco/HwHPjUPRFCy4?=
 =?iso-8859-1?Q?DtWRumtFGjclJnBdz6aA/MhAhnEEBjOiGqisZ3PhxSsWwZHWte3jvlYxJh?=
 =?iso-8859-1?Q?Mk+xrfjBuR1sayAbeKxsfvIHXeDdX0zF5RguU0RBf+1HeLJqSRsWvgaIAR?=
 =?iso-8859-1?Q?cpJSF6++/OvLLvY6s9HYig658FAE/dOKascXTpiTuHJqaBi5Iqwh4vvyEk?=
 =?iso-8859-1?Q?yXc9Z/Q0HpRixh7blAE6lX3fa1Jrst8mbqbUxVB4l1Ik9m0UA6YjzM8veC?=
 =?iso-8859-1?Q?XJB4zQR1a42+N3VMzWKlNxpTHga1h3b7g7Ha3F1eIlIQdYYttthCM3fbKN?=
 =?iso-8859-1?Q?jf+4ndcD1YUEndvMYbObc50UUbp1AiNFPsOq5dHhpCEJHAcg/kiVWl1DGu?=
 =?iso-8859-1?Q?dtDcuWukGlcwfHEobt/brw4/vg/6QQsG6Ma0EpZBo9ZbLJIPgzKocfVYBn?=
 =?iso-8859-1?Q?R8VTrF3ALvytOh5Uf0udruqeR9nub0sy79AHmgxaIAwYsA144uXKydxoK5?=
 =?iso-8859-1?Q?e6uTNSup+Bd2LvW8mLbcPyO3c7rwkaMU+pfewwDA2DYuKU8HvDQWD4Lh/K?=
 =?iso-8859-1?Q?EhpHYxBVJcIFOM6ap0CzvWLN+vu04ciC07n2746h/aCgYPDirEXjMsmFfD?=
 =?iso-8859-1?Q?TBOGrJ1js+9KfUR89TkkO6+rioiHwSYbF9fzmvS14kbY9wdU4xWTLHc7xR?=
 =?iso-8859-1?Q?i3i3RgvHfXHq824grEOQSYRk4t+aCMFO5M1x9NVae4KFB5kaap/7p5HtE1?=
 =?iso-8859-1?Q?KeQln2B3b8m7dqQJkvNWNQi5f2Qrrx8/jJ15vsKMitMzMx5RWTLmtKYXIK?=
 =?iso-8859-1?Q?IKeaQHwxuKhdPgsORMsVlKr8h2iUqHjvEy/q03HSWJ0F/Vdnnj5QnVZ02x?=
 =?iso-8859-1?Q?1vXMbwPg/sRQ48vW4Zz2tQrR8h7LFEgCmNvNzwEOXNJOOxXcidN7WPy513?=
 =?iso-8859-1?Q?Mcl8tISfWcbrueAbADleyNFggLFv4PoCKhQbd4l437GVX5bxU50Ni/0Jfe?=
 =?iso-8859-1?Q?0znjswKL26Y4uAciJOTAY4Zs5tC0D0BArdvnF8WDlolef9rvd1a4DHs+7O?=
 =?iso-8859-1?Q?lPGvQ8b5yxdGKNTe8uHeVaE1YZV1a2dIqK3uP5Ph1s7uDwEyGfBvSh70p5?=
 =?iso-8859-1?Q?fue6VHXNu7dszxaRzJrIzI+uSKDsP4uI2VzOOVkO0tp6YaVUqOLpUX6Peo?=
 =?iso-8859-1?Q?GIS7unzgaSq+DB8ZfvNf8x15Ok4V24FTH9gNaOknPMM5z5ooXwKzLAaDgm?=
 =?iso-8859-1?Q?wqaq2KEP5QvVWTNhigjbcfbmnvqZPisLTMjR7ofIWQjq/bLmacoJB1DNWt?=
 =?iso-8859-1?Q?Oo+FLMc6GwdGWt7vuWa13xjB6x7S2DghsjXK4a9lhALDLl2Wuq4dTybBxU?=
 =?iso-8859-1?Q?o5JrkSnbS9qRlg/dIscGZA+sjSIH/GADkFHUzneFhqEivbxE18fpf3LVJS?=
 =?iso-8859-1?Q?Ae0Hbh4hlHAY2VwJPaG0NkCA2bAuk+RQsdb/8wnokXqZBPhlIs7meJHZ/W?=
 =?iso-8859-1?Q?y2K7rYeetwsz3kBDUR3QbOogI9ARt+a6PPBrFhVVNWNxkpUn/pM9zXIRoW?=
 =?iso-8859-1?Q?A6P/4kpyRbhpwzNnEl6DFJ2oPzXy+Rk1Fj5nAtqJkMvOuM5l+N0XczGgP3?=
 =?iso-8859-1?Q?WKpZ+1QiMUOt762SJ0uoxveBFC/QetM4QcaZi2rYruVlW0gbX18x4HwYR+?=
 =?iso-8859-1?Q?YwM/gjwXGYH/CQCouPwPZmA1TnCbxN4BeYw/wko2wnsteB?=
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
	LoXIHizA8x+q/QHFLW09y4Lm9b7kh+DzXUNcHbpTlG4Qk7UBdpSHTbECllzWWdaosmwJU1Y3NezRVJWhBfQEvliKBlf1ED3lonpR86e95xr20QbEQSgqVIp06/Wfyl+aWRAupJhdO3MSTh7V4N7QZQUl7RZYbV3Nfajyd73HBW0CFNg4nlDdcbrCv5XGGGvuj4mvA7SOqrlFz4HSmquyPFKUqpHD7JvW2M4dC8zykvCqiOSAO+gNNR9olzzh+U4r0tRzYjSl3ukK9HL7c4+VSlkoiL0lFjJ6lvGI9PvjfiaPWzdyHGfql1CWQt+FSGIt8WtHKcnJ4173o1jmPMV+0A==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 076ba05f-3a2a-4e6e-df7b-08df5d5a9190
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:28.0369
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rW4cKpbsvgVKILMQySVj2YVXTuxkYjP/ACUHtUz3LPL2JFxU+kP9SiruHkFR6CE9kJwFjVXOmmhUfGl4p3J2xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634772-ZAi82z9SkksE
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634772;ZAi82z9SkksE;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

Add a binding for the SiTime SiT9531x family of clock generators: an=0A=
I2C-controlled device with four independent PLLs, up to eight input=0A=
clocks and up to twelve outputs, described as a DPLL provider.=0A=
=0A=
The XO is given either as a clock or, for firmware that describes the=0A=
oscillator as a property rather than as a clock provider, such as ACPI,=0A=
as clock-frequency.=0A=
=0A=
The supplies are described by their pin names: the core and input rails,=0A=
the GPIO rail the SiT95317 has, and one per output-driver pin: VDDO0 to=0A=
VDDO7 on the SiT95317, VDDO0_1, VDDO2 to VDDO9 and VDDO10_11 on the=0A=
SiT95316.  No supply is required, as a board whose rails are always on=0A=
need not describe them; the driver enables the supplies a board=0A=
describes and waits the start-up time of the datasheet before its first=0A=
access.=0A=
=0A=
The supported-frequencies-hz property takes one 32-bit cell per rate,=0A=
the type that dtschema gives every -hz property except opp-hz=0A=
(property-units.yaml) and that dpll-pin.yaml keeps. The zl30731 examples=0A=
and the zl3073x driver use 64-bit cells; a 64-bit type for the shared=0A=
property would be a dpll-pin.yaml change that updates its users.=0A=
=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>=0A=
---=0A=
 .../bindings/dpll/sitime,sit95316.yaml        | 229 ++++++++++++++++++=0A=
 MAINTAINERS                                   |   6 +=0A=
 2 files changed, 235 insertions(+)=0A=
 create mode 100644 Documentation/devicetree/bindings/dpll/sitime,sit95316.=
yaml=0A=
=0A=
diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml b/=
Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
new file mode 100644=0A=
index 000000000000..658d7e1b38d5=0A=
--- /dev/null=0A=
+++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
@@ -0,0 +1,229 @@=0A=
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)=0A=
+%YAML 1.2=0A=
+---=0A=
+$id: http://devicetree.org/schemas/dpll/sitime,sit95316.yaml#=0A=
+$schema: http://devicetree.org/meta-schemas/core.yaml#=0A=
+=0A=
+title: SiTime SiT95316/SiT95317 DPLL Clock Generator=0A=
+=0A=
+maintainers:=0A=
+  - Ali Rouhi <arouhi@sitime.com>=0A=
+=0A=
+description: |=0A=
+  SiTime SiT95316 and SiT95317 are I2C-controlled programmable clock=0A=
+  generators with integrated DPLL for synchronization applications.  Both=
=0A=
+  variants contain four PLLs with automatic/manual reference selection,=0A=
+  DCO frequency adjustment, and phase offset measurement via an on-chip=0A=
+  TDC (Time-to-Digital Converter).=0A=
+=0A=
+  Both parts have 4 differential input pairs whose lanes can also be=0A=
+  driven independently as single-ended references, so 8 inputs are=0A=
+  individually selectable.  SiT95317 drives 8 outputs, SiT95316=0A=
+  drives 12.=0A=
+=0A=
+  Pin numbering.  An input pin's reg is its lane: 2k is INkP and 2k + 1=0A=
+  is INkN, 0 to 7.  A pair the loaded configuration runs differential is=
=0A=
+  one input, described at 2k.  An output pin's reg is its physical output=
=0A=
+  OUTn, 0 to 11; the SiT95317 bonds out the die's outputs 0, 3, 4, 5, 7, 8=
,=0A=
+  9 and 11, which its datasheet names OUT0 to OUT7 in that order.=0A=
+=0A=
+properties:=0A=
+  compatible:=0A=
+    enum:=0A=
+      - sitime,sit95316=0A=
+      - sitime,sit95317=0A=
+=0A=
+  reg:=0A=
+    maxItems: 1=0A=
+=0A=
+  clocks:=0A=
+    maxItems: 1=0A=
+=0A=
+  clock-names:=0A=
+    items:=0A=
+      - const: xtal=0A=
+=0A=
+  clock-frequency:=0A=
+    description:=0A=
+      XO rate in Hz feeding XIN/XO_CLK, for firmware that describes the=0A=
+      oscillator as a property rather than as a clock provider, such as=0A=
+      ACPI.  Use either this or "clocks", not both.=0A=
+=0A=
+  reset-gpios:=0A=
+    maxItems: 1=0A=
+    description:=0A=
+      GPIO connected to the chip's active-low reset pin (RESETB).=0A=
+=0A=
+  interrupts:=0A=
+    maxItems: 1=0A=
+    description:=0A=
+      Interrupt from the chip's active-low INTRB output.  Asserted when=0A=
+      the device detects a status change such as lock acquisition or loss.=
=0A=
+=0A=
+  dpll-types:=0A=
+    maxItems: 4=0A=
+=0A=
+  vdd-supply:=0A=
+    description: Core supply of the PLLs, 1.8 V (the VDD pins).=0A=
+=0A=
+  vddin-supply:=0A=
+    description:=0A=
+      Supply of the input receivers and dividers, 3.3 V (VDDIN).=0A=
+=0A=
+  vdds-supply:=0A=
+    description:=0A=
+      Supply of the two GPIO pins that have their own rail (VDDS).  The=0A=
+      SiT95316 has no such pin.=0A=
+=0A=
+  input-pins:=0A=
+    type: object=0A=
+    patternProperties:=0A=
+      "^pin@[0-9a-f]+$":=0A=
+        type: object=0A=
+        properties:=0A=
+          reg:=0A=
+            maximum: 7=0A=
+=0A=
+          supported-frequencies-hz:=0A=
+            maxItems: 1=0A=
+            description:=0A=
+              The rate wired to the input, in Hz, as a single entry.  An=
=0A=
+              input runs at the rate the board feeds it and has no=0A=
+              frequency to select, so that entry is what the pin reports=
=0A=
+              as its frequency.  The rate is one 32-bit cell, as is each=
=0A=
+              rate an output pin lists.=0A=
+=0A=
+  output-pins:=0A=
+    type: object=0A=
+    patternProperties:=0A=
+      "^pin@[0-9a-f]+$":=0A=
+        type: object=0A=
+        properties:=0A=
+          supported-frequencies-hz:=0A=
+            items:=0A=
+              minimum: 1=0A=
+            description:=0A=
+              The rates the output may be set to, in Hz, one 32-bit cell=
=0A=
+              each.  No rate is 0 Hz, so a list in 64-bit cells, which=0A=
+              puts a zero cell ahead of each rate, does not validate.=0A=
+=0A=
+patternProperties:=0A=
+  "^vddo([0-9]|0_1|10_11)-supply$":=0A=
+    description: |=0A=
+      Supply of an output driver, named after its VDDO pin.  The SiT95317=
=0A=
+      has one per output, VDDO0 to VDDO7, numbered as that part's=0A=
+      datasheet numbers its outputs; in the pin numbering of this binding=
=0A=
+      those are outputs 0, 3, 4, 5, 7, 8, 9 and 11, in that order.  The=0A=
+      SiT95316 has VDDO0_1, VDDO2 to VDDO9 and VDDO10_11, the two shared=
=0A=
+      pins each powering the pair of outputs they are named after.=0A=
+=0A=
+required:=0A=
+  - compatible=0A=
+  - reg=0A=
+=0A=
+dependencies:=0A=
+  clocks: [ clock-names ]=0A=
+=0A=
+oneOf:=0A=
+  - required:=0A=
+      - clocks=0A=
+  - required:=0A=
+      - clock-frequency=0A=
+=0A=
+allOf:=0A=
+  - $ref: /schemas/dpll/dpll-device.yaml#=0A=
+  - if:=0A=
+      properties:=0A=
+        compatible:=0A=
+          const: sitime,sit95317=0A=
+    then:=0A=
+      properties:=0A=
+        output-pins:=0A=
+          patternProperties:=0A=
+            "^pin@[0-9a-f]+$":=0A=
+              properties:=0A=
+                reg:=0A=
+                  enum: [0, 3, 4, 5, 7, 8, 9, 11]=0A=
+      patternProperties:=0A=
+        "^vddo(8|9|0_1|10_11)-supply$": false=0A=
+    else:=0A=
+      properties:=0A=
+        vdds-supply: false=0A=
+        output-pins:=0A=
+          patternProperties:=0A=
+            "^pin@[0-9a-f]+$":=0A=
+              properties:=0A=
+                reg:=0A=
+                  maximum: 11=0A=
+      patternProperties:=0A=
+        "^vddo[01]-supply$": false=0A=
+=0A=
+unevaluatedProperties: false=0A=
+=0A=
+examples:=0A=
+  - |=0A=
+    #include <dt-bindings/gpio/gpio.h>=0A=
+    #include <dt-bindings/interrupt-controller/irq.h>=0A=
+=0A=
+    i2c {=0A=
+        #address-cells =3D <1>;=0A=
+        #size-cells =3D <0>;=0A=
+=0A=
+        dpll@68 {=0A=
+            compatible =3D "sitime,sit95316";=0A=
+            reg =3D <0x68>;=0A=
+            clocks =3D <&xo2>;=0A=
+            clock-names =3D "xtal";=0A=
+            reset-gpios =3D <&gpio 78 GPIO_ACTIVE_LOW>;=0A=
+            interrupts =3D <12 IRQ_TYPE_LEVEL_LOW>;=0A=
+            vdd-supply =3D <&reg_1v8>;=0A=
+            vddin-supply =3D <&reg_3v3>;=0A=
+            vddo0_1-supply =3D <&reg_3v3>;=0A=
+            vddo10_11-supply =3D <&reg_1v8>;=0A=
+            dpll-types =3D "eec", "eec", "eec", "eec";=0A=
+=0A=
+            input-pins {=0A=
+                #address-cells =3D <1>;=0A=
+                #size-cells =3D <0>;=0A=
+=0A=
+                /* IN0P and IN0N: pair 0 runs single-ended */=0A=
+                pin@0 {=0A=
+                    reg =3D <0>;=0A=
+                    label =3D "clkin0";=0A=
+                    connection-type =3D "ext";=0A=
+                    supported-frequencies-hz =3D <10000000>;=0A=
+                };=0A=
+=0A=
+                pin@1 {=0A=
+                    reg =3D <1>;=0A=
+                    label =3D "clkin1";=0A=
+                    connection-type =3D "synce";=0A=
+                    supported-frequencies-hz =3D <156250000>;=0A=
+                };=0A=
+            };=0A=
+=0A=
+            output-pins {=0A=
+                #address-cells =3D <1>;=0A=
+                #size-cells =3D <0>;=0A=
+=0A=
+                pin@0 {=0A=
+                    reg =3D <0>;=0A=
+                    label =3D "clkout0";=0A=
+                    supported-frequencies-hz =3D <156250000>;=0A=
+                };=0A=
+=0A=
+                pin@1 {=0A=
+                    reg =3D <1>;=0A=
+                    label =3D "clkout1";=0A=
+                    supported-frequencies-hz =3D <25000000>;=0A=
+                };=0A=
+=0A=
+                pin@a {=0A=
+                    reg =3D <10>;=0A=
+                    label =3D "clkout10";=0A=
+                    supported-frequencies-hz =3D <10000000>;=0A=
+                };=0A=
+            };=0A=
+        };=0A=
+    };=0A=
+...=0A=
diff --git a/MAINTAINERS b/MAINTAINERS=0A=
index 3986ebbba863..263ef6198bc1 100644=0A=
--- a/MAINTAINERS=0A=
+++ b/MAINTAINERS=0A=
@@ -25959,6 +25959,12 @@ S:	Maintained=0A=
 W:	http://www.winischhofer.at/linuxsisusbvga.shtml=0A=
 F:	drivers/usb/misc/sisusbvga/=0A=
 =0A=
+SITIME SIT9531X DPLL DRIVER=0A=
+M:	Ali Rouhi <arouhi@sitime.com>=0A=
+L:	netdev@vger.kernel.org=0A=
+S:	Maintained=0A=
+F:	Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
+=0A=
 SL28 CPLD MFD DRIVER=0A=
 M:	Michael Walle <mwalle@kernel.org>=0A=
 S:	Maintained=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
