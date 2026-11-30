Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056073;
	b=oTXS4Ad2mcQGeCHICLYtFdTW9p4KW0Y0/dysgOTTTFJGOw75POhOegOgYCRbboBO4hRG
	 C3+WNk6X+7/aFfwigjITE3OgpaiZNUkaXCwp7zgL+Zh4a8MyrFqrxAaUB6Wv91hYHuNJU
	 3nApZutUaMiG+kTQSilf/vosDEZpUNHTnB61Hu1e/M1LjwmVmioXOcFwOP0NscRSR5V8p
	 UGalw64iFh/kax/8r2RVGP8mPMNjLkq595YdDG6q7no+fZdGs+kz8VnslVsZk8pMOWhP8
	 +zDLnUouwfLqcYDUF8li5oE5Sgpl2WOAZ0EwWKP41y1jq27kc07W506s1uKVI6I85ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=dV1MYd5cbhcxhmdWa85QwosfNayF+WvkvxlbaHHPpTI=;
	b=k12TmN9vKiLUJNTsTEbPZ+KuYwJ3qZWrrxiIfSPgZnlq6iuTP1EifUkYC47zuLsVAIsF
	 PAD8WurS5sco3rCjdpZdq9HQwg2Ob9e6aBzCJKxQQij10olwPqWBfgIX46D7Hv5j+XGGv
	 jlAyvHibtd+4kEppLxRf9O6b4zgCu2g0skB5nRo68OmqPMlV14to8xv9V7gD5zEfQi82G
	 nb9wDO28VTOWXNJOF1Xw1q/7h9AUb9eHio7DNisdHj+JVWgMucpDlW6i2HQ1IhNbKn8yv
	 3LgUOYJpBU5iARoa2la7zjEBOfBowlucgwGsbh38iwuiNjx+8MYSgN7QtuGqGucSQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7sTV6qY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA54606A31C;
	Mon, 30 Nov 2026 16:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7sTV6qY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27EA1F000C1;
	Mon, 30 Nov 2026 16:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056072;
	bh=dV1MYd5cbhcxhmdWa85QwosfNayF+WvkvxlbaHHPpTI=;
	h=Date:From:To:Cc:Subject;
	b=L7sTV6qYkLq85XG+f2CxZpfIam1iF8Cy9DuckHMyHnC1/crkDiNkkbzmUjaqmbd9M
	 6AmHFcv++a4pmP+oHWTM18Ppgk+5IelPMbEvnydvNGhdRjyvqwzJBoxs53AkGF6B6y
	 HIko+WrrQNpxAcO2uTz3JnQRSjG386V/m8uCh0VqpgeYMOFHW+NweTo0Yl1k86meLU
	 fUCi+QvIUSmQGCIRya0wfwSj9KJD9DWx1BLihtbhOywpj+YTeelAdeyzZjD5hV0hTQ
	 ixgZbX5IDeJAI9VB5dDihm3x5nSZweKr5N0VX1duoZPOcS7B2wzTX79F2181pscFU+
	 ANNDR0hWxgF0Q==
Date: Mon, 30 Nov 2026 16:27:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Haitao Xu <haitao.xu@oss.qualcomm.com>, Kees Cook <kees@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: linux-next: manual merge of the drm-msm tree with the origin tree
Message-ID: <aw2kBCVvGOTYyREU@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Hdu/xd6cw5mudSDM"
Content-Disposition: inline


--Hdu/xd6cw5mudSDM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-msm tree got a conflict in:

  drivers/gpu/drm/msm/msm_drv.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commits:

  c2747e9fb6234 ("drm/msm/gem: Add some cleanup.h")
  3fd1cb78beef4 ("drm/msm: Consolidate msm_gpu_probe into msm_drv_probe")
  bc6a4bde38573 ("drm/msm: Hold runpm ref in set_sysprof()")

=66rom the drm-msm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/msm/msm_drv.c
index 3675df277f6a6,cd59daa02bf94..0000000000000
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@@ -5,6 -5,7 +5,7 @@@
   * Author: Rob Clark <robdclark@gmail.com>
   */
 =20
+ #include <linux/cleanup.h>
  #include <linux/dma-mapping.h>
  #include <linux/fault-inject.h>
  #include <linux/debugfs.h>
@@@ -115,11 -116,11 +116,11 @@@ static bool msm_separate_gpu_kms_auto(v
  	int gpus =3D msm_count_gpus();
  	int display_subsystems =3D msm_count_mdss() + msm_count_mdp4();
 =20
- 	if (gpus <=3D 0 || display_subsystems <=3D 0)
+ 	/* Single card if there is exactly one GPU and one display subsystem */
+ 	if (gpus =3D=3D 1 && display_subsystems =3D=3D 1)
  		return false;
 =20
- 	/* Single card if there is exactly one GPU and one display subsystem */
- 	return gpus > 1 || display_subsystems > 1;
+ 	return true;
  }
 =20
  bool msm_separate_gpu_kms_components(void)
@@@ -137,10 -138,19 +138,19 @@@
  	}
  }
 =20
- static int msm_drm_uninit(struct device *dev, const struct component_ops =
*gpu_ops)
+ static void msm_drm_priv_release(struct device *dev, void *res)
  {
- 	struct platform_device *pdev =3D to_platform_device(dev);
- 	struct msm_drm_private *priv =3D platform_get_drvdata(pdev);
+ 	/* The devres core frees the allocation after this callback. */
+ }
+=20
+ struct msm_drm_private *msm_drm_get_priv(struct device *dev)
+ {
+ 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
+ }
+=20
+ static int msm_drm_uninit(struct device *dev)
+ {
+ 	struct msm_drm_private *priv =3D msm_drm_get_priv(dev);
  	struct drm_device *ddev =3D priv->dev;
 =20
  	/*
@@@ -163,10 -173,15 +173,15 @@@
  	if (priv->kms)
  		msm_drm_kms_uninit(dev);
 =20
- 	if (gpu_ops)
- 		gpu_ops->unbind(dev, dev, NULL);
- 	else
- 		component_unbind_all(dev, ddev);
+ 	if (priv->gpu_pdev) {
+ 		struct device *gpu_dev =3D &priv->gpu_pdev->dev;
+=20
+ 		if (pm_runtime_enabled(gpu_dev))
+ 			WARN_ON_ONCE(adreno_system_suspend(gpu_dev));
+ 		msm_devfreq_cleanup(dev_to_gpu(gpu_dev));
+ 	}
+=20
+ 	component_unbind_all(dev, ddev);
 =20
  	ddev->dev_private =3D NULL;
  	drm_dev_put(ddev);
@@@ -174,10 -189,9 +189,9 @@@
  	return 0;
  }
 =20
- static int msm_drm_init(struct device *dev, const struct drm_driver *drv,
- 			const struct component_ops *gpu_ops)
+ static int msm_drm_init(struct device *dev, const struct drm_driver *drv)
  {
- 	struct msm_drm_private *priv =3D dev_get_drvdata(dev);
+ 	struct msm_drm_private *priv =3D msm_drm_get_priv(dev);
  	struct drm_device *ddev;
  	int ret;
 =20
@@@ -221,13 -235,14 +235,14 @@@
  	dma_set_max_seg_size(dev, UINT_MAX);
 =20
  	/* Bind all our sub-components: */
- 	if (gpu_ops)
- 		ret =3D gpu_ops->bind(dev, dev, NULL);
- 	else
- 		ret =3D component_bind_all(dev, ddev);
+ 	ret =3D component_bind_all(dev, ddev);
  	if (ret)
  		goto err_put_dev;
 =20
+ 	/* Devfreq callbacks require the GPU and GMU to be initialized. */
+ 	if (priv->gpu_pdev)
+ 		msm_devfreq_init(dev_to_gpu(&priv->gpu_pdev->dev));
+=20
  	ret =3D msm_gem_shrinker_init(ddev);
  	if (ret)
  		goto err_msm_uninit;
@@@ -254,7 -269,7 +269,7 @@@
  	return 0;
 =20
  err_msm_uninit:
- 	msm_drm_uninit(dev, gpu_ops);
+ 	msm_drm_uninit(dev);
 =20
  	return ret;
 =20
@@@ -362,7 -377,7 +377,7 @@@ static void msm_postclose(struct drm_de
  	 * It is not possible to set sysprof param to non-zero if gpu
  	 * is not initialized:
  	 */
- 	if (priv->gpu)
+ 	if (priv->gpu && ctx->sysprof)
  		msm_context_set_sysprof(ctx, priv->gpu, 0);
 =20
  	context_close(ctx);
@@@ -550,7 -565,6 +565,6 @@@ static int msm_ioctl_gem_info_set_metad
  {
  	struct msm_gem_object *msm_obj =3D to_msm_bo(obj);
  	void *new_metadata;
- 	void *buf;
  	int ret;
 =20
  	/* Impose a moderate upper bound on metadata size: */
@@@ -559,32 -573,25 +573,25 @@@
  	}
 =20
  	/* Use a temporary buf to keep copy_from_user() outside of gem obj lock:=
 */
- 	buf =3D memdup_user(metadata, metadata_size);
+ 	void *buf __free(kfree) =3D memdup_user(metadata, metadata_size);
  	if (IS_ERR(buf))
  		return PTR_ERR(buf);
 =20
- 	ret =3D msm_gem_lock_interruptible(obj);
- 	if (ret)
- 		goto out;
+ 	ACQUIRE(gem_lock_intr, lock)(obj);
+ 	if ((ret =3D ACQUIRE_ERR(gem_lock_intr, &lock)))
+ 		return ret;
 =20
  	new_metadata =3D
  		krealloc(msm_obj->metadata, metadata_size, GFP_KERNEL);
  	if (!new_metadata) {
- 		ret =3D -ENOMEM;
- 		goto unlock;
+ 		return -ENOMEM;
  	}
 =20
  	msm_obj->metadata =3D new_metadata;
  	msm_obj->metadata_size =3D metadata_size;
  	memcpy(msm_obj->metadata, buf, metadata_size);
 =20
- unlock:
- 	msm_gem_unlock(obj);
-=20
- out:
- 	kfree(buf);
-=20
- 	return ret;
+ 	return 0;
  }
 =20
  static int msm_ioctl_gem_info_get_metadata(struct drm_gem_object *obj,
@@@ -608,26 -615,20 +615,20 @@@
  		return 0;
  	}
 =20
- 	ret =3D msm_gem_lock_interruptible(obj);
- 	if (ret)
- 		return ret;
-=20
- 	/* Avoid copy_to_user() under gem obj lock: */
- 	len =3D msm_obj->metadata_size;
- 	buf =3D kmemdup(msm_obj->metadata, len, GFP_KERNEL);
-=20
- 	if (!buf) {
- 		msm_gem_unlock(obj);
- 		return -ENOMEM;
+ 	scoped_cond_guard (gem_lock_intr, return -EINTR, obj) {
+ 		/* Avoid copy_to_user() under gem obj lock by making a copy: */
+ 		len =3D msm_obj->metadata_size;
+ 		buf =3D kmemdup(msm_obj->metadata, len, GFP_KERNEL);
+ 		if (!buf)
+ 			return -ENOMEM;
  	}
 =20
- 	msm_gem_unlock(obj);
-=20
  	if (*metadata_size < len) {
  		ret =3D -ETOOSMALL;
  	} else if (copy_to_user(metadata, buf, len)) {
  		ret =3D -EFAULT;
  	} else {
+ 		ret =3D 0;
  		*metadata_size =3D len;
  	}
 =20
@@@ -1095,34 -1096,42 +1096,42 @@@ static const struct of_device_id msm_gp
  };
 =20
  static int add_gpu_components(struct device *dev,
+ 			      struct device_node *gpu_np,
  			      struct component_match **matchptr)
  {
- 	struct device_node *np;
+ 	struct device_node *np __free(device_node) =3D gpu_np ?
+ 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
 =20
- 	np =3D of_find_matching_node(NULL, msm_gpu_match);
- 	if (!np)
+ 	if (!np || !msm_gpu_node_present(np))
  		return 0;
 =20
- 	if (msm_gpu_node_present(np))
- 		drm_of_component_match_add(dev, matchptr, component_compare_of, np);
+ 	drm_of_component_match_add(dev, matchptr, component_compare_of, np);
 =20
- 	of_node_put(np);
+ 	struct device_node *gmu_np __free(device_node) =3D of_parse_phandle(np, =
"qcom,gmu", 0);
+ 	if (of_device_is_available(gmu_np))
+ 		drm_of_component_match_add(dev, matchptr, component_compare_of, gmu_np);
 =20
  	return 0;
  }
 =20
  static int msm_drm_bind(struct device *dev)
  {
- 	return msm_drm_init(dev,
- 			    msm_separate_gpu_kms_components() ?
- 				    &msm_kms_driver :
- 				    &msm_driver,
- 			    NULL);
+ 	struct msm_drm_private *priv =3D msm_drm_get_priv(dev);
+ 	const struct drm_driver *drv;
+=20
+ 	if (!priv->kms_init)
+ 		drv =3D &msm_gpu_driver;
+ 	else if (msm_separate_gpu_kms_components())
+ 		drv =3D &msm_kms_driver;
+ 	else
+ 		drv =3D &msm_driver;
+=20
+ 	return msm_drm_init(dev, drv);
  }
 =20
  static void msm_drm_unbind(struct device *dev)
  {
- 	msm_drm_uninit(dev, NULL);
+ 	msm_drm_uninit(dev);
  }
 =20
  const struct component_master_ops msm_drm_ops =3D {
@@@ -1131,6 -1140,7 +1140,7 @@@
  };
 =20
  int msm_drv_probe(struct device *master_dev,
+ 	struct device_node *gpu_np,
  	int (*kms_init)(struct drm_device *dev),
  	struct msm_kms *kms)
  {
@@@ -1138,13 -1148,14 +1148,14 @@@
  	struct component_match *match =3D NULL;
  	int ret;
 =20
- 	priv =3D devm_kzalloc_obj(master_dev, *priv);
+ 	priv =3D devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
  	if (!priv)
  		return -ENOMEM;
 =20
  	priv->kms =3D kms;
  	priv->kms_init =3D kms_init;
- 	dev_set_drvdata(master_dev, priv);
+ 	/* Register before component binding so priv survives unbind/rebind. */
+ 	devres_add(master_dev, priv);
 =20
  	/* Add mdp components if we have KMS. */
  	if (kms_init) {
@@@ -1153,8 -1164,8 +1164,8 @@@
  			return ret;
  	}
 =20
- 	if (!msm_separate_gpu_kms_components()) {
- 		ret =3D add_gpu_components(master_dev, &match);
+ 	if (!kms_init || !msm_separate_gpu_kms_components()) {
+ 		ret =3D add_gpu_components(master_dev, gpu_np, &match);
  		if (ret)
  			return ret;
  	}
@@@ -1173,32 -1184,14 +1184,14 @@@
  	return 0;
  }
 =20
- int msm_gpu_probe(struct platform_device *pdev,
- 		  const struct component_ops *ops)
+ int msm_gpu_probe(struct platform_device *pdev)
  {
- 	struct msm_drm_private *priv;
- 	int ret;
-=20
- 	priv =3D devm_kzalloc_obj(&pdev->dev, *priv);
- 	if (!priv)
- 		return -ENOMEM;
-=20
- 	platform_set_drvdata(pdev, priv);
-=20
- 	/* on all devices that I am aware of, iommu's which can map
- 	 * any address the cpu can see are used:
- 	 */
- 	ret =3D dma_set_mask_and_coherent(&pdev->dev, ~0);
- 	if (ret)
- 		return ret;
-=20
- 	return msm_drm_init(&pdev->dev, &msm_gpu_driver, ops);
+ 	return msm_drv_probe(&pdev->dev, pdev->dev.of_node, NULL, NULL);
  }
 =20
- void msm_gpu_remove(struct platform_device *pdev,
- 		    const struct component_ops *ops)
+ void msm_gpu_remove(struct platform_device *pdev)
  {
- 	msm_drm_uninit(&pdev->dev, ops);
+ 	component_master_del(&pdev->dev, &msm_drm_ops);
  }
 =20
  static int __init msm_drm_register(void)

--Hdu/xd6cw5mudSDM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNpAMACgkQJNaLcl1U
h9C+lQf+KGQ0L3HykFasuhM2SjshrUYDvIuI8mMgzhFSQsJ+OHhuSackOwbXhLq6
BI4mF2benyJKo6tHr97oqtXPltRtr6qIBKA1zJolu3AUrQc1F0zzcFv8Wjmc1/CJ
kh0WoAEeZU1098EMt0d2K09hrCKPjKjMl/a1GNzoieOGTlIPJefjxcCWi1d8pwKH
SQNUWTx+lzXxO/XKCIb2VqIQtwmZ9bUUgl5DS9MRGRWz1wd75cGjEl4vcF9fJ4Ge
ParW8oTHEN6CqKwtbdJZXWTWAGgbCYhHTpYOYjztc7pIlMEbXW8DeakmSRWWwxFL
pG+Ct60+z4ZXD6y2lcO0hEdXV5ocbw==
=Px3d
-----END PGP SIGNATURE-----

--Hdu/xd6cw5mudSDM--
