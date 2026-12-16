Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462923;
	b=QM7Lee0tpHavGfjHFWeismn1pHIulNTiRE+uftQy/aPL2xPGY8GPxo2VcsLRqdtlobHK
	 PV5vUUES3NkE2/4oDdlDG7waJY67m0aCakH1y2AWfN6wFE0YtwozF88u8EXWYpbaDEnCo
	 wUftPNaTCjNfHQjPlUZvI8EIKY0/HIAu3h1aBtUWlyCL/97lxkeronLhTo9F9gi+oOFuQ
	 kqhuqqPl0zizA4YU1XaPCmNSgHp4HvZWjUWw0TLyaBTQuZXZimJLRf9MhoifXqBDjQEl3
	 sStKzcjCUZaxrn6rPndki/zt6qtpcygtKHCRObe/O4N1RVC2XvZVd1EWOSIFx+vDu6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462923;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=juaxrHqx4qYPIoIQShkTaBhTr6nCYipgTMPmn0Lh7oY=;
	b=1IUN7cTw5a1Istr2z8HpnjA6E9vlsEXBQWDvcGNpMuYdIloLCkahh9qgexW26NAQ2Qw7
	 tAJFt/y9PerdBxv0A2hWGI5kMq7IJtrzNJNVPPixUVd9HiqvRbK3dUQIg5JDpAaKDl9pP
	 H+qvQjl40vl/0S0DhUWZnSD6beOfj5X7xkpeJ6+yD7bUNgFB2aHkLk3Yyb8gQ0AWuNyTr
	 jX5EBT3K2muVqNRT80gYlFWIdZHHFZEF6/2INg5t9I2L+whEZX6zfzwXOS04sE5NGGtD9
	 lKNdWHLav0oX6niksMFJXzprAD1JcKaQy10hkuC6e42AgSkDtyvuVx99Xq2PY1qYfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=oOlASAy6;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB65F60A2601
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB65F60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=oOlASAy6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797462920; x=1797722120;
	bh=juaxrHqx4qYPIoIQShkTaBhTr6nCYipgTMPmn0Lh7oY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oOlASAy6BT5vxUdt1c81iQZ6f141l8PEkf3akY+qHlE4/uDm6WvEQ0uCiVPzOG4Kz
	 +z/Zt+rzXtmePbsz+v7eje4deZlUQlyQ3WlP8rUevrcmjOCcd2YMxIXqRtM86NmVXb
	 AGZDmwv+m+krKB7d6UkRmk4k+4EUptGgqqGGsQ0OozUk18zfvpuih2OAN7tPfv9r/j
	 xvFnlU38mg2Om3qcbCDiROy8UBdJEXC2LkJGreHs0AELpX6B5vtGFjA8LFnNB1/Wad
	 x3p5d+GaioqndI/TLvxUT3Ez5IHamq9bZcq1esfo89mysZ85bPDx/Km9sfRno40Oux
	 p/UQoNGk3coqA==
Date: Wed, 16 Dec 2026 23:15:15 +0000
To: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
From: Feng Ning <feng@innora.ai>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, Andy Shevchenko <andy.shevchenko@gmail.com>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 3/3] staging: media: atomisp: drop redundant out-of-memory messages
Message-ID: <20261216231438.58998-4-feng@innora.ai>
In-Reply-To: <20261216231438.58998-1-feng@innora.ai>
References: <20261216231438.58998-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 456337781de469ba89f883f6c6f1f085b9bb45e7
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>

On allocation failure the memory management core already emits a
detailed warning, so the driver's own IA_CSS_ERROR("out of memory")
lines add nothing but noise.

Remove them; the error handling itself is left unchanged.

Suggested-by: Andy Shevchenko <andy.shevchenko@gmail.com>
Signed-off-by: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Feng Ning <feng@innora.ai>
---
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css_param_dvs.c b/drivers=
/staging/media/atomisp/pci/sh_css_param_dvs.c
index ad2a9b84e232..c0102056d421 100644
--- a/drivers/staging/media/atomisp/pci/sh_css_param_dvs.c
+++ b/drivers/staging/media/atomisp/pci/sh_css_param_dvs.c
@@ -25,7 +25,6 @@ alloc_dvs_6axis_table(const struct ia_css_resolution *fra=
me_res,
=20
 =09dvs_config =3D kvmalloc_obj(struct ia_css_dvs_6axis_config);
 =09if (!dvs_config)=09{
-=09=09IA_CSS_ERROR("out of memory");
 =09=09err =3D -ENOMEM;
 =09} else {
 =09=09/*Initialize new struct with latest config settings*/
@@ -52,7 +51,6 @@ alloc_dvs_6axis_table(const struct ia_css_resolution *fra=
me_res,
 =09=09dvs_config->xcoords_y =3D kvmalloc(array3_size(width_y, height_y, si=
zeof(uint32_t)),
 =09=09=09=09=09=09 GFP_KERNEL);
 =09=09if (!dvs_config->xcoords_y) {
-=09=09=09IA_CSS_ERROR("out of memory");
 =09=09=09err =3D -ENOMEM;
 =09=09=09goto exit;
 =09=09}
@@ -60,7 +58,6 @@ alloc_dvs_6axis_table(const struct ia_css_resolution *fra=
me_res,
 =09=09dvs_config->ycoords_y =3D kvmalloc(array3_size(width_y, height_y, si=
zeof(uint32_t)),
 =09=09=09=09=09=09 GFP_KERNEL);
 =09=09if (!dvs_config->ycoords_y) {
-=09=09=09IA_CSS_ERROR("out of memory");
 =09=09=09err =3D -ENOMEM;
 =09=09=09goto exit;
 =09=09}
@@ -72,7 +69,6 @@ alloc_dvs_6axis_table(const struct ia_css_resolution *fra=
me_res,
 =09=09=09=09=09=09=09      sizeof(uint32_t)),
 =09=09=09=09=09=09  GFP_KERNEL);
 =09=09if (!dvs_config->xcoords_uv) {
-=09=09=09IA_CSS_ERROR("out of memory");
 =09=09=09err =3D -ENOMEM;
 =09=09=09goto exit;
 =09=09}
@@ -81,7 +77,6 @@ alloc_dvs_6axis_table(const struct ia_css_resolution *fra=
me_res,
 =09=09=09=09=09=09=09      sizeof(uint32_t)),
 =09=09=09=09=09=09  GFP_KERNEL);
 =09=09if (!dvs_config->ycoords_uv) {
-=09=09=09IA_CSS_ERROR("out of memory");
 =09=09=09err =3D -ENOMEM;
 =09=09}
 exit:
--=20
2.55.0


