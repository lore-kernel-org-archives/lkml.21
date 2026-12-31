Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798761165;
	b=5bACl49XEZF6Btq61jCcJr4xCh644um5OAGtnt7ssQuMCOW9VFlhYC0J8KzFoDZKjKlp
	 DalgPYA8ogtev4X/t3Yln8gXjT+NGlkcpU/Rw7gkzdIwnZyf/80IIgvwULaxElFgFZssn
	 Ufz0VfMvb+CwLxo/ehDVJqr4fCqwQSa1jGSghYkifB7bgwRByA1DkaWSuA+QlffGvE6Xz
	 kOEqJkqtA8u3zQFSEJvJEy0Ikq0CsWyg+Fg3pyI0TSGcLDuIRyP53250uHmQSSeEcUr0z
	 Hh48LBeduafdBvr/pcl+RQAQWSoJ6z4mfEvrb3MOYJ8ZO+d/JNbHulONZ2AIxoYFa+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761165;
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
	bh=5QYIYJmpk4pkyzjEHO+256bEwXSWDvrSRRqgTyhFlHc=;
	b=2JC6cCvMGAi7HAoNkZPF4nPPzYkJCSm6eFDcDDGMlIn6fWAnhGZvetRjNyYeMHo+FePj
	 d6k4Ert7Ob1/dTpZKsLi3qD5O31V9F6Y3AqTrfUdDulIQJfVA/CZbZtX08KLBN0bCBKeY
	 mN0h3dGBRw+KEZVgfGgxWOLaMZ6rrz9GM9uIVIbIjNBlXnlvCaoI0xssCjuPAdSJXwozh
	 nR640LgxRzufxj8ZUbatTX4JWyKW1twLtMvp11hyogA1p5iuR2U0b28Beg1Xrx+GlJ3ZV
	 GA4iv2UM4Zb+wZJ/ArhqznpNzelBQZu8MiTt8Xrsq/GVQgar2etupqIbU00fQYiRmBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TuUiflvo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.24
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011024.outbound.protection.outlook.com [52.103.39.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64989606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64989606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TuUiflvo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9Tsj5Ucgb3C934ZiysTkUe8OxbA6kzEew7f/c1q3ET+Kv9YXCgA2Bt/veOQS/U1U2dSjKszJZWGKFgxkbiVN4Fx7HNetYIbbYfO+WiHeA0395YlheIpK+WfwqWVuLFqp10jBNyK/rXaQJjP+PWeVzJs9mUSoFDT1O5LDk7WLtxVQgR0Bvhy5JbjS1m/dt8f9X3tXWvXMMAPoNJXHHEUJl67iDa8h2EvTbhUG2m07PMmsLAiciRYvF/nvAq3HsbeQslhSbMooHOTn4ZKcVtNsuf6ozHvaTHIyGpqoEGWL/RcT6o5NwlDYgNZ0Kki4UMylR5pQYY/Y/ZUWpHU0Ya2og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5QYIYJmpk4pkyzjEHO+256bEwXSWDvrSRRqgTyhFlHc=;
 b=Iti9KM+iESMrAcm6v2SL0ojYjK5MdJM+jcodphQIwxB8EAyTJ2eLGbS0CsFqKcvpZ2hcHbkxCGuYxf4g6i6i0F9bT8je8gG8Og2B5q/3X0zbPz/Z02GYdIM/DxBeI2pN6QCanGD4GiPtYEXnW4Ql8mSzaavXlqgLi4FX5ZevzYBpB2mZWC23A+lyIcKGuZBhiiHJr2KPY66w6iKKcHJE8u6/DpNKJXANUISOu9OnJ075CWb/YbzvN86GKle1tn3I/I2BjGaz3MimYg4ogfIyFrgcN4BjitOFVxz2B/VTMfDCG+1pE8WAU2HOqL8iXxSXyVPulhRRjwhy3YLRs2k38g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5QYIYJmpk4pkyzjEHO+256bEwXSWDvrSRRqgTyhFlHc=;
 b=TuUiflvo9ZX316i+aycy03z07GEbFfCs9MMb4OjueESdKQuP+hof2OmaCOe8AmJi61V0Fd4Vy8iOY9uiXtPADR4pk/KKI1rUhY426sd+GAe+DBaWpmSefY8bfOJ2ZTxWUwxGS53hCJ1ZRKArdwH7+G6pQKIxugey1CuY1NwP4JU/ROCHPKxesc4qPc/IUdGwy3VCkOnFxNt/oy2HRFvZxLrSiCIiRw9JGT4zKLVGPzF6eDLJ4d3Bh0vDhTuLCi4I3bIbilqIJpAdederUAj7nyBp2CaINOrrd5nBqpiLWghS4MCZiv990ylTYAhNymbgDdOnXdG6LyxPDRp8QVUB+A==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by VE1P191MB1055.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 23:52:40 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 23:52:40 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
CC: "jfs-discussion@lists.sourceforge.net"
	<jfs-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] jfs: don't BUG() on a bad leaf in dbBackSplit
Thread-Topic: [PATCH] jfs: don't BUG() on a bad leaf in dbBackSplit
Thread-Index: AQHdmYIF9S/ulecCDUmRRr0lP2Ml5Q==
Date: Thu, 31 Dec 2026 23:52:40 +0000
Message-ID: <179876115537.2140.12059897356144409804@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|VE1P191MB1055:EE_
x-ms-publictraffictype: Email
client-request-id: 8d69f827-c9f5-4d49-87b0-2cefaa669b52
request-id: 430bb4e2-9979-4d31-0afb-08df679927c6
x-ms-office365-filtering-correlation-id: 430bb4e2-9979-4d31-0afb-08df679927c6
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|31061999003|8062599012|19110799012|8060799015|38102599003|41001999006|4040399003|261223233016899003|24021099003|24121999003|25031999004|22091999003|5062599005|12091999003|1602099012|40105399003|3430499035|26121999007|102099032|26104999009|440099028|4302099013|3412199025|10035399007;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?136ubu3skimjbiho3k4diN3yynTPkYH+vUSL2ibzEjhsolkiqsi1xbNqxn8U?=
 =?us-ascii?Q?a1nKaiEn7pJKJUwUCQYntxDhUO8/9x816+X9ycEkSHAQF0DJi7xTmVhx9oka?=
 =?us-ascii?Q?jnvN0bo/GXWgc9sX1l6nAckqQLo4Aq2KHUXS8oN+dxBvqyvNjDQRzJCT51jv?=
 =?us-ascii?Q?XnZTgxbEFYKG06MSyS0Dc5MLF7671SVY2cIhA9uMxvVFyA40vdtY/DHz8lVn?=
 =?us-ascii?Q?3II0mrc9ze1/m3TmeS+Dye9GS+Uy1yLUaTaT+xf7KpkkVewMF2Y5kJd3jNuO?=
 =?us-ascii?Q?Uogq5Q088AfW5iRJsjGj6wfXQcE97Qt+wZpsShjY21wexN7/p7RCV9HZ9i2n?=
 =?us-ascii?Q?e5gxElD1E3dMGJ6fCJRo5v7rsImSkscVHLg1sGIOGy0w5dj9+Orh4kFCKoqh?=
 =?us-ascii?Q?XTgmhm/QAFeVBtr/udLp+Je4kHjdux1JDexalFV4FY9SbIHpZHFobZRIrrCA?=
 =?us-ascii?Q?m2VzzJf6ugoQQrY1/ARGtFEG0EQ6dwAysx/Phgoy1II7ss9e2bdIs2S9RvDK?=
 =?us-ascii?Q?XjxK4cs3Wdqo72qYI3EgyN+97WvduVMfdbjR8yCmsAyPfuzA5aapG9g+t/lW?=
 =?us-ascii?Q?u/byXf6HDN5gW43arNnDnRNVMgWf5msS3nBvvT9B2LLI8opx5320dcAqFCtT?=
 =?us-ascii?Q?y9YL+iqlgzWXNo6aVy7ML4u7Nd3ZVwm1oKokI/EzCC00zdRYVvW6FESWBqNE?=
 =?us-ascii?Q?ftgigLgaNaxN9Uw0fICMRuuMW/EoX1SmM298dymCd7cL3NwfLfkCo0NlEIAj?=
 =?us-ascii?Q?rAxNlnXwvy/YcwSvWnfG8wuxNi1ox27o3FYa8qv1UPwRI9163qXm8AjLj8tM?=
 =?us-ascii?Q?tHsT9SrM21fZ117nDymhT73OErRjlaYfomMHoRqEEoPp6FJ3yHvRnWcSXFuu?=
 =?us-ascii?Q?3PKmZzWqHgaTq85V6MY3Zx+WXy3aKO9o76D5Fze+mPYYG/AdcYMDH29wklPk?=
 =?us-ascii?Q?SnSQKyvp36a8smpsVcySpnsbnQh1YVCMT7fgEyo9T3kZ2byXmKXWi0hL9wxO?=
 =?us-ascii?Q?gWRjEouefqGm4DoJa7tqfxk+QOnf+yWJbTT2qROnM62M3FD35zVoi77omBCh?=
 =?us-ascii?Q?jnOVwcH/Nr/6CBTGR3MvutsMHETV1ObDQhEC6EzylXq79N0luRcA/LwDZ19W?=
 =?us-ascii?Q?0xoLV7X8VMLIxh0qK/rLWIrDhO1GOi0DQ2Ju4RiW1oI9V2FIcfSKx4isffC1?=
 =?us-ascii?Q?APJ8HuTrW0a9jtN/zRQnygtz1jsUrXUEGYDl4PxPfTR0Bmme3HI9jskITl0?=
 =?us-ascii?Q?=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?HSPEUs2hHkRivmXLKx2AQr2H0lvgTPrrRUnOEjTPD1gIXP9fdQ/jIloGvjPC?=
 =?us-ascii?Q?aaBBjAaccHQe0rJgDOuhoVVAKD8+wll8hZU37pPVct/DpflOYl4He09kbF4k?=
 =?us-ascii?Q?Ga6vpxib/a7BzOSK3XQtOy6UkgTZC605M39TpVnuF+IY4I/kapjXEW9K7GoU?=
 =?us-ascii?Q?S3M9DRFetsNAuNkpB9cXI9VxSj8v9aQSqS/sQrW5fjXHs5Cxqs/GJIIf4HYo?=
 =?us-ascii?Q?uvPe7Qq0R2PbBzwecyX+i92LXt32EbS4jLnOcQ9tQEryR3j8CfnRO+X5iBpN?=
 =?us-ascii?Q?8Ih6kuF2mQyDVq70Gq0Vt7v9w+iriMaroQw8y61cRG58KQelcKwdOzLn/+Q5?=
 =?us-ascii?Q?cZGUYlaCV0qjqUbeheH4QLloHhEOfg0no3pOcMjSYOCci1JxVgmswQvwCyIO?=
 =?us-ascii?Q?pvvKNSPDPl6rQooGSpUiX0NsehVVp8x29iiJRp24s4YP0pTl4InsfDqqb+rf?=
 =?us-ascii?Q?StL/u8ZVIKmzLdg68eO04mQfntgiPxCDw+GJ5kACUYIbLGnGZQcO3F5+VQtu?=
 =?us-ascii?Q?7+Khe7vWvMKemWBpF3gdsrW7CHoNlFeK46PBs59afeMJ6kdWyG9vPjyb5Axe?=
 =?us-ascii?Q?QOcGQWJQ/dwqoU//y45I2o/kkxXIECgQP3x9Qk/A5JABMESCwnVjZLEvjZRH?=
 =?us-ascii?Q?ASIiyM4pgx3/UeT/82IL1TIMhWYVAG15OMCKFvsNcdtN4cqNVJCa44zxfKMS?=
 =?us-ascii?Q?vYQuyoz2BGe7IjDceF424AntAqU1Cmo5Fl1kGL8bdOZ3sMcK3y3/zwhCZ3Cf?=
 =?us-ascii?Q?KltWJtLgFFVX8zKp2hnk0IPkyzNmCnlMKrn/mROQI2sR7E+aBuZr+kW9ugQs?=
 =?us-ascii?Q?Js+/kTs4QEJ/9UT817fRZFhBEKNLN43Z6N3ASiMLDx2wi/ClvV/yriM6zgST?=
 =?us-ascii?Q?vYk7Pqko44Kac8eaWkGVLI0IAyfEZfcGjdK5yqIKLVJHNl/Z5RCMYyDu7/Um?=
 =?us-ascii?Q?9WMG0hO7xB2t7KsLa7bP3JxsAo/RrJIGShrNp6UYMRxWKJE5hMmjkKyt5DHK?=
 =?us-ascii?Q?38VXGHtQ0+/9Yx4PBMWW/ECXjFpYgWySC1TYG7uW9ConpNYjTOaW+gtAc9pw?=
 =?us-ascii?Q?O8n/yAlaMJ/pDMBj58MIOZW/+jDp5Y8h5I4WPX/yI5MEWNM4TAme9t2Yz8xc?=
 =?us-ascii?Q?jcKRn9g9eBYaQF0MX3a0nexpP783p2a+hewpvhx7w6+jblduwtvm6L9/hzgd?=
 =?us-ascii?Q?8SkjLBfMB2UHdM0bLrFJgYveQwUPLbKMij0IfVOac7aO0JSR27v/pwGuJCfG?=
 =?us-ascii?Q?lXgSqbDk2G5ErE5AH5JhbTBwuBi0F8XsUk3aOcZw7uOTuLhx1NDzZNfGEPYG?=
 =?us-ascii?Q?hKnIaBrLdxFwCu7EKP0WnLuI/Ezlm32jE1WTdYepLBb8BQ1Cbk48F3KjbVlt?=
 =?us-ascii?Q?my8zMf0=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <672494E561E36E4EB69B7AD2E09FA050@EURP191.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 430bb4e2-9979-4d31-0afb-08df679927c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 23:52:40.4577
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P191MB1055

Hi Dave,

syzbot's report for the BUG in dbBackSplit() is still open. A crafted image
makes dbAdjCtl() fail and remount the filesystem read-only; the backout in
dbFreeDmap() then asks for a back split of a leaf that is not free, and
dbBackSplit() asserts on it.

The cause is the test in dbFreeDmap(): word is a leaf number, so
dp->tree.stree[word] reads the tree at that index rather than the leaf at
LEAFIND + word. The patch tests the leaf, and turns the assert in
dbBackSplit() into an error return so a corrupt map cannot panic the kernel=
.

Built with JFS enabled and checkpatch is clean. It applies to current
mainline, where fs/jfs/jfs_dmap.c is a841cf21d.

Thanks,
Mahmoud

From b7966a08b9f2592f8a846766f90ac3b7ccb42048 Mon Sep 17 00:00:00 2001
From: Mahmoud Ahmed <petv11@hotmail.com>
Date: Fri, 1 Jan 2027 01:51:58 +0200
Subject: [PATCH] jfs: don't BUG() on a bad leaf in dbBackSplit

syzbot reports a kernel BUG from a crafted image:

  dbAdjCtl: the maximum free buddy is not the old root
  remounting filesystem as read-only
  BUG at fs/jfs/jfs_dmap.c:2787
  assert(leaf[leafno] =3D=3D NOFREE)

dbFreeDmap() backs out a failed dbAdjCtl() by back splitting the tree, and
tests the leaf with dp->tree.stree[word]. word is a leaf number, so that
reads the tree at index word rather than the leaf at LEAFIND + word, and it
can ask for a back split of a leaf that is not free. dbBackSplit() then
asserts.

Test the leaf. Also turn that assert into an error return, since the tree
comes off the disk and the assert is reachable from userspace by mounting a
crafted image.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+5391ade36343d8cd8801@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D5391ade36343d8cd8801
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>
---
 fs/jfs/jfs_dmap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21d..a9d1e12d3 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -2191,7 +2191,7 @@ static int dbFreeDmap(struct bmap * bmp, struct dmap =
* dp, s64 blkno,
 		 * the freed blocks to become part of a larger binary buddy
 		 * system.
 		 */
-		if (dp->tree.stree[word] =3D=3D NOFREE)
+		if (dp->tree.stree[LEAFIND + word] =3D=3D NOFREE)
 			dbBackSplit((dmtree_t *)&dp->tree, word, false);
=20
 		dbAllocBits(bmp, dp, blkno, nblocks);
@@ -2784,7 +2784,10 @@ static int dbBackSplit(dmtree_t *tp, int leafno, boo=
l is_ctl)
 	/* leaf should be part (not first part) of a binary
 	 * buddy system.
 	 */
-	assert(leaf[leafno] =3D=3D NOFREE);
+	if (leaf[leafno] !=3D NOFREE) {
+		jfs_err("JFS: block map error in dbBackSplit");
+		return -EIO;
+	}
=20
 	/* the back split is accomplished by iteratively finding the leaf
 	 * that starts the buddy system that contains the specified leaf and
--=20
2.34.1
