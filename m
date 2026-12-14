Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267029;
	b=vgUscUBeSI9H8V+jawWBjpPa9axsi7Ke57iCQfqnBaza79BUcI/sdwQ0LTyg/ljskHix
	 avGYhhqM+ckiMdDNrli/VbcCXu8J+rRpuoHcvxw3kBGeDjobO8Z1+YBfYS8pZfyH8+ZI3
	 C9iwCmgKLn3VyYChrfTXjH0SHC5QnbthWqO7tDrh9iSrZRp9IRT0UY+EDt/nBbwmZJTHN
	 BTVLv+EdPcJiscvt9ampC7MOb7Z5krLNrraBSj0KAsl2UaWUO7955H9Yc+VQqbJD27p04
	 Sn772nPO8qF/Dj/U0Ztm5LmDD6hnuU/jfgiFIQhd12RBnt5AKd8/MqjZv87Nhftndvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267029;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=ja8iRye8sONlcI2Y7ts+d2TsSwtThC898zhp96fU/do=;
	b=Y+zcXZNMwX5AElHQKQ6dBFBZA/586NRFYEUu/6ne+O3lmYwCcRmf/Om5K4WFV9x7IY9s
	 xx7kwzPxPWAr+h2rukULWNEoRzzWyBjJeuTxfE4eAnwGTNwFNxaEGJHltfiTJzbFdBeQ4
	 icBiz2K7A5pyYh8+IyNX3DftJQhIVffHWQGSQVRw/7bga/nVbe1Qr4kH0jMxFZrN/zu7s
	 mKQkTh2pOf4WG3//AX++rUgplUJ2xh439iTqsPpe0rW/0qmM8uHeghJBYqt/KBeZajVWW
	 f6nsovhbqqJX7VyqtssRmwz+/S/lHAYqfWxIwxKTNxbjbUaO9AbMEqXkgDIhVhCtXpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=B8gdT8Hb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.98
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021098.outbound.protection.outlook.com [52.101.65.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE22606A31D;
	Mon, 14 Dec 2026 16:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=B8gdT8Hb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TleOz3kcTSrXoo8J2E+wt93ns3PU1asYhF1uHVwZ25J95WIvGD/fvJ0GzQnoy0H5FM6hZ7YD9nBrVQbcW/Ho6NCSm2k/4TWy+lB7ld0xPVg6oTDdKfxvPxqOeimGU8VYSZtPiUor2MSJaM5IXC1ZbHZw1tOrl1jzZac5pzVLkKDCgyaPN35AYlo/wHwmLHEOm5iqBB1+VMm/mMfaHxz6WKvE+Wma4P4kRW6Iz2o9A+TMKU1m/t6zfsB/z7nqLm3kP4tIvuMr6FOA/PFDgmARRvj2Ybem/J1k6LDlyKh36gGrJ8qcIqJOm6MXOTcBxj7fhRu4J/DKR2QMkNFtX9TJnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ja8iRye8sONlcI2Y7ts+d2TsSwtThC898zhp96fU/do=;
 b=ys4pIjsQYB1JFwR4DpOVVoHRi4jDtuO5gD2P9dxUPPbBVfKa/x0ZlMGYYHS60CvymgNfVeSJamJlZ7dlVGt5l9U6ECvB+29hiEVVuseTR0UuRYvYE7Sx+aBSPcvqg9kWB099den8XzoDMyB8qHHb9lPdLNR4VVRWkektYcuvaJiXiyZf2x9NeHWyyIC5FO/0Nzzi4OXARg8NHsY2TcDFta4Y6Wnz1CKDQyxIJ/mdhSNCKch47hj9onatvtHVAe+v8SeRZ+HeMvEXRg2uA2sDA3SIxlwkSTLivu7e/a4A7vuu/I10u5CYGsyIotafVSD/NlV4YhCQmZw8aeVFctvkjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ja8iRye8sONlcI2Y7ts+d2TsSwtThC898zhp96fU/do=;
 b=B8gdT8HbZcrykBWpDWh3jSPckOlTWDxovZdNZeNWSddlId4fZdXPjlFK0U9JyGsBGAerp1UMbmSk9nzqnkKwA+rC5scHMTzIwVGIcIJQQeQ1C2nrOzDwxiE+QsA+nqdFMxXKMzGqsrgbk/paIpjY341dQHZ/hiCJryCOZ93b2yQ=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by GV1PR83MB0697.EURPRD83.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:50:24 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Mon, 14 Dec 2026
 16:50:24 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2 2/2] net: mctp: test: add KUnit test for
 mctp_register_netdevice() rollback
Thread-Topic: [PATCH net-next v2 2/2] net: mctp: test: add KUnit test for
 mctp_register_netdevice() rollback
Thread-Index: AQHdi+s2bgznUZD+6kS0QbmQsBU3RQ==
Date: Mon, 14 Dec 2026 16:50:23 +0000
Message-ID:
 <VI0PR83MB05901B90EA61EFBC18A5D8C1F2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
	 <20261213-net-mctp-core-v2-2-227981335444@microsoft.com>
 <4167d70466bd361bdd7a462d3df0f25e320d4a2f.camel@codeconstruct.com.au>
In-Reply-To:
 <4167d70466bd361bdd7a462d3df0f25e320d4a2f.camel@codeconstruct.com.au>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|GV1PR83MB0697:EE_
x-ms-publictraffictype: Email
client-request-id: e5640fe9-d0d2-4c10-9ac4-2f80aa32c704
request-id: 4e665fd1-b82c-44a8-0f65-08df5a025907
x-ms-office365-filtering-correlation-id: 4e665fd1-b82c-44a8-0f65-08df5a025907
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|56012099006|11063799006|4143699003|38070700021|18002099003|22082099003|7146999003|261026140227099003|261022105027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 yspMeXJc73WE2Sm+bKRYC48FswAVG0JQP4RSOLK0eHD5AS8ZZRhSuUnn2J8M841gJZtrDevhMrtIM4BawfiypZjkkR5XZqb7Hva7IJXSsQVAz1CXAbZco/t6ZRqVnOFl+pw3HEfLGOJ0pkbsFxQNmo2jmmG8ZSlOTPp2B49v++2jQ2p2etEU1I4b4Uy5fy5LVPsgzPkD+Tza3rMwDWpUsBIH6A1WUqiq/eK5jiW0sGJPbWPIZCc7bGUuD3bUCXc6I0omBxgD3JmyJmRAgwTD+p28vz9Dk52lpulcY4lULmIUKSt8P9a4V4IOCuyGR78IsHxs091cu3qvIC7vDJLVfNq8yzazJHJ8sC2WVvVWtkXL44wZL0ys8dunRplHLhUaeAEODffQ2n0tKK4vQBiu6BFR2o4Aj8MeFNTiK3bVhJ961rYThbWFfZzvelVfPIiDxfHnKuy/gbFC+8/fJtsen5Qw68cb+v6cHQOGfqPWTWAYdF6has6DVuwLSnNRSsDKfx5vYD5tcadZUPrEC9Ry9cEIgD0UWNfo7i7ECSUklGbHnvIF/Q2W6RQx8t/TbQ60wkrgVhgEeeFRV/0hSFl5+HgTErfL+Y/zZaybEJF7fcbAAHq2gHq/aq6IsnYY9YUAeaAbqQ4YkjNxKqqbv1feJmP77qi6TzEkFBZQUU0U9VWkRUvaKaKAPDJ6GFIbSk9KzOKwXLV+Rjggd7Lby9+lSA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(38070700021)(18002099003)(22082099003)(7146999003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?EKbjgzFYhimPBHYVCuxn5WUSYQVIJArkmfha2H+IgBfgKleVYZ5tH25jt8oY?=
 =?us-ascii?Q?lxQulgNiXQB3M8H/zKcczMrFw6gay8eG/bMKLNSo23Glm9NiagcKmar7qZMW?=
 =?us-ascii?Q?WGlSeK+6Vtfhu1pv5Engtmg8xG82y3n9/pCw7GPMLTwDyC1nW6B9sPJjlpCw?=
 =?us-ascii?Q?VczUqjvR+j6QjcfwRJD8vrLaCoZtyTwfqY9/LI8ikgBw4dR/G2aPCTxuRkZt?=
 =?us-ascii?Q?MK+DafOCcgavKns6+hqPEkA61IjV8cqTh7rpVHdAUcKKgXiVQTa2kaIx2CD2?=
 =?us-ascii?Q?MoTGEXbNMdGUUcaihzPbcw6hAGZapGHlBZVaqHwv9o/2k4Ka3NsZe/kzKRaQ?=
 =?us-ascii?Q?oXe6GLKr4OzD3oUeTqu/2+Jb5Dr1QdCH+l9QtieHLUUimOjQFhyBfHRVqCRv?=
 =?us-ascii?Q?7fk1bnvDVMJNrhM/3zdY5opbMwe+QSBOdI7LOvG3qkxJyM5vKdIgKdJ7zBQ2?=
 =?us-ascii?Q?SHcu1fy0wxdV2RgnjeXrJ/Ep0+n/MeH4F12mQEqG46iCu4hPRrSeP+lZ/Wns?=
 =?us-ascii?Q?apxfd4DUCW1t1b9qB0IDLI0QaXTwMZP//QAJbbY+VbRUt3pbagAfXr/CTnUX?=
 =?us-ascii?Q?i/pPW5WUOV1Yb9mnubBlFa6zo2WvkH5ox1ynkZCobVTztRDsfYVlprUSjy/o?=
 =?us-ascii?Q?H11p6pZzbwBT7YFc8dZCJTuZCvJzlMYD8tEDQ8JZ3gyqftONsTUrDHC+F4IC?=
 =?us-ascii?Q?ZxIvexcyk4ju5mEtLQb+orx4PcwQL+rhnhOxCdMOKyAA96zITSQhvsl+hSZ6?=
 =?us-ascii?Q?9JS1NePfMO3A7hBmZ8tmO2Pjl/3z92tO+3GYJvfnO52eS+dsF/xvyzRFz+5c?=
 =?us-ascii?Q?a+TH7gwMk9U1ZzOMojZmU17z26B0U3fJ3CuIZax925VkDTJU654oUF5HJEbR?=
 =?us-ascii?Q?/AYMoyD0p9rA+utI/jmnITffMQv6fnRZXwmPRtXUKF6k/4FPxgMW98eYWKpP?=
 =?us-ascii?Q?l+HZ73FjG6L1eNFV7CfQX9uja079EjQ5zDWmtES41FAJ8D2Aj1zQ/yCVBGCP?=
 =?us-ascii?Q?W4bfjqdwTaBB81HZ2eDITWyWpqsfBCXPlDgVKFdFzMNwtkl49e9YGPGDTVgZ?=
 =?us-ascii?Q?4Ws+rZDPw5o/n1d3nF0FKCT+ukbFbz+Cw2tK6iy+mawao1Gp2LT4SQdDkc0E?=
 =?us-ascii?Q?RnnccESfRBvGJU1paZ14a0lS08JPg7hRQ+HQE4fhGOVEAMdAVYge0RN6ZNds?=
 =?us-ascii?Q?yCTqynYQ/RfuhtRToKF/Mpklv1UQpP43faUpZs9vQUHQNRAmix42XA5EjgE9?=
 =?us-ascii?Q?/wJvbWIv0Re+Ht9KzjCbiOU2SgwKtea+fXN9pDVPt0cC0gGzuTYGcfPeikEw?=
 =?us-ascii?Q?iMGYUAxr5bhtS1cjWL30ntOAmt+ZBpcB8dlgLyJ+iX/XbEzNLrUMk/VTfnxS?=
 =?us-ascii?Q?Qq6yeTQ+sN0fde1nz2p5FSd/Rm5EVwUxK/45cQyLC4YTnsyaxJmUnapyN9/8?=
 =?us-ascii?Q?6oV6sxb/ZwMFhZsLSxe63WU19BreFmA7Hx8frwhnI0l3V33LktONTBSLsE+A?=
 =?us-ascii?Q?a2eiClwPQ9UpUV5EUVC8lLAGazl9CLvreu4t8zU1BCrRNc0V7tjzsr2tNjkq?=
 =?us-ascii?Q?+9NtJYH/mMh+JYxzSMXRAvyk8k9EKFlv7k/dhasbzIhbasu/D6B/GZSzdhah?=
 =?us-ascii?Q?FJ2oMIWG7KtOp0Pc3dTmUkZUXgKFjhaMmOlDmDY6Hv0K?=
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
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e665fd1-b82c-44a8-0f65-08df5a025907
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:50:23.6088
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lEszXJ3JikSD8mWPKvCRcPQUCxQ/6MNGLHMIuDhIwxnfpuOG9y6UlUWUpyCUgMrqGm06Y12XOWNjfw0S5ThzYrAbSuFPf1xiuaS6qrpaTNc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR83MB0697

Hi Jeremy,=0A=
=0A=
> This is a bit odd; we're attempting to mitigate a specific failure path=
=0A=
> here (that we know has now been fixed!). The test failure itself should=
=0A=
> be sufficient, it's not really the test's responsibility to clean up=0A=
> external code.=0A=
=0A=
Agreed. v3 drops the mctp_unregister() call and leaves rollback to the=0A=
code under test.=0A=
=0A=
Thanks,=0A=
Felix=0A=
