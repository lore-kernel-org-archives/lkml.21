Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622719;
	b=SGMijVzP1pX4rspG/fapKfeCsrKx+OtkLdlYYTd2HxelbsGTR89TkE8PjdglDgSjlePi
	 l5ecK+YfmiGbU4HHLaDl1HN+aziiuZkNYJd6FZMF2YwFgGZvMw4eWddWSjD+pkXhoNkj/
	 t2nMx6nsnYCPuhczjinl/MzpUXcIgos4uwGCO4rwsMwp4QTajb9WzLfGG0eoQg7A/wUSQ
	 zq3ZhyuNMI2tGJHNN31edJqa8NTNL8UX77wthULLtmPLg5IkjR5/EH2x8deq1LFOo35t1
	 3zDLXq2yAfxnqX/TLDX9O6c3ChruCXzk1YHCFiwbRtHz5HS6bB8+sxnpP7ttZZxLLJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622719;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1O5egbtcS6TaOKHMFho7bu/Vgm0UM1/ac0LmWUaUyu4=;
	b=WaxecknMQc5i6wjMyLqTGhRF4aS8N0pXV0v0T73Bp8L0LJHGKB4YdcPDPZFNWpAKLs1K
	 SM3Gmtq+OB3VT53Hu+lht/eq3jS5u04Pe4gmjsgArBuhvRb4c+d8tLALyGPCKbGJuknM5
	 LWC+fGXtTu5uWGmb4tWDmjCcTgbYyzmYVOJlGEv6Cufr4J40orHomRe9yLjKBu0xhQo31
	 EQ4006WnoR1wOpxGWJnLE4QWACc7vrc1foXebYIPz0Ae7tcuFw9knUEFUks7wTEDSfuUb
	 7rtYyIsQS2BhEW6Rb0xNkmsncoUK+2cjMkJ/oMBYygIyZX1KoeQrv/Dc171zW55XbGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tesla.com;
	spf=pass smtp.mailfrom=tesla.com;
	dkim=pass header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=FIPu2xWX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.58
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010058.outbound.protection.outlook.com [40.93.198.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF7A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF7A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tesla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tesla.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=FIPu2xWX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AWftJJ9bKZisz664K0TQbcbYWnH7ztceZmjOyE2rNIeaGMnWoRtsE7odULL29/RPljJYs8oJAWOfP22t195LzuLJ6TvI8OI8cmnUMb0wJCYhRvY8eCaDmFWiubF1vW+FWy6CMDSjwB8Si2Kw+CizndLb6ReWczrM3K6T+Dz2kdkCfsipz290GikUwLr+VzcS32nHW7qlBKQELiimKoNEwcZJc58tYQHlbn7oILbn4C9Izze6Yp1ANs4SJyoBu3b35oT5DWn3pEgpenfrhuEh4QBDfE8+IXc+Jgi+KBhJmP90x+sGbJMDmwkdWIleeX6m4G+g6o8SP8UsXa0VyKwoiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1O5egbtcS6TaOKHMFho7bu/Vgm0UM1/ac0LmWUaUyu4=;
 b=uDhSFrdOkCBQM3VicvWYH2885zOJsijKshx4xlCH5WPjb8YGYU3GT82e5dkgLeNkK9yHTlGMW1tviaYwGvwgVnbgLcVNqjjtLGv98AvBqicLmAS/sEmsKBfbWHEDBH+/ZXBpU/gH9uVy4YYnUJatMvAWCGjYfVw9BpGYG5Cd0p9GzaoVm4gK+SGRpi1lJIPWp3veKlRlVdn+xBcSCuEPHKCkbCfCbqUfzO5LzgYFM4h2U6jRWuoWGtNrg8gIKCykDRe/re5oyhb86dDdGgd8cpdDJj7BBgn8B1teDmdLxAN8UiAglfzyKgPjOq7a8m6x1Ml2+szbuvBlt4RjD6FpMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tesla.com; dmarc=pass action=none header.from=tesla.com;
 dkim=pass header.d=tesla.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesla.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1O5egbtcS6TaOKHMFho7bu/Vgm0UM1/ac0LmWUaUyu4=;
 b=FIPu2xWX2qofE9P22fX4leeFHu2hrIvv8LsEOckInkYjSHviMm52/tWsyVtR8nOWIFZR2zw+f1CTLv5TF6yRj4y3JrgFakG0e5t9HinW09mBqCJrRKf/ol410E0FU6IOjv4wPOQvyBwRsK60UR8kH/aqyEQ0ZReUhV12BTwq9RA=
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 (2603:10b6:40f:fc02::706) by DM6PR16MB3831.namprd16.prod.outlook.com
 (2603:10b6:5:295::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:38:34 +0000
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce]) by BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce%8]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 19:38:34 +0000
From: Charlie Jenkins <charjenkins@tesla.com>
To: Kees Cook <kees@kernel.org>
CC: Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli"
	<gpiccoli@igalia.com>, Catalin Marinas <catalin.marinas@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] pstore: Avoid self-deadlock on nested dump
Thread-Topic: [PATCH] pstore: Avoid self-deadlock on nested dump
Thread-Index: AQHdjrXv4UeXCCFvc0COwizLz+B2W7djEjaAgAAfGYA=
Date: Fri, 18 Dec 2026 19:38:34 +0000
Message-ID: <ayWLufrl0WZWn3jn@LUSHFWLN903JX.teslamotors.com>
References: <20261217-pstore_lock-v1-1-856c4cf926f1@tesla.com>
 <1797607051.dbc06b35752e6deb@kernel.org>
In-Reply-To: <1797607051.dbc06b35752e6deb@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tesla.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPF175DB1016:EE_|DM6PR16MB3831:EE_
x-ms-office365-filtering-correlation-id: 8ba320c1-21f0-4cbb-90d6-08df5d3e8123
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|6133799003|18002099003|38070700021|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|261102123227099003|261021121427099003|261021135927099003|10067099003;
x-microsoft-antispam-message-info:
 RH4Xk5/UNxWs9K6caifKq4VmjwucpgevqhWBi47tcmW9+I1Tn2KxXymYftwzRmpIhECd3TgfwEUirzD3ziiWHtYMiWENZAwg1PxWrGVeO+GW3gDV7N6TjeB0aeGkXTtZo/mLWndYaiTbqDUf5yQ2zeUP2ojIGHMdL1BnS9JVRFuwh5z0tE0DBHz3lacato3lP1GxPtgAtxoMWZZSiYKkzJpLKxbZycO1QpbdhG1UL+/1qy1/Ms5iJgQUzQAYPA8Mo2RGIInCW6ScsM3s6UjAnnJn5cGLOzIelx5KIrhr892yk2C/op+QnZokEElAEJJGHyCPFjMUbwiIeY7RBSIm65GiwB4p0fzZqbn6Rwg3qGXIGtj+OBtjc4jExuzGCae+8u8Ee6EG4McMyAS2MpgzrXaGnHN8YvUQn6pYWSCEfjN+8jLfwlDOMCIcUhUN8szmZVZy1hzLhtTx7K8LhDoO/dxECIiHyAsHJR+Vgwt0PIoXMU6OQFkzDuQgrJ9YDTQByMO/LNpx19BZ/iKIQzPnLQkkniY2oKGguIpzwpRxVEW+obgyyZa/5ijl54ZbiiaSdMgKfQbMB5H4YBbXlmZvDH4Nv9cpjvw6q61DI7zE9fi+VKI5crG8KWYabiCA4glfTYJnB6jvQ+4QEcIwwuz8XzP4UyII8oHJ5YCSD5F2BJ3ZtG0h0BXJh7VnYZx/v9bLTI9MKrf0dTbTu5/DothG2g==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PPF175DB1016.namprd16.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(38070700021)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?t7T0zTCxFd+lvEB+g/MUx8xULlx1rMGA2dEhAu+fJfdNZvP+QNCAohILJX9d?=
 =?us-ascii?Q?VRCISu9flvUmZvHfh6sMI9sdmSc9I1Mct4Lut+/wVkmGpv9C0pCQcC1pgYF6?=
 =?us-ascii?Q?P7tXFYF2KHDYdL/ZlkKgvBLTjTYyXgSCxW8p7ocwoPzrl59bmc/CazGZvXyg?=
 =?us-ascii?Q?ObnyVYs4M0jKbHlh55cy2OfQ4XyQT0BCnbn8nER1T11tkHR5InEiKRD5YnxT?=
 =?us-ascii?Q?l9lEhQbygjXURKsP0JxtHfAUQ6rFJExCtHS/HgUN7gI3xAIUdlwzi3AchUpv?=
 =?us-ascii?Q?d6OkHkNMbTl1sBkG/T0OlJm+pMiA+Z47BXdX2XYYmTv4ci7E6uNvZi9M0Jfj?=
 =?us-ascii?Q?yruVJ5lhczTySQjhB2cADfikysGqwdrmj8qsgKzejnA6nL9O/3FAtrH82Gci?=
 =?us-ascii?Q?0n4INm+BkOUxz0Fq1luoZBn3jT37jj+z539GOK2RvZROvWyEfB3opb9D06ht?=
 =?us-ascii?Q?JiuErOQ38rO33JvN2wxFx8XQzdYgR1HTH6qlnnFjhJV9YqLbDbl2VRHYUQKn?=
 =?us-ascii?Q?tb+bEktEVEOs/0n78thrLN8tLhLFpmmuyPb/IGw8Fm9RvrMdVVCd7sV+tLPa?=
 =?us-ascii?Q?lgagJSfrp4BgX84vqjC/RHvBYVf6He645cBeJTQkd0XucK9aU3RWCW0DeHNy?=
 =?us-ascii?Q?1n8iVecPl4/VPPpfLHtOK+FlTfe/zRcdHhy6ZKu3hgxOZQXM9iw7vXB1gmu4?=
 =?us-ascii?Q?KY03fL5NIYg8jFKJQR+SjFBavRR5eUyzgbhkvy/lZhsCdLtAiur3DEtqCi0U?=
 =?us-ascii?Q?6Zmv8TXdfDVM1C6WOnu3SWKBRqMrTHLarhlN8Rs+lTvDeCFQPy8LrNxHBFSI?=
 =?us-ascii?Q?ScR/l1mjVI7NMcvK4e2ThYMkuo1I9jsKknNnj+8/VQAQ2AdacdmfqOwFpxJs?=
 =?us-ascii?Q?DWg6fGmlIXxRkaat0PaHsNQNljbGG/7eQp3I/9UyfdO0YweKcj3ur1Ec/eCN?=
 =?us-ascii?Q?GRBV/08m4mslToPq66O1uyLJWvjeZ17vrjwTlr5Wt37LdYHqDljKAKSbx7IG?=
 =?us-ascii?Q?9kk59RciB7VIWWsiD2OWoTAusXNLjr3KNA2v2T/Krw0QOTgcC0q015X6XNne?=
 =?us-ascii?Q?h8OoIZRWCY/1wuTLal3gxb4yPuMV4o2HzeM8dJtkdTZ51IwFvtQYbcijzcPp?=
 =?us-ascii?Q?m5YOUzJPkQsDYEZRal9XaFgVkj1uPvE63/F/5TgiLy0O0crj3dxkeft++8V/?=
 =?us-ascii?Q?99zvbJHNcDFJHIgh0OKmQxwKJ2rS9vt4i2sKpk9JjzW+m4ZpP3sAz6/R7weQ?=
 =?us-ascii?Q?Lopc+fB/2saX5KyTdnjNyt0XTR9MDtP3o4dqze/nzeISD0cqfpYpDMfCXRcR?=
 =?us-ascii?Q?VtmqpQpLPrm1obPxcSC4ayht+HnapVQvHwwqQpDHjW4RVKIKVrK6dbfZhTcx?=
 =?us-ascii?Q?L5wpNWeV41Lbx2esYCnuvo0MH0aJJnXQFhDD20X6kjv/ctpEQRHxrcjPry1Y?=
 =?us-ascii?Q?KqS7xdVNnzABYvz+7XCy+9D225Eo7qi6JGypuVUUr77540U0jgzi1s+PIOIC?=
 =?us-ascii?Q?vgWdHHebatyZWQjcbLRaXLjILSMjSLirZXpgrGt+gysV+6JR7qQtYX8i0Sme?=
 =?us-ascii?Q?UosqtmuI0sZCI8s/XfnzU0ketyWvpN0p71w+I7sRb47MdFmhsot785EcSXiR?=
 =?us-ascii?Q?hxLG3j93XT87sa29YkOCAshBvAglajPWLQQEXTKLI9ybx17OWFp1qeoCBr2v?=
 =?us-ascii?Q?BxI0zerIMca+eL+dpQKWoUiZU08xsBPKX8LAVuPJbbPxdWHxr8k/QFxMXE/j?=
 =?us-ascii?Q?AknuKSmh7w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <F75FB934DA96F04CB2B04DF1CA1CFBB1@namprd16.prod.outlook.com>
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
X-OriginatorOrg: tesla.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPF175DB1016.namprd16.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ba320c1-21f0-4cbb-90d6-08df5d3e8123
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 19:38:34.5106
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9026c5f4-86d0-4b9f-bd39-b7d4d0fb4674
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H6GSv56dbt2yHqSrHIV51V8vebuAKWFxU97gDA60AEkb946L+aoCf5Niv9aI6bLALKUWtLE3BLiK4J3DR0rgYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR16MB3831

On Fri, Dec 18, 2026 at 09:47:15AM -0800, Kees Cook wrote:
> On Thu, Dec 17, 2026 at 10:06:11PM -0800, Charlie Jenkins wrote:
> > If the dump itself faults, die() is re-entered on the same CPU which in
> > turn lands at the pstore_dump() buf_lock with irqs disabled. Abort the
> > pstore dump if the same CPU is already holding buf_lock to avoid this
> > nested psotre_dump() deadlock.
>=20
> Nice find! With your reproducer, x86 under QEMU hangs just like that for
> me, and with your patch the CPU gets out of it.
>=20
> Without panic_on_oops, there's a second half, though: the nested oops kil=
ls
> the task in the middle of the first dump, so nobody ever drops buf_lock.
> With your patch, the next oops on another CPU then spins on it for good,
> with interrupts off:
>=20
>   watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1
>   RIP: 0010:queued_spin_lock_slowpath+0x130/0x2b0
>    pstore_dump+0x9e/0x3d0
>=20
> Could we just never wait for the lock? That is, use the trylock for
> every reason, and drop pstore_cannot_block_path(). In the same test,
> both CPUs then get through, and say "dump skipped in Oops path because
> of concurrent dump". It would mean we don't get the second dump if two
> CPUs oops at the same time, but that seems better than hanging a CPU.

I was going back and forth on that, but this error condition is one that I =
was
overlooking and so that is the better solution I think, I'll make that chan=
ge.

- Charlie


>=20
> -Kees
>=20
> --=20
> Kees Cook=
