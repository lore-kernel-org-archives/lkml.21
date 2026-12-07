Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659980;
	b=29yiYmjKsbQjIKjOAWnRrhXHj9Nn0yGnHTLTi9w1XHjSnA8UyzTuKejk4BmoYugX1Eg5
	 8Lgk97+1AheWqfc8CqCDZVc3zJEf81c/77J44oaPRxAx07vsdBF039vrolndkhoNftFLB
	 NX/BWNV7FjaH71PO/6EXznk7ASG5KS9GMrXEBauTg60PtHbW3sH04qKTeldLr0/ayKzF8
	 ulJVNNvyXt78b50POXNyOT2wtWIYQPfLiFLPEBxHm78yb1qrR96uVbYLL7PFypS81LVLq
	 EbaLQwi+q9KPdvhauat/U3KZKL6Y4IRkzEOg0s425vPY1mH2HFvSuwc5/mp0iMjJgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bvW5WNfp48bf9eVY85EzWhGnUUItbwSVivdouON0G0k=;
	b=2x6Q642pzEU0cNUNcjgWFBQCdCcWJRspVOa7yHQWHn9jXkEwag2BIuLgJo02cMscHWMU
	 p2eu9//dkd4QVJ3KoLvfoxx/YA15pDJdOgdqI01oJESruvoL43dPmbUrquP3d8bUMHwN8
	 RBiinaMCFqFZ3pVlLfPIxqBN0KchN5GMYyw719KN/203iZ7UzYfdY7U0Wl4/u0MWUKFMA
	 0ZMex0EaF71F+uFtErDmnilbOvg8C+kiwykgHX8U7ZfGmqbMDJxOyTlx2UTN4easNHMCG
	 75fcRT78MOb7/JgHskkff1yk+8dncemv0FNQL83PAeBZ7jN8VTrClQeRHP+guEln6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GAQK/21p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD351606A33C;
	Mon,  7 Dec 2026 16:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAQK/21p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DA61F00936;
	Mon,  7 Dec 2026 16:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659980;
	bh=bvW5WNfp48bf9eVY85EzWhGnUUItbwSVivdouON0G0k=;
	h=Date:From:To:Cc:Subject;
	b=GAQK/21pfun4562LBn0EzGe0DlDogZjWrL6brrB/79Cd769q4/xiAQsJtjjGrQsrr
	 xIkZRzEdxuXAkF304S2EvM+cYVwBQzDhyTmwS0kf36845nwc//Bx7mUCGTQF22VYoV
	 i0R0r7s7/GMYZJpyBIlrPxEI/BmTj4kZZ/m9f5sBt5e6iiMbQlcutZ9sWGCINj6xHy
	 fPzn+ZNE7tBScagcp5hZ4zmVg6me+3bAfmJcWS86zOJ8XxXnuNj67AvSieFLl5gJ9F
	 r2wu0QpVYmZac+QkF06QBcwIFCRsU4evDq4wBQ5QJjP3ACEKQnR65X4bwcyvQ/jhln
	 8s6koFY4wWrRg==
Date: Mon, 7 Dec 2026 16:12:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Maxime Ripard <mripard@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-msm tree
Message-ID: <axbbCNgsoaf8zFof@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="LrBZJNKSok5eOjM+"
Content-Disposition: inline


--LrBZJNKSok5eOjM+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the drm-msm tree, today's linux-next build
(arm64 defconfig) failed like this:

/tmp/next/build/drivers/gpu/drm/msm/msm_kms.c: In function 'msm_drm_kms_ini=
t':
/tmp/next/build/drivers/gpu/drm/msm/msm_kms.c:332:17: error: label 'err_msm=
_uninit' used but not defined
  332 |                 goto err_msm_uninit;
      |                 ^~~~

Caused by commit

   53556096b6e5e (drm/msm: Switch to drm_mode_config_create_initial_state)

interacting with

   cb59a53567c8d (drm/msm: unwind msm_drm_kms_init() on failure)

I have applied the fixup below and can carry as needed.

=46rom 67b732277dd8cabf2a73d4745f9f5130cee08fec Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Mon, 7 Dec 2026 15:29:01 +0000
Subject: [PATCH] drm: msm: Fix up semantic conflict with
 drm_mode_config_create_inital_state()

/tmp/next/build/drivers/gpu/drm/msm/msm_kms.c: In function 'msm_drm_kms_ini=
t':
/tmp/next/build/drivers/gpu/drm/msm/msm_kms.c:332:17: error: label 'err_msm=
_uninit' used but not defined
  332 |                 goto err_msm_uninit;
      |                 ^~~~

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9c68a4b394af8..9fa770db7a480 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -329,7 +329,7 @@ int msm_drm_kms_init(struct device *dev, const struct d=
rm_driver *drv)
=20
 	ret =3D drm_mode_config_create_initial_state(ddev);
 	if (ret)
-		goto err_msm_uninit;
+		goto err_destroy_event_threads;
=20
 	msm_mmu_set_fault_handler(to_msm_vm(kms->vm)->mmu, kms, msm_kms_fault_han=
dler);
=20
--=20
2.47.3


--LrBZJNKSok5eOjM+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW2wcACgkQJNaLcl1U
h9CBywf+P+qK/0X27WylWAHRfC7oOywDyN4mJ970dextHFFQ120lKVoJ41dof5dE
eHC9V8EXnQBG8k2mur9QYWkrxoGXHhAOw43rEUooQYh+gtXDfmwdMDEPDaYP4jR/
A/mtxHYin2vW1NHk0ryv9AS+p7CuCoB/wRxjED1HFET69ioN1rwnRqs0leeHA+N2
SwHBpnFI6jjXjgq3eXIR+2GEzxaci6m0rB/AT+oNNC0D+5YaRhuQ4sufGRfjZbBt
pDTqxnWSe3EBgMH5NYM+Ld4eMY8tsRtLI9LoPMANQ9Wv5AdZn/PCOEvGU25SjrMJ
yp/VFqhYGCXMjQF8c2OQdwbbeVOPUg==
=i9jg
-----END PGP SIGNATURE-----

--LrBZJNKSok5eOjM+--
