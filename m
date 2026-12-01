Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169129;
	b=PWifzceuepIcRpc5p6n7BoWBANqv5BhkxhYO6Wu6SHHl19VRJHVUoqzuBe0RelxwEdQi
	 BIwKIasEcLrmX9cF1KWZFtr8Z2Tkw90pCq2mgnJRH+KTBQmB8gXmS5Z/Q4woq5AMrhIoU
	 Y8SUJxQk8JnnG8pYltz3C/EmlbqH4DkshjD2sjqQ7iaxIfhlmkJ3Df5MTalPCfwYz7Psi
	 07eBCwuiBFqypvwbjj6TtXOv5sgcAriZEqqhMHsKQBGCekGnjgzFTrR7jRM/i1KlpCfwk
	 BLJW+OSmW/Knv81XrqnIPCwLCG1L5DBk9CC7RXjF1FMry+CCw0MFvhdsnWOQ82XmBuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169129;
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
	bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
	b=s4qIdagUJQO3bawmDHJsaB5SsUlxJFE/D1iZs03WVRR8kdZaorBY3hQt3BMey0amwPUk
	 MScVXpooM9haE/vi1PcZ6o9zQzN0zICTjdbxcIYVuIOQARXNIuvvOcuo8OMBI6yeLzfF6
	 EJqjKit6KLsOKRQeQO6TlENfn+FMSnmK0Um/6lVmQhEuEsPG3qsDest3ObUw41t/U2yz4
	 b/qJIuP5vnAdUTf/TJ8AHWoa3TAyKayg7PjN2rJ9hkLbkYOQsEvY8f9JXMZNlL5lrQUNE
	 s+JjU+b4driliXqLAoEMq/ZqHrbxtCHjCEg2to8PFv/UZvfPMTUkUfrt6KIlZav+v+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="K0D/UmoG";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=j1IUWITP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8213860A2634;
	Tue,  1 Dec 2026 23:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8213860A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=K0D/UmoG;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=j1IUWITP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=K0D/UmoGLmMYDh/fAzeGBLp7zR6bkAJeAVz0ELyDAvpwfgSwChE4D4WsuYcV/CmZOp6qVA17MxH3m+LFhwVQJZD7ybvfoKwFxJNJ0Oyeqh0e0qFZbATWHj1eXqW6MYHNzZupGfnL3Ip9RITEFF1zYZ4R/bYYu3WcMFAsxtmErnK0Qb5gFJI3MTu6Zh2MLhSkiwHTBZkN5F8Cv1FXej0hF3H9z3eMZJR1HLmbf8P0DN2n8aMMko8fboWTVwmzNIVRYc8W9fP8qm6Uqv0KL9ANs6fGCQs+TeP2BNFE/j1aBf8F65CSIwdxUqXAH/bQUJcxfWEmbzsIrXlCj/IyDupxUw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020102.outbound.protection.outlook.com [52.101.56.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D5FC91C006A;
	Tue,  1 Dec 2026 23:52:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J2YwYnZhBUWf34YbUKPzq6N0bMgA4DxkhYWIW8yNEZCeYg2m773Ti2tuiitSpKlx+s6vEtGjmMKUc6cIr5HcupTEM5y2jgxA0G2AlZyu8sImec5/sUx3pkU9Bi8zUypD87ph/xnEZMuCbsbsRUCAvQ5z4XZU9QQJIVBypRMA9R5UMfkxtcuPBQ6ZxxtLaUhAvfy6N1LAFVwZyFS268c1isMz1UAxWtzYiKvelZJe9sDVnleB4JqeOzyI1+nHxxoQLu6/Gs0RMOzCCl9VaA+VdootNYakpNRo32oPCh3m/f5PGggnGqEkrsCx+YXX3FGUJRIUXhCy+V9u2SldjIPp/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=LBPmnzfWxmWUBNSJQg9Isuuffl8HGEOcJ0Dj61PHpEYKeA4THT4fbrPRl+IVm1mMAk/GgMVGuh7851PVOAyO1ltWdUtPKsow3jp9kcyt8eyDNVkyEbfBrEvcnWhGbGYcL+ivugs5Qn3twPiRXXJ8+MNYj23JzNyIR2tLbFA194kA+ezlYyLGc4yCypMIbDGNpGIEH1awv2iR/POf4fmgcnYgUoV082Wl00psJMT+4KN65wGwswq2l+MKMx3W3SC4hYUCoyLuOTo2+nq8ZpILGEY9TVOWWxdLuivBAtsXhUCdXLhCoJYbdbUKMShQPN4us/Y/AxtsTKcf/iBwAy9ufQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=j1IUWITPKGclZco71cN4W2LZ4z83KeQGv2YG5Z0czZnFey9YG81M4gNp6bYvZmIGPTLfcQ6PtIbL3A+ivWr/ITWM5QTKQwLtzSoGQ4R8RWHPZppift8hPuxIylS4W4hRJ9+lPUc3V33sCn2zkl5N8B0SJmyegzZja68sQH71pAIXII6x2tteHNa8K3Htie4sS+Xid4v8e7mz2ozshVxqoPBCsfthsciQudNXDZVBYtjSANXWQ2O1/1cD32QfFP63C37+3wq6oiZjmpmCwwluQ2tYaGoMXTb5h2y3MLdewX06hzqzgktrpwAXvj/h7cDVkTWLNdAyIXhgy/TS/FWadQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:52:03 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:52:03 +0000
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
Subject: [PATCH net-next v17 02/13] dt-bindings: vendor-prefixes: add SiTime
 Corporation
Thread-Topic: [PATCH net-next v17 02/13] dt-bindings: vendor-prefixes: add
 SiTime Corporation
Thread-Index: AQHdge73/i41BkQd8EmKF6w4G0NtTQ==
Date: Tue, 1 Dec 2026 23:52:03 +0000
Message-ID: <20261201235202.97645-3-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: 2be8e78d-ab90-4a2f-676f-08df50061986
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261022113327099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 ljSsSlgnVsofdeAQSnyams7tSNdphj9HsavTVwphzGNPG7cXPfnfESCz70HAKAjSU0E3mJlFQoPJQCtchhl2QAVeykcWpkOrBunuStHBr/4N8FcCJqXQSbmPUuH71lUf9fNqSipwLIdhkIy4qvavgT8yiXbyUoNNkVzKmM6O71wdTuBGW3saaYbPGCFrrJm+XKm1s9QFpwbqkUYdkZFlvO44s7vDMmZGgjtFUfVbr1Sv5fMIppLJRC2beEnvQh/7oJtTUqcgLUB8xwOaPP57jjpl2xZlNsdTlDsV/T4HZlb/eu+3irz6Wlhamn0E+eQk7GxBWHN4Wk2vwOWOE57oc9Co9jv0G3C6LlwsoC1Xwn4iDvJZJ0kO1cZZHOhYe2Ew3hUGGl9CSJ0lQb+6yLNLRJ6tw2UuQ/LKbBjcH7+mFK4shp+IRaIFhE5OQ8JXdI0NTUgHep/I/r/8CsO3x6sSxqWf18IsLUFLW10ORjyJBwtNLB6Sd/ayS3O72IhIayMKjyT6BMUtFVxRPpuKpJ7VjB5t8HqPVeihUPKm87BxfU7jz24Uh+rzAKFAGpwySOcxYU+zcabYYC20d0iov6FkEvo8Xt/+O7fpL/p9JtNHDq2wc31ghry7AEmvv4hAl7UustZw6rf2PS51G+r8RKSmouMoPglf5puE98qAop1XpStRH6CndqSyBLbMxWQyapYtaGMj/7lbhgcu3cZrIIJwu2tTyXvzWJWR79w+U/pXibI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261022113327099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7qbkUQJ5kySXu4DWqBA/UgpohLfF189+HB7CT4/iIYGN1JNPBomjulOKyC?=
 =?iso-8859-1?Q?YzuyGD924Z9nJVUVvCZJ6X3zNPDRXdumkVIxhJJxp37tb6HX/VbDF7weSG?=
 =?iso-8859-1?Q?tw/o/aUlAZNvLqzW9d4wtt8QQ8k+v5o+XHywhwjSPBdQy/ZYAmfxIk/BGW?=
 =?iso-8859-1?Q?VPjKGYHU493jtPdPlp1w3jQjYML2vxA1uDB96mrOeBZHnhIdOz42A5pFwe?=
 =?iso-8859-1?Q?kYhJOGveMdOwedAJPxGUnQDuZtcH74TqgcwKpXmoYKI2UFzreDBGJHFaKP?=
 =?iso-8859-1?Q?kAU3giXuw3/zRdb9qZQx+y9eLIgbHDPYj6LCTy4fTbYlfjwrdRmxvU9xyn?=
 =?iso-8859-1?Q?KTJ3kjU5aEP/mGZUbakSlChy1SoZTne2u6CeGcfG7njR+hZJ9V7SSg14Kl?=
 =?iso-8859-1?Q?BkylVTjc/pJ9DuFSKbGZ1/zGNNcI2MNDpoGp/w+4ZS05ALoHVv14ham45P?=
 =?iso-8859-1?Q?Z9Zg+kAQNE4JNS11fgf+pEMRrsT+vwNZI80GeEVf85ape7njLQdE1CLXjz?=
 =?iso-8859-1?Q?0dntfgC5sSaifFv7ygU7ymzSf/6giBwAJwqsah+33Yp6+Fr/sxq95hwwQV?=
 =?iso-8859-1?Q?/ghLm4eBShoCdlMnpufbR9Ci8H9dDwL1+Ycpzi3VaeFtOFyKPKNGv25mbx?=
 =?iso-8859-1?Q?uXFCb8q9IXxfDTMl7vci22yyEKsP75sBTiVFsTr7qssyMPJ8yLsPpqLf/Y?=
 =?iso-8859-1?Q?TOMiGm6b4kLCeVi3DLlpQI2171NjhxAw1B51v3IvYrz1IrmLqoXJOWc9oB?=
 =?iso-8859-1?Q?8Iy86xnGUNyY49v/G57AXrQ9Ck/wpmFDolgrfxVW2IN2QSED+cmm9bYhH8?=
 =?iso-8859-1?Q?Gv5XXOZeTgHOEvRcOyOyWNTrLP3NqyfyNEO7JA6l/ue5rACSBQ2Nw3tX6d?=
 =?iso-8859-1?Q?2umEIQZ0FRLdKEr1fMOgeC1EXiCFFktnbLXJ7kBRqBhDf1OoHsta8NJ1KI?=
 =?iso-8859-1?Q?QvKl1DXUf68ETp2XH2UF118B2fYWaRqnKQsNIJuipG6VdzG9tsaek4ZSqk?=
 =?iso-8859-1?Q?mv9pV2YgM5F2SR8XZaOplT7DOfCEGPl+WGtrb4ijrWot/rUj7iQiTYLf01?=
 =?iso-8859-1?Q?5a5pWcQ+N2N/0f2Xe0L9UUBA491rp6Cs1kHE01qXyOuc8MovEhWw+63eXb?=
 =?iso-8859-1?Q?tsgCcnZdVu5CKBnAM8Kl97gCOXPTLrHjEiEJmP7Z78V3h/uo600cUFWHmh?=
 =?iso-8859-1?Q?/xLnPD75bfjuFJDn29DyBoaSA8DEeZj5QR2tR/9WKOfEFqfEm9RJXmZzXx?=
 =?iso-8859-1?Q?Y0c+lkBpZjEwS/hRBxGKdOZ9L2sVNeC0dkmi3rg+RnOs8sg1lVLw8IpeKD?=
 =?iso-8859-1?Q?hxZ3l6A4kZgGGCCmP+p4YdA0f/9qsDU18CQ2jAfWNw0vUGWm8WSJaKs1+9?=
 =?iso-8859-1?Q?zN9uqTfW/zu/tZWyvxtfMNThP78aznGgTW/M/As1Cb6MsuzBvlUUyJqOMp?=
 =?iso-8859-1?Q?HrEJIyKxQC/4s6dLbPUt6rSLC1QxTYaxm2fYqNjTxjrLGiOACk1Eh041Yx?=
 =?iso-8859-1?Q?oucFHESA1X+4Wv/LID6mlyDQrzVWokXWTmaOJRjQ7Auo9UvQlLagMHUogm?=
 =?iso-8859-1?Q?e97osBo4JHKClnz3nISFCHjeHm+G3ubUP4f0pxNsOExpRrSi6adydGHleM?=
 =?iso-8859-1?Q?pqSkoGhZIaM9a+CipHFx4iuGbOzv5JmBRS0TTPrk8/MBHIRA5vYcOLaNNt?=
 =?iso-8859-1?Q?H3gRur5POFtZq7WdoXh2mhWJU0NU5ePPDqUaVdNQ63+GAi9lOALIeEWjBB?=
 =?iso-8859-1?Q?KG8q/pUL/kQRl3gl2C6kG91cKIyeKh/ypZ//viyEz9u1bI?=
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
	CtNW2ORjfNKLw0X2ZJRLfPb2Y1A+vmkpPuPjOnkXiXBavy0XPJZ0d/cmi3N+gtvDg21bItwOpmON57BeYE+fF2YK7tUWz2Di+rKV2LRtaOscbg4N2cTTEceZadOeyeVT0z/eEh0WpNM7DAk0tPtRcRBq6ROp6VeEl89N0LCMtSnEj96YDBoN6QXGGaYBocyH3fcvjic8jo4uKdn8dT7HuIlLUzCgA7022gY9Lvs9nDTrWiLX8bcdtGQ0QJpBcUft0Ufl3JAkSAPEThOlJXH85RUZEQ2Hm2M6II3jClQDatXRTcrtXyaNQKZmzLtwdObuDkltA99plVXGGv9RucPo4w==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2be8e78d-ab90-4a2f-676f-08df50061986
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:52:03.8105
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FiTExNYhAQ8g+sIYt/4ikvp0Z97PWCfwDWUqWHVdUkhEzWtAFKpcow4l0LnNClTiAzclngQz3bUSUMwiwK/LbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169127-qza8haAyH_b5
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169127;qza8haAyH_b5;<arouhi@sitime.com>;ba04557de9d2da8490f5f1e6de07b967
X-PPE-TRUSTED: V=1;DIR=OUT;

Add vendor prefix for SiTime Corporation, manufacturer of=0A=
programmable clock generators and MEMS oscillators.=0A=
=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
Acked-by: Conor Dooley <conor.dooley@microchip.com>=0A=
---=0A=
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++=0A=
 1 file changed, 2 insertions(+)=0A=
=0A=
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Docum=
entation/devicetree/bindings/vendor-prefixes.yaml=0A=
index 5471a06f93f1..b0f26ab800be 100644=0A=
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml=0A=
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml=0A=
@@ -1581,6 +1581,8 @@ patternProperties:=0A=
     description: SiRF Technology, Inc.=0A=
   "^sis,.*":=0A=
     description: Silicon Integrated Systems Corp.=0A=
+  "^sitime,.*":=0A=
+    description: SiTime Corporation=0A=
   "^sitronix,.*":=0A=
     description: Sitronix Technology Corporation=0A=
   "^skov,.*":=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
