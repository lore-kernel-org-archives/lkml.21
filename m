Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798713949;
	b=5k8JKiT4IZbAyzjPErRsL7Lg6MMhNMWIK7IM1VNyYQUrG04P3bVfM+GCuWiZm+fyf2rx
	 mTQqEDg2FD0s51d+36AxeAkiBXYwBNdkLxpjiRT9JSiePzp8lJlLrgf0IhiSvgflF1iPm
	 rksiY2/P01moF2iFA7wZ6TjdaGpoKrp7JCJL4R43Dyg5ogqJPTfrTdZ+30lLHtdBqeOhA
	 gUgNE+JjzD9I5AINiKTMyJXwvWc/lbQJlY1Z1dQE4fYrGlCZOo9r47Qv6iONqi3TFRue5
	 2FmA3bS3Y03x1PV3lXAoclOUDnvImvLXOZEdax0UJCKNGCaI37kkW5gSzBD3woWJfuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713949;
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
	bh=21pLyj6sQnRwNFIcw00CwOegJZUXXRS4wMY3zCpfvJQ=;
	b=LJN+kwhNRr9e2FXw4K+FMzOgtGjOGzOKP2xFE12yzMJD43KR9O087aSZXsGxcKAUlQWT
	 dp9e0vWJ24DHv1PwRM9KIot/QGbbDqte51L/HuYZgceVB/SN0OPLLpiL1pywNGvxUURTr
	 5Ji1J8dtRtMXJyPY/s+EU0cDAhw6/35ad4AYWBcmBoTW/KGllN1gwl/1QZqhrqEBVOB1j
	 rDFL9CtXPGf6sKf6kbysUCZV9YR63NziyYHjnGX3cLG07GOMjjftQKddHYGuXLYXUQaKX
	 FSYn9JmG/uKAN81sq7ghf+u6/m6TjbaHrtFMPHTxhUPZZZzIoMTU1MkdKaUoVsFMu7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=N4Cu4nI7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012012.outbound.protection.outlook.com [52.103.32.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAE6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=N4Cu4nI7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=njAluNUdjDx95inr2/T3HkjCySv0+5b5mITY737o20P6OpTI9eZkFlbxiZUk9iSCad/TFiHKmQ3e7/hb1gJj+a5fn3bOQ+RSAOjy1BrEOurISNKHr/bQ2lkMebnTojhkxaZmIwDyIiR2zrPLsc3KXVr3/K6Jx1YhD9AOdJttgrPXX8mhlj7Mu70ydkefQTC5PwWhTmJZMgSflQLskDS8u2r/TYXX500s/dKZXD+l+YMg6+3XyPckCWsc8Vsj8jYpE1UP9p1QeFqRMyNqtoPWXQXcdGHjwUNrIYvmXRTvFGPnr8IOLfli7ERxBNCg2fnceo5ZqNhez/ktdB/y4wFWyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=21pLyj6sQnRwNFIcw00CwOegJZUXXRS4wMY3zCpfvJQ=;
 b=iE233msQ/Mn4zgskUeQn8CjunMn7NieWbs1V/MT5kIWnyRJSWWjZvQ1eG3v8DhOJ7q0kxHGJq2vS0x8nn8EECl9uhZfBR/t1n1INO5GBw2zsDcYqVDARhZ1hO66Wo9amClUXVjxs6LucRj5FlWseVGyOoyNykZKh8JcmE4vCFl8lOa1Rp36/pEWhjkfwuamGj8bHBd7bBmDfQQinExCYEAlBtxIxL/UEUXDI4wRQkK0Hi+YC/H04nNh9lNo+1p3oGO5T5l7Tmfcr097d/Haoo/Ag1k+uBBgV8ONxAT1NhvCmvaZGvs0/z3d4NVvDI+97wy81e41Dfs5TRU9rSHFIyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=21pLyj6sQnRwNFIcw00CwOegJZUXXRS4wMY3zCpfvJQ=;
 b=N4Cu4nI7j7EIjT9NNG5MbTMfsIA0a/drjngPTP4FZjhHl/LGk4DI9RHmLn1lY6EGaJzRL+h5lHdEC4AaFDA1oy0Csfje6iNV5IKu6eE4agLNs4H+ola/dcQjBLK3wMP5qoeG9rZl4j4+PDblIy0xcLgDM+VM0VqvNAO1Na2JVwJ9fCptLtB6ILE5L5V4M8vLfFE4/b8pw35c+mWJcqy+1k8J0z0WLRWZRFXixuRo0z76EGDGofLayLiUrZzEqmWCcfr0yOyoHwNLr56st5nEUQZDAabTPeTrkkpm5h7ixnyxh4VXpcAt+aQIfp4bLjAPyKfXa/1mQ5TjJOw/Si+Brg==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by AM7P191MB0866.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 10:45:47 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 10:45:47 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Max Filippov <jcmvbkbc@gmail.com>
CC: Chris Zankel <chris@zankel.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] xtensa: keep .exit.text at link time
Thread-Topic: [PATCH] xtensa: keep .exit.text at link time
Thread-Index: AQHdmRQX4jStdtCFr0iHYCyXbbZ/cA==
Date: Thu, 31 Dec 2026 10:45:47 +0000
Message-ID: <179871386458.943.15425323914330740291@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|AM7P191MB0866:EE_
x-ms-publictraffictype: Email
client-request-id: c352caed-57a2-4be9-b61c-b64dde22e1c3
request-id: 1ea30c09-9ae3-4632-7fd6-08df672b3a65
x-ms-office365-filtering-correlation-id: 1ea30c09-9ae3-4632-7fd6-08df672b3a65
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|16041099003|31061999003|4140399003|261223233016899003|19110799012|8060799015|25031999004|8062599012|22091999003|24121999003|24021099003|38102599003|15080799012|26121999007|440099028|26104999009|3412199025|102099032|53005399003|40105399003|3430499035;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?XBCZUTaW8b0aajKec8da96zAN/6ToHHEw849v1zfDHvUSNXhGNRxieCeLp8M?=
 =?us-ascii?Q?Ctin5udmcD6++YI58D93NMeGMaj4oxda8EGvtQ4rGQPKjqsiZT7GTQsKK765?=
 =?us-ascii?Q?6mXD1rS2xEZO+za75O4TOEivzrZgJXdNEZ+srVZLx4XXaX4Pg3NYqgwQCjjI?=
 =?us-ascii?Q?jW1b6MUMxfTq7opp+Ks+SRX7/XZg/wg2wsKiLFkJor9fKhNFlwWoOcyV5KYn?=
 =?us-ascii?Q?6rhpzVdnTL76cLisdtJ+5FK3DOivY28R13ruI9ZrWaSPxwt4ksAgb75pxTBN?=
 =?us-ascii?Q?ZPPAxkFw9OKXR9Mw0GB83zPQejeflEfsRAYHyE5HgPyDy7z3kaGVlqymEtVj?=
 =?us-ascii?Q?kLT6kqbJXjKNcli98HGZG1eIRGqXbz6eOZc+oTnfVWjLxCVq0SyVOth4p59p?=
 =?us-ascii?Q?llct30poA41ltN09iC7loZQERLxl+hLKfmHipe+udGReF9sez9anet/4+dQ7?=
 =?us-ascii?Q?ai8Ll4UhEDQy2Oq10aFBdL9lozX7FwhNUxKuPuIS83eEdJ+eAOmyAXAiPJk0?=
 =?us-ascii?Q?cfFTzeIvjZUHnAIFp4y7ts9CkU1YLg8yAZqEgPGZkrnT1INAyDlxXC/dM5q2?=
 =?us-ascii?Q?4JwOnK16z2LQIxNtpm2F+HTSPKbjHAToPdg+cB80tm+6p+FQSB2oAyaHbHLy?=
 =?us-ascii?Q?YP1lHMYtYO1B0wW/WwkNYIMu+JYnfpKUeELmMYBWBNjkYmutjXpS+VhpOkEG?=
 =?us-ascii?Q?1AV3wLc+jtpIx8nOIK7PaNF4Pkc273Vbdfm8YWvGc6Equy/Ls93RjmE4mlFX?=
 =?us-ascii?Q?PPClsSCTvwkuD9m7jfbxamRIFw40XK0SfdI08VeBiaY+YFQy3zLEsx9JzKK2?=
 =?us-ascii?Q?DMcZPLPCBSjSh33pUBbe0zj54b6qu2Kl+iOoV4RINlhGq7PIlZerPvA0LOVa?=
 =?us-ascii?Q?XrL2zf1dbpTySxNTHmi+vDHt1PsGXEom78SQ9KitGh9O4qUEjzd2chztFox0?=
 =?us-ascii?Q?DpL90+h/qEbdwI8s+bYdDmaGl+yMbIv60JTmoGmmI5GB9k+VSMKY26je7tt6?=
 =?us-ascii?Q?bARQzjuxaTXo9RAASsOemZDR5Lz0PEev9RcFwt5XZdKXKZGu1vVO7zKWDCBe?=
 =?us-ascii?Q?vj0OiXs3W9ozNrqmv6UaZK5wkDr3CUL5z75E3vwxsbd47BYuX5mVT9Afy7YU?=
 =?us-ascii?Q?rpPmVip2IY3o?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?bG5+Ed7eXVFapWdxWx0rSBVLXT/081E5ifIuRjHsu0EZlC9UODdsseju25F1?=
 =?us-ascii?Q?NJHNkZKByLT1HgZt4JTNT23SxhkQdGC0xjvWr8SHNKHgglLI+P/qmqmcRnIO?=
 =?us-ascii?Q?4IUQmfVvGj9nvMvxAVN3JpRuiYx9ixLFoKMsl2F8K19Zf5/VtUMinuG0W0Gm?=
 =?us-ascii?Q?ZdUvKrpeArumJ4b+gaYv2hgnjQGXIgfYuCac6hseSyN1mF/GMQKee4w/M73C?=
 =?us-ascii?Q?5sfbFqwHtn7ZDLMx1voMPt9F46nxFFSOGZ3fh9NvubVZVsrpxkk+t9C/t+5A?=
 =?us-ascii?Q?IDfQxZRacQUjKCnfTv9tg3RRagmjks+cPA5V5QrflNTikBZuqHR8YNW7g+jn?=
 =?us-ascii?Q?D8huIezpR12ml1uk5AjHOGw/s+pz5C6f8wxaeNtXMEygFCGd+JfXRq4M/f3T?=
 =?us-ascii?Q?5Tt18z2or4w0vh3OYR9aXKPLSBLcm7c341ZhJfPe4JKxDh8Rvjwk8doGcKn8?=
 =?us-ascii?Q?x7R9Ox2gsY8hDgpvAM4lshpZU/snGrTaI7SiLyi94sFdA0QXjz2NGa4NEMmf?=
 =?us-ascii?Q?zDDMy9EQ6LBy8pMW+/oYfzEBa7rSZLHsRiwAlvX+ahNR9eECLtThaherRJXu?=
 =?us-ascii?Q?S8Kjrf3YWn8c7s6sXI/aND393nMyQOteg9vN67ab/51HXmePtKueD0nsdSEJ?=
 =?us-ascii?Q?RBF7/bFgmvPQNkbxhjIRJ+yMo83xtYU/eA7Ry8zFRPe0cQNBio9xK2ujfJgy?=
 =?us-ascii?Q?KJtS4PdhwoG+iqn5y+InJZhwoUzg6k/NiC5jTFZSq9vy4viyrw/rdAgbeR/O?=
 =?us-ascii?Q?UM1wcv/aOsIWrBCcTC86Zvkpt7KiEbYrUWa0M0fq9ferWh05esKhNiksGR9x?=
 =?us-ascii?Q?WHIAz9lwE7XEsanA2lZIun6NSVtNx0LJDNM+hhXhl95dYLUl2pFPTv5LroNu?=
 =?us-ascii?Q?r9ekoiKIiEiAnM9r7TV/dIuRPkubgC0P41mxoGfvGIDz4BhHOxml/2d8pmQA?=
 =?us-ascii?Q?S4OQ1Y+N+0y7Hqdk4wyqhCl8xk2FuZj16yaA1OqNeegL7xpDcmIA7gcXUEsq?=
 =?us-ascii?Q?kpOn1fTFq8YRF+tzykBMVMuuY02bEiACujTsad4Gsz02nw6jcpeNZw4Cn7fu?=
 =?us-ascii?Q?d4PVXxBTigz1ANhHwl7qZjIFHTWl+AoT7FNcY8B7Gs5OGIpq7oqlumOWCQRO?=
 =?us-ascii?Q?ijcjwkXTTOp7sthTrVgP1RaEY2P3ChpH8RilY4Fw7Zu2j6LB+DfnRWIl4cw4?=
 =?us-ascii?Q?YKX3P6HKT1AA9VKw0EtH0Et6qEEBNnYJAXJoryByElB2dqLnikTGdEhy+pBc?=
 =?us-ascii?Q?S7NpYEwtqLkNCxvr6Ygl1M2s6OMUeiJKKdyvkSE3dtJcbP5x1gu89/GYrfOl?=
 =?us-ascii?Q?PQDM/uokWap/d6O9y0ai8VPd0K3hAHaFXQ4AZsVEDeh0uo+GvXPA8HZdl/zF?=
 =?us-ascii?Q?ccNouXo=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <0D98663C2708F54995D5B4D6967967BE@EURP191.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ea30c09-9ae3-4632-7fd6-08df672b3a65
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 10:45:47.0769
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P191MB0866

xtensa discards .exit.text and .exit.data at link time, so any table=0A=
that stays in the image but points at an exit function breaks the build:=0A=
=0A=
  `.exit.text' referenced in section `__jump_table' of drivers/rapidio/rio_=
cm.o: defined in discarded section `.exit.text' of drivers/rapidio/rio_cm.o=
=0A=
=0A=
0-day's xtensa-randconfig-r2111-20261220 build fails with twelve of=0A=
these across six objects: rapidio/rio_cm.o,=0A=
target/target_core_configfs.o, usb/gadget/legacy/inode.o,=0A=
lib/test_dynamic_debug.o, misc/phantom.o and=0A=
media/common/siano/smscoreapi.o.=0A=
=0A=
x86, arm64, powerpc, MIPS and sh keep these sections and drop them at=0A=
runtime instead, which is what RUNTIME_DISCARD_EXIT is for. xtensa never=0A=
defined it.=0A=
=0A=
Define it and place the sections explicitly. They cannot sit with the=0A=
other init sections: on xtensa .text is linked at 0xd0003000 while=0A=
.init.data has a VMA near zero, so code placed beside the data ends up=0A=
gigabytes away from .text and every windowed call out of it fails to=0A=
relocate. They belong directly after .init.text.=0A=
=0A=
Tested by linking a dc233c defconfig, which still links cleanly, and a=0A=
local xtensa randconfig with CONFIG_XIP_KERNEL=3Dy that fails the same=0A=
way, where the discarded-section errors go from 2 to 0. Boot not tested.=0A=
=0A=
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>=0A=
---=0A=
 arch/xtensa/kernel/vmlinux.lds.S | 21 +++++++++++++++++++++=0A=
 1 file changed, 21 insertions(+)=0A=
=0A=
diff --git a/arch/xtensa/kernel/vmlinux.lds.S b/arch/xtensa/kernel/vmlinux.=
lds.S=0A=
index f47e9bbbd..8f7edf61a 100644=0A=
--- a/arch/xtensa/kernel/vmlinux.lds.S=0A=
+++ b/arch/xtensa/kernel/vmlinux.lds.S=0A=
@@ -15,6 +15,7 @@=0A=
  */=0A=
 =0A=
 #define RO_EXCEPTION_TABLE_ALIGN	16=0A=
+#define RUNTIME_DISCARD_EXIT=0A=
 =0A=
 #include <asm-generic/vmlinux.lds.h>=0A=
 #include <asm/page.h>=0A=
@@ -140,6 +141,16 @@ SECTIONS=0A=
 =0A=
 #ifdef CONFIG_XIP_KERNEL=0A=
   INIT_TEXT_SECTION(PAGE_SIZE)=0A=
+=0A=
+  .exit.text :=0A=
+  {=0A=
+    EXIT_TEXT=0A=
+  }=0A=
+=0A=
+  .exit.data :=0A=
+  {=0A=
+    EXIT_DATA=0A=
+  }=0A=
 #else=0A=
   _sdata =3D .;=0A=
   RW_DATA(XCHAL_ICACHE_LINESIZE, PAGE_SIZE, THREAD_SIZE)=0A=
@@ -151,6 +162,16 @@ SECTIONS=0A=
   __init_begin =3D .;=0A=
   INIT_TEXT_SECTION(PAGE_SIZE)=0A=
 =0A=
+  .exit.text :=0A=
+  {=0A=
+    EXIT_TEXT=0A=
+  }=0A=
+=0A=
+  .exit.data :=0A=
+  {=0A=
+    EXIT_DATA=0A=
+  }=0A=
+=0A=
   .init.data :=0A=
   {=0A=
     INIT_DATA=0A=
-- =0A=
2.34.1=0A=
