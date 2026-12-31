Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760177;
	b=2M0zMTM8dArurSFfIqewXa0TpYskL9nZCBj52OEdY/68ujQG+tciGyR9fPGlWiTcdhyA
	 AdK0R7T3pf6iCVZQa5ZS58aoXr1a4Pxrvl640Lj772L10PA8ij9QgsbmBXkKdumQzZmAp
	 yvk+i3LI8ymLPaVQt+f7BJIHdbH6JWvxZEoqDeAXXhWrt6kGi/UqouWWEym0RliF0auEd
	 aTz3xC0eO76cyfq9KMvXEXixWpu8mF7O1R92j0wi4choQnNrRffqvQkcvsiHfXotLDbBZ
	 dt6Xn+pTSErxYtYW/nPmqPn1MXvmUPLMFqjfXOW//ECUZloWACnX6YBSrnV2dYpoiTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WBKIr721n4cXKpWHaEZ5C+BeUD1WuC9VS/zPR5SiKtY=;
	b=V4kQ5irEp++SYSPFJ/R2C3KQfDF0jjR3cUJDwbEI/XbVTSJ2SNm8Bf2bm06X00mWL9SL
	 3qxOooOdKgaDw/3xwVeCnFP31l4Eyj+g+Gr5sSNtD+H2MdCeOei2uP9v9gXyG/Ognh5nW
	 yiJ+ffRaIV6LyfULwKmHuh6wIFL2dZhee/4ZfLwYkI22aRj/wfztYT8yk3alzQfYi31/U
	 IhFQKar3xTTIQ+M6bDdjAQ88n6MIrqJOlaP1BeB43yh5yjWkvEKhxBRu7I0yaZBxHuB76
	 4Vv/1eXCJd849XfCAf+G4BR8KpXBSKqdM1N7jC6EIKAVXvNo+/M4mWvdYa/l1hMfPLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=c1anM5tA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.87
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013087.outbound.protection.outlook.com [52.103.33.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F462606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F462606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=c1anM5tA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h0uIcA7JW4q37uQP5ZWwAIWsLugOzRt6YdcztGsxAWBVsJIzXc55Qgy5b4Y9t28b/MrA4L4WVfoC2UNOOihSpUcsXvP5ewNCiqvU0UYl29Yet9bz5hha012C4AqSyvvZlkojfwzYe8xU/ZZbpNc16ki/ldhaKueWV1awkRpTCrfuxpAMXOwiXNIoQdFYT7YCsISgR2NziI0zr+PFc8AJaQa8+tI0KTXBwUpvRR+jF1yS4p3I5jqvZEiBk0+JYpqDxHV54L4pJtCS8Y+56atH+h1xIp1V2tT+46g87+GM9hivMzuqaaVo8ZZtoVs68WCSds1fMVk4qJY54m5pFGk48w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WBKIr721n4cXKpWHaEZ5C+BeUD1WuC9VS/zPR5SiKtY=;
 b=y/E0bttrUXls0E9aDJJ51lmJS3jsx7WRPMpcCl4+gqmwMtenFDiXf6XlALBDPwI8LkbrP6H2IvjOTbWDhp/T3thpABEkHciCQ+uVIYX6olxodwKAPHJRxGclHIVwX67+xghNtAwHO/YgFrd7DDYIA8LCHulODtJAfWtMFWMaA6/Rcbtzd7qCoJX+OZaodmeetCYrRzZ7fVtxggkHsjL4BWWw0xKfZ4ILXJ/CTWXoqs9/WNHo+xOIEGBspAJCc/qbvmnE0TtQmJPu/evMfX9mQljmqVprX7JJDKwbcS1DYI3BitQSbyleRnfmkRtCN2QLvMiVPZ015m2q5e7w+2n8CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WBKIr721n4cXKpWHaEZ5C+BeUD1WuC9VS/zPR5SiKtY=;
 b=c1anM5tAhDwzf5wr9t5hyg2ExwPN85JAcgFeDa4MxEa8NFA6/D5THOiQf+tt8Lb23R8yDdjTMSzD2wmYOw+ZpYeWBmOwNxIFcGt7KYgxn9WEIjVmnaEBi+VweUjX7yC/cJ9WMnUkDtL5HhZ7K/SRYNW/ZDf+0b0TfgA9PmQ8B6Z4VGcgeYShDRtf4wuKMNXpJExk9jFlaJP2Dw2JJ/3/5zaOipPZ8yH92hRBFeMODDBYlt9UJk21OaTRabNcGKngeQGGws64Lwr9bUh62WRRgTSX/emhcVdNf+bPYpavYasoIh+5mNB2yQLk5zMlF0T3VlMfDYtpM+ruA4fbFHV7dA==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by MRWP191MB3036.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 23:36:12 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 23:36:12 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
CC: "jfs-discussion@lists.sourceforge.net"
	<jfs-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] jfs: reject an out-of-range dn_maxfreebud
Thread-Topic: [PATCH] jfs: reject an out-of-range dn_maxfreebud
Thread-Index: AQHdmX+4ezk85jz4CUyd07ehxMMuAQ==
Date: Thu, 31 Dec 2026 23:36:12 +0000
Message-ID:
 <BESP191MB28727A062E1D7FCE22C7349ED82FA@BESP191MB2872.EURP191.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|MRWP191MB3036:EE_
x-ms-publictraffictype: Email
client-request-id: 8cdd72bf-f39f-435f-8642-d2c0baa73ba1
request-id: 54e95310-e6d3-4522-40ea-08df6796dab0
x-ms-office365-filtering-correlation-id: 54e95310-e6d3-4522-40ea-08df6796dab0
x-microsoft-antispam:
 BCL:0;ARA:14566002|38102599003|31061999003|8060799015|22121099003|41001999006|8062599012|19110799012|39105399006|4140399003|4040399003|22091999003|24121999003|15080799012|24021099003|5062599005|25031999004|12121999013|261223233016899003|12091999003|1602099012|40105399003|3430499035|26121999007|102099032|3412199025|4302099013|440099028|26104999009|10035399007;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?nhLbso/yaynkbkIsaDOyZzJqyJj+3kO2JqRduefZjXkT7H28Gnr3eX2xUc6c?=
 =?us-ascii?Q?Qbxa/uhsrV5J5wIPj0eJQG7I8o8XE2bEgGTNIHtEdCSzXxrE2fcYaenEufUR?=
 =?us-ascii?Q?PXez9psHR8oHAhfGN7MujvwbvOuPXiEgEbznEhht2OeW8XMn8DAAddQtmETn?=
 =?us-ascii?Q?fd4YGFsUnlwVZcQLsUFB6rkPY1FmMUOU5guMgW3YIrEfGc4A+TK9WZSIFgFc?=
 =?us-ascii?Q?9sGiJfsuWQVr/2ES8X9m4yD01RnaQhES1zFauSg0WO7B5zl73tKwmoTug4Sx?=
 =?us-ascii?Q?0F0rO9kIFt9dZ006DjN6XsvSqa26iD+1Wj1KPpB0Xsbh7CKfxJZN/z29dggN?=
 =?us-ascii?Q?X7RaANyKPSe4/6xRKVGgDurVf8glq2h51GhhZ5DqIYk9Wx3a62qasfauzUPd?=
 =?us-ascii?Q?RKRfp6j6h/MLhkV2SY8tippZ6mCxdRs+x4x9MP43qAcOSz2RDXx1LHisuIFA?=
 =?us-ascii?Q?bRDspYtqfX7IE3fevUJSCKdVYLWupeAwtRx52Z8LgnazFamz3cFQ5khF5s79?=
 =?us-ascii?Q?AfbrD6cc5tR3L10zYMbEAXPNRu4oFJ4wWKrDEchAQIQ3B1moh8+FPRRmHXT3?=
 =?us-ascii?Q?YYD0c7V8X+DBAxl5Km2t5KHIn+dP3U9E25aMvwEfJDAZE1SSOco3ufYRAqqt?=
 =?us-ascii?Q?2C4y8SvLq1Sa3z1vha6qMRw5CUMvmlvrg+83gcHqcgCXIRv8R7Oelrq3mzsq?=
 =?us-ascii?Q?Z4Hvhp8889ZzjjiM/PwM8ToRlVz77IpT+u9DBHFuB1YsyfHIrKthbjWy+beu?=
 =?us-ascii?Q?gHlBT+6vJjDy2vfHDjwEnDMi3CVTfcMn7JiG53rrRMv4HhLo8m5Lx2TcXM6s?=
 =?us-ascii?Q?l5w4/M3dwROJr6X6pa664J0pjQ7IXinvEmvr4wyY+64jcj2W/BT2nMiPqoWL?=
 =?us-ascii?Q?p+ilsE8IDwu6k3spqi8bICvIQykIdPuSKM1GXFAFpleF2yovspXJ6IPsm5iM?=
 =?us-ascii?Q?RENSZioDmpoUPhjxkfWpCphGn6Lknsqy+tIE92nz2mUX/30lbaHdK+pg4P0i?=
 =?us-ascii?Q?wOCk2qLO+WAcTGiCzPtboy2gY8wshnNR85IjwKjsDrVUIC46OnzYvKHruQrJ?=
 =?us-ascii?Q?bkjJnJqWhTjho/3JPUyjVgmQJZDIt7U+L8Yc7MI/PQn6lbG77rfOgSR3cCyg?=
 =?us-ascii?Q?FYQXB7IY8bdaLmK/M+DiArI+wZ89/AnSg90GXg54mNYdIlX45F+nD7TENhPK?=
 =?us-ascii?Q?1cT9mlSEzSsJTktPcFqm6uDWJ9yU1sRRaqP1Hspex7iTztLp2I03rTxaTDgH?=
 =?us-ascii?Q?trBpQKEBB7aj7KOXpRlHCu7a5UmErwWKEhyIL/GtkJuzqLw4THcbJ/knMnfS?=
 =?us-ascii?Q?Y0g=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Di+EhWNfkDwa9ODWyCfkccbbSO7qZHq5aC93R/RTAwSsjztoT0X3iHbaylvk?=
 =?us-ascii?Q?s2mrbJD9a+9JLIa/Qk9kuqJMS2OxUGkZgw6lR/8U6/1qVzOuCc2b1o9A+b8q?=
 =?us-ascii?Q?bPFV7+8IERHTgAAvo4vnSNuR3uei+GofkRcH9L4voF0P/51SNs+yw4dr1p7N?=
 =?us-ascii?Q?kznCP2CAqcMGVXQ3AAp07J4BhdB4bDvZymK6iO/rKox0l3xazS1pUErbrhDW?=
 =?us-ascii?Q?uI10R1coEfj5x6Mk/pELZ2KHqvhgi6Ub8Y+EBpwsCBse5J7snedqAezN6gip?=
 =?us-ascii?Q?12I3XXc/XeThLkj8qchG1xi8/RP8Xmpsr5mgImWi/k0VDYZbTvOm7yVG5/Kk?=
 =?us-ascii?Q?qWpK0xyT2x+sPTucZoJKtI3+bLYVyvS9qGehJFZvcCGUKKgaPLM8SGkfwUeP?=
 =?us-ascii?Q?FgUG5mhq7Xr9ObGzEgM9LOZUxfa2SDr6g12sxZ/Da63BjKYHX/GA1/DHKpjj?=
 =?us-ascii?Q?N7IThL/tzhiq6Je8hjAG4fFQqkttwmziQ2Ijxr4Hf5gg759uRtHA+iQa0T3Q?=
 =?us-ascii?Q?E22MZxhplZrPB/GGI90XCQd/BjU6mmV8acwN48QGMj4dbLu2iO6WL+T9mY3e?=
 =?us-ascii?Q?r8s03ESUio0zOPakOkFhUBDCThDoYrsGonN60lbfpxzwIjoRDEg0L7s5xjKO?=
 =?us-ascii?Q?077OKYA3P+pH8tKVlKQuBcO+X6DnN3K4SDIosca8Yw/i2Qsim5/RyhFntCGs?=
 =?us-ascii?Q?IHKEIdefsEJgnC5Jn8/SZdTBGnBOqzxCqqfFKFXX3b/Px6+IcoxiHe9LrPGH?=
 =?us-ascii?Q?tuRtKMFn+C/7NvGnZNg6lRfBZ0bluISe6iyXeaxH5PCCYaLOso/Sej7vTv1j?=
 =?us-ascii?Q?HytEW6WBdCIydpG+vuj4SWh2DFCIgXJAF9PFCtBMAw2UvwZebnzwGhf+uzSl?=
 =?us-ascii?Q?OaDipRMe/ZtLlLMIKoLzZU0YJadcp1GTIvPJFrXHakfzgr9FLADSMOPMsmDs?=
 =?us-ascii?Q?d8GJ1ZGhh93OK9hfcEnuALRZNEm15UTh04xOtlQEmdeS/0T8ATsiClqOmUYU?=
 =?us-ascii?Q?QD4kbrh2BsP2EntARqw7csfRU2CIwsET4LPKwfPH7wC6BfZA1wEMjRPIO087?=
 =?us-ascii?Q?zjpHtiuEaJU0jByFKg4akuyIVu6Szhos4oT9+rpaeCdG9fUVD27rIyN5OP+z?=
 =?us-ascii?Q?QfGr8kh6wwuoBaJqz4f9vhhQ7UkCa2Vilkk7sUt+XZm8mtqz3rdsd7yrBjqT?=
 =?us-ascii?Q?MBwN2prfgKIRnKuCrwWeuF/wbIILtmsmufd4I689yho3IzR9D7RN61Lgdo9M?=
 =?us-ascii?Q?nzmAW5it4fdfqb3YWuDEP2SjTj7Q0BICe6D8/Ow2jeEq7bYOS83jazKeF7fD?=
 =?us-ascii?Q?9ZV5OaDcA3HDYiDqK6WVFn/EuP1J4u/ED2q3kvcwyKk4yKZFISM0gbrOIHB6?=
 =?us-ascii?Q?Ga4/cdo=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <95AAC9EFE1034B4B958DB0268FEE6C3D@EURP191.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 54e95310-e6d3-4522-40ea-08df6796dab0
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 23:36:12.1215
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWP191MB3036

Hi Dave,

syzbot's shift-out-of-bounds in extBalloc() is still open in mainline.
dn_maxfreebud is copied out of the on-disk bmap descriptor in dbMount()
without a bounds check, while the fields around it are all validated, and
extBalloc() then uses it as a shift count. A crafted image sets it to 64.

The patch below checks it in dbMount() with the rest of the descriptor, so
a corrupt image is rejected at mount instead of mounting and then failing
every write. It also re-checks the value in extBalloc(), because dbAdjCtl()
reloads it from the dmap control page and check_dmapctl() validates that
page's leaves but not its root at stree[0].

Tristan Madani posted a fix for this in April that guarded the shift in
extBalloc() only. As far as I can tell it was never applied, so this is
that guard plus the mount-time check.

checkpatch is clean, and both objects compile with JFS enabled.

Thanks,
Mahmoud

From e3b21a6f530f2ce94c84f5ede2f2bd80e4393f4e Mon Sep 17 00:00:00 2001
From: Mahmoud Ahmed <petv11@hotmail.com>
Date: Fri, 1 Jan 2027 01:34:11 +0200
Subject: [PATCH] jfs: reject an out-of-range dn_maxfreebud

syzbot reports a shift-out-of-bounds in extBalloc():

  UBSAN: shift-out-of-bounds in fs/jfs/jfs_extent.c:329:16
  shift exponent 64 is too large for 64-bit type 's64'
  extBalloc fs/jfs/jfs_extent.c:329 [inline]
  extAlloc+0xd52/0xfb0 fs/jfs/jfs_extent.c:127
  jfs_get_block+0x346/0xab0 fs/jfs/inode.c:248
  jfs_write_begin+0x35/0x80 fs/jfs/inode.c:300

dbMount() copies dn_maxfreebud out of the on-disk bmap descriptor
without checking it, unlike the fields around it, and extBalloc() then
uses it as a shift count:

	max =3D (s64) 1 << bmp->db_maxfreebud;

A crafted image sets it to 64, which is undefined behaviour.

Check the field in dbMount() with the rest of the descriptor: -1 means
the map has no free space, and the largest free extent cannot be bigger
than one allocation group, whose size db_agl2size is already limited to
L2MAXL2SIZE - L2MAXAG.

The value is also reloaded from the dmap control pages as blocks are
freed and allocated, so check it in extBalloc() too.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+13e8cd4926977f8337b6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D13e8cd4926977f8337b6
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>
---
 fs/jfs/jfs_dmap.c   |  4 +++-
 fs/jfs/jfs_extent.c | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21d..3c77e7848 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -275,6 +275,7 @@ int dbMount(struct inode *ipbmap)
 	bmp->db_agwidth =3D le32_to_cpu(dbmp_le->dn_agwidth);
 	bmp->db_agstart =3D le32_to_cpu(dbmp_le->dn_agstart);
 	bmp->db_agl2size =3D le32_to_cpu(dbmp_le->dn_agl2size);
+	bmp->db_maxfreebud =3D dbmp_le->dn_maxfreebud;
=20
 	if ((bmp->db_l2nbperpage > L2PSIZE - L2MINBLOCKSIZE) ||
 	    (bmp->db_l2nbperpage < 0) ||
@@ -288,6 +289,8 @@ int dbMount(struct inode *ipbmap)
 	    (bmp->db_agstart > (CTLTREESIZE - 1 - bmp->db_agwidth * (MAXAG - 1)))=
 ||
 	    (bmp->db_agl2size > L2MAXL2SIZE - L2MAXAG) ||
 	    (bmp->db_agl2size < 0) ||
+	    (bmp->db_maxfreebud < -1) ||
+	    (bmp->db_maxfreebud > L2MAXL2SIZE - L2MAXAG) ||
 	    ((bmp->db_mapsize - 1) >> bmp->db_agl2size) > MAXAG) {
 		err =3D -EINVAL;
 		goto err_release_metapage;
@@ -296,7 +299,6 @@ int dbMount(struct inode *ipbmap)
 	for (i =3D 0; i < MAXAG; i++)
 		bmp->db_agfree[i] =3D le64_to_cpu(dbmp_le->dn_agfree[i]);
 	bmp->db_agsize =3D le64_to_cpu(dbmp_le->dn_agsize);
-	bmp->db_maxfreebud =3D dbmp_le->dn_maxfreebud;
=20
 	/* release the buffer. */
 	release_metapage(mp);
diff --git a/fs/jfs/jfs_extent.c b/fs/jfs/jfs_extent.c
index ba55e0bbe..22d2127a5 100644
--- a/fs/jfs/jfs_extent.c
+++ b/fs/jfs/jfs_extent.c
@@ -336,6 +336,16 @@ extBalloc(struct inode *ip, s64 hint, s64 * nblocks, s=
64 * blkno)
 	if (bmp->db_maxfreebud =3D=3D -1)
 		return -ENOSPC;
=20
+	/* db_maxfreebud is reloaded from the dmap control pages while
+	 * blocks are freed and allocated, so recheck it here as well.
+	 */
+	if (bmp->db_maxfreebud < -1 ||
+	    bmp->db_maxfreebud > L2MAXL2SIZE - L2MAXAG) {
+		jfs_error(ip->i_sb, "invalid db_maxfreebud: %d\n",
+			  bmp->db_maxfreebud);
+		return -EIO;
+	}
+
 	max =3D (s64) 1 << bmp->db_maxfreebud;
 	if (*nblocks >=3D max && *nblocks > nbperpage)
 		nb =3D nblks =3D (max > nbperpage) ? max : nbperpage;
--=20
2.34.1
