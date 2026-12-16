Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432271;
	b=0NcgL/gN0emls2A4Rlwm3U6gIVWICuW/Nl7Ienqad5RGKojI+qe19KZJ55GnczfiOn66
	 1LCNr5o8ILi9NpPg7a9hdKyM7qU0cHT6WrwDVwSyOoWwWvHONEovRdGzN120yjHnvTIiz
	 alMWPZ2XC0cy/C5RAixgHoM2ds2nFiw5WQo8K+gi63MKqauCEOKwvSh/0dt9ZeQziNIj1
	 2RyXm2NfMoLJCwZpKnFColZc5w4yCax3NIeoapIjpJg3Nj9Yi2TD0hMR/jRkZdxLXBwK1
	 p1OaQ8P2B8ovIVur1YpSdy0RvCVo2ikczjaMgheihaT3+l6M0Ng2E5S2PmuKe9e3wzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=CTcQxyG+MxGZmBPbPIU0outTaEt5YKJK55AURtPK4ug=;
	b=LvtRR5L5bOvE9B21MGLaKSys013/9xNVUaHixcIBTJ39VBCKfJKwFQpGpykuC9YaSK7A
	 hiZ+RrtkelTcSe/I+q5bKXeWmiKC7tiMH54IgNXx/Y88rM5+sVHwktO4rHIRil8okNukV
	 szLpwqbkurnB20dbiBa1xtUzBRKFG//EZGryJImJ7018HKcO2SKFypLIRUeL4esYng9jL
	 f/bMarLwxUBgeiczCHchEMkyexb8oxi6iApFUgzkZ+4DCDAjVW/IXZ2B2n3kH1pBtyVma
	 7JRJx9lePEznELtkP9R9mVvGvf46nw9xqR/gG2RnTT5+G2szWzzfBxFytdsUOwny/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc6PNGxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3815C606A31D;
	Wed, 16 Dec 2026 14:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc6PNGxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3A91F00936;
	Wed, 16 Dec 2026 14:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432270;
	bh=CTcQxyG+MxGZmBPbPIU0outTaEt5YKJK55AURtPK4ug=;
	h=Date:From:To:Cc:Subject;
	b=Yc6PNGxWpPlOgVBsDEuFHmPF4LdD6bJM0OghKIuEolVDvhyhLxDo49ygPH/LhhQZZ
	 VgudaDtBRlG7to4L3Idn+2sQ3Ov/OuGpYNEC1ETPbFsFkUmX07FEOFrJ5dKdD9yok8
	 viX/7ZoPABlFeFggJn2ThJHfnoqggt8Mtgo2FjzEQG5jXZamG6xOtV+NvyIWfHXbLh
	 YV74fnULszINW12QsGhfWs3cV91iZzzksKKglLUDHWApTy3AFm1XYbABPqySyYLNLO
	 dyBma0ao3iqS/QEw91mp9Yae9QGeRWccpP06RFYNldT9DIEm6RwZazLAT2sh2dgQRa
	 HJOISabbb1sqQ==
Date: Wed, 16 Dec 2026 14:44:26 +0000
From: Mark Brown <broonie@kernel.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Hyokyung Kim <pulpannie@gmail.com>, Jens Axboe <axboe@kernel.dk>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Shao Mingyin <shao.mingyin@zte.com.cn>
Subject: linux-next: manual merge of the vhost tree with the origin tree
Message-ID: <ayKjyrb_u-ElEy7_@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="VcSsew5IysjPIIkD"
Content-Disposition: inline


--VcSsew5IysjPIIkD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vhost tree got a conflict in:

  drivers/block/virtio_blk.c

between commit:

  08a6572441a4e ("virtio-blk: Fix zone append sector reporting in batched c=
ompletion")

=66rom the origin tree and commit:

  c0f021db1b769 ("virtio_blk: validate zone append sector from device")

=66rom the vhost tree.  This one's nasty, each tree is adding a different
function with the same name, and really needs either resolving before it
goes to Linus or highlighting to him.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/block/virtio_blk.c
index 8468c3f55f521,215632246dbf8..0000000000000
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@@ -331,16 -331,50 +331,49 @@@ static inline u8 virtblk_vbr_status(str
  	return *((u8 *)&vbr->in_hdr + vbr->in_hdr_len - 1);
  }
 =20
- static inline void virtblk_update_zone_append_sector(struct request *req,
- 						     struct virtblk_req *vbr)
+ #ifdef CONFIG_BLK_DEV_ZONED
+ static inline blk_status_t
+ virtblk_update_zone_append_sector(struct request *req, struct virtblk_req=
 *vbr)
  {
  	struct virtio_blk *vblk =3D req->mq_hctx->queue->queuedata;
+ 	sector_t req_start =3D blk_rq_pos(req);
+ 	unsigned int nr_sectors =3D blk_rq_sectors(req);
+ 	sector_t sector, zone_end;
 =20
- 	if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND)
- 		req->__sector =3D virtio64_to_cpu(vblk->vdev,
- 						vbr->in_hdr.zone_append.sector);
+ 	sector =3D virtio64_to_cpu(vblk->vdev, vbr->in_hdr.zone_append.sector);
+ 	zone_end =3D req_start + disk_zone_capacity(vblk->disk, req_start);
+=20
+ 	if (zone_end < req_start || sector < req_start || sector >=3D zone_end ||
+ 	    nr_sectors > zone_end - sector) {
+ 		dev_err_ratelimited(&vblk->vdev->dev,
+ 				    "zone append sector %llu + %u outside valid range [%llu, %llu)\n",
+ 				    (u64)sector, nr_sectors,
+ 				    (u64)req_start, (u64)zone_end);
+ 		return BLK_STS_IOERR;
+ 	}
+=20
+ 	req->__sector =3D sector;
+ 	return BLK_STS_OK;
+ }
+ #else
+ static inline blk_status_t
+ virtblk_update_zone_append_sector(struct request *req, struct virtblk_req=
 *vbr)
+ {
+ 	return BLK_STS_OK;
+ }
+ #endif
+=20
+ static inline void __virtblk_request_done(struct request *req,
+ 					  blk_status_t status)
+ {
+ 	struct virtblk_req *vbr =3D blk_mq_rq_to_pdu(req);
+=20
+ 	virtblk_unmap_data(req, vbr);
+ 	virtblk_cleanup_cmd(req);
+=20
+ 	blk_mq_end_request(req, status);
  }
 =20
 -
  static inline void virtblk_request_done(struct request *req)
  {
  	struct virtblk_req *vbr =3D blk_mq_rq_to_pdu(req);

--VcSsew5IysjPIIkD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEyBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsio8oACgkQJNaLcl1U
h9B7dgf3aIIfMFqEp7f2zoXPch8AOFlnkRLnxP19lGxaQcjGjrOvl22DtAGrVjMz
1kuc7hwMbewgToRzkSnjiIZutDhRBmyinCIk/+C0stQgr4e1wbhxb6hLFeKNWRG4
LVQ6JEyZskVVXFm5S3GDCVZhFZzaPZpvut+EbSvzF8gaNQTupZ4ESnjMmENDVm7R
YpkYB/aqGxo2gXotNrGwQmygU3vvJLnbAXi5Lfh2WQU+qRF7TG4WR8kDhaJjANqu
dKlTP3A3lJAG3urDRVpHaTzGswTnWr1H6k0NTO1SrV5gwwA/jeT00ZkVI8MuvutW
UmTJzC4ylOEr4eRTTYFmxvBE6yn5
=q0UW
-----END PGP SIGNATURE-----

--VcSsew5IysjPIIkD--
