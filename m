Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796011706;
	b=oua3C5CqTM/gWVVSSaZRzoOSEYIkamiZMdGMhiTD79B+jX1knWwi89uAK06V12chgm5z
	 VyollfKOA1NZKS+7Ax+pXFelrhcJ4zcwf/hCFU4Q9Vq4/L4ay0fmSB3wFU6yFxuonr29H
	 cGzyxL5CctkQz3+6Z0P7DCGyBzF9MV+FiW22KKjhaxhKau0Zz0WWvxhdfYQFAt83tI5ry
	 kgE3GlbK+gkBJB/FYMDj5gmCdeHQhy9l2j4Cmy4pGtF3zK39nIUycVymBP4IiJid6lzag
	 MhaxfUWqCGRIo0EDEuRtgLhI1IGuXzJPIBYgNIuVwCDgEnEHpvcKbcPSE5Z24RwRvPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011706;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=ZuhbNSrJoTsEoirpjLXohht3X7CiYgOu8qmSW7hf1LY=;
	b=dBc6zBgUWYYMCgr4+cZhl6Dsr3PIWqPPxAX1tDm2aUZXcVFN6EsxPlrFagS5RsBhNN8C
	 3ANWsJsgvzkGFxW8nBSnxHPgJJHoVvNjBmfnnI2xFYou8GZXzTOSLI0yVn6pdfYsDR60Q
	 NvPywmIGNfGdFc+srSx/Cop1ysUDWlweoEXCxugJ3qbafn/DJufqRQFwnwjrQzZxcGbVZ
	 wiIVo8tHasSFAhnJQqOlN02+zsNL1ggyPsETLBCxaF6r5vxa+6oZh9moH7bsZ30x6zOTR
	 YgEk971qCieMtN1Egs/PRI4HXgY0KCE9+BHUKfPJf8UKhmlswFReJ9xkXCo7YGqBGcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=RmR6fc2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011069.outbound.protection.outlook.com [40.107.130.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81437606A333;
	Mon, 30 Nov 2026 04:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81437606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=RmR6fc2S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nMUsEDgVRbJ0CIeNLu9vGav6Xxhe+ylnoWYubsbIsbtNSl2L2C5Vt5KXp2N4Xcy3WKTw9JacX3RZ1nAuGyVpxFW518yas0fYlTjQgAi/JuxNdRzzflxXTBTNba2qVB/VaF9pyzdBrY/WbwKTte5QUSqlSvsPII97pqfHXNLamdy04X/l/0fmhUtQmDf53WiQZQnASTvAwGrv6TP8iZGvljiV/2a2evUdWjyLUz4tKx2hsYAtuGQi7VgXsR5+vM8+K0IKbRE7KRHCXqiWOWOQUMbejIrvbHgaJysT1DJXhv4h97CecdFF17rM6xqU2m8zjl5+3ixO7AuoMR9Lkibjqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZuhbNSrJoTsEoirpjLXohht3X7CiYgOu8qmSW7hf1LY=;
 b=YTsdzcJbjJ9ZXg23T3iWmpHUf6v76tTHQ/7fwUdkTINz3lEFnApQ+om3EdMBwpLSao1guKzn1ZXANG1b+Hw2vkHis2Kd/lAHtYSUhfvyAUgXoeTOIebl2DfNAop2pntRus7qSr69cUElKNIU20+H5D8kCLI+lYONRhtebLq+xfMfPdfeAA7l/Cpub55Zn/Cugx/TjQdVDYLQ8/bu9c5g/cF8unxI8AOaBSVjk6ZzVLLnXa8hOvudgDySFx3rhJ/9Tji05/md29Blo9wBAzA9wrQq/ylF1Hbk4NJsiBf9t5ZmEYxCG19HqnOgjuRdVo98Le1OjfwN1UbDDS4Y927gEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZuhbNSrJoTsEoirpjLXohht3X7CiYgOu8qmSW7hf1LY=;
 b=RmR6fc2SVjpTt7jVXWzwLlASSpiv8oKA8yWAtLnXP0hvmcasnvPgTBbJP33Bj8J4m2GgMIzc4xx96eQJ+K8pEMrv6uCjWoZa53Qt3bVM9bAH0c+LOx7M6LV7Q3JrRJD7xiAnVVACahUNVjpgZdrhIsQo9PLz5e8y95SEVLAR1Xsh3DwBL0m++YPPCKBL4Czg3xmV4t9PI4SjVRreYNPvoMKlOcTxArWc+v+dqHR7kLYr8PP7YqwlFgG8kgR38q6zXmaoRPR0hdQDlGtDXLypE9zj3JfZKLRckrBhaxrBr/hmwahFw9lzx1aLajPPtt0czCDKJkVeI7cjvCIdy2PiTg==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AM8P189MB3142.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6bd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 04:08:21 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:08:21 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net] tipc: reject bundles too short for an inner header
Thread-Topic: [PATCH net] tipc: reject bundles too short for an inner header
Thread-Index: AQHdf0H4+PiOPk0kikOUdx1TfpnQOLdF/9ZA
Date: Mon, 30 Nov 2026 04:08:21 +0000
Message-ID:
 <AM7P189MB1137D6935706703EED5A44D7C64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261128140830.58925-1-bugs@stellman-greene.com>
In-Reply-To: <20261128140830.58925-1-bugs@stellman-greene.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|AM8P189MB3142:EE_
x-ms-office365-filtering-correlation-id: cede2359-7980-487d-1c54-08df4e979267
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 wdbDars0rJ+Is7FgePjviuCWqlHr482J7yBgISWbDeZ+XchqrCuaNO6FNjHz4iBVER3QsEZ/L/IFgma8QMVJr85qVOk0Mu0F/Huz7JypLxPgpeFwRzjdUpZcPbhFPdle2XotMh5VQeqVaJoAFmrZ3ROv9JBPzFgWCTXS2vMTzGD958nPNQw3GGgt+3H/mVynucauae7XnyMII6jpJ2XJHtWPUGGy47bg2/guPe1JIE29oeAary19s09lJdI1wzW4tTKrzSFtmU3m+sMiGbWDgrNGxKyiaNYyt5AiOoPJPAcT2J7tHvlvqJsrkxYgrwQ0Z6B6SN+t4XvAnI46n4dQtdxk8PaHUSCF4s0A4BWoXvcB+UF/zW2Dt3v5XQI9BlUWZPgu0hG8JYg49LYjb5il+73Bzb4H0hKyVtroZwOaHzbAC/JzCEpAyUZAP+vCDwUvrEBiA756a7VsipfeCwyQ7u/gzH8GVj9a0iDiyCiIuoByfhbVD7MNubHCrg5VzNIlWbuJLyW/SBKQfj3MngN28xyRAzIGLc2YHhPbtYH0L25Ec3xU1cscW+lgeSHShES1X7ZRtzobUoo3XmwE2B4fRC8WCLAt00fp9ZaYnS3cLhMZX5NmM1aI9Em0Dl+qtV7601BFUch788yoB7hjpIwwjk97MJShULcHMlYjj6LGrogwQZSkC2gtNp89OYIpbEI0dkDZrT20l26OOeUuGsdAkevPBM3WDyS18Fnl7BrHfWM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?0Giz5bd89bo6sv57466IASC4qI6zl90EIO8RLWJQQC2Jq8lozSXRgIdPqX8l?=
 =?us-ascii?Q?edJgLPYGo8Aa8cYCjzCTZPMsrNdrI3xX0c56Y+ZAWDqsRmynKMQ4FnE20Smy?=
 =?us-ascii?Q?CaulGTe3lpWw3U41bgoLqRokMOcn2yFOdK04uXP8xO/f2Mt6sMfcMT3yBDR7?=
 =?us-ascii?Q?ChIAt31JPeE6bMVE9MwGtFugT9A5zY89XweZ1tg5MRXGAALJqev2ezOe0dL4?=
 =?us-ascii?Q?BcBKog9S34UD4OeBylouZCsy8qYsCnHb4UyPWrqOLEVKKKBrqiUdvX0WSKG5?=
 =?us-ascii?Q?yEL7FPhjFQi2XntgiH16nnTDZRoiM1FqxS1PjH4eWGhVh32KTgshuY7C/4FY?=
 =?us-ascii?Q?SzWHtDPF/EsbPlcWqAkZ1hmVrieAm4vHCULNePBMDWsnmpe9O9p+Of+Ka/X1?=
 =?us-ascii?Q?dSXJYiYeJdqfUg5cs1JBXk/+nKpOk/pzb4AytiWqF01jx/10BBHkPYovY046?=
 =?us-ascii?Q?OSi+RhIL24UUroOwOkXB9aFBFFMql34sre7iJEX42ettDp/+ySLTc6Q7edVZ?=
 =?us-ascii?Q?x5QoKpu4C/jTwxFdCWsSEaAB+r7ci8slVv+BqD2Sha62IfuBQ5pl5QLmcmy/?=
 =?us-ascii?Q?4/fZVNrSlQxRJGaFKDI6bhqU7GFIEhTh3UXrcQiEwazQHXUl9cLXE2Iva9na?=
 =?us-ascii?Q?VGWxsRVYTIRVnW3/fyC1l2auN7bD7svUdxiT5MVIHz1A4dprh2wN99zeTptE?=
 =?us-ascii?Q?X+ZVNp2P9SMzgEwpwqy21HSq6km2eWnCXvFPMJJZuFKgX63om5uDv3/yiNtu?=
 =?us-ascii?Q?TXOeOsT7x8RLX7ksn+6wlYxCmc/jkCwe2lLjD+pDWNSG/X1+JRYobaV2hN+Z?=
 =?us-ascii?Q?kO2J5tj3hBDLIZfaeEGKblNTVlx9zsA9fggzAeIMA4tCUANu2W+C6T6RPLNJ?=
 =?us-ascii?Q?/g9O4RAAmNm24j6o/uYrpP+aakOHE8VwAPh0xz4Z/tbsh/qvPy07a4spldhA?=
 =?us-ascii?Q?3Fz7ts9a/ebdWc7xlQpRDFXmwWbeyG2XwODg2Z2RkjysKnCLI5n+EgdI/T2h?=
 =?us-ascii?Q?Bujtln9hHO15RpNI+ssr1Cr+I8SLhK6Y2dPzAn5Q10JlUid5mzDuMo5mx1qq?=
 =?us-ascii?Q?xiyLPsN1Z4nCuyL6R+0Obo0yImWRVYoUi/YU3cdaYg6R+/OkMY1bpXIVMH0F?=
 =?us-ascii?Q?qye6Kms0uwpPsz+FR2csjJUKQHg7zlXGNLmUb7mQdrBc9e9wktPo1O/KhstD?=
 =?us-ascii?Q?EUiLszzYSBjs7gw9PcLFYnj6RXWS00ZOBqsg99Xmofr4yY7D+mfjtDIlbO7u?=
 =?us-ascii?Q?N+SEHxwxphJIn5ttrpF/+bt2tn2F6ki8BujMrTH24U1NEF71jVIlHvRmQW3G?=
 =?us-ascii?Q?TycPcuyrzAe6qF831RYg9jS6avYtY13cheMQ5V5jy3GsDaqihOe27AoRRvTV?=
 =?us-ascii?Q?lDCv+O3wUlNJqqKbtPE2XYQ1iOoVSnf2W2fh/CezTFvojbK0IEuqA3SVfdvb?=
 =?us-ascii?Q?HGlyPlWzpkm8NvJIJi3SDvl+Uj4I344qOMeZOdERelVs6eeENsZR0MzJeu8L?=
 =?us-ascii?Q?4LfAvW24BZXAWdjcd2QmLz9GwT+5xgFLGC++tDw4ceVJjgBUMWCWgeEcsFFG?=
 =?us-ascii?Q?8oBBqJ5c0ptS39QO1yuCvorj6gOsiv5+FUECI2YgJiJjjoYmTGayGzJiwX77?=
 =?us-ascii?Q?ZaRNcDLONcIFA1UL/oPe7KX9YYvWQHlXVe93e+cjoe9Y/aYPOYoKrhixssre?=
 =?us-ascii?Q?JxmRneZYydUP9T7vZVgZNJ6ANvC+gWDToSQ1cYXJRkYRP/SNhEf60dMaGcDF?=
 =?us-ascii?Q?oTubcWLfDQ=3D=3D?=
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: cede2359-7980-487d-1c54-08df4e979267
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 04:08:21.2958
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zmbPiiOtvfzSaQz5aNd0WCWgwvb7lgML8jj6WQk/d7hkFB/9GC/etTDo4C9JRCiHbjpcRBmDNkunHnPmOBTSvii6FyB0QYvpyzw4Pfoo1XA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB3142

>Subject: [PATCH net] tipc: reject bundles too short for an inner header
>
>From: Andrew Stellman <astellman@stellman-greene.com>
>
>tipc_msg_extract() checks *pos against msg_data_sz(hdr) - MIN_H_SIZE.
>msg_data_sz() is unsigned, so for a header-only MSG_BUNDLER, which

There is no such "header-only MSG_BUNDLER" sent by a correctly-configured T=
IPC node.

>tipc_msg_validate() accepts, the subtraction wraps and the check passes. T=
he
>following msg_size(ihdr) then reads four bytes past the end of the bundle.
>Check that the data can hold an inner header before subtracting.
>
>Tested on mainline (7cd8495c0f16) in arm64 QEMU with KASAN. A test-only
>debugfs hook, not part of this patch, built a header-only bundle in the ke=
rnel,
>passed it to tipc_msg_validate() and tipc_msg_extract(), and poisoned 8 by=
tes
>of tailroom after it as a redzone so KASAN would flag the read. No live TI=
PC link
>was used, and the bundle didn't come from a peer

This is a wrong usage of TIPC because TIPC does not accept "Man-in-the-midd=
le tampering" messages.
Those kind of messages must be prevented from entering TIPC stack (by using=
 IPsec or TIPC encryption feature).
It is obvious that checking/validating a tampered message cannot return a r=
eliable result.

---
pw-bot: rejected
