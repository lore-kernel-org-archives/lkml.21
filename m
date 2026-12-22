Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974449;
	b=uhD0lCGLrLQYyBZSCkuaRIlQdV6Q1GdaKsqbvLnTrzIhJfyxqAjnb2Bs/zTtc8FMIivF
	 bejkhMWxVvUTmeT3yM/19ip3szHOkNXXTyYO9Ms270Bg4uNT3D3UrmU/VoJCeMwiX9b0n
	 iKx6DuKTZ/Mm5E6oy0d5R2fL55vILwTzW57pQkLNYOlckYaors0ULTrE3/xSOsjsshCtb
	 e++u7JhqPcOqynt4GG563gA1yNuGYx3kNNiadM7ngc1kYvJoxVsSngOKHB5AL2wnqOpX3
	 F8oBb7xNorWhlaapQ9NYFjO+BLl2K+xxT5fJh/Va2GrgUreqzaa6uRL8bPqLFyh/OLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974449;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=pH+fAHg3JRzcR+cCZcH5RsHNuFWzLer/jg3tl4ixB/s=;
	b=shMKENMU41+3P4Rernvx4CWdY0iYnXMPbh6kKJNZQYCX3+IGJT0WTDXGUu1KVxlu2kHG
	 O8yde3y4yYaEQ0t4kE6D1YnT0tr5HKFtS9Psqho7KJDj6DxgfNuhoXEyHP5AR86PgIkx9
	 2Svbu1k7Duj3fmNgTSfrVNNuR+KjcYCexzh3CvqX5n0oyWU0PavPy5c8BFDmgoDEyBTEk
	 JotVPvUT04aivvcmvu103K5y3lNqqDPq8Kfbnp5LccePsHtDtr8aG+n9rq6oE51wwh5SP
	 wSB80T7hbEw8KeCqRufkUzvTL0p1ZV//26WC5HgwBIcDZ3zpJ/o3erNOpJ/3jNxgguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=PQzAYlpj;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=myDazRKm;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F52606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F52606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=PQzAYlpj;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=myDazRKm
DKIM-Signature: a=rsa-sha256; b=PQzAYlpjprQ5hufunwWRyrf0TMu83IkaMn/FCYGKdn3NHWvTCPhALgDQPt6mgwEi7FSf77FLfqlIhiRgz48Gpt3Jb5VGFpykYX4QfqX3fSUAL5hOpycduC3FcMXFWfjkCEpjxOyxnyCzOXljJ709snTVwEnvk8lZWuUjpdfelSWTViZtwxkdmQEkHqvit8eOLzBOA0x68g7xY9y21DxDWRcI5nokj/d7M3QrLDCFEoXuZqDeM/oAwIhps4AzCRE4bZ3GP7GdY+NASqyNASdMevMEl+VGfs8gVwGj1DOABTtO6nx4kOIuOApMZgMXiqTreM+GjxZgA1GNkA3BxlPHzA==; s=purelymail3; d=kmn.io; v=1; bh=o4dVUpIp4IKRpKJzbWxGDLpQedsmOra/hzjamSgfd0I=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=myDazRKm0Zbm6kuxy5sEShMZsjher4Vq7GozjUnDgVzi2eeo0TuQ/7XXVBsNaMLO4MzXAs6aHhcOxlQIV+QPLT+5y+Mup5BoVp8dSk1Zs3cwXkq7f9TotHCtiYNC9QqEb5ogUAAbRjr2pA89gVDX+G/WWmuJc1SFtrl5n9qmpu2eR5kzOLCEGJPLGZZLimHMA4UA+ELVWwHWL4o5yyRU7HVcu1sDOhBogzmjG+TyFX2KaREIrLHvZSsraP8uYYp0gC03gyTGI2tsQmsVTXxuhnfIr0g69sRyy9SpXm5bNB+cdG67rZlQKtdQz47SRhzTBddgI82trxn8wmqNMno/Kg==; s=purelymail3; d=purelymail.com; v=1; bh=o4dVUpIp4IKRpKJzbWxGDLpQedsmOra/hzjamSgfd0I=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:39 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	Dan Carpenter <error27@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] drm/gma500: destroy the Poulsbo LVDS backlight I2C bus on unload
Date: Wed, 23 Dec 2026 06:20:18 +0900
Message-ID: <20261222212018.3011767-7-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

psb_intel_lvds_init() registers the "LVDSBLC_B" I2C adapter for the
backlight, but only its error path deletes it. After the module is
unloaded the adapter stays registered, with its owner and its bit-banging
callbacks in freed module memory. Just opening it through i2c-dev already
uses the freed module. After two load and unload cycles a Dell Inspiron
Mini 12 still lists both of them:

  i2c-16  intel drm LVDSBLC_B
  i2c-17  intel drm LVDSBLC_B

Delete the adapter when the LVDS connector is destroyed, as
cdv_intel_lvds_destroy() already does on Cedarview. Oak Trail shares
this callback; it has no backlight I2C bus, so dev_priv->lvds_i2c_bus
is NULL there. Clear the pointer once the bus is freed, also on the init
error path, so that it never points at a freed bus.

Fixes: 89c78134cc54 ("gma500: Add Poulsbo support")
Cc: stable@vger.kernel.org # v5.16+
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/psb_intel_lvds.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/gma500/psb_intel_lvds.c b/drivers/gpu/drm/gma5=
00/psb_intel_lvds.c
index cd882786d946..5822aabcce8d 100644
--- a/drivers/gpu/drm/gma500/psb_intel_lvds.c
+++ b/drivers/gpu/drm/gma500/psb_intel_lvds.c
@@ -517,9 +517,13 @@ static int psb_intel_lvds_get_modes(struct drm_connect=
or *connector)
=20
 void psb_intel_lvds_destroy(struct drm_connector *connector)
 {
+=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(connector->dev)=
;
 =09struct gma_connector *gma_connector =3D to_gma_connector(connector);
 =09struct gma_i2c_chan *ddc_bus =3D to_gma_i2c_chan(connector->ddc);
=20
+=09/* Oak Trail shares this callback and has no backlight I2C bus */
+=09gma_i2c_destroy(dev_priv->lvds_i2c_bus);
+=09dev_priv->lvds_i2c_bus =3D NULL;
 =09gma_i2c_destroy(ddc_bus);
 =09drm_connector_cleanup(connector);
 =09kfree(gma_connector);
@@ -706,10 +710,7 @@ void psb_intel_lvds_init(struct drm_device *dev,
 =09=09=09=09      dev_priv->backlight_property,
 =09=09=09=09      BRIGHTNESS_MAX_LEVEL);
=20
-=09/*
-=09 * Set up I2C bus
-=09 * FIXME: distroy i2c_bus when exit
-=09 */
+=09/* Set up the backlight I2C bus, destroyed with the connector */
 =09lvds_priv->i2c_bus =3D gma_i2c_create(dev, GPIOB, "LVDSBLC_B");
 =09if (!lvds_priv->i2c_bus) {
 =09=09dev_printk(KERN_ERR,
@@ -794,6 +795,7 @@ void psb_intel_lvds_init(struct drm_device *dev,
=20
 err_unlock:
 =09mutex_unlock(&dev->mode_config.mutex);
+=09dev_priv->lvds_i2c_bus =3D NULL;
 =09gma_i2c_destroy(lvds_priv->i2c_bus);
 err_encoder_cleanup:
 =09drm_encoder_cleanup(encoder);
--=20
2.56.1

