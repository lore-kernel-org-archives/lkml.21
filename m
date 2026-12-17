Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511144;
	b=DA9dhhv6DBuIX2Te7AGzUgPPNEuv6NqOs3eoQh2WjP9TdkP31ZOlbY0Qcq0Kn3INu8Ww
	 oyoGEqgb2dQ62HRWaUwOUA6ByXjmO7GoPh1sPVnHp3vB4TJF4HQC0SkPoQ6YUYkNOneZr
	 6RNtN4TT5d+Zf8idQoYUMOcfeFtp6VUbMWozaQ4hLoZLwtKpcrq8+kZ9GWZKsCSOle7zJ
	 PidgZC8wCFeI8aDqTep5ZRFxMLl/p46eHxZPmPfWuxCBcwYV6uhe7SEH9QL0jnsSjzSB9
	 ACm+aVH5l8ubkbgtR1E1SG5Sm7QokecK9PuAfcdjlsL8w1lG414QREbo0Nl6A1iZFLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511144;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=6Y5vYyg7Yo7Oad3WvyCxoB9K1696CtOARlTxUS5Cl78=;
	b=HSxhDdXTn/zLyrBE+KBJMXxRuwIdteImRQdWJAV853db+acqfY7fDXSSpqIJUiMXCzxR
	 MtoKjtCbqnDJeryaxOyuHw/+KOvY4goPZJbhtgKTHp4Q4ZsMU0JY5qmjFZjpGn2rPid6J
	 7OMbOjNoOG9Vdyvsc89kGKQ5RJhiFGB2ZbTMFrESsVS2WgxyPDmGLQBhjmOJtPitDD1pM
	 V1oStuZmHa0QeKHKUZwuyO0etQXX18WfQCRxu9unk2/hXswNnU2Hu6Zi8c+KmloECvt9m
	 bbYZlI/lzy25/pa5dxQc95F+gfO4Fq6cVEyieZtIMmpDiYxc+lh6BZkeR+fmAa6XbzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="h/Jre4gz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013068.outbound.protection.outlook.com [40.107.159.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55ED2606A31D;
	Thu, 17 Dec 2026 12:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55ED2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=h/Jre4gz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TVXzyuQ6YSVnWen4Hm2R8sKBOJU2kAJ0dWGkhMM9s/nIwPNbNXlzq7KQEVnQsPaSW0tfYabQ7/he02vZCb3TNzTduWxDdoMKNg4P0/aQLQXzHgDmEBIaOL7xlh+bJZpv1k+CNQJNY/klOOajjHN6cGQxrvEGfW4bVONPeNARox1yCPjIpWFfAtpRFyoHf1N1ZTN63haBLfvOyw51LZ14kSPqba+ijUQlEm5dTSxjqYkCvHKplSIlKkDmLvy+GBEkZacAcrZp+Rm86yaBgAG8XZYjYy05znnrvDt8S+eV7tazm/zZcZM2l5f+fpBJyCGjq4uFJ4I/4R59SVt0WslN2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Y5vYyg7Yo7Oad3WvyCxoB9K1696CtOARlTxUS5Cl78=;
 b=bCdGVUOHTaKuWU+3V/0bzjm09mPBFyxIjvOf+wH5gBQ4qzr9/GmK/xirplICgrkfnFnI58NzQ+O8JWFGtg+4I8Kv2CKjQTz0bemZ4TQzc6IsenuM2eH1AiSXtcqqGbX4gpf2TRGmvhcQBwq6XdvZtUSryffkosLW0KdeTCxH8a/eOyckbYXpDSFq8cc+4AOMb/Q77BMoiTtifd7leK9/r8vNfE+Bq5ROkO3o72U5tjUKQQUXAoDMUvdNOUzpCCLq7Q2eL3b5BOwvKQtJRtaNw85LJ8ovfAeR0BnH3ar/Mnue+S/b8tcclsA6tYlrnA6gPCWC4yUMu5+TqcC5cGe+zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Y5vYyg7Yo7Oad3WvyCxoB9K1696CtOARlTxUS5Cl78=;
 b=h/Jre4gzunJYi/jDazJGYHpKV8bTVbhuRrSe34Lfid4v8vd1AsEuUOsSlnM4TJXQcpBH9Xk2EmaRpWWTjMZS5QM18NBC9vHhYYvXY6VljdzcbnkWhX7z2nSTOko8yZYenfFyQIKY3fikmt+CLqcZQmXHlaJLQsXwa3NTPx6HkuAEhvLjYsNUPK7He9dFzN6CeyR4w6JopYEOg9FAHZ6LB0t47ryV5VeJdvyQslX2umA2fQn+1hTQsG/FctLwerBTfei1702SXxqOasSQNkEIUg+06iGaPzUdpX04QOHBkNP+D0bgTbZfd72j6PWLAbuYrxHbmJCX+r06bvE1fzqCsg==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DB8P189MB0825.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 12:38:59 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 12:38:59 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
CC: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: validate header and payload length in
 tipc_disc_rcv()
Thread-Topic: [PATCH net] tipc: validate header and payload length in
 tipc_disc_rcv()
Thread-Index: AQHdjW2l2mOxltEf3kSbrCk/p4ZQ2LdhInBk
Date: Thu, 17 Dec 2026 12:38:59 +0000
Message-ID:
 <DU0P189MB23696650CCBABB148DC4C375C65D2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|DB8P189MB0825:EE_
x-ms-publictraffictype: Email
client-request-id: 35b88bb1-0816-4fa0-b3eb-ae0025ba1e47
request-id: d11ac23e-1b0d-4c32-6361-08df5c3ab95c
x-ms-office365-filtering-correlation-id: d11ac23e-1b0d-4c32-6361-08df5c3ab95c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|10070799003|1800799024|7416014|18002099003|22082099003|38070700021|261022115727099003|10067099003|261026121527099003|261021130227099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261022113327099003|261021135927099003|261026135527099003|261028144727099003|261021123027099003|261026130827099003|261021121427099003|261021133027099003|261022105027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 r/glpLQeFiwlhrVuN/zHOqhLLubs0ySUo9lqErXAHN3Gh0omFfygTWUVSXyx69yIFDZ1QYFQJSGJZLFasODc1v2BSFJJ49SSwUsE6TzCFTRfc+oksnsGArIRW4bTL9L4xzXw/Z3OwYTIR8oZrx9bf6QWttU+wcFkEi++KJUkc60GyBhSpRy+KriHxWMWtfHZPFhBvawiCGs0oLif0wuD0rSdeNiGxUPaNNYcLpqGvNe17ZlKi8qny6v/1bX5sqJX6zF5/Pk0EmWvwxoqyv/btBq82I9dM3FgpyGFVc1XarNzY15tYB73f093TFGw0A8Vm0NZ1LW9qd7uAAt6mcJb+Gl9TlUYNsVEltQiPHuCjkNMlFjADNvDMx7i4/RlInjpLKulyYmukgnDJtmUHgibzCK+KvuihzgH/5NTp/1L+VmYe8JokNeN8c0YZSEFVQnJ9sjQ2Ot4r7yy7nT51mjv5y0UFa1MmrvCZhz5vbrI4pmpYD0WrHGLm9kZKrMvYjcXYzpQtSWvgY77K2FtH9xTRvjW6O9v3aqGm9EUWR8QqyPsQ1eQpzNuxpOOUFef+1FUQ7WCC1whCfPhYe56etFrL69DSBYjQzGJCJQ32rSVOcPGy2HNAkEncI60YoKnYSIdCu10fV/EmgzHlu9sNqNuViGbBpPDy8DKxjzL3SDNJ9s7iJ+NFk/Is2nyVNGt2f9KDNKqn5fi3OhzBBYqcpD5wkFCLkt+Z1ioULaPUS2DI9Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(10070799003)(1800799024)(7416014)(18002099003)(22082099003)(38070700021)(261022115727099003)(10067099003)(261026121527099003)(261021130227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022113327099003)(261021135927099003)(261026135527099003)(261028144727099003)(261021123027099003)(261026130827099003)(261021121427099003)(261021133027099003)(261022105027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?fu+CB9/tpL+2A8Oe3eqcWt+F6YdwM0LQg1QgW0LZUrggX0wTe3ujuMYP2j?=
 =?iso-8859-1?Q?y+S1HKL47t55E+x6lmGLOTjvCrkh9AkP17beTY5LgtYi3J9QXMTdNhE4RD?=
 =?iso-8859-1?Q?6nuUceV8jMToAyngjaX14z1vL4JfJG/WNFjhIwMg7NCU3YLzLn/91hcWVx?=
 =?iso-8859-1?Q?5e9+UJWsRaa4uCGicNrMib2SI9BYT1vnq0CkLGjt/hLGGcHGruycNnWITM?=
 =?iso-8859-1?Q?5GGCqpmRd1xxsri3bAjrb+AjKWOdLBDj+wHvnvOKjy8eQxDsW+NRyxMOZs?=
 =?iso-8859-1?Q?9MKQRHhiqNe3gHzbEwi5+J92Cf1mtwsREaETXdi2w4+XbIwgZ+XfWxIRTi?=
 =?iso-8859-1?Q?RCtUzaO8YBIkwurhGfEuCu1RFpENjp4E0Ox7/rzolV8+WXzaKgprEqGOvT?=
 =?iso-8859-1?Q?Wn722N1MZUShOQj6IkoPjDGzagkwQHrk/uPP0Ktrml47qsSk8kSy+g1ATO?=
 =?iso-8859-1?Q?eVnzKd9F1Bd+hFfa+yavFBP8yt7AcWEeIEKjH8jS3vNbmKbfuKHpSwMTD5?=
 =?iso-8859-1?Q?/XMzQojxPZHXClFkIB10m2C6mXyFHw9taKPlwvkTxgzjvjQPAy7AmkTEEa?=
 =?iso-8859-1?Q?yEgqcxuoi6UHG8HICvsJpYBcZCdoqa0UweDew6K3evyytt6HylrULpntdA?=
 =?iso-8859-1?Q?8AzaNSmJz/CxTcgObKwCfL4hYKqU1DzeMAq3K1bAJSNMHf8QWufyan6C46?=
 =?iso-8859-1?Q?1hEChBd6VAiwbrGQnBoU6k8XICYiRUAsGTzMM1A4q4fW8wlPta/AYAZyEw?=
 =?iso-8859-1?Q?0ITFFGOPVBt+5yP19SSMpwXiiBma72hCIcjdezLb5IZnSh5yYvmiQRdoQ7?=
 =?iso-8859-1?Q?japcHhWw4lUtHC93UPd6Pf4/JVe49hN/Krskx8kQqH1SlmJzofSHNbMIKl?=
 =?iso-8859-1?Q?yvvvwoq7wPGf6eIy5uidBNss3/eB+/dQ7Yt4QsR195Q68XJPK5DEgYJPGP?=
 =?iso-8859-1?Q?2lCF8KNesNYEEX8syDzGhuL5Qv9ISd/hDlbpwAM6pOHENt/yTguy37OR4b?=
 =?iso-8859-1?Q?j9+Y7orTCNj+PgOPCEb46G3l7WNWTcbb4lX4vZSfEHFhzX0ejb9Y9UwnsP?=
 =?iso-8859-1?Q?vfhqOEuhVC9iGXiAuMLRkatsbr8UmIrUr2PEryETbEwItdrSRqGlMEArPU?=
 =?iso-8859-1?Q?oNUBZ3f3iz7nYRtz2zd/YbyXUfm7a4MvoUjHt8RqFsjgbJf954rOPobr7c?=
 =?iso-8859-1?Q?CUn4wwuI4TiqQHSk6Oaq1amXYhoKYDvly8rl6sS4ExlIz/fUUc3bQyhZVb?=
 =?iso-8859-1?Q?ygznuVqp3VSHgVbpCg3/rCZhBPQoKhOxt6xfQWPreEXR/X2VaW2fQ+plFr?=
 =?iso-8859-1?Q?mV7nLFF7DMazQQgMkyrrNkxjYd49P6l5DJMu5EbVCYy/wyYH18JDJRM6UJ?=
 =?iso-8859-1?Q?2LABklwzPH9riOfdUkM9/B0CgPauTEVDb8I9Yia7pWg344FnCNm236Wgnb?=
 =?iso-8859-1?Q?Sf4YYppscvGdJKrjJnpkvSVE1zEm2Uza3kN8ZZ0uWVjq4mUkeZRNmiQBiM?=
 =?iso-8859-1?Q?KxVbG1K88DW62Ew4UR3Th0YK1dPU7XzBQbeJsbK5dU9Dd5flVOTqAouiAq?=
 =?iso-8859-1?Q?vCgpFf785B2DbLk7Zo6qkQ4yYbcVGzmgv8HjEGYbyxfCL7Eht7XYUSLFw9?=
 =?iso-8859-1?Q?8sBmcrbq7fCUuSUlImmhakHaD23gYA70dcOjbdTCd/Vz68aF0o4G2zo5Xh?=
 =?iso-8859-1?Q?PgbXGX7qM9ffjJLO6gemm3wKJKhcHU71zX9coIEcgNNKIFmRwGuSmG8+WP?=
 =?iso-8859-1?Q?MqPdBtiB9LAU/TygKRTdZtIS5zBRqOMEQlPuEG8O7XFtI/eEgy5Ybk/QsF?=
 =?iso-8859-1?Q?Neq8Bs3Y00VaermRtW5qVOKrdeyiIkT6GMQJk9MdoQSJXcYA4duW66qltq?=
 =?iso-8859-1?Q?ta?=
x-ms-exchange-antispam-messagedata-1: +C5xAutKpvy/Hg==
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
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d11ac23e-1b0d-4c32-6361-08df5c3ab95c
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 12:38:59.6908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1ctlcp8xz7IDJ4gC+t4ug8fqiAy6Dl0Dl0kbX+chGe8MKC+mtEpk1HJYomKBfvcI6oy+WtzpnwGYfCO4WSxvfXoyi+LNpDjl8FN7byzlYj8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0825

> Subject: [PATCH net] tipc: validate header and payload length in tipc_dis=
c_rcv()=0A=
>=0A=
> tipc_msg_validate() only guarantees a minimum header size of MIN_H_SIZE=
=0A=
> (24 bytes), while tipc_disc_rcv() reads discovery header fields up to=0A=
> word 14 (MAX_H_SIZE, 60 bytes) before calling skb_linearize() and copies=
=0A=
> NODE_ID_LEN (16 bytes) from msg_node_id(hdr) without checking=0A=
> msg_data_sz(hdr).=0A=
>=0A=
> A LINK_CONFIG message with a 60-byte header and no payload makes it copy=
=0A=
> 16 bytes past the end of the message into peer_id. These are=0A=
> uninitialized skb bytes, which any local user can then read with the=0A=
> SIOCGETNODEID ioctl (e.g. "tipc node list"). Any host that can reach an=
=0A=
> enabled TIPC bearer can send such a message.=0A=
>=0A=
> Linearize the skb first and reject discovery messages with header size=0A=
> smaller than MAX_H_SIZE or missing the 16-byte node ID when=0A=
> TIPC_NODE_ID128 is set.=0A=
=0A=
On  the sender:=0A=
tipc_disc_create()=0A=
{=0A=
...=0A=
d->skb =3D tipc_buf_acquire(MAX_H_SIZE + NODE_ID_LEN, GFP_ATOMIC);=0A=
tipc_disc_init_msg()=0A=
 tipc_msg_init(tn->trial_addr, hdr, LINK_CONFIG, mtyp,=0A=
 msg_set_size(hdr, MAX_H_SIZE + NODE_ID_LEN);=0A=
 msg_set_node_id(hdr, tipc_own_id(net)); =0A=
...=0A=
}=0A=
=0A=
Can you explain how the receiver could receive "messages with header size=
=0A=
smaller than MAX_H_SIZE or missing the 16-byte node ID when TIPC_NODE_ID128=
 is set." ?=0A=
=0A=
Do you observe it via any reproduction ?=0A=
=0A=
>=0A=
> Found by code inspection. Verified in a QEMU KASAN/SLUB_DEBUG VM where a=
=0A=
> 60-byte TIPC_NODE_ID128 discovery frame with 0-byte payload leaked 16=0A=
> uninitialized (SLUB poison) bytes via tipc node list before the fix and=
=0A=
> is dropped after.=0A=
>=0A=
> Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash=
 values")=0A=
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>=0A=
> ---=0A=
>  net/tipc/discover.c | 31 ++++++++++++++++++++++---------=0A=
>  1 file changed, 22 insertions(+), 9 deletions(-)=0A=
>=0A=
> diff --git a/net/tipc/discover.c b/net/tipc/discover.c=0A=
> index b9d06595b067..f4c1058f9573 100644=0A=
> --- a/net/tipc/discover.c=0A=
> +++ b/net/tipc/discover.c=0A=
> @@ -196,20 +196,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff =
*skb,=0A=
>                    struct tipc_bearer *b)=0A=
>  {=0A=
>         struct tipc_net *tn =3D tipc_net(net);=0A=
> -       struct tipc_msg *hdr =3D buf_msg(skb);=0A=
> -       u32 pnet_hash =3D msg_peer_net_hash(hdr);=0A=
> -       u16 caps =3D msg_node_capabilities(hdr);=0A=
>         bool legacy =3D tn->legacy_addr_format;=0A=
> -       u32 sugg =3D msg_sugg_node_addr(hdr);=0A=
> -       u32 signature =3D msg_node_sig(hdr);=0A=
>         u8 peer_id[NODE_ID_LEN] =3D {0,};=0A=
> -       u32 dst =3D msg_dest_domain(hdr);=0A=
> -       u32 net_id =3D msg_bc_netid(hdr);=0A=
> +       u32 pnet_hash, sugg, signature;=0A=
>         struct tipc_media_addr maddr;=0A=
> -       u32 src =3D msg_prevnode(hdr);=0A=
> -       u32 mtyp =3D msg_type(hdr);=0A=
> +       u32 dst, net_id, src, mtyp;=0A=
> +       struct tipc_msg *hdr;=0A=
>         bool dupl_addr =3D false;=0A=
>         bool respond =3D false;=0A=
> +       u16 caps;=0A=
>         u32 self;=0A=
>         int err;=0A=
>=0A=
> @@ -218,6 +213,24 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *=
skb,=0A=
>                 return;=0A=
>         }=0A=
>         hdr =3D buf_msg(skb);=0A=
> +       if (msg_hdr_sz(hdr) < MAX_H_SIZE) {=0A=
> +               kfree_skb(skb);=0A=
> +               return;=0A=
> +       }=0A=
> +=0A=
> +       caps =3D msg_node_capabilities(hdr);=0A=
> +       if ((caps & TIPC_NODE_ID128) && msg_data_sz(hdr) < NODE_ID_LEN) {=
=0A=
> +               kfree_skb(skb);=0A=
> +               return;=0A=
> +       }=0A=
> +=0A=
> +       pnet_hash =3D msg_peer_net_hash(hdr);=0A=
> +       sugg =3D msg_sugg_node_addr(hdr);=0A=
> +       signature =3D msg_node_sig(hdr);=0A=
> +       dst =3D msg_dest_domain(hdr);=0A=
> +       net_id =3D msg_bc_netid(hdr);=0A=
> +       src =3D msg_prevnode(hdr);=0A=
> +       mtyp =3D msg_type(hdr);=0A=
>=0A=
>         if (caps & TIPC_NODE_ID128)=0A=
>                 memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);=0A=
> --=0A=
> 2.43.0=
