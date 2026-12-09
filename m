Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829364;
	b=1mG/DPBqXG64jCXyZtuPh8IKATvtNPSWXy4Z0aIsTGrU0+FSHV526gD844brsE3h21hQ
	 opGxZai0QNicBfp3qs70+jNOtsXhciEqp5oqWJeSSAPOXVkrAl8VRVpKDAA/RE0+81d7R
	 x19LKxk1uRyWGh1Uo233ue4xLq9284EAAmD/yRv2zDiLGojLHaxeflJeyagtuux5bIaLt
	 f99be/OULm5EEY+IsMfY9SgxLdGa8EKvO9WPVkCbvs0gxgGFjY/0/p5hMnWbaFvnrh9ve
	 iAgDo5zl+wzcF9r3hnrOJJcwpz5VpIJZXAwvdcecfdhwXxQ2gXFex/uwsgf0oq2MWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829364;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Q5139LQS8nmTG7rt/VehRe6zjN2xFPj6ybNpzSTSWWk=;
	b=mrqNM6EAJKLPCYuAaE51P1/xhJ0Hdiuj60/NXlY4bA5LOTMv2yl+7P6tFnPegPDV+Tfs
	 isyNqA+yuSQf+IDVJiDU6PHmAGXGIqs5/b8UtGNpRVmCZuwcT8pYMXYPr83paqqsFRsy2
	 CagSfdQGS2/zIjhJMXTVarv2kOsTTjplWEqs/JyisCsgaBWKBWVKOnwjjlJzn+OzH8djP
	 sS2MjUUOCqmXbNeyt81cH9X48FSfacY4BlxAshuskmJPGRTU/YMALndFYVGF3uK0a8KRl
	 URrxJAmLqw4LoS6nw8NaEIhjTtysPt5IJLlbuEDFStokfzK5x2xDFNEOZwnzzKoZ2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P18tHKRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174F1606A32D;
	Wed,  9 Dec 2026 15:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P18tHKRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768581F00A04;
	Wed,  9 Dec 2026 15:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829363;
	bh=Q5139LQS8nmTG7rt/VehRe6zjN2xFPj6ybNpzSTSWWk=;
	h=Date:From:To:Cc:Subject;
	b=P18tHKRONDWqbjwEoaqV/M4rqQEfYuYppXrPsZ4eWKK4K6OoiBSc8r8f4OWKPo0jU
	 Ew589BjLdxhRYDgFfo2sjciWEhe9wPFOSPj6zQ7zC4KCVeCz2AWiyGyK2N7RypgLlp
	 1Mx8nyiAgUzWvD8YYQ7adYH7o7QolaVepBIMJUl+DUlinT8a5Mm0f7aTlhpKtXg6YS
	 Vn9eEE1P0s8xztrl//e3oterrDogC+OLqa/sgxGsAZNzZ/0Hxma23WrUgAEfUHxaSv
	 IK0JZRTb6UQlNx0UQn+Vkp/hdpR/OhZ2Q90/hoVVFgKfbBWKULeBBG4cYaRPyP4xad
	 apT6Gw5ZSaTCA==
Date: Wed, 9 Dec 2026 15:15:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Subject: linux-next: manual merge of the mfd tree with the origin tree
Message-ID: <axlwrwYcSde5LiHO@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="EnUN3cyZ7W3Y68oN"
Content-Disposition: inline


--EnUN3cyZ7W3Y68oN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the mfd tree got a conflict in:

  drivers/mfd/twl-core.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  446f409dd9077 ("mfd: twl-core: Embed the twl_client array in twl_private")

=66rom the mfd tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/mfd/twl-core.c
index 88296178f77e7,ce1e1f5566de8..0000000000000
--- a/drivers/mfd/twl-core.c
+++ b/drivers/mfd/twl-core.c
@@@ -153,13 -153,15 +153,15 @@@ struct twl_mapping=20
  	unsigned char base;	/* base address */
  };
 =20
+ #define TWL_MAX_SLAVES	4
+=20
  struct twl_private {
  	bool ready; /* The core driver is ready to be used */
  	u32 twl_idcode; /* TWL IDCODE Register value */
  	unsigned int twl_id;
 =20
  	struct twl_mapping *twl_map;
- 	struct twl_client *twl_modules;
+ 	struct twl_client twl_modules[TWL_MAX_SLAVES];
  };
 =20
  static struct twl_private *twl_priv;
@@@ -672,10 -674,31 +674,31 @@@ static void clocks_init(struct device *
  /*----------------------------------------------------------------------*/
 =20
 =20
+ static void twl6030_power_off(void)
+ {
+ 	int err;
+ 	u8 val;
+=20
+ 	err =3D twl_i2c_read_u8(TWL_MODULE_PM_MASTER, &val, TWL6030_PHOENIX_DEV_=
ON);
+ 	if (err)
+ 		return;
+=20
+ 	val |=3D TWL6030_APP_DEVOFF | TWL6030_CON_DEVOFF | TWL6030_MOD_DEVOFF;
+ 	twl_i2c_write_u8(TWL_MODULE_PM_MASTER, val, TWL6030_PHOENIX_DEV_ON);
+ }
+=20
  static void twl_remove(struct i2c_client *client)
  {
  	unsigned i, num_slaves;
 =20
+ 	of_platform_depopulate(&client->dev);
+=20
+ 	if (twl_class_is_6030())
+ 		mfd_remove_devices(&client->dev);
+=20
+ 	if (pm_power_off =3D=3D twl6030_power_off)
+ 		pm_power_off =3D NULL;
+=20
  	if (twl_class_is_4030())
  		twl4030_exit_irq();
  	else
@@@ -692,19 -715,6 +715,6 @@@
  	twl_priv->ready =3D false;
  }
 =20
- static void twl6030_power_off(void)
- {
- 	int err;
- 	u8 val;
-=20
- 	err =3D twl_i2c_read_u8(TWL_MODULE_PM_MASTER, &val, TWL6030_PHOENIX_DEV_=
ON);
- 	if (err)
- 		return;
-=20
- 	val |=3D TWL6030_APP_DEVOFF | TWL6030_CON_DEVOFF | TWL6030_MOD_DEVOFF;
- 	twl_i2c_write_u8(TWL_MODULE_PM_MASTER, val, TWL6030_PHOENIX_DEV_ON);
- }
-=20
 =20
  static struct of_dev_auxdata twl_auxdata_lookup[] =3D {
  	OF_DEV_AUXDATA("ti,twl4030-gpio", 0, "twl4030-gpio", NULL),
@@@ -724,6 -734,11 +734,11 @@@ static void twl_unregister_device(void=20
  	platform_device_unregister(data);
  }
 =20
+ static void twl_reset_priv(void *data)
+ {
+ 	twl_priv =3D NULL;
+ }
+=20
  /* NOTE: This driver only handles a single twl4030/tps659x0 chip */
  static int
  twl_probe(struct i2c_client *client)
@@@ -770,12 -785,17 +785,16 @@@
  		goto out;
  	}
 =20
 -	twl_priv =3D devm_kzalloc(&client->dev, sizeof(struct twl_private),
 -				GFP_KERNEL);
 +	twl_priv =3D devm_kzalloc_obj(&client->dev, struct twl_private);
  	if (!twl_priv) {
  		status =3D -ENOMEM;
  		goto out;
  	}
 =20
+ 	status =3D devm_add_action_or_reset(&client->dev, twl_reset_priv, NULL);
+ 	if (status)
+ 		goto out;
+=20
  	if ((id->driver_data) & TWL6030_CLASS) {
  		twl_priv->twl_id =3D TWL6030_CLASS_ID;
  		twl_priv->twl_map =3D &twl6030_map[0];
@@@ -787,12 -807,6 +806,6 @@@
  	}
 =20
  	num_slaves =3D twl_get_num_slaves();
- 	twl_priv->twl_modules =3D devm_kzalloc_objs(&client->dev,
- 						  struct twl_client, num_slaves);
- 	if (!twl_priv->twl_modules) {
- 		status =3D -ENOMEM;
- 		goto out;
- 	}
 =20
  	for (i =3D 0; i < num_slaves; i++) {
  		struct twl_client *twl =3D &twl_priv->twl_modules[i];
@@@ -884,10 -898,10 +897,10 @@@
  			num_cells =3D ARRAY_SIZE(twl6030_cells);
  		}
 =20
- 		status =3D devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_NONE,
- 					      cells, num_cells, NULL, 0, NULL);
+ 		status =3D mfd_add_devices(&client->dev, PLATFORM_DEVID_NONE,
+ 					 cells, num_cells, NULL, 0, NULL);
  		if (status < 0)
- 			goto out;
+ 			goto fail;
 =20
  		if (of_device_is_system_power_controller(node)) {
  			if (!pm_power_off)
@@@ -930,17 -944,17 +943,17 @@@ static int twl_resume(struct device *de
  static DEFINE_SIMPLE_DEV_PM_OPS(twl_dev_pm_ops, twl_suspend, twl_resume);
 =20
  static const struct i2c_device_id twl_ids[] =3D {
- 	{ "twl4030", TWL4030_VAUX2 },	/* "Triton 2" */
- 	{ "twl5030", 0 },		/* T2 updated */
- 	{ "twl5031", TWL5031 },		/* TWL5030 updated */
- 	{ "tps65950", 0 },		/* catalog version of twl5030 */
- 	{ "tps65930", TPS_SUBSET },	/* fewer LDOs and DACs; no charger */
- 	{ "tps65920", TPS_SUBSET },	/* fewer LDOs; no codec or charger */
- 	{ "tps65921", TPS_SUBSET },	/* fewer LDOs; no codec, no LED
- 					   and vibrator. Charger in USB module*/
- 	{ "twl6030", TWL6030_CLASS },	/* "Phoenix power chip" */
- 	{ "twl6032", TWL6030_CLASS | TWL6032_SUBCLASS }, /* "Phoenix lite" */
- 	{ /* end of list */ },
+ 	{ .name =3D "twl4030", .driver_data =3D TWL4030_VAUX2 },	/* "Triton 2" */
+ 	{ .name =3D "twl5030", .driver_data =3D 0 },		/* T2 updated */
+ 	{ .name =3D "twl5031", .driver_data =3D TWL5031 },		/* TWL5030 updated */
+ 	{ .name =3D "tps65950", .driver_data =3D 0 },		/* catalog version of twl=
5030 */
+ 	{ .name =3D "tps65930", .driver_data =3D TPS_SUBSET },	/* fewer LDOs and=
 DACs; no charger */
+ 	{ .name =3D "tps65920", .driver_data =3D TPS_SUBSET },	/* fewer LDOs; no=
 codec or charger */
+ 	{ .name =3D "tps65921", .driver_data =3D TPS_SUBSET },	/* fewer LDOs; no=
 codec, no LED
+ 						   and vibrator. Charger in USB module*/
+ 	{ .name =3D "twl6030", .driver_data =3D TWL6030_CLASS },	/* "Phoenix pow=
er chip" */
+ 	{ .name =3D "twl6032", .driver_data =3D TWL6030_CLASS | TWL6032_SUBCLASS=
 }, /* "Phoenix lite" */
+ 	{ /* end of list */ }
  };
 =20
  /* One Client Driver , 4 Clients */

--EnUN3cyZ7W3Y68oN
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZcK8ACgkQJNaLcl1U
h9Ab6AgAhJGfiza0FT6WDdpWZQLI5mriuJ7+FbpGnPidNT4UkR4I5isXnG19fNWG
fNA1PmQVO60j3bMGJqi5IsPGU4cXeiOEBIvJ2xJsl+mpk+jYiwls1XgWOHUF9O3t
TjGjYDCIILDTF4Kwv56wroci3jnPdh+cAsSZ2mRf28g36NECZrb/WwmN7uQiyt9e
8w9QdDBGJ73kPiMhP74WAmcPy65RUYij2wzh6zhh9V3TajD3aV9gS4zLLkjT1KN4
sZHCg/axxnwzLO9GjfBdeGALeuFkahS6pXDy4Rx4689I41QJakWRGRjK5OVouXhS
4TVK/LTi+d4zOTZg13LM650ncqcPrQ==
=dhgO
-----END PGP SIGNATURE-----

--EnUN3cyZ7W3Y68oN--
