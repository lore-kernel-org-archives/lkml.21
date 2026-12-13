Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797156878;
	b=1SwQM7LfTvGt5rpD3JiSZCRKW7QJa4Ju8xUlWcLN7ncIPOXCAYOgpsHaV95vwgivXPvz
	 5yiiTRr2e3+/C8524kj/BsFYW6Un061YIgSzdYgmOK3wl6t6IZUdrtJg+cVNx3fc5rqf5
	 ZbKHmfq/k99jLbJALvHit8m6ppFdOudzHdiieAkiAK01/n3HLsMXUvqdjmcwLiNxIaQD6
	 DbNLIY9ZARmjbIQDMsIPocRlORNI1zRQlbUFBMDPaPEwoeluLp3ALUsnqAckYTbBoNd4X
	 o0cBVtOvJjm29DSu0JyCAAxsbfleAHNvq6+z+ODYDBihlndZw/QGV8a/J6uE63NkSiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156878;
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
	bh=+nDHFoJNwpqXByY/Yx10WrXmZxknK8/L0fid9/VxHiU=;
	b=ecwwQZn6q8n3zkfaVseUcYJ2qXGlqmDkwdh/fxy5WtE0MncuMVRXuhGNPT4SJU1RAI1K
	 4fJzpbGm9jWeuMWeXnk8PJrQ/y+/7EA+cxcRx7Zim2wyk5qtFAt8UfCQhieNdGGGznmhc
	 qSD249BkGSRuWgIxOH/4qfkH2cKipRIOVYpB3cHcHI5cx5+fUGbWRAVTzp1Ji8+qmy96v
	 +GrYbYuWRm5bQqPPGNpE/M8ziPLOLB3H+RFTLLleEu3T7PkD7ZGt/L0Pew+/zCy6gWZBA
	 PIykIXPIQ0Vrd+b0xGb4M2OMfwkwJlgNL5dTMgihGdHzA5eoezzjgbHaPwZ1HwzhUaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XPEtBuLl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.111
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021111.outbound.protection.outlook.com [52.101.65.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AD6606A691;
	Sun, 13 Dec 2026 10:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9AD6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XPEtBuLl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQafDl1BNogk7Io5g5Yxc/nrFXMb0Z5qwAMrdf+AwMGstEhJz2e8F68hWT+kcVSkKwspf7zc6LkCldK6FysJ5258CuKXH65FaSCDS1N9Nz05QvJWMdA3g0u6q2HpH1gq1g1cuidJGwwOEUU16Za9XQgmFmhDhlwfwaOesHGkzcda8AP1SH44KPcTcdTlYSBfNCISqH/DUfTSyaFR8nZkZ1pWZUMYs0tKLps3xB6+Onyb1yJ+Koh6DTU+qID/++DSBxBa9GYNo9cmCqkvQkm05BwyTpv9+0/ijJ1Di3m/92sb9Lmo9FymvdvCoepLtLz4lJ2n8AsuutFfvkwTgu1jLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+nDHFoJNwpqXByY/Yx10WrXmZxknK8/L0fid9/VxHiU=;
 b=tFphnCWSlO+WPT4N+Pc9+mIlXz3OvJ8lPDjg2C9XFq5Fs5XFVqvw5dv8yV8FA/OQ7umfyLMQtXLFe2ogMe/QOgtwfl9pZHuWAX0XvMFgXIvA2lxseql7zCDJC2Y78CDH0Zy3eVA3OybGqtKDuhIjEFcogL6K4pRXMCOKZp1WL0lNP8DLXjOh03rbnaEEPdIFzCy0BONQAL0nkN1AoNfJDUOHVfYY0t+uqaPYoLEgOXFa1wnCjy7Plnful7o6RjJl+R3ZuYApCax7cZgXIuw+IDrp1jh/JPSlZir9aJhK/CSblvJMdV8gYwJWFtmFloPLl9Qf7KZ6w08N2IP3mfdGdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+nDHFoJNwpqXByY/Yx10WrXmZxknK8/L0fid9/VxHiU=;
 b=XPEtBuLlLeCGsUV+r45Wd6YbMHC5AkKAV+SV+RC4h2i8kN3nX76+WY58Thxlq39xqHo4j+pkrktmvavbVKyiARQ4q6ZLTV/HbLx/yRNjsaiYexnVXYCqYcyq3R5ZYhIQmaD0WQIidl2E2BJcaoJ5UWVxyrz6zBvpXxlSN3Sg7u4=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by AS1PR83MB0516.EURPRD83.prod.outlook.com with HTTP via P2P; Sun, 13 Dec
 2026 10:14:34 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sun, 13 Dec 2026
 10:14:34 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>
CC: "bugs@stellman-greene.com" <bugs@stellman-greene.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net 0/4] net: mctp: fix bound-socket lookup race and
 netdev register rollback
Thread-Topic: [PATCH net 0/4] net: mctp: fix bound-socket lookup race and
 netdev register rollback
Thread-Index: AQHdiuq/+8ARvAVGwkSbfX3pusgu9w==
Date: Sun, 13 Dec 2026 10:14:33 +0000
Message-ID:
 <VI0PR83MB0590885811B6F409310BEDBFF2512@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
In-Reply-To: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|AS1PR83MB0516:EE_
x-ms-publictraffictype: Email
client-request-id: 50d5d4e2-3890-457b-9bc0-733eaf5ac456
request-id: 671892d0-0a22-4107-c80c-08df5901e29b
x-ms-office365-filtering-correlation-id: 671892d0-0a22-4107-c80c-08df5901e29b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|7146999003|10067099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|38070700021|11063799006|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info:
 Zu5ffxHKnqD08ebr5lqA68AHDtW4SOppesKBuE/bI8xdO0eDW9i2RuQOsu1mcdgnV7gp6BB0Os/PVSRUB/GmkOMNB2jRgVfJDYTYLGen98p5YYBuORamF+LrG6TJrT5gFq8WmllkK3thGe7SF+VsqojPvYIZo2Kl1VaStIzh3e4BE3serZQCs4e4MOC+YWAEy97Fid7FyfTIwDE57rqYIV17xrkt+wl+2gPKaIM4eNakimcecmIm9QA/9MYjgGxTqzTvbOnjWrOJxxPn5ITT3gFLld2dfM8d3bnNEUlSWrZXmMxGVVpu5a4sRYoDx6ugUgRf5cHBybSdVGEpoOJk2eoJHVB6HqxSkO4w6xUeEQpKq7AfTmeUKLiBiuXl6htQQXIEvtY9oM4WDcnv2hIC6Jya5qRBy0PJinZJ9pFAy7mQ+2/zZOWIeECQYT69gPdB3ouZO1HFleEeXy4sKYbVnlY1JGmrx8UgZEsQ6VjASo6PrFG1ExP6O3U+j5r3hV+TwkjE9fdaZCopIbe4rt1hxQW90t9KK/RID4gtsKDhR4USfoA6TNmGnb4qDa06hC9Pt9qAnD9nK+LLMMT/8SBeBuMcfixMzj89rVzsoGCUFH1dbIj+kMhWZREfYlQGot94MG2jWD5Gxh0sjhI41Vf20mZ1zpgK3iq5KxKe3iOZf4b36iTUC716eX0PTtcfTh8OtawY6OK9KFC4Deos5mf//SlqhIuI/Jyk6uc4ra9FE+M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(7146999003)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(38070700021)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?/aO6MfnSE4HSlDQs0vv72MdXp5gDpeIyUuXPifakz/AgjYbuG1SEbttLbtOY?=
 =?us-ascii?Q?qvwt9XhzN4xq/9p294J0ERug2kQssAgmwkTx4Fd1LIaSEwlAmoX5K8NX1ol0?=
 =?us-ascii?Q?WYbpHtGDdQUFQ6Zq19mLETyw3xO3XIeMpL9e4ybvLZ+GIObxFC8AA/fc2Rv9?=
 =?us-ascii?Q?ZNnOQOfPJl6QVhOTSNh+NkZCJUOfSBqJJMhn+8ijhKX0iPsaIDa6kqSyJLdb?=
 =?us-ascii?Q?9/QHfHDiMwz8ofEpgU9kXSJgG1dlmW6F8LlmiUAYZVOP+T8xxNhNzvaYfJmY?=
 =?us-ascii?Q?bwRwFpGPK2JR8OnhX65pSwrUQBPZ6dz9WT9ihC8YsuVLVO9IQUO2QSba0YJI?=
 =?us-ascii?Q?NVVH70xDA/ULKoYumuBlx2OaWILdNsPjcbR7UejDZUEThM7PhX4xetCmtpmC?=
 =?us-ascii?Q?BEonymvn2ZL3aKPthZk3pYbUm4cy8TtuWckuTupmsb3X0YoT4FRnVp1y2tTi?=
 =?us-ascii?Q?iEM2AuzYmnl0/tQZMtG76Ro1VEa0mKYm9huUtLjcPSwg3Y3rS8hxLPfsFOsx?=
 =?us-ascii?Q?HMFRxJZanaJgVYisUBDk4m1PeseyPe/eD9Eux1/Q4zNqA1OCxd4SF5s950Rz?=
 =?us-ascii?Q?7QQ6wB1/7929ch0GvmKHN5JxiMFZwEgjsyUkg0xig3BWATlD5VmtXcjM5992?=
 =?us-ascii?Q?guLAJlVv8KBKZz89Ui091+u2aNdKCKryR1QprAKEyzvIPAJXzJZBElEunOKg?=
 =?us-ascii?Q?kaJ2qZGLLmedVSF7mLEjgBfhSzDa0d36ZYVbxhSmDUTonfzXfKwj9NlWVx/1?=
 =?us-ascii?Q?1x1KVchZy9V2GwrcrygkHsG0+kG+NqQCXr6FjC6QScgE0bPywikZjRs3jlvM?=
 =?us-ascii?Q?tDKZAks9Oz++fIzeP2LdzjGn1SHwobuMpTvs/afumHkwucfB71p/hX8z73Gh?=
 =?us-ascii?Q?VOZlY/wObBw7P107Mpz4Xah1p4kv0TnmMPBai2rKgLTQid8VHzH82FfA6jfU?=
 =?us-ascii?Q?oOKCd6ppRUCbRDIdEEUzkaLW66n3yQ7/ujq861hmXDVWpa8tV3IhHGq7RDuI?=
 =?us-ascii?Q?xpuEJwzS1Z/1ey3b+TaL0s5KO80lulq6dfAWL5XAo2BtjPhX7jcU6xJjdrcB?=
 =?us-ascii?Q?kiaaaRyBIPPpIbc3YtXOXCYwn7Xm77HWNyqIY3nRVvhq92QcekwRD1v6sqfz?=
 =?us-ascii?Q?YzcZO/zPb15EOBceHY90OwR2ra33foWW+59A/GbWrW0rmPwpbRdHSJHA1s9K?=
 =?us-ascii?Q?CRMiUR58HCjQ/lEPMCOguRNeFVtxXSOQ53uf1KVLCBT+AZ/HrqBhBP21kcTu?=
 =?us-ascii?Q?qLxSf0apCupX2JI6UP75gOste1Ntp7Sd9IFkBqqYqYhlAY/iUxqWHGQPfFkt?=
 =?us-ascii?Q?gqX9msW3nB6jgZAQMDI4mwjWKuCoQHox+PFCGDtiLEKTIjg8ydmZhuumxRzh?=
 =?us-ascii?Q?kQREkXTnBrCkDJSG5KjOm7xENzZPAKTRsqxQYpf1V5IhFVF1A+st4CeVIhNC?=
 =?us-ascii?Q?ozenz0njX0qtcTm85ez71O86qOsRRtUbbHL84oPLs0p8tNCURAmUn9MuCGI3?=
 =?us-ascii?Q?kLdR8pgcaoUgvWPArV/T1xPNFGv6cIqqd5s8/yLm65FOLxRV4BkG59eB2+mt?=
 =?us-ascii?Q?Sp0rfaN1IJS/lDsOhOYOhKC4a1mO+M9ZO6C7XWxkbbFmOtmbW0k0rBooBvyO?=
 =?us-ascii?Q?tcHFtdbtRqSbbGUPcs4egP0+zlv1k1Mhl/zPvmQ14kJf?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 671892d0-0a22-4107-c80c-08df5901e29b
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 10:14:33.5774
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CX3Q3/OUmlWg3smAv1iBoL8QGDc3TCUnH2PZXIKX5om+BcF/eiJYvFmFf7vt0iFGoppD4GiIisg/aGZWe75L/vNw+yuTHO1Q0CrlpOFV57Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR83MB0516

I'm withdrawing this version and will post a v2 against net-next.=0A=
=0A=
I'll drop 1/4 and 2/4. Andrew's 46b964bceeb4 fixes the zero-refcount=0A=
warning in mctp_key_alloc(), and e03681c922da tests that path. Falling=0A=
back to a wider bind during close is a separate delivery-policy change;=0A=
I won't pursue it here.=0A=
=0A=
I'll keep the registration rollback and its test. An early failure=0A=
such as a duplicate name still leaves the state from mctp_add_dev()=0A=
attached. As Sashiko noted, the test should copy the existing name=0A=
with netdev_copy_name() and unregister the duplicate before=0A=
free_netdev() if registration unexpectedly succeeds.=0A=
=0A=
Thanks,=0A=
Felix=0A=
