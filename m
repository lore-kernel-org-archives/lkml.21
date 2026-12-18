Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613446;
	b=5hI3NdPLdAFB8LJaQKg80AijI054KMWKMBnmIwsa5hQbBr3JRAOSxKxS2jb40p86FaXl
	 OLo0TVO0hAF3cPZRMLi4NWumiF96A5FGsdhauuI8e3Nn5MV1DnLxkxSuSJVqYTMYmw/ot
	 E1iAJdYivgFPFFAW3U1rCvbLj8mW131dnI99ERA6Y6p66/IfMGBpRqlpxS4tILxYRLROC
	 cJhJYfuhkrKvDPbn8K9iK//cwnCFcHlt8W7Byl6gSPr2pAcUUQHfid45dI32Cvadbnwcr
	 L3aJ6GOCPwy0d3UJmpvSm7OPntlt5Ir8Ayj67I0nHST7fn/eyPIQZjdGjctkI/r2G9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613446;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=YYfghgsNygfq40zy4DRSd3bulvz8olxepTgClo5r2Dk=;
	b=0/2cUZeCH2n/lQCEktmRVuICXb2ZbEWPze6bYvDPAa8HBR8dTSb+1/fvhetdu5kHvdRZ
	 Dd/XZFLhgZVNYWt0uNe0DJFCLiz2T3c/dWjhAk1vcjhDElCFt2zO/WKuu7zOJNJjeBuF9
	 SxpBEX0sKkp9u6nia10ooyQEO5dL0IVfz9wHrmkxS52nnvVFgX9g9R1AxaGqykPyBC2yD
	 fjQ8l29J3sfYhbVnZn14tGcmk/ilKICCelBBTLdhheF4hwTvGASCJ+C+hleBM7pMXtzqC
	 sqPQdVT2z5G1Et1VtcK3XzHaD0wnW6fM/nZ228sjBzdEKXFpsNki1gFnosq4rTaNZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kruUQ+si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28101606A32D;
	Fri, 18 Dec 2026 17:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kruUQ+si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CA11F000DE;
	Fri, 18 Dec 2026 17:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613446;
	bh=YYfghgsNygfq40zy4DRSd3bulvz8olxepTgClo5r2Dk=;
	h=Date:From:To:Cc:Subject;
	b=kruUQ+si5ia1MbsgfBS9Cb9XzYynSMyPCkBME9EXpCodFiM8Tux30VhuI5k4GAd1N
	 /qX991t6Qq8Kqr18QdxLSX6JhQzgPvTWYC4ODON9FemLAaFENZiyZGGvcJCv+UMv7k
	 p351DP0PTZxt9yD78eMG7uy9msUpin59/PfHnu+Osa6N8lj2ubjsj+I10M7LlC2Vwp
	 vY8IKA3SjaC4iCR0a8Fh7ewgZAAlOADaz+hkTXciFFXa1dRIlSpwVTP7Vh4ghodlMb
	 YQ3RS8bq+Z+1qMawwG1VzMEIZNKUHu7pPr0xZPTrkdF777hJqTVM/r4eQuYpafMBKW
	 /P1rARJ80FGLw==
Date: Fri, 18 Dec 2026 17:04:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Alexander Winkowski <dereference23@outlook.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-tip tree
Message-ID: <ayVngMPIe8zUVzpa@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="dWrZS3SZIsVaK9GE"
Content-Disposition: inline


--dWrZS3SZIsVaK9GE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the drm-tip tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:217:3: error=
: call to undeclared function 'dma_buf_unmap_attachment_unlocked'; ISO C99 =
and later do not support implicit function declarations [-Wimplicit-functio=
n-declaration]
  217 |                 dma_buf_unmap_attachment_unlocked(buffer->attach,
      |                 ^
/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:217:3: note:=
 did you mean 'dma_buf_unmap_sgt_unlocked'?
/tmp/next/build/include/linux/dma-buf.h:587:6: note: 'dma_buf_unmap_sgt_unl=
ocked' declared here
  587 | void dma_buf_unmap_sgt_unlocked(struct dma_buf_attachment *attach,
      |      ^
/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:438:8: error=
: call to undeclared function 'dma_buf_map_attachment_unlocked'; ISO C99 an=
d later do not support implicit function declarations [-Wimplicit-function-=
declaration]
  438 |         sgt =3D dma_buf_map_attachment_unlocked(attach, DMA_BIDIREC=
TIONAL);
      |               ^
/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:438:8: note:=
 did you mean 'dma_buf_map_sgt_unlocked'?
/tmp/next/build/include/linux/dma-buf.h:585:1: note: 'dma_buf_map_sgt_unloc=
ked' declared here
  585 | dma_buf_map_sgt_unlocked(struct dma_buf_attachment *attach,
      | ^
/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:438:6: error=
: incompatible integer to pointer conversion assigning to 'struct sg_table =
*' from 'int' [-Wint-conversion]
  438 |         sgt =3D dma_buf_map_attachment_unlocked(attach, DMA_BIDIREC=
TIONAL);
      |             ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~
/tmp/next/build/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c:553:3: error=
: call to undeclared function 'dma_buf_unmap_attachment_unlocked'; ISO C99 =
and later do not support implicit function declarations [-Wimplicit-functio=
n-declaration]
  553 |                 dma_buf_unmap_attachment_unlocked(attach, sgt,
      |                 ^
4 errors generated.

Caused by commit

   b67867ec7ed54 (platform/raspberrypi: Add VideoCore shared memory support)

interacting with

   77e0b2d2f4f37 (treewide: Rename dma_buf_(un)map_attachment() to dma_buf_=
(un)map_sgt())

There is a good, solid reason why treewide API changes like this one are
generally done at -rc1...  I have fixed this up and can carry, see
below:

=46rom 6726ec593cf8c68d115c83f68d9e0be1598bef4c Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Fri, 18 Dec 2026 15:47:59 +0000
Subject: [PATCH] platform/raspberrypi: vc-sm-cma: Use the renamed DMA-BUF S=
GT
 helpers

Commit b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory
support") added vc-sm-cma in parallel with commit 77e0b2d2f4f3 ("treewide:
Fix this up.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platf=
orm/raspberrypi/vc-sm-cma/vc_sm.c
index 2d9bb5f957a37..7ba6e1f2aa6aa 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -214,9 +214,8 @@ static void vc_sm_clean_up_dmabuf(struct vc_sm_buffer *=
buffer)
 {
 	/* Handle cleaning up imported dmabufs */
 	if (buffer->sgt) {
-		dma_buf_unmap_attachment_unlocked(buffer->attach,
-						  buffer->sgt,
-						  DMA_BIDIRECTIONAL);
+		dma_buf_unmap_sgt_unlocked(buffer->attach, buffer->sgt,
+					   DMA_BIDIRECTIONAL);
 		buffer->sgt =3D NULL;
 	}
 	if (buffer->attach) {
@@ -435,7 +434,7 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_bu=
f,
 		goto error;
 	}
=20
-	sgt =3D dma_buf_map_attachment_unlocked(attach, DMA_BIDIRECTIONAL);
+	sgt =3D dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
 	if (IS_ERR(sgt)) {
 		ret =3D PTR_ERR(sgt);
 		goto error;
@@ -550,8 +549,7 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_bu=
f,
 		free_kernel_id(import.kernel_id);
 	kfree(buffer);
 	if (sgt)
-		dma_buf_unmap_attachment_unlocked(attach, sgt,
-						  DMA_BIDIRECTIONAL);
+		dma_buf_unmap_sgt_unlocked(attach, sgt, DMA_BIDIRECTIONAL);
 	if (attach)
 		dma_buf_detach(dma_buf, attach);
 	dma_buf_put(dma_buf);
--=20
2.47.3


--dWrZS3SZIsVaK9GE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslZ38ACgkQJNaLcl1U
h9BPkQf/cxRP9FeihNi6tnYFGrIF/3N4xTEokv4CQCulnjzFZMeca6w/LqoVP4n0
37ZHDs1MxvWf5HMNlVlzng2KzSdqt60b2/6XQxPqUIVYZl1lpORy9hmCAdrH5L8P
0btr2XTNTDlzN+SCozR+mGh6j9nNGf0+ZX1QF/PRSuVcPfpScYfo814Dukq9HQxU
gWZlPJI+Hbx1qLaY0IB8BagPS7NKshc3nxUG2q8ZxS4/JRF2NMKY+kPhljOWC1eu
DqnFxpw8ngJZ3zwajcVYfX32RkDh81obsvWRIwf0gUbML1I+HElYQf3gdRFk+M/7
ly8vQZ1VTbmefXWxXSy/sXyOjy1T9A==
=DWv+
-----END PGP SIGNATURE-----

--dWrZS3SZIsVaK9GE--
