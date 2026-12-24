Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090466;
	b=0OAU6Nv09R4Dk3JfVq69L44dr1HElVA4U3RcgyVuaqpFJrNw8KdiaymRzIvGYJhefNSy
	 cmxA8J0+LxQUwO6Td7Dw5vrQry4RVMfwI1puZYwGWqgJUnDb07zkXxgML9wjVCl6wC4Zt
	 a6tfT/flOEzS1h2dRcUtPOdY4Jfw3n5Qd241utKNEaDaWT/PB5PV4UYeOWLQ2SU4bOKgW
	 0IfAdgKUoRJJ7mPwgD6YbHf48DDco5tOuaqE8kfdasjAwMynfnHgQLrSy4uEzE12G6Z99
	 GtwN0iwwWagGxR2CUUwJNBjMwzFDlt05792ckJfRW8sbHlLcs61TGsh3azLSrD8z1PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090466;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=Rw1SilNS1L0D6+RnyXVBeX1xo9r5+VMdQz1UkZo/l6Y=;
	b=JV0VvU6KyT2NbLBgueohfvk9npcnh2W/G/0s+harycJl/aJ+6pZD8+9X4Ks4N8QpGnmt
	 gcmM2j26tMeMyR0Rr4IPN0JPxC3Uq2aj7YMzbRKHTi0KTopm8j9x+W07d4CoimDwTxB3R
	 LRVKx38F5AWmSZrRNEp+UP9BpV3L6k+S8pFklQmaOYiVwqYv9d+PAOq1s50UrZj7oFBQV
	 +Gvr0ceOdZ4pc8Axo99GVxRkv8DKpvEyJLAEreHv3yNQwOfIA8X/JW6AiBAef06N5njEF
	 ejVkBJNkHSAB0qVMO+4KachSg67jayY8l6xDBHghyAC+v5yadDp6GSRAQFN73SWK87A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=LXKwpdjS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.18
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013018.outbound.protection.outlook.com [52.101.83.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F598606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F598606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=LXKwpdjS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NgLsZRPvJhh3pYAAuQuhhk5PPQMRQ8fBmGH+qZG6ehH6991K9r3Rlo2HEQUsj8UJARxfXUBUtZ/PTnzjSmfWO3gTJs9T/XwheGJenI8mmp3/v+ewxTUbZRzav76xS5CvK1zTZBlSpZT8LxxvvmTvbYMzr/e94aWaKk9j6k0uXXnzK/9GZN2yVsp8cLA+rWFvH9PRtECbPTDuL4IADEOXxsd4oSipiFe7Wp5Oduove+h4sLn4GeDlF4kXSALSBX54pn7JQzrBZwK9TG4pjgIy+/86LcaVdFNGzt547YBmGqRpxoDM5xcwiGcVnK4CBnXjrY7jSHi17h7DO2l2sS5aZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rw1SilNS1L0D6+RnyXVBeX1xo9r5+VMdQz1UkZo/l6Y=;
 b=UtLZW5/QP//q+20ajvVH4Inbt5nREEKZerfj3XLmRK98z6wE0Ctk/R0C8eo+KPt4LfQ8SLQy5COQkkU/7x9DdR2VRJcqNhGSWikOF1KSc2NsLBpFINa7rSOwaju6hcsS+7VG33EsqcMfLif3qnNjqSmFsv9m8MKP+spEYBTZDkuGvNMxF82ICfWbsfynX2G8EN1Vpi3olq4bvecVQrc9mvMcHUH1Z3FToEnoI8bCPI0lgxwMb9IYe/0sIXB93kNSt0nx/aJgBDFmuIaou1QbrqZdOk3+vmkSJT7gRESE8/Qh15KhziZvVpIN1MsnHrH593Pz4xlRing4/dnw21zdKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rw1SilNS1L0D6+RnyXVBeX1xo9r5+VMdQz1UkZo/l6Y=;
 b=LXKwpdjScxpZY/lAL+c866GP6/hlN2M2XdfvUICY8E9U2QHMm+7x1MkpdXVmn5pCHXLP5kAxSzY7675sZU6LPgWVOuEJNjHYKqyL+5F9vj7g5dZjkT1HK8PsNDvW7JRWF0jsyDsjf/7jipKxdKGUHPSrr/Td+cC0dvgUcZhgykVWmCGKjgO0gFASuXq9mnQqFvvvHESQUkjlw7YySHOtBQF+qUFUFOI1oMSuAs14cTbAWmiT4DrTzhxQ+VfDJXOGjp5W6B7Nqf2ZaBcCn3ysNHdNf4At8khsQst2LzRtdkQtR13LMGDYaG5ZDU8AIxOrpj6Hh9wFdh+Ps45mQXwJSQ==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by DB9PR04MB8410.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 05:34:22 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:34:22 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "linux-i3c@lists.infradead.org"
	<linux-i3c@lists.infradead.org>
CC: Frank Li <frank.li@nxp.com>, Bart Van Assche <bvanassche@acm.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
Thread-Topic: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
Thread-Index: AQHdk2huUg/wOxpcFUWU9DchlIL6EQ==
Date: Thu, 24 Dec 2026 05:34:22 +0000
Message-ID:
 <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-3-samagazaryan@google.com>
In-Reply-To: <20261221204400.3701054-3-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T05:31:35.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|DB9PR04MB8410:EE_
x-ms-publictraffictype: Email
client-request-id: 9fc19f6a-a27f-444f-a58f-b9490b074c4e
request-id: d9d36c05-57d8-42e2-c17b-08df617f90c3
x-ms-office365-filtering-correlation-id: d9d36c05-57d8-42e2-c17b-08df617f90c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|376014|366016|19092799006|1800799024|23010399003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|11063799006|4143699003|261102123227099003|38070700021|18002099003|6133799003;
x-microsoft-antispam-message-info:
 sQz2WJ2h0vLjIrJ3SmOpt49OiJ/pJ1bcbqCo214fbU1bEtp6i0Xd1EipGOJYYSOo+g3BQ6ZjqemdKGu4MjEwozVsrs56syiSQdIM3Gmp8ufbu+Sjw6YY98OAyYhd8jGy3iyC81GiFbS3TRBTvZQ/tsqtiknLijco1GBLQHNAWJ6wLoXteqS2WoMOvRNNALfb741d668lrC5d22OdwqsP47K4Mafk4ZSwuwasZC1f1rFB24dSC9XS0V9glKC0Hq6dn+ytclr9RFdO/p58Pe3Z/R+3HsbdfVh9nklMzmYdkWxcD5ESPYBnyKq/EknOGL5FT5Br1Ud/1XGeucLe+xPVn0bdn3Gxc26Y9Tj+D6E+X/VPGQoX89tWTtNg67lbMU8WVSnxRL97W435LiKAObWk9JBUaIHBVgIN0vTMKa9Ag+my+4Ept5My1CBFYSNkOvQIlmFQnBi+R497oAwZ9iQxP401bapSPWeGVPiUzel6CscorVfP3leovYHb2vL/g9PTI+sLGogYhJBFiFcwPUCIxBDrHCvOe85FFe3kdnc/X5Vwfk3hqaJgwTsuW3QPkAMH/ypuXZ2AwALLyRMlIxzlFNxneXeRpffv+Mv9GA+sIbyWb/Y1ZoqFxeMkD4Yd06AZI/LjChtmpC0VayhjU1tX1KUcRZ1YTDMENi0a6pwqphkbAaQtVZg3ry2IkK6Wac4c
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(19092799006)(1800799024)(23010399003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(11063799006)(4143699003)(261102123227099003)(38070700021)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?MIRn/g0wqQj3ItbLFP8LRtBYts6RYUzqwn10zk/UgoVtyU+/EDDpfeCV1Tqn?=
 =?us-ascii?Q?kLL9AMRMenx7yTfYgZ82J+ZSCJTReuMDFratWHCIj+RHrmW+SJ7wX5lulld/?=
 =?us-ascii?Q?3V8G0ajdTGAWuiwQWL18RzDx1/mm4gFfusll83XuyK4m7jXAkwqgUveBthKQ?=
 =?us-ascii?Q?FzAZAutnVEUn5oeJglxE0F2U4UFdE7nSIT6sbBIUcFs95YIEWHuJnzERmk7A?=
 =?us-ascii?Q?9jExGckLOA1k1tE6sc0GyP1WjGIA5rkbkd5r76XyeBpBifAEwdtyBHUR1BbI?=
 =?us-ascii?Q?693yvhycBTBlUHcCRzRaKs6I1zIPm2mZ46tCjeldd1I9MmvuXPY/QK+AAkhQ?=
 =?us-ascii?Q?D7BDy8P6KX2ZpT6onIEVdW1sJukHpwI8D+yEPgQnpPPuNKW6nW+M7oTGsSdy?=
 =?us-ascii?Q?yVoE1sDTmeSGaFBz/nD/sWYPvExcYg1gjLbSlgISXiQmAR4dLuy6Vz5/fVj5?=
 =?us-ascii?Q?nYDL/Xp1JgVyDP4aacBSA+pDaij7dWtEIqp/V0ZRkkEq7w+ai9MMSLBPSYAC?=
 =?us-ascii?Q?g52IlCtsMyG/O5ZeWYJf+18mX6UY83/5Ol0T7mXF0pcrOKIL7vxXAh3O5Bmh?=
 =?us-ascii?Q?aivo3fvNnGDZcofFW/HNeQpKcwAY5NqTyr4FQO/cM6jcQZIIVLsPxHf68B2r?=
 =?us-ascii?Q?ue9n7K1s7WtYI7SVtp4nLAWP7rRG6O0M2K81K64+EiF3y+l7ahW4AEhqFiyQ?=
 =?us-ascii?Q?UXyscKxQ3nzcpXk75oXCvfoCbVE1SAAwRogcHomQGT9SvzOHu+y1bLQIvlbY?=
 =?us-ascii?Q?07QCyB41pf1tOkMjZceiSbiSaAZMs1ofj6AJMBvFoE93qAd503549kh+ECbU?=
 =?us-ascii?Q?5Nu7K0gpGuVemMjioT1DU6thxduMM+TDvTatXJLefBSIRlLF/J/PB53lZy+s?=
 =?us-ascii?Q?MbdqG5qjvZC/v03n+rpbmUxxvIWbr61QibnnDQFtL0sjsA4CVAh3MwQquyJK?=
 =?us-ascii?Q?AT7QAx7TJeBy18cNNFNAwQ4DQUTHWRKup2ULTfjTqf9VvpU0kbfPpbCPIYY3?=
 =?us-ascii?Q?U5GBuTl3RbZy+ty5K7B5MW5va9KwDlBLdc2LUPPvdAEGj3nGo6r4nVVHk6TZ?=
 =?us-ascii?Q?xphNoozCZDTghqSIt5iMVFE3rQo+vaGwb21ZmaWFrSwLzFSuG/JufEid/Ih3?=
 =?us-ascii?Q?lj8kQXQbzHFgPXRXnztghgmujb3xRqjHHckd6Rd6sN8mFqJd4h04pemGjGvb?=
 =?us-ascii?Q?DrTT52jVQdN89zDtu0l23ux10V9q7jP4o9dGGCYKln1aSRuN4ZrmORiePKkz?=
 =?us-ascii?Q?nFuUTBcWH4h/xsVfHp4dHZ3DwcVo2jzuQ/v4CC9vePXJtgfXDkaFpvOT0vtb?=
 =?us-ascii?Q?1DXt8gunJBGh7epJCkCyJcGZTystCvgSI8g0/OSD0iTZY7rmI/T7K0Ywp1t8?=
 =?us-ascii?Q?DLG+GazdEGXwNz7T+Ich5SQSzgojr4fdaixpg8BJwFtZ5pcYaKF4vYY+NANa?=
 =?us-ascii?Q?LLnoB6EDwGBYgX/po0FpFG4T2Xg5Ikp2eCnAwWScMkus7qbDm0aGRvSB7Rdg?=
 =?us-ascii?Q?ISZ3iE1slnErNWIquJadlH8KMRypIZj1lS/J6zyOqb5kuwriIqsH7f7ypQly?=
 =?us-ascii?Q?3sPg2NOt0F6mS4nHbi7bMqzKdu4twm3BG4rbvgVX51Ht3ZjIOldyfPIafCD6?=
 =?us-ascii?Q?q0js7nDB8IafcMcLqxzUNBVTDOTHqrePIZHiLjtGi/73E0OobTjrE/B+OYxV?=
 =?us-ascii?Q?9iRufz6+bhOiUeJed1rEzQlXjtMVRr6YB0wenVESolHylrTsZDF7lyu2/LSE?=
 =?us-ascii?Q?fIIoIGFKuw=3D=3D?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9d36c05-57d8-42e2-c17b-08df617f90c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:34:22.7004
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A/ErT289VOyiVMBM8wKYN24YR8DQNe4t2PeO3ALapgaAEbl+IW9mRL+NgUnyTwN9wunky8+pSu88oXMhHIEQhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8410

Hi Sam,

The NULL cur_master checks in current_master_show() and
hotjoin_show() are already addressed in patch 1 of my v24
series posted on December 18, which received Frank's
Reviewed-by:

https://lore.kernel.org/linux-i3c/20261218065004.3915317-2-lakshay.piplani@=
nxp.com/

Could we build on this patch for the additional hotjoin_store()
locking and bus initialization changes?

Thanks,
Lakshay

NXP Public
