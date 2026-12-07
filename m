Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662030;
	b=KAjJDLSWc6diEL72y0hSmxo632+bGQZoCsAi963YkCxt1T2YeH47eFtxcHfBUDUtBLU/
	 RDNS3SRYPcfNHxR9XUDslnFLBk8FOV3/typy4jjLTY8KbpccSUiWE9wHhGQcYp8zFY3xL
	 A9Ka3CYAQtK3iEq6FTaO4EIgdWgMlIptxFp/u3tGw2QbNIlzC5UDXhH0CHvVPLjL4UKqH
	 5j9ei4bX0XJ3kzbS+5XG69Z7gOOKcDC3sYdeF1+Eq9Db43xwTmTYAv3W9qs4YlC2mMMS1
	 lvC7IwF4n48vbt916kVr2lNrwzxcVMkQBFgZqeGHYd/tCz/HMBW3VxTDkKyIN6sxRog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662030;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9YQ7/FB+/wc+HU79kqcVyC3LmjrY9CCD1RbMhCDoHGU=;
	b=LbVMOQs3jDr9zRwBX8XH5G3UgPoeUKYIDvPfSn0u307iu8wJpNPDzo6FdbmLVY+wrv7D
	 XKyRJcxUZQq5au9Nd+hDHYs1+flBOllZ4Pxsbyf7XhkzRX8GhL9jqEMP6NMGoZmyhmwkm
	 NTUaDlVumC2wHVfeK9TFOmy7wdS+AjX+MjoknkwQyK55PG2wLXtt+Y0COrId0cr0wUefE
	 i6zl6BLaDm60G4aoRsfOAn4WTlySclm2pyEq+TnRsBdxRpvaTKdtcdutS8hF95UmBYM9g
	 1OHad3FPBpM08LeH8jWAr/HRourw7NrybhNif13WUXlwA6sP/N1lMuvsVzcgiq0WAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqIpnCZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9666606A321;
	Mon,  7 Dec 2026 16:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqIpnCZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F511F00A14;
	Mon,  7 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662030;
	bh=9YQ7/FB+/wc+HU79kqcVyC3LmjrY9CCD1RbMhCDoHGU=;
	h=Date:From:To:Cc:Subject;
	b=lqIpnCZdBuQs70K4Ne6u4lJ+I33tcx1jazDXIWbr7vEo2lwW4fV1LCsB9nQd0D0OZ
	 QPhqhSi3GfEyUgF0PTGyvuAE9kDClmPobKvHcdKcKA9BW84q3Sr7VK6dn0AJFbksnY
	 kZad0r57+x8FpcmvdFrp+8SM/CjZpHan4IcKf/HmJn4tgFTpgp+yKv8Ub7eYZyv/AP
	 rxMhI4pklwGeQ1PZ/Dwekjcwe4CtEl/I1uLQsunlUeEhApx11Rc9E65FzK9qeySwi6
	 D89Hi8+/I0bQmHpoUnqj6+xwArbnM2YpCaYtW9Kg4ofvHJCg0oywyIKDZ2UtELzYcI
	 dIdEM8917CHjA==
Date: Mon, 7 Dec 2026 16:47:06 +0000
From: Mark Brown <broonie@kernel.org>
To: "Martin K. Petersen" <martin.petersen@oracle.com>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Martin K. Petersen" <mkp@kernel.org>
Subject: linux-next: manual merge of the scsi-mkp tree with the scsi tree
Message-ID: <axbjCukVOVunhyJB@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="ngn1EUV2kcV0WV+V"
Content-Disposition: inline


--ngn1EUV2kcV0WV+V
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the scsi-mkp tree got a conflict in:

  drivers/ufs/core/ufshcd.c

between commit:

  bae86f81b34c4 ("Merge branch 'misc' into for-next")

=66rom the scsi tree and commit:

  91136a13fb501 ("Merge branch '7.4/scsi-fixes' into 7.5/scsi-staging")

=66rom the scsi-mkp tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/ufs/core/ufshcd.c
index 8d791e7903f3e,85d149f97d398..0000000000000
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@@ -3876,14 -3876,9 +3876,9 @@@ int ufshcd_read_desc_param(struct ufs_h
  		goto out;
  	}
 =20
- 	if (is_kmalloc) {
- 		/* Make sure we don't copy more data than available */
- 		if (param_offset >=3D buff_len)
- 			ret =3D -EINVAL;
- 		else
- 			memcpy(param_read_buf, &desc_buf[param_offset],
- 			       min_t(u32, param_size, buff_len - param_offset));
- 	}
+ 	if (is_kmalloc)
+ 		memcpy(param_read_buf, &desc_buf[param_offset],
+ 		       min_t(u32, param_size, buff_len - param_offset));
  out:
  	if (is_kmalloc)
  		kfree(desc_buf);
@@@ -10678,6 -10673,7 +10673,6 @@@ out
  		ufshcd_release(hba);
  	}
  	WRITE_ONCE(hba->pm_op_in_progress, false);
 -
  	return ret;
  }
 =20
@@@ -11020,7 -11016,6 +11015,7 @@@ void ufshcd_remove(struct ufs_hba *hba
  {
  	if (hba->ufs_device_wlun)
  		ufshcd_rpm_get_sync(hba);
 +	disable_work_sync(&hba->eeh_work);
  	ufs_hwmon_remove(hba);
  	ufs_bsg_remove(hba);
  	ufs_rpmb_remove(hba);
@@@ -11226,7 -11221,8 +11221,7 @@@ static int ufshcd_add_scsi_host(struct=
=20
  		err =3D PTR_ERR(hba->tmf_queue);
  		goto free_tmf_tag_set;
  	}
 -	hba->tmf_rqs =3D devm_kcalloc(hba->dev, hba->nutmrs,
 -				    sizeof(*hba->tmf_rqs), GFP_KERNEL);
 +	hba->tmf_rqs =3D devm_kzalloc_objs(hba->dev, *hba->tmf_rqs, hba->nutmrs);
  	if (!hba->tmf_rqs) {
  		err =3D -ENOMEM;
  		goto free_tmf_queue;

--ngn1EUV2kcV0WV+V
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW4wkACgkQJNaLcl1U
h9CkXwf/bQBmVCisMK12xQ2xm3fCRJymEpmMCrNJXB+8OMxsPqGt7CqAhE7NDJjg
o9Eqdnq/TldZQ6IL744FYYlJvvb9xzRGfX9euq7lp8dV0a1PZEvVcz1+kHBvjM9x
odp5w8nPF4fJqo2afMMKXw0AOpW0085gR/IdI6wj7EFADiO+hYJ781jPRIv/EXsm
UDG8VF6TGy+gYje7BT5CBmJFE612kWbtuRKfDIflo6ksAxqL2w+ECEMR2lIem2hu
IXJPUEuGWl8y55V/GWkjAbPDNgazEWy1HeE30GC1hynm61mYTp5oboSwV42F3VZh
dUMd+ynctxH+QLdWJSakoRWT/tXiXw==
=0x4Z
-----END PGP SIGNATURE-----

--ngn1EUV2kcV0WV+V--
