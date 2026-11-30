Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054525;
	b=NpbYvFZWrn4nmk6XubF19H/6pIo38DAR1l7rZiWfze8glydoZGceY7o+29rnDT6mDQM2
	 g9GIFph4q3K/W01fgCUFSyoADxwXnLoYH/5NWDIb3+jIRGA/KSrmwelha7nPnCRfIXjNE
	 lwpaZTMJtFczMVEZDs2TAUBHuxhWETBMF64GUklofh8mcIK2OBo+/+Yg/TQi1kBSWw74t
	 wer0m72wMto9IJYCkBCZD9HKfIGkkIsk2TyymuH9uDCqHDTBFhJLoVrwk91JGe9Q/wweY
	 xPhJQ88HFzXVQsHClewkyDkBgAMbjoOOR0/MNbhqeNDIg40o4EHxZOwIOLyNve4AcqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Fi/an6t/42VsnreZ1JhwWPYIq85NiWl6BB0jT32uaLs=;
	b=vVn5iOOvMlnDnyvVvCIf89bELvGBoBa39yyPZO4Ta5ivQ/wPvNVhKiPohPyCgPDUSQ2D
	 tbQa2WfCgjTcTGIhBgZn7j2pmN3iUGnQgLv/3V8xeggGMuymGuTuGri72G7oU+3JCxJ0L
	 z02UOjHO5wxMcZc9KFh6Z5ManEYLIIl1bCgDui7nwdwXhrHz7FixL7Bf9UCFJrovivfVN
	 ZIegtZtpAefaypmDZErr16SolIc+rAk8l0nmJKOg9hcWMF1B6FjWgGscPfTPmcT2OKpJO
	 FNlLVZYUaoeINgp54UhAhdbon03sZTDen1LXsc7f1cf+NQ7UNGXxAUEgV+fxrJJJA9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=fUBYYVKy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.30
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013030.outbound.protection.outlook.com [52.101.83.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5519C606A31C;
	Mon, 30 Nov 2026 16:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5519C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=fUBYYVKy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUtBb9dmTezfuUJ5lp2/FlY01QjSUf6x6H9+4kBrFOb1ukx3gEFI3z6bP3KvJrZ3ZPvOY69MK29+JEPb45UERKid9y6Nx/lXKoO5BDJDRT2zgbzzrxy7z7Liql2RStnatPxleOmCV01WERGgj0MpGF/Vdmt0RMDG/IH1Kp9RbJk8FfPVj+UAFubDfhmg8H55PJPqvCjDRrhSec7XoWn+3bCgdxUTXDrLvr6XC24oSWpj6IDAcTFtgYg59QoJ2j1vEKM/lZELJ+1uGhU/QqyPp7Rj9sXffXzC2By5SAWRFDsHohtwXhvrzy9kMQ2k/WQWxwQKzeDC0wTL5vfaJiNFyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fi/an6t/42VsnreZ1JhwWPYIq85NiWl6BB0jT32uaLs=;
 b=HRzql4Ud7OKPzVk7dvs4RN0IOdQBh4RA3g2OlyiPgl8mFtAxtMI1lC0zrmP4EDwTWNt5FStEoyYDcWrSsWfwaGnXnU/HYi9GVDmZy9gBUbQYwykZ6znZ/qBrounsm4yi33V/iGmCy83K5SLfhKOlfIN5w3JcmFReKjy1QiSy/N4311aVSOvKnyLF/5gw2SvsFMtpbjnBQL2tDHdv2XPCXd2bM5zFMguGMndb7BCIWK6W5U5Whnxkztdnt45tl/HjydwH78ecwq54XL4h5tG9SVbCdfFzaqsvFQCM1DwcS7PH4bKoFZhk/psKbyoSXjW4hC9IjUpCrqugbmbBEDbwsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fi/an6t/42VsnreZ1JhwWPYIq85NiWl6BB0jT32uaLs=;
 b=fUBYYVKy7B+0qY4BqrTvZ+FkVsImds9GexvRL4jCXE7qsKL1VN8vg2OrrijuHGm9siJakj/joGqpq3Lgz9S85i6YTh3YFZQAnh/1YbSZh+psn0e3d1pvH/orLG4jq5gc1yzD4mC958uLRIvZ11xhb+iGvf//QMZs7+lHtr7cmAZfAEHfVXFy+2dP+wmLjqyvhTXQ/qj9waE4mQEeX96a9LGDBoLTyN9uUPG4yzicWFEQyRazsO5Yu69J+be6vuQFycrtBmSc8mIDAtxIvd3jw9MKGvX8TcBAuujjkmMfPJR7cgo9+UFUc+Pw2ghSTArpa2A3gaWP7GUg+EHkypFv4Q==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by GV1P189MB2833.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:1f1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:01:58 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:01:57 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: don't set SYN on multicast from
 connection-oriented sockets
Thread-Topic: [PATCH net] tipc: don't set SYN on multicast from
 connection-oriented sockets
Thread-Index: AQHdgBDKDG+cdC+980K1PX22aG0Rq7dGxoIh
Date: Mon, 30 Nov 2026 16:01:57 +0000
Message-ID:
 <AM7P189MB11375DA66F9F1585FC19B774C64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261129144901.90934-1-bugs@stellman-greene.com>
In-Reply-To: <20261129144901.90934-1-bugs@stellman-greene.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|GV1P189MB2833:EE_
x-ms-office365-filtering-correlation-id: fdd4b855-38f7-4b9d-5336-08df4efb4310
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|10070799003|23010399003|366016|6133799003|22082099003|18002099003|10067099003|5023799004|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|38070700021;
x-microsoft-antispam-message-info:
 7pJmDDfH6YtsnOgmY+a8gU+ehKTuyUL5/O6t3pbUqGQN7Ays7Q/r0+bAlKvL22xCo6bwVH1e3cR47H/nK5i3MZNKaqGqz53KRx9rshFLjzIEZTKXDUFHttlTh3owJJG5/wgtzy/zt1FKV9b/Wf0AmVICWUXOj/RSwrEMUQFpIMhaANwDuM4Hmn+dAwi6lr+edv4MIH/WkAONbUwTX6TCLBrh8fqLWGOkrLR1iKzWhvFkL5q69C0HRJuJln+MgNZDMlyQCJWFkp6Wa95O3BJfodIAfXV5DrgG6ZEJ42DvAEUXUqTx+1YTHaMHJBbpBdPZafZAwzmPg5ltAXhT7QWp7pAJQh0Vw011FzmZNZNThT5PiCJcNMSsmeSNZM2VcRbkoQw/bXLiF0flml7cuEHttGZc+TgsxVQEJB/hEbtfzMdtpyYRsX/nUoiH+MwwxRIWBFYmWOPOvN/AdB3X/w2yhlND7JOHRwqWsmFT0LHn1Im4A99KbVFcLixQOXNGm2muo6QbKPEtJ6A+hYurUU+0UAq6U24BXNI2y3F0JNubRm2B+Thj5niDVW8DHiRKU9RXaIMWhrOxT43i1BOci+VtXOPALLJ47EFqBJqqSac8uEhM+LZ6ti3YZUCJuUB+jl8eobtBaG0Iwop8+bgiXHMCREICMShDUCDrdUO1dbrjHzsy3DvuZvNeGv5Fju5K7yFh1GjFPjGeMjFvzF5sVK8DGPdtdIIYoaYoMTZKioJqN6I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(10070799003)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(10067099003)(5023799004)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2LGITfSlr8YEj3nCH6P+QnW5WzqxpsNyo1NSvVdRDzviXwIla9SalZILKG?=
 =?iso-8859-1?Q?q7qqWHFxLBRURLJQsOsdgQfAhoz7RqiSk6yZJZBfidbcKhE/oCRnpp6Wwx?=
 =?iso-8859-1?Q?7Kji0VQsaCC5WBM73Tqnnl/LaQu5Ds++jNOfS+6dmHvKBpAJG+dsx4KDpg?=
 =?iso-8859-1?Q?C7OHb9L6Z7gT9IumCmBniadcUd3kVCTgIak6jgcP2GYjWm5DJMRY10Fy/h?=
 =?iso-8859-1?Q?ZU1oEFGjXAcHzsB4tN7yEVhkOgc60bmuTb4yEl+ZDQ65BVA5M6wESw0BMh?=
 =?iso-8859-1?Q?F7/lIZiS0RwYW26eqwCPjo5LTlbhChA7P/NmeAFtam4nKfZdvg+e8isLLB?=
 =?iso-8859-1?Q?8j1Ez08dBY+s1/WFwCHAVfp1paEDMK9QL0upEjyTw197Ih4Hs9SCtuUp8d?=
 =?iso-8859-1?Q?Sg5X3EOH9iq6/VcDFWYQdZd6QrKGQj9/0XCD3TAIUCq4tcFsmsybo/vWrG?=
 =?iso-8859-1?Q?P2+g2z2K19I4hbNZ1dbeqhHkGbo28zMOuJbVBXsVcLc6Yla/VuLNzv7L2j?=
 =?iso-8859-1?Q?IGdApqifE98PsTVtjvlqLfjVLUbRLw3h0OQGY6ZhwObYxuI6IXRvr/zlc4?=
 =?iso-8859-1?Q?wrxZAbM1NenyR/pNAu7GyqWDBjz+1q1291LuFsM/9y0BVAOnNKl/3yIT1d?=
 =?iso-8859-1?Q?4IxKy0jCoqPcheQF3WkiufMsT77hylmxj2As+9f7o8XbbsqaQOAFDFAYgM?=
 =?iso-8859-1?Q?kyo3Y5ErkL3Qg5txUYnSaIrmnJxnD6qtqPtfs0fIEulMKQcoKnQzmwmBps?=
 =?iso-8859-1?Q?X0GvwvTk4ItyEbBlaiR9aoSSDZ/iRsh1PAM9eOjviepgwaERJTgY2GHYRz?=
 =?iso-8859-1?Q?gqfAcP2bZol3VaqDsJKolZomr7LCFvDls88hbtn4AKgjePg70xR7cAMxcA?=
 =?iso-8859-1?Q?kllAWOljn7atYQX2w1DQaCD8KauML6vkBtxRxDcIWgVbneexVVm33Cj4Si?=
 =?iso-8859-1?Q?3GquDIRh3fwCzJn76WMam+wZTq46+EN+Gf7oPifJcoQ89dvU67BUJjvKjW?=
 =?iso-8859-1?Q?x1qwEqY5dXSHDYqyZF+M6gRhpD8LSgQ/kHknFnD2vw+Ex2QNP47aF2dTFd?=
 =?iso-8859-1?Q?2RJV6lMwaxER3U99CUpyks1zDP9bIcaA8zrtR4+e+oQcjGw4Fa23gg96I1?=
 =?iso-8859-1?Q?tgFfrNxPreVklTgtEv1Fkmf7NpDXR+t+AijiVg6vufk2bDO6JtqJtk3aCO?=
 =?iso-8859-1?Q?o5ZF5FnVAi2TbbF8bZX7tUjp6MVl9BtkfKo7cXKpDp77Un28ds0p1+Ddqn?=
 =?iso-8859-1?Q?V0ZgwcHWVYs984cWZtu9SOrgM9sq3h/f9nS6iMii22gpxcqNkYdgsAhJcc?=
 =?iso-8859-1?Q?RBOzn5CJZ7vFWGdfWYUb1xCfnDklTmy1DTEq3MgGfoMrajRlWDtSXkK/rc?=
 =?iso-8859-1?Q?2zg/vipaxl4DVpWpr4zqpzx40YQxCmiqT0kNBdvWQ6FN2eUALSHr7cyTfq?=
 =?iso-8859-1?Q?Ac23ylR5PyYtQke/mO/CYPQEcyfr6yrFrB59/J7Z5XwesLWQ33Pg+msMkV?=
 =?iso-8859-1?Q?tMu/K4VD1BV1Hsb7resJsSGgPYSbS98Qh3QXvg0SNPJubY9qZs0Yvc9oX/?=
 =?iso-8859-1?Q?BjKKma6hmXMqF0HPGPwoR7NA6lkp9evFTtVTLslpYy4js/uVnxyrPs80h3?=
 =?iso-8859-1?Q?0ohgYOGWsoUyGinJ86HJBMXpwXfGwK5/lPUNHlvUjmVmOVCUsDRzGNgSi5?=
 =?iso-8859-1?Q?9WmFrmWK8D4+HUimhQwXfcIViZWezaKIUwjd4aEikOGbxT8jPq2+WLo+d7?=
 =?iso-8859-1?Q?FMZZJLsNTJ07GxXDbKApy28xJFpXlEr8Yl3qZnJJi1tYY7ks+8+Mxx0gOW?=
 =?iso-8859-1?Q?I6QGdGiU9XBzcTSvCECYNDxr+wne7j65LOhSUZNcol7cfysH4pKHgmo7xt?=
 =?iso-8859-1?Q?PW?=
x-ms-exchange-antispam-messagedata-1: 27u3GAP+6OukWA==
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fdd4b855-38f7-4b9d-5336-08df4efb4310
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:01:57.8608
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iticQNwPoiZOAka6gf+QjZGLXAhA0a3+HtWlNz+HmTwdyPKuViTPYs7T+Fg6UUXwFNx1kPdHIr2LUAVhcrSFeL1rc+Ab6SZux9qMQen0OaI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2833

> __tipc_sendmsg() sets the SYN bit on every message sent from an=0A=
> unconnected SEQPACKET or STREAM socket, including messages sent to a=0A=
> service range, which go out as multicast. A range send doesn't connect=0A=
> the socket, so every range send from it carries SYN.=0A=
=0A=
I do not understand above writing.=0A=
Can you demonstrate by using current code (what functions, what lines) ?=0A=
=0A=
> Don't set SYN when the destination is a service range. Connection=0A=
> setup to a service or socket address still sets it. =0A=
=0A=
Can you demonstrate by using current code (what functions, what lines) ?=0A=
=0A=
> Tested on net-next (f89726ffabef) in arm64 QEMU with KASAN, with two=0A=
> TIPC nodes in network namespaces linked by veth, an unprivileged=0A=
> sender and RDM receivers with a 3-second receive timeout. Each socket=0A=
> made two range sends. Without this patch, in each of five runs, the=0A=
> remote receiver got the first range send from the SEQPACKET socket=0A=
> and the first from the STREAM socket, but not the second from either.=0A=
> With it, in each of two runs, it got all four. RDM multicast and a=0A=
> SEQPACKET unicast were received in every run, and KASAN reported=0A=
> nothing.=0A=
=0A=
Please show me what KASAN reported ?=0A=
=0A=
> A reproducer is available on request.=0A=
=0A=
Definitely. I need your reproducer to understand the problem.=0A=
