Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797156877;
	b=LWEsf0CglLy+8nMan113u+nQ924caeSTxqw5b4nNZPo7RUh20vEvw69JAUDm4gBqENDI
	 PhRJedbp+cx+Wnf7czg0EGbGM1NYEAru9fy7dsyIlVIYeU9yn08RWn/bcP6lq9VLHcXaY
	 Yh+/0YoKuGk1ce5+s498g5UHqESroI+4eNrgMvzU9DpE5znwPmgjgfSm/pCZbhpgzivU3
	 X92GzNJcFsNhfd/i9wRutIHHVtB4ohViwQ0ZFKJwdNDPnC+oT9WB+Aj27jZrPfcm1HCQj
	 ln7MuGUim9dfSVRheEtLnGdkkxqqr8VubS1uvoS7qTO/v5zkpe6PhQzZRU4/qTr687g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156877;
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
	bh=oLUeUPusg5VAqO+BkMgEhCKq4Sl6OnlEjxVzfdPP9C0=;
	b=WirtNJG31cJeWu5lA+PAy+e6L8nCmfno59X+Le7Jz/Pe7wKQOZNvaabxfqfGtdRzjtHo
	 wRlnJj2/8YQMwu4ssuGVOEwvWwuDVrXVa2Bi6vfk3eE3wkaH9dnwKXTy7Yq/LtIqgGKor
	 B/edpVAEm5TbLQLNknV2UXCPpX3XaPw+rgO2oH0iuMxaRdNCS/R1d4Y8rvybKlwGljnzm
	 KyBW2HjRtfAxVuEuDkN8EpQwtB7rQxf1vyInRtdL/hwW1be8TE9TQjkphC7lSfdcTWrSq
	 dSjCeOV3lwNw5TuIWq6TgfdUooKA6YQDDwGdvaJAMxHR/cZc14xN5wTDGuNF0NgOgFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=hgSesYUE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.123
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023123.outbound.protection.outlook.com [52.101.83.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096E2606A697;
	Sun, 13 Dec 2026 10:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096E2606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=hgSesYUE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JYxGkHle46HpQTYS/FEs39dLsxt5lBRbTIU3sBA4/Yw/nFqd0crD2rawSpIEdOGI2jayRscoFPiAVVvqZ/7otiuaf4nPU3nv+EYyY3FzSf6gPjuL071NjRyPuvpUA4GN0HxubNUCDvUtebB4I4cPcAqimXVd/wpv9jBinCzk/g3eYXwhtyX+kWHejFTKoWvzQzu2EuVseVv1SyLtuqJ+XFGs1KZcENYiYBWcMZ2C3LKRqn0gTr3hMpvxadgtOkqdG5v1scpQMvj2B5t1PBDKQP1OoDdU6JAWIuFid/v0mddHb6y/yMPwC2gnpRB+6qln9xbd66WFvzoknborXcIJhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oLUeUPusg5VAqO+BkMgEhCKq4Sl6OnlEjxVzfdPP9C0=;
 b=H4F0ZfUGeQdAdxy7lapSKJtFzQDKCeKo8ejhGOZeb+P1Vxyfgpv93X4hIPOIbKNQq5P9VqnfMsGkMs1TOt5rXnnvDskFxqYBPT/HxnZ9G0dEeG3RrjaoYx8/55NpheVKlMJ0+SpOKIt7QyZAxS7q65sJ+siUO7dM6NaM0/9UFiYKfgbkjdJ6xjU5+Pl1DFoaa5WxLADRvHtvrc8NpEC8pm6CWLu8oJjgszQ6lzUwdxtfBw6eW7wZGDlzXQ7Tzl5kykR9NS9B+DoQ8WqsltLVAgfk0K92cWDHenceTovtbdeZ7FjwTeBZ4tV5UoCId4cYNz0c6niFiWdpdofumx/obQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oLUeUPusg5VAqO+BkMgEhCKq4Sl6OnlEjxVzfdPP9C0=;
 b=hgSesYUEBsA0/sSRxzGVGIv7Gt5mvHS8G3clI33Rj0YLsqqWz7lmwSjjaRGtpaB1kom6cWNGrGatZPaMhDVUYEwDup/wtryxed0kXE0RK6HhvfQJgeUhP6Kviz/AiZp05CG6lf1Aphzk+xTpYhOt4dTwtzIjluNu7reb7U/ly+k=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by AMZPR83MB220011.EURPRD83.prod.outlook.com with HTTP via P2P; Sun, 13 Dec
 2026 10:14:33 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sun, 13 Dec 2026
 10:14:33 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>, "kenny_hsieh@jabil.com"
	<kenny_hsieh@jabil.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net 0/3] net: mctp: i2c: fix active-flow rt_mutex unlock
 and teardown hazards
Thread-Topic: [PATCH net 0/3] net: mctp: i2c: fix active-flow rt_mutex unlock
 and teardown hazards
Thread-Index: AQHdiuq/Wpvct5vULE206pZ0m5UFoA==
Date: Sun, 13 Dec 2026 10:14:33 +0000
Message-ID:
 <VI0PR83MB0590918CF72A72D8A7D57506F2512@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
In-Reply-To: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|AMZPR83MB220011:EE_
x-ms-publictraffictype: Email
client-request-id: b61b5bf4-18ab-4845-891e-6c41e6f024b2
request-id: 803ad7de-9aa1-4140-29e8-08df5901e246
x-ms-office365-filtering-correlation-id: 803ad7de-9aa1-4140-29e8-08df5901e246
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|261022105027099003|38070700021|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261028144727099003|10067099003|7146999003;
x-microsoft-antispam-message-info:
 fEbGKevI1ZT7zvgYSwlojWeHY7TWsAa2WMyoEH7Efi+wqGdXgbNd+c6GGVGC8LR7OQQ2xN8kh8MJcA3kIhigKtbrGxK7CNd6JxJUkElOOHNvASWrrv/UcXTI56ST2NWEEJRC+4rcEs6vzluN/GAsYttT0gcxoil3Y4VZD50+3tO9qYJ00H3IodNjOdI9a/fiXIOKHooJn4C1/dpUpxvIDdY7LH7ryyfNyBKyS6AOaCoyAhqa1C2g4jqk9BA7FFVJfzG2T2qZsnUcRponzy+CZfTzBx4IyADM4PlnHZmOj+mrJ9UlVYSAVjInJ3Q4TL/qJRNj/ByEKTsVOp35l2eb790DzbQGVos9oyAgMpACXPE1YFIH8XBL48IbwCsDCCdlB5C5AcXadk10LixyUwDR+/s4zhy/kn24wZs7J2GI6pMycq+KDTwE8x6lhQPyY/1aDFbqtfBG4J06AwX+3D1/rh6wp6VHuftyJrPNn3jGfoMfVCTTzhGhtCwMpWwfxiu5F+C9eMHHaXyN7tiohPR/NMmACDG7DFtpPtPodEb247SI/ZNQOlbWcwxU0TBXCvuxrCSlL7acC99zZqOxScRoBZDSsjLDjPyaCxLhb5VaiDmohqJ4ro6lbCSis/kOd4lRcmivss9ioDxiUvEAbBRmoka2gZbLtsJFsyyYxsUvBJw+9Dw3nBTpSm4QJRB88HfPYbKM/wYeWCF/JtoRtXIhjh1/YLSHi79hkv55Tdlbgqg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(261022105027099003)(38070700021)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?jQbyhQSfuIYUD4gZz+eGZqdp++26wW6SHgJoPMT76ALNyrMiA+lExJIJSU/K?=
 =?us-ascii?Q?88F+v1OayeiG30n7+pqLr345tVnR58Dq3sZmqzYUbOhm8n5L6qo1+1gzY4HM?=
 =?us-ascii?Q?LOv6qSBSV8NuwH290+OEHM/nNep56x/DA/1PWT9KCldqpRqVMvqCzsMtyhsd?=
 =?us-ascii?Q?TRGFeKIqM8+Mqd+ohC3FGDB7qrP/fD7F57lIDTyPcob+Ez9lPKhz6bI2HFjh?=
 =?us-ascii?Q?i0pDa6yRgK/hBUB4Tj2EvH0I8Uy8hEIe+tQGtjVpmfwog94Lal/KMK3boRdR?=
 =?us-ascii?Q?oHjcG9yisAp91CICgHIxq629QtQbbgmCP240OhJuD8Fv8XkH+xDHAw1A40bp?=
 =?us-ascii?Q?nQz3dfOoNGBInhwF7TMxNvTWf90HgHCw46jagaSV85x5LMwIaWlBCk0w4oxR?=
 =?us-ascii?Q?axOdZ2n5i0KsVo7hN8/tqOnJD84SvCH9Akk2A4jp3aQ0koXKN5dUAalu1HKq?=
 =?us-ascii?Q?8s00GDPdvO+zpvq4fLu6KOMvho6OSY0EAnbqAOw5NsBWJqo1DNsf4RKd8l5s?=
 =?us-ascii?Q?sqpbpgaz4QTLKA4TtIWs/kpECUEH/S4oOtz/vufbR/l5mVWEIJ0yVgoZZXkR?=
 =?us-ascii?Q?31EnAiffyWAdIjD97Vl5vtprQEty/nj71qe0cWu2MKLcZko/ankYPfRJXDJO?=
 =?us-ascii?Q?icGIULnQr55/ROPs5FPP4ZVR/mOTBvNxKbzG+ZBmGmgJ8YzwVV2fGonXv3Fv?=
 =?us-ascii?Q?J6pOlROv0j1hUcFp9ldQJljnjufR+1BXGTqeYOcjz9Id8EUh31qo3iuGZ9PN?=
 =?us-ascii?Q?cRgOW7dAbSi7o9nc42B9EGw5R0ckj8KIdusHd2oLuN4PNQZeF+cwYp65rQVV?=
 =?us-ascii?Q?wTnEtkMiTyj+//ZlvrMHhhRDfomEqfathVR5ixQzB7UsMDc98EV8gXG1upeP?=
 =?us-ascii?Q?6ZcuJr8uho3cm/JFkncVAikv9pK3GUVvt9B7jPMEfNsk2pDzyNfVJPgrWjT8?=
 =?us-ascii?Q?YgBA5Enc3aqg/+oFBp2eHnuychZ//k/4ITXatrFboUW1AX03fYRNbkToJuJi?=
 =?us-ascii?Q?y9+U/0/0P6bSlQJTxZJRnoHGPt0GHuOGZrEGcrsnfEXQVOoyRGkmdXU8M4tt?=
 =?us-ascii?Q?Nv5g43o6qWX8BtHy/PnIIggYZFwe/e4d2kkAQmrHt9toMn9d35PaX48XyOP6?=
 =?us-ascii?Q?reqoTGB3i+zJnyzVo9vZFYtQLdeZz0rQAr8oX64jiq4nFKTEOvs2/VzvZSsz?=
 =?us-ascii?Q?gs+dxRqlGHJ33rJJih/+SWuvkuhQCxjLjpPnAnU+VgyWqj08YODhqubWYi3p?=
 =?us-ascii?Q?w+jufyLh3TMi3GvyuARuiNUa306omI9iYvQQxp5+Xb/NepYcS/8g6w7bdIvh?=
 =?us-ascii?Q?CQsCFSftzj4z3VkZPAU2laF+pOw+EkVoe6EMGkB8ZZNzcmHf2C5xd+s9+fOW?=
 =?us-ascii?Q?VlPpi1T7sMWkhnKplq/QVPGPQU0VMsJ9qfeofcCwkhB3Mgu0DQUyIIUhUkiZ?=
 =?us-ascii?Q?WLjRzSoVeWq1j94PPK0xKEG5HHSBq42cj1NkYEkWj4G6JYoM5bApGWy9+ZBJ?=
 =?us-ascii?Q?wBaGijd/0zYMzyRaLWveAj3TOpRliYOtNZXIBRkN2/lnvYSM3kqdR+hGd4G9?=
 =?us-ascii?Q?VEpb09LxqhdZGBi6dPaUvD3BbCly9XaW3iiCA2uRh4+KS394QCGGWBs04prV?=
 =?us-ascii?Q?/OqP0ksHJsn8c6glSfT+fuT+J6B7a35D4XyGjYSHGwkwLiKM1G1UWWR89UvI?=
 =?us-ascii?Q?/+vCHA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 803ad7de-9aa1-4140-29e8-08df5901e246
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 10:14:33.5535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 035SugRtPia3k8HSb18VFG/p0zjhsLP4Dd0bFSVXUgNUtDSyPhCIlIJTz2vifSjV1noKxbSIp5bHEKWWcaI47+BhZgSR8yZNLPh+YBA9p0g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR83MB220011

All three fixes in this series are already in net-next via=0A=
c502311f8d57 ("mctp i2c: fix double free of midev on netdev register=0A=
failure"): the TX thread releases the bus lock itself when it stops,=0A=
the unlock marker is unlinked and the queue spliced under a single hold=0A=
of the queue lock, and the detach is idempotent.=0A=
=0A=
That supersedes my series, so I'm withdrawing it. Thanks to Kenny for=0A=
the fix.=0A=
=0A=
Thanks,=0A=
Felix=0A=
