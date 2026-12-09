Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825760;
	b=C8JB4XoSlD1oteWaKrQVDVOfTfXQ8xu2RxgaUJ6MgdyXGt8dPFxt7An99QJmVtBr6JMH
	 7CbHYkHJcX1lTwtpTQMDnv7OIb43rcMQdNfs5G48Xd0W4x/8ruM9M36gL2k2UFHqcmREH
	 eFisKXLTLlxyr46bXVnjiAvzNYnN9JwrDokB1Rns1pjJi1hSwVJJ5JVQ7Q9SbahOw5hjX
	 qOGi7T4IBJ5TFlGooFxcqoolGvzzcz2LAnGw4Kac2Ti1gVL9A+IliR4Cju42m9tvDH23Q
	 BnIB3Au/tIohoDBjmQyhfmnfRCJsynFjmGBsl1SBgtWgxNP0cCbPraT9T8eenvvnmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DoRPfT5jisBjg5y07OBELVqH1EyLTgicXWgiQnWrUSk=;
	b=jWmh6nL+29eRYfeSVb+A9oIfBbEsMxnig5okC7VD48MTBbogFCNcnjBITW3ekDVbVahc
	 kOX7Puosx6q2NkAJi5myjzALomyShq8TZNEAF/BJk9KYaaPPdD3xwGd+FBnBk9ck+xIgN
	 nB79Yf2ZA8etKAlkuF2CR9tN8BPMqLgiP2nS2Egbw+ahSRYj2QkTjQsW2Fya/g3fezqKL
	 yPd11hURRPExvJJwpkM9uszlTwn2XGqdtjCsr4b+mfTzAjPlL9MhMOqfqOYUFRYMX+XCy
	 HUAomX5zJd3tCUT0matm3YQucRi6Vc10KZjTwtdzcn6qtSBySe8VPp4/P1m2BDLCOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rg/4ooGJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A205E606A33C;
	Wed,  9 Dec 2026 14:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg/4ooGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509331F00A06;
	Wed,  9 Dec 2026 14:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825760;
	bh=DoRPfT5jisBjg5y07OBELVqH1EyLTgicXWgiQnWrUSk=;
	h=Date:From:To:Cc:Subject;
	b=Rg/4ooGJ6J60JOEdrY3mma+Rk0TTdre67pBwkkWbCviHI5tamWgMnHT9NLWKEmgVX
	 dr7wOc0eAoxafcckpfaSVHxkFA78KBzOYsAev6Rxzq/aoMoQdkwsjCJ36a7cLKBOFV
	 3poCy+HDiNgoZxDDnrVgg+XBSacJJoBV3tZOMKjhU8x1a4mF8TxWbvXYxhfLtkT6No
	 mM/UcsekfTcbR4E/f0G0IKM+TBR7h4AIRiJp5ROosNz8cFodQld/Ke0ly1e2mEmz3n
	 2ZAHj5KtPvMHJIKZkxm+VGan/Y6BRptVxoDaVGvWWfLuGe3CiDo9X7GfiIYT69c1H0
	 G3zsmTPylFXOw==
Date: Wed, 9 Dec 2026 14:15:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the mfd tree with the origin tree
Message-ID: <axlinH7RBd1bUBBw@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="zcEyyNPwQMSQZ6Hg"
Content-Disposition: inline


--zcEyyNPwQMSQZ6Hg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the mfd tree got a conflict in:

  drivers/mfd/loongson-se.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  5d491acdaf5e4 ("mfd: loongson-se: Zero-allocate driver data and initialis=
e engine completions in probe")

=66rom the mfd tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/mfd/loongson-se.c
index b87098010c175,25ffcab5605ef..0000000000000
--- a/drivers/mfd/loongson-se.c
+++ b/drivers/mfd/loongson-se.c
@@@ -26,7 -26,7 +26,7 @@@ struct loongson_se=20
  	struct completion cmd_completion;
 =20
  	void *dmam_base;
- 	int dmam_size;
+ 	u32 dmam_size;
 =20
  	struct mutex engine_init_lock;
  	struct loongson_se_engine engines[SE_ENGINE_MAX];
@@@ -37,13 -37,17 +37,17 @@@ struct loongson_se_controller_cmd=20
  	u32 info[7];
  };
 =20
- static int loongson_se_poll(struct loongson_se *se, u32 int_bit)
+ static int loongson_se_poll(struct loongson_se *se, u32 int_bit,
+ 			    struct completion *completion)
  {
  	u32 status;
  	int err;
 =20
  	spin_lock_irq(&se->dev_lock);
 =20
+ 	writel(int_bit, se->base + SE_S2LINT_CL);
+ 	reinit_completion(completion);
+=20
  	/* Notify the controller that the engine needs to be started */
  	writel(int_bit, se->base + SE_L2SINT_SET);
 =20
@@@ -66,11 -70,13 +70,13 @@@ static int loongson_se_send_controller_
  	for (i =3D 0; i < SE_SEND_CMD_REG_LEN; i++)
  		writel(send_cmd[i], se->base + SE_SEND_CMD_REG + i * 4);
 =20
- 	err =3D loongson_se_poll(se, SE_INT_CONTROLLER);
+ 	err =3D loongson_se_poll(se, SE_INT_CONTROLLER, &se->cmd_completion);
  	if (err)
  		return err;
 =20
- 	return wait_for_completion_interruptible(&se->cmd_completion);
+ 	wait_for_completion(&se->cmd_completion);
+=20
+ 	return 0;
  }
 =20
  int loongson_se_send_engine_cmd(struct loongson_se_engine *engine)
@@@ -80,24 -86,31 +86,31 @@@
  	 * where to obtain engine commands from. Now all we need to
  	 * do is notify the controller that the engine needs to be started.
  	 */
- 	int err =3D loongson_se_poll(engine->se, BIT(engine->id));
+ 	int err =3D loongson_se_poll(engine->se, BIT(engine->id),
+ 				   &engine->completion);
 =20
  	if (err)
  		return err;
 =20
- 	return wait_for_completion_interruptible(&engine->completion);
+ 	wait_for_completion(&engine->completion);
+=20
+ 	return 0;
  }
  EXPORT_SYMBOL_GPL(loongson_se_send_engine_cmd);
 =20
  struct loongson_se_engine *loongson_se_init_engine(struct device *dev, in=
t id)
  {
  	struct loongson_se *se =3D dev_get_drvdata(dev);
- 	struct loongson_se_engine *engine =3D &se->engines[id];
- 	struct loongson_se_controller_cmd cmd;
+ 	struct loongson_se_controller_cmd cmd =3D {};
+ 	struct loongson_se_engine *engine;
+=20
+ 	if (id <=3D 0 || id >=3D SE_ENGINE_MAX)
+ 		return NULL;
+=20
+ 	engine =3D &se->engines[id];
 =20
  	engine->se =3D se;
  	engine->id =3D id;
- 	init_completion(&engine->completion);
 =20
  	/* Divide DMA memory equally among all engines */
  	engine->buffer_size =3D se->dmam_size / SE_ENGINE_MAX;
@@@ -139,6 -152,10 +152,10 @@@ static irqreturn_t se_irq_handler(int i
  	spin_lock(&se->dev_lock);
 =20
  	int_status =3D readl(se->base + SE_S2LINT_STAT);
+ 	if (int_status =3D=3D 0) {
+ 		spin_unlock(&se->dev_lock);
+ 		return IRQ_NONE;
+ 	}
 =20
  	/* For controller */
  	if (int_status & SE_INT_CONTROLLER) {
@@@ -150,7 -167,8 +167,8 @@@
  	/* For engines */
  	while (int_status) {
  		id =3D __ffs(int_status);
- 		complete(&se->engines[id].completion);
+ 		if (id < SE_ENGINE_MAX)
+ 			complete(&se->engines[id].completion);
  		int_status &=3D ~BIT(id);
  		writel(BIT(id), se->base + SE_S2LINT_CL);
  	}
@@@ -160,22 -178,47 +178,47 @@@
  	return IRQ_HANDLED;
  }
 =20
- static int loongson_se_init(struct loongson_se *se, dma_addr_t addr, int =
size)
+ static void loongson_se_stop(void *data)
  {
- 	struct loongson_se_controller_cmd cmd;
+ 	struct loongson_se *se =3D data;
+ 	struct loongson_se_controller_cmd cmd =3D {};
+=20
+ 	mutex_lock(&se->engine_init_lock);
+=20
+ 	cmd.command_id =3D SE_CMD_STOP;
+ 	loongson_se_send_controller_cmd(se, &cmd);
+=20
+ 	spin_lock_irq(&se->dev_lock);
+ 	writel(0, se->base + SE_S2LINT_EN);
+ 	spin_unlock_irq(&se->dev_lock);
+=20
+ 	mutex_unlock(&se->engine_init_lock);
+ }
+=20
+ static int loongson_se_init(struct loongson_se *se, dma_addr_t addr, u32 =
size)
+ {
+ 	struct loongson_se_controller_cmd cmd =3D {};
  	int err;
 =20
  	cmd.command_id =3D SE_CMD_START;
  	err =3D loongson_se_send_controller_cmd(se, &cmd);
- 	if (err)
+ 	if (err) {
+ 		writel(0, se->base + SE_S2LINT_EN);
  		return err;
+ 	}
 =20
  	cmd.command_id =3D SE_CMD_SET_DMA;
  	cmd.info[0] =3D lower_32_bits(addr);
  	cmd.info[1] =3D upper_32_bits(addr);
  	cmd.info[2] =3D size;
 =20
- 	return loongson_se_send_controller_cmd(se, &cmd);
+ 	err =3D loongson_se_send_controller_cmd(se, &cmd);
+ 	if (err) {
+ 		loongson_se_stop(se);
+ 		return err;
+ 	}
+=20
+ 	return 0;
  }
 =20
  static const struct mfd_cell engines[] =3D {
@@@ -183,6 -226,13 +226,13 @@@
  	{ .name =3D "tpm_loongson" },
  };
 =20
+ static void loongson_se_shutdown(struct platform_device *pdev)
+ {
+ 	struct loongson_se *se =3D platform_get_drvdata(pdev);
+=20
+ 	loongson_se_stop(se);
+ }
+=20
  static int loongson_se_probe(struct platform_device *pdev)
  {
  	struct device *dev =3D &pdev->dev;
@@@ -190,19 -240,27 +240,27 @@@
  	int nr_irq, irq, err, i;
  	dma_addr_t paddr;
 =20
- 	se =3D devm_kmalloc_obj(dev, *se);
+ 	se =3D devm_kzalloc_obj(dev, *se);
  	if (!se)
  		return -ENOMEM;
 =20
  	dev_set_drvdata(dev, se);
  	init_completion(&se->cmd_completion);
+ 	for (i =3D 0; i < SE_ENGINE_MAX; i++)
+ 		init_completion(&se->engines[i].completion);
  	spin_lock_init(&se->dev_lock);
  	mutex_init(&se->engine_init_lock);
 =20
- 	dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
+ 	err =3D dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
+ 	if (err)
+ 		return err;
+=20
  	if (device_property_read_u32(dev, "dmam_size", &se->dmam_size))
  		return -ENODEV;
 =20
+ 	if ((se->dmam_size / SE_ENGINE_MAX) < (SE_ENGINE_MAX * 2 * SE_ENGINE_CMD=
_SIZE))
+ 		return -EINVAL;
+=20
  	se->dmam_base =3D dmam_alloc_coherent(dev, se->dmam_size, &paddr, GFP_KE=
RNEL);
  	if (!se->dmam_base)
  		return -ENOMEM;
@@@ -211,36 -269,48 +269,48 @@@
  	if (IS_ERR(se->base))
  		return PTR_ERR(se->base);
 =20
- 	writel(SE_INT_ALL, se->base + SE_S2LINT_EN);
-=20
  	nr_irq =3D platform_irq_count(pdev);
- 	if (nr_irq <=3D 0)
+ 	if (!nr_irq)
  		return -ENODEV;
+ 	if (nr_irq < 0)
+ 		return nr_irq;
+=20
+ 	writel(SE_INT_ALL, se->base + SE_S2LINT_CL);
 =20
  	for (i =3D 0; i < nr_irq; i++) {
  		irq =3D platform_get_irq(pdev, i);
- 		err =3D devm_request_irq(dev, irq, se_irq_handler, 0, "loongson-se", se=
);
+ 		if (irq < 0)
+ 			return irq;
+=20
+ 		err =3D devm_request_irq(dev, irq, se_irq_handler, IRQF_SHARED, "loongs=
on-se", se);
  		if (err)
- 			dev_err(dev, "failed to request IRQ: %d\n", irq);
+ 			return dev_err_probe(dev, err, "Failed to request IRQ: %d\n", irq);
  	}
 =20
+ 	writel(SE_INT_ALL, se->base + SE_S2LINT_EN);
+=20
  	err =3D loongson_se_init(se, paddr, se->dmam_size);
  	if (err)
  		return err;
 =20
- 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, engines,
+ 	err =3D devm_add_action_or_reset(dev, loongson_se_stop, se);
+ 	if (err)
+ 		return err;
+=20
+ 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, engines,
  				    ARRAY_SIZE(engines), NULL, 0, NULL);
  }
 =20
  static const struct acpi_device_id loongson_se_acpi_match[] =3D {
- 	{ "LOON0011", 0 },
+ 	{ .id =3D "LOON0011" },
  	{ }
  };
  MODULE_DEVICE_TABLE(acpi, loongson_se_acpi_match);
 =20
  static struct platform_driver loongson_se_driver =3D {
- 	.probe   =3D loongson_se_probe,
- 	.driver  =3D {
+ 	.probe    =3D loongson_se_probe,
+ 	.shutdown =3D loongson_se_shutdown,
+ 	.driver   =3D {
  		.name  =3D "loongson-se",
  		.acpi_match_table =3D loongson_se_acpi_match,
  	},

--zcEyyNPwQMSQZ6Hg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEyBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZYpsACgkQJNaLcl1U
h9CMZQf47sLqyF0iI3XQpV2yofDIrR6MdwezaN+gBXvzwDF9tkgp1JqJosdZ94DH
kPo/vaztWRSlWxr5Cb96QS2I6k5apjoMOHkJiBhu+dKaHaxYsWPAVPAxXy7K2z7K
tYs19gzw/jIP2DbXTxrkGfhXD+h8PPKwpqK+kI1WT4UCLjr3EyxjtvaOGMuAF5eG
5XNI9WXZRsEShsQjEWi4rDhOVtikjrRgM0tu26VMbBTLs+QaYxnExNToj8Sh81ep
pkZJW1jbup4R3JBedNalwy2NZ+aRfYNa9hjBWgONVGLWfOt6g2Y5vO7prNt7WPdi
UJE282oR+Hzfm34ogqGS9xH0U+B0
=umvm
-----END PGP SIGNATURE-----

--zcEyyNPwQMSQZ6Hg--
