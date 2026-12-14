Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268306;
	b=KZvsH6Vv9YgKQaQSLq/wd0818AZCBITVXRgd/mWQ4uwkRpEHEc0Td5mYnleCYYfxcoWp
	 3/8N7N7mUTs13bdu6VWIzeRjsFtoq7raM/vZ+7D0FQq+E+SMIOTXuKD7PCnWGXIBOhs4u
	 O07677InBeDVTiK99In+gqO9pYuY88hRAIuZz1sbAuTiglET+VcxHDFb8NNGwfoK4AOjK
	 JdFk0bgz8FZTH3dfwJbftJVTHbuK6yLDymW8aJYUVH1VNy4S6E1avWzPb50NSn15vGH7c
	 MF97kXoMG4qUImS1+XMGAqKPIu98SFV7ShWyMy7Nl1yGDMhKkFhf7aMSmBfN0dxGpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268306;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=GQdSJiwK4OP6bzkFIpu88FrH5kv1iByK2MmyACfnFQg=;
	b=czbV83IjNOVTpgYw+3celmpAMySZ2qQySVude7lAptaeQuiArSAtqwf35o03d7c3I+Ej
	 0cS9GZjv3jTpqrJLzcwYc1Ht+45wweci6vwpEonb+zXum6EPktyuClr6QsDn7Y6QCoImh
	 AFEmOMUATVPX2nkcJNWmw7OV41qP1brUdLolXj/s0A/o2TDXtgn64iwiukU1K4CQQKXdY
	 xjBV3VNpYC2tXKifZTJAiJ4BcWsfuDB0lR931erKpGlIzwtKKDvGsuOqXSdl6iT8PytFt
	 nGFZ958QLaLB+j3DHzPZa4dZ19BOEANvPZlpMtxUvqTayWUtg6LPE/b8D6BlQoyRGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P0oj/rrJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC0F606A329;
	Mon, 14 Dec 2026 17:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0oj/rrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38FC1F00936;
	Mon, 14 Dec 2026 17:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268306;
	bh=GQdSJiwK4OP6bzkFIpu88FrH5kv1iByK2MmyACfnFQg=;
	h=Date:From:To:Cc:Subject;
	b=P0oj/rrJDACuxPcNFF+t5WhlOOIFkSwHt3PquMMZ36lChOFygUgfAM8Ce61+mwNFG
	 z4pvgVJ0EbVzH4q5KVYimfZHRiDart4lNzF6I+nr4w6XXtAk+aV7BOYxp/yTibFe3y
	 HzKtlwJ+7TV0NIWy90DeRV1Jopuavnh01A3ZSDE9acfsKLnEmekEkY4+7El/TbZiy6
	 n/HnE9AYBJ8XAUEoCYVC2jYiEF5rzn+jiHCEZRfsgiTDPT9Mkh58Nmsz6DZLSqtI1R
	 m8XPMRdc3zDmTFZVGrPg9FqjSW75sYquVkAQ7n2PB/w+Y1tvn0WeWpPjmGKmN+h3YE
	 3+tUbT5JOAHIQ==
Date: Mon, 14 Dec 2026 17:11:42 +0000
From: Mark Brown <broonie@kernel.org>
To: Srini Kandagatla <srini@kernel.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>, Greg KH <greg@kroah.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Subject: linux-next: manual merge of the fastrpc tree with the char-misc tree
Message-ID: <ayAjTo9i_vbdrKAG@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="x3VrOoYiHFVEuMJl"
Content-Disposition: inline


--x3VrOoYiHFVEuMJl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fastrpc tree got a conflict in:

  drivers/misc/fastrpc.c

between commits:

  5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into remoteproc IOMMU=
 domain")
  c3902eece111c ("misc: fastrpc: iterate CB nodes manually instead of of_pl=
atform_populate")

=66rom the char-misc tree and commit:

  81b3908cf7b9b ("misc: fastrpc: iterate CB nodes manually instead of of_pl=
atform_populate")

=66rom the fastrpc tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/misc/fastrpc.c
index 283521a70ecfa,1dcc8602a3809..0000000000000
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@@ -8,7 -8,6 +8,7 @@@
  #include <linux/dma-mapping.h>
  #include <linux/dma-resv.h>
  #include <linux/idr.h>
 +#include <linux/iommu.h>
  #include <linux/list.h>
  #include <linux/miscdevice.h>
  #include <linux/module.h>
@@@ -331,8 -330,6 +331,8 @@@ struct fastrpc_channel_ctx=20
  	/* Audio PD reserved remote heap region */
  	phys_addr_t remote_heap_addr;
  	u64 remote_heap_size;
 +	/* set when remoteproc has an IOMMU; use iommu_map instead of hyp_assign=
 */
 +	bool use_iommu_map;
  	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
  	struct fastrpc_device *secure_fdevice;
  	struct fastrpc_device *fdevice;
@@@ -417,8 -414,8 +417,8 @@@ static void fastrpc_free_map(struct kre
  				return;
  			}
  		}
 -		dma_buf_unmap_attachment_unlocked(map->attach, map->table,
 -						  DMA_BIDIRECTIONAL);
 +		dma_buf_unmap_sgt_unlocked(map->attach, map->table,
 +					   DMA_BIDIRECTIONAL);
  		dma_buf_detach(map->buf, map->attach);
  		dma_buf_put(map->buf);
  	}
@@@ -990,7 -987,7 +990,7 @@@ static int fastrpc_map_attach(struct fa
  		goto attach_err;
  	}
 =20
 -	table =3D dma_buf_map_attachment_unlocked(map->attach, DMA_BIDIRECTIONAL=
);
 +	table =3D dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
  	if (IS_ERR(table)) {
  		err =3D PTR_ERR(table);
  		goto map_err;
@@@ -2659,120 -2656,9 +2659,120 @@@ static const struct of_device_id fastrp
  	{},
  };
 =20
 +static struct device_node *fastrpc_get_rproc_node(struct device_node *nod=
e)
 +{
 +	struct device_node *parent, *rproc_node;
 +
 +	parent =3D of_get_parent(node);
 +	if (!parent)
 +		return NULL;
 +
 +	rproc_node =3D of_get_parent(parent);
 +	of_node_put(parent);
 +
 +	return rproc_node;
 +}
 +
 +static int fastrpc_remote_heap_map(struct device *rdev,
 +				   struct device_node *rproc_node,
 +				   phys_addr_t addr, u64 size)
 +{
 +	struct platform_device *rproc_pdev;
 +	struct iommu_domain *domain;
 +	int ret;
 +
 +	rproc_pdev =3D of_find_device_by_node(rproc_node);
 +	if (!rproc_pdev) {
 +		dev_err(rdev, "failed to find remoteproc platform device\n");
 +		return -ENODEV;
 +	}
 +
 +	domain =3D iommu_get_domain_for_dev(&rproc_pdev->dev);
 +	if (!domain) {
 +		put_device(&rproc_pdev->dev);
 +		dev_err(rdev, "no IOMMU domain for remoteproc\n");
 +		return -ENODEV;
 +	}
 +
 +	ret =3D iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GF=
P_KERNEL);
 +	if (ret)
 +		dev_err(rdev, "failed to map remote heap phys=3D0x%llx size=3D0x%llx er=
r=3D%d\n",
 +			(u64)addr, size, ret);
 +
 +	put_device(&rproc_pdev->dev);
 +	return ret;
 +}
 +
 +static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 +				      phys_addr_t addr, u64 size)
 +{
 +	struct device_node *rproc_node;
 +	struct platform_device *rproc_pdev;
 +	struct iommu_domain *domain;
 +	size_t unmapped;
 +
 +	rproc_node =3D fastrpc_get_rproc_node(rpdev->dev.of_node);
 +	if (!rproc_node) {
 +		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n"=
);
 +		return;
 +	}
 +
 +	rproc_pdev =3D of_find_device_by_node(rproc_node);
 +	of_node_put(rproc_node);
 +	if (!rproc_pdev) {
 +		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for he=
ap unmap\n");
 +		return;
 +	}
 +
 +	domain =3D iommu_get_domain_for_dev(&rproc_pdev->dev);
 +	if (!domain) {
 +		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap=
\n");
 +		put_device(&rproc_pdev->dev);
 +		return;
 +	}
 +
 +	unmapped =3D iommu_unmap(domain, addr, size);
 +	if (unmapped !=3D size)
 +		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=3D0x%llx un=
mapped=3D0x%zx\n",
 +			 size, unmapped);
 +
 +	put_device(&rproc_pdev->dev);
 +}
 +
 +static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
 +					 struct rpmsg_device *rpdev)
 +{
 +	if (!cctx->remote_heap_size)
 +		return;
 +
 +	if (cctx->use_iommu_map) {
 +		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
 +					  cctx->remote_heap_size);
 +	} else if (cctx->vmcount) {
 +		u64 src_perms =3D 0;
 +		int err, i;
 +		struct qcom_scm_vmperm dst_perms;
 +
 +		for (i =3D 0; i < cctx->vmcount; i++)
 +			src_perms |=3D BIT(cctx->vmperms[i].vmid);
 +
 +		dst_perms.vmid =3D QCOM_SCM_VMID_HLOS;
 +		dst_perms.perm =3D QCOM_SCM_PERM_RWX;
 +
 +		err =3D qcom_scm_assign_mem(cctx->remote_heap_addr,
 +					  cctx->remote_heap_size, &src_perms,
 +					  &dst_perms, 1);
 +		if (err)
 +			dev_err(&rpdev->dev,
 +				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
 +				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
 +	}
 +}
 +
  static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
  				     struct device *rdev, u32 domain_id)
  {
 +	struct device_node *rproc_node;
  	struct resource res;
  	u64 src_perms;
  	int err;
@@@ -2799,19 -2685,6 +2799,19 @@@
  	if (domain_id =3D=3D ADSP_DOMAIN_ID) {
  		cctx->remote_heap_addr =3D res.start;
  		cctx->remote_heap_size =3D resource_size(&res);
 +
 +		rproc_node =3D fastrpc_get_rproc_node(rdev->of_node);
 +		if (rproc_node)
 +			cctx->use_iommu_map =3D of_property_present(rproc_node, "iommus");
 +
 +		if (cctx->use_iommu_map) {
 +			err =3D fastrpc_remote_heap_map(rdev, rproc_node, res.start,
 +						      resource_size(&res));
 +			of_node_put(rproc_node);
 +			return err;
 +		}
 +
 +		of_node_put(rproc_node);
  	}
 =20
  	if (!cctx->vmcount)
@@@ -2983,12 -2856,10 +2983,12 @@@ err_depopulate
  	spin_unlock_irqrestore(&data->lock, flags);
 =20
  	of_platform_depopulate(rdev);
 +	fastrpc_remote_heap_release(data, rpdev);
  	fastrpc_channel_ctx_put(data);
  	return err;
 =20
  err_free_data:
 +	fastrpc_remote_heap_release(data, rpdev);
  	kfree(data);
  	return err;
  }
@@@ -3012,7 -2883,25 +3012,7 @@@ static void fastrpc_rpmsg_remove(struc
  		fastrpc_notify_users(user);
  	spin_unlock_irqrestore(&cctx->lock, flags);
 =20
 -	if (cctx->remote_heap_size && cctx->vmcount) {
 -		u64 src_perms =3D 0;
 -		int err, i;
 -		struct qcom_scm_vmperm dst_perms;
 -
 -		for (i =3D 0; i < cctx->vmcount; i++)
 -			src_perms |=3D BIT(cctx->vmperms[i].vmid);
 -
 -		dst_perms.vmid =3D QCOM_SCM_VMID_HLOS;
 -		dst_perms.perm =3D QCOM_SCM_PERM_RWX;
 -
 -		err =3D qcom_scm_assign_mem(cctx->remote_heap_addr,
 -					  cctx->remote_heap_size, &src_perms,
 -					  &dst_perms, 1);
 -		if (err)
 -			dev_err(&rpdev->dev,
 -				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
 -				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
 -	}
 +	fastrpc_remote_heap_release(cctx, rpdev);
 =20
  	fastrpc_cb_devices_destroy(rpdev);
 =20

--x3VrOoYiHFVEuMJl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgI00ACgkQJNaLcl1U
h9Ckawf/S++6Kj7oFDXB+cKCpHyz5PyZdQScFoBcK6g8mTE7ZOwx9FjLyTNa38iT
3Ihk2DbGM1RS22ckMpO+98KqiU5l0JEuHEI+zzNBE1Zvx7BYXPnrEIaNhMHy7VhG
MjRJRMvI/vgerwV78iMnm4Pm1VphZ58j4htv/zH5qX+0aLOkgSGl1MNZB7/x8t0q
QD0OpNiLb1Ppj21v9iNE34RIyCoJjuIbPvw8r9IDd4fVJ+rKITW7Rlz6R/zMZdzc
Fyz+IWq/j7KH0kJu76KgtEmTkXbbSjq1b2lFj+0XVjykH28Nve6zW7xb3jFKZFFz
aNDWzstrUW7qOdVND6u+sCr/jAlSxA==
=RaDe
-----END PGP SIGNATURE-----

--x3VrOoYiHFVEuMJl--
