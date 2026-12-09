Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829344;
	b=axIOOfFO9FtpXKOAsBNwpaP12LICDUbo4hSOK3QuUN3AyZp3O/JUyViRJHIrI7E4I/Jd
	 bjbipxIeIN7mchppBikj2QLRqV3H7SVTdG0jsRBnXgo8ofSMNkIHsKstcb3wu7kbU7tNI
	 ya5s02NY/jZmBkarN98v2eszsBV4wetoD92qebNo7ncz/7g6qlo6N7DFLO+gJJaVJlQw6
	 V4LeM24v5YGJmERVzNTq3t581ckZOd4iljBgZZ0VJTuEGlfkWw5sUhfGSdJponE1fwWay
	 oE8ZDiMCLKkhItw0njZep5wjXlX3Eg2zhJor6yGuTR6RLQWV9VqEw8/D/Oy2LGSzHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KDTz/Yrj5xenon9f7PQoumivBaGcn7SQ0Cra6AKkEos=;
	b=L7yCwkzFw2SQ8d63quqwtldiRP94uUc55jlicyxzPFf5RXwwNa47ikeueDTOhVx7jX8c
	 G/lT6rh7+eIiVlhUgIqGkBn/TjduUHzQZFQ0aRYHrsnJjEIrdDEoWW/u5CSTgNA5Q4bp8
	 o6psw7g1vXH8VVeQ43/4qavUYwo1vBSoFfYpVn5z5OET/7lsj1TSOU2rwEgHMLfY7HkxH
	 nfQHDtMcSVFRpcVhMkec17mLl9Xs53okavajCM0uPK+/ARMUlCzxunbaZa2gJxW+8fcvC
	 7TkbRCEb7Q1HXU2akMa6UywxNk8YG1iYkAPH5I3+7anyzaWuHmmE3GtC5kNIRM5f73Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3KRXHs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC95606A32D;
	Wed,  9 Dec 2026 15:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3KRXHs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F391F00936;
	Wed,  9 Dec 2026 15:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829343;
	bh=KDTz/Yrj5xenon9f7PQoumivBaGcn7SQ0Cra6AKkEos=;
	h=Date:From:To:Cc:Subject;
	b=M3KRXHs+kAmmt/ii5x5uJgpTgsNf2nDolITDkijo5SCS8QWQ2S5KSpMWCt24WKJRE
	 VEEtOpKoj67iT8wm2h3j3RG4snQ1Y2DPNbDojxR7XvbZ+S1fHs6u/9+g7zDBAgBeI9
	 dpYTAgTYafB58lxDmpjYEVeEgph3+378087aa7MA7GWneyf91pT5y6yjRPPVf/KBUl
	 m+YV1x8Gf9oBd09mGhoXZPkpe9zCsiZNKe0xSlYA0JhXTXRPkDXvygrWrmGnUXS7lp
	 5LGXHKBhW/YJj6HYTGQ7kgv70WNvpeun1CYJpb4HgEiAqcL3vtubXc+S+YhiT5W6kP
	 ojO1J3n7DTvnw==
Date: Wed, 9 Dec 2026 15:15:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the mfd tree with the origin tree
Message-ID: <axlwm5WJ47ZPNQiy@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NlsEBAQHKkyepxGJ"
Content-Disposition: inline


--NlsEBAQHKkyepxGJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the mfd tree got a conflict in:

  drivers/mfd/rz-mtu3.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  a88a65e357333 ("mfd: rz-mtu3: Do not use struct rz_mtu3_channel::dev")

=66rom the mfd tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/mfd/rz-mtu3.c
index 7e1313a57abc0,fac53ba9c917c..0000000000000
--- a/drivers/mfd/rz-mtu3.c
+++ b/drivers/mfd/rz-mtu3.c
@@@ -13,6 -13,7 +13,7 @@@
  #include <linux/mfd/rz-mtu3.h>
  #include <linux/module.h>
  #include <linux/platform_device.h>
+ #include <linux/pm_runtime.h>
  #include <linux/reset.h>
  #include <linux/spinlock.h>
 =20
@@@ -62,8 -63,7 +63,7 @@@ static bool rz_mtu3_is_16bit_shared_reg
 =20
  u16 rz_mtu3_shared_reg_read(struct rz_mtu3_channel *ch, u16 offset)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
 =20
  	if (rz_mtu3_is_16bit_shared_reg(offset))
  		return readw(priv->mmio + offset);
@@@ -74,8 -74,7 +74,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_shared_reg_re
 =20
  u8 rz_mtu3_8bit_ch_read(struct rz_mtu3_channel *ch, u16 offset)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	ch_offs =3D rz_mtu3_8bit_ch_reg_offs[ch->channel_number][offset];
@@@ -86,8 -85,7 +85,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_8bit_ch_read)
 =20
  u16 rz_mtu3_16bit_ch_read(struct rz_mtu3_channel *ch, u16 offset)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	/* MTU8 doesn't have 16-bit registers */
@@@ -102,8 -100,7 +100,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_16bit_ch_read
 =20
  u32 rz_mtu3_32bit_ch_read(struct rz_mtu3_channel *ch, u16 offset)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	if (ch->channel_number !=3D RZ_MTU3_CHAN_1 && ch->channel_number !=3D RZ=
_MTU3_CHAN_8)
@@@ -117,8 -114,7 +114,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_32bit_ch_read
 =20
  void rz_mtu3_8bit_ch_write(struct rz_mtu3_channel *ch, u16 offset, u8 val)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	ch_offs =3D rz_mtu3_8bit_ch_reg_offs[ch->channel_number][offset];
@@@ -128,8 -124,7 +124,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_8bit_ch_write
 =20
  void rz_mtu3_16bit_ch_write(struct rz_mtu3_channel *ch, u16 offset, u16 v=
al)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	/* MTU8 doesn't have 16-bit registers */
@@@ -143,8 -138,7 +138,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_16bit_ch_writ
 =20
  void rz_mtu3_32bit_ch_write(struct rz_mtu3_channel *ch, u16 offset, u32 v=
al)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	u16 ch_offs;
 =20
  	if (ch->channel_number !=3D RZ_MTU3_CHAN_1 && ch->channel_number !=3D RZ=
_MTU3_CHAN_8)
@@@ -157,8 -151,7 +151,7 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_32bit_ch_writ
 =20
  void rz_mtu3_shared_reg_write(struct rz_mtu3_channel *ch, u16 offset, u16=
 value)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
 =20
  	if (rz_mtu3_is_16bit_shared_reg(offset))
  		writew(value, priv->mmio + offset);
@@@ -170,14 -163,13 +163,13 @@@ EXPORT_SYMBOL_GPL(rz_mtu3_shared_reg_wr
  void rz_mtu3_shared_reg_update_bit(struct rz_mtu3_channel *ch, u16 offset,
  				   u16 pos, u8 val)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
- 	unsigned long tmdr, flags;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
+ 	unsigned long reg_val, flags;
 =20
  	spin_lock_irqsave(&priv->lock, flags);
- 	tmdr =3D rz_mtu3_shared_reg_read(ch, offset);
- 	__assign_bit(pos, &tmdr, !!val);
- 	rz_mtu3_shared_reg_write(ch, offset, tmdr);
+ 	reg_val =3D rz_mtu3_shared_reg_read(ch, offset);
+ 	__assign_bit(pos, &reg_val, !!val);
+ 	rz_mtu3_shared_reg_write(ch, offset, reg_val);
  	spin_unlock_irqrestore(&priv->lock, flags);
  }
  EXPORT_SYMBOL_GPL(rz_mtu3_shared_reg_update_bit);
@@@ -196,7 -188,7 +188,7 @@@ static u16 rz_mtu3_get_tstr_offset(stru
  		offset =3D RZ_MTU3_TSTRA;
  		break;
  	case RZ_MTU3_CHAN_5:
- 		offset =3D RZ_MTU3_TSTR;
+ 		offset =3D rz_mtu3_8bit_ch_reg_offs[RZ_MTU3_CHAN_5][RZ_MTU3_TSTR];
  		break;
  	case RZ_MTU3_CHAN_6:
  	case RZ_MTU3_CHAN_7:
@@@ -244,29 -236,13 +236,13 @@@ static u8 rz_mtu3_get_tstr_bit_pos(stru
 =20
  static void rz_mtu3_start_stop_ch(struct rz_mtu3_channel *ch, bool start)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
- 	unsigned long flags, tstr;
- 	u16 offset;
- 	u8 bitpos;
-=20
- 	offset =3D rz_mtu3_get_tstr_offset(ch);
- 	bitpos =3D rz_mtu3_get_tstr_bit_pos(ch);
-=20
- 	/* start stop register shared by multiple timer channels */
- 	spin_lock_irqsave(&priv->lock, flags);
-=20
- 	tstr =3D rz_mtu3_shared_reg_read(ch, offset);
- 	__assign_bit(bitpos, &tstr, start);
- 	rz_mtu3_shared_reg_write(ch, offset, tstr);
-=20
- 	spin_unlock_irqrestore(&priv->lock, flags);
+ 	rz_mtu3_shared_reg_update_bit(ch, rz_mtu3_get_tstr_offset(ch),
+ 				      rz_mtu3_get_tstr_bit_pos(ch), start);
  }
 =20
  bool rz_mtu3_is_enabled(struct rz_mtu3_channel *ch)
  {
- 	struct rz_mtu3 *mtu =3D dev_get_drvdata(ch->dev->parent);
- 	struct rz_mtu3_priv *priv =3D mtu->priv_data;
+ 	struct rz_mtu3_priv *priv =3D ch->priv;
  	unsigned long flags, tstr;
  	u16 offset;
  	u8 bitpos;
@@@ -315,17 -291,16 +291,16 @@@ static int rz_mtu3_probe(struct platfor
  	struct rz_mtu3 *ddata;
  	struct reset_control *rstc;
  	unsigned int i;
+ 	int ret;
 =20
 -	ddata =3D devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
 +	ddata =3D devm_kzalloc_obj(dev, *ddata);
  	if (!ddata)
  		return -ENOMEM;
 =20
- 	ddata->priv_data =3D devm_kzalloc_obj(dev, *priv);
- 	if (!ddata->priv_data)
+ 	priv =3D devm_kzalloc_obj(dev, *priv);
+ 	if (!priv)
  		return -ENOMEM;
 =20
- 	priv =3D ddata->priv_data;
-=20
  	priv->mmio =3D devm_platform_ioremap_resource(pdev, 0);
  	if (IS_ERR(priv->mmio))
  		return PTR_ERR(priv->mmio);
@@@ -344,15 -319,20 +319,20 @@@
  	for (i =3D 0; i < RZ_MTU_NUM_CHANNELS; i++) {
  		ddata->channels[i].channel_number =3D i;
  		ddata->channels[i].is_busy =3D false;
+ 		ddata->channels[i].priv =3D priv;
  		mutex_init(&ddata->channels[i].lock);
  	}
 =20
+ 	ret =3D devm_pm_runtime_enable(dev);
+ 	if (ret)
+ 		return ret;
+=20
  	return devm_mfd_add_devices(dev, 0, rz_mtu3_devs,
  				    ARRAY_SIZE(rz_mtu3_devs), NULL, 0, NULL);
  }
 =20
  static const struct of_device_id rz_mtu3_of_match[] =3D {
- 	{ .compatible =3D "renesas,rz-mtu3", },
+ 	{ .compatible =3D "renesas,rz-mtu3" },
  	{ /* sentinel */ }
  };
  MODULE_DEVICE_TABLE(of, rz_mtu3_of_match);

--NlsEBAQHKkyepxGJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZcJsACgkQJNaLcl1U
h9BA0ggAhsIkFSN5cAx+/UYQulZc3/Z3a95/33kiYrwIBNUOnipk8UPd6HQquSyN
rCbEE7JdoWbx1CMyvQofHty36CBxIFtoQmatulRE0i+I/HefSdWF09IdsqhT8xz0
nX8tKWH4f0QovaAupZJ6uWbPD9PY3g4GhtrYUGICqojq0Omg/tlFI0SZEOAn4Db9
tYm0D59tFvhSS0rbgK3yCbw5YCyXrRSkwglbgXwgmGk+DYIf3iB+ZlikPPirbnU3
WUyU4o85WbJjb90U2ZMTIS3n16s0d2q9U2WZ1YUC+hHK+W7FmQutD36g5Qc2Sw2Z
vkCpiF1CE+HOhFs0azVUuJDzkAQaCw==
=iacZ
-----END PGP SIGNATURE-----

--NlsEBAQHKkyepxGJ--
