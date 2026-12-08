Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737420;
	b=BJkSo38QbQ4i7fgsa4fA8XyoGW7COCR5GrdFIW7voorIvC/qxoQCxnH3Gg+5GvcX80p/
	 hPcGEVC3nmZ0G6zpZ6okz7luLYI7YpFLpjYRkxCBnOGczYqDja6+u9v96kaP4kpxD5Cai
	 642aAlJg7lYl3WespAvnQ/a61zEBPp9lOQgREMwdQFtokJfJ5Fi4TzMzPvDV4DiGKWiu9
	 bMee2MzrNXmjZVAdD16fGz4/M7utYA0g7rk2wwLlZ2RcF6mnBjM0Vf0+FMUuEwhE8J7WI
	 OehNSEv15G/v5pTXCNvpST1ocbwOpH3qZhZj/nKxpYq5sBCt4cVXjItAHVm8UuO8kXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bvqpLTlpQfGfGEnPEVSQx7lgs4Q1Z20ZLFdc6i2cxcw=;
	b=tC0Nv2RhBY4gy/cFsFzsmma4sH3nMseji5KkSQKQfTGwEV6is9Y/sqKrbg6pIANg7Iq7
	 ctXkmlgWtstqMwMwxJtSiblO146etxKujBPvnyLoXLbSWLC38TNgx+lIrcyCpopFZnI8p
	 SREtc/66pjNWZMzmHOAnPh6LrLXKcf1yOD9yxTh6goDXseSfYV3EQD52ht2ykwSZP51N+
	 k1RSP+lg8R7UnFqXR2zzZC9hKM4CXtJGD4oU1noLQfPQPWPhYEVUApJnk5Gwrk8bCWg0G
	 6oGffeXuULDh8yZhashrgy2ySokIkJZHqaq2kPJJnz9HnGdPid9BIIi3QpMlSxeyuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7MPGe2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4708C606A330;
	Tue,  8 Dec 2026 13:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7MPGe2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170621F0092B;
	Tue,  8 Dec 2026 13:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737419;
	bh=bvqpLTlpQfGfGEnPEVSQx7lgs4Q1Z20ZLFdc6i2cxcw=;
	h=Date:From:To:Cc:Subject;
	b=d7MPGe2Kj8/40yNTxYWbjeeZXLfPIiTGRFvVhSH+PaYrlMmpV2yBkwa1MWQWwuBMV
	 ILt5kNmB3lzWnProwkOXadaGW3bBz1ccpj/45ugf4lR2oDU7o1deWrfOQLXSgSz95U
	 rYu5PVCihU9sYGkMGX09Ba56nzOnup8w9PHIntPZtf9iHb/mFWe9liG+1czFYpVA9k
	 gIALM4DeF3lw9VLb4YoL09TomzmyEE02rzHZORD6bMLxFUkY3ny4tmkUszooMGSAMA
	 vgLr5me3Mk0mrbLmVYp60afHB4JpbkzulUGuihk+YVO+hQOg3eKlckInzOKz2AEmPa
	 yYebUT3humCWQ==
Date: Tue, 8 Dec 2026 13:43:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
	Dillon Varone <Dillon.Varone@amd.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Ovidiu Bunea <ovidiu.bunea@amd.com>, Roman Li <roman.li@amd.com>
Subject: linux-next: manual merge of the drm tree with the origin tree
Message-ID: <axgJh-VLVuelACbE@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="1xyyDdluTB4AlgZZ"
Content-Disposition: inline


--1xyyDdluTB4AlgZZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got a conflict in:

  drivers/gpu/drm/amd/display/dmub/dmub_srv.h

between commit:

  69a040c424309 ("drm/amd/display: Add support for more PSP footer sizes")

=66rom the origin tree and commits:

  a6836fcbb5b22 ("drm/amd/display: Add support for more PSP footer sizes")
  b7400313d9c76 ("drm/amd/display: Capture more diagnostic register state")

=66rom the drm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/amd/display/dmub/dmub_srv.h
index 84f825c924bc1,eb3b34aec7459..0000000000000
--- a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
@@@ -79,6 -79,9 +79,9 @@@
  #define PSP_FOOTER_BYTES_512 0x200 // 512 bytes
  #define PSP_FOOTER_BYTES_1932 0x78C // 1932 bytes
 =20
+ #define MAX_IHC_INT_REG 32
+ #define MAX_IHC_CLIENT_DEBUG_REG 5
+=20
  /* Forward declarations */
  struct dmub_srv;
  struct dmub_srv_common_regs;
@@@ -394,10 -397,16 +397,16 @@@ struct dmub_timeout_info=20
  	struct dmub_trace_snapshot trace_snapshot;
  };
 =20
+ struct dmub_ihc_diagnostic_data {
+ 	uint32_t int_status[MAX_IHC_INT_REG];
+ 	uint32_t client_debug[MAX_IHC_CLIENT_DEBUG_REG];
+ };
+=20
  /**
   * struct dmub_hw_diagnostic_data - Hardware diagnostic data for the DMUB
   */
  struct dmub_hw_diagnostic_data {
+ 	struct dmub_ihc_diagnostic_data ihc;
  	uint32_t dmcub_version;
  	uint32_t scratch[17];
  	uint32_t pc[DMUB_PC_SNAPSHOT_COUNT];
@@@ -414,6 -423,9 +423,9 @@@
  	uint32_t outbox1_wptr;
  	uint32_t outbox1_size;
  	uint32_t gpint_datain0;
+ 	uint32_t int_status;
+ 	uint32_t ext_int_ctx_id;
+ 	uint32_t ext_int_id;
  	uint8_t is_dmcub_enabled : 1;
  	uint8_t is_dmcub_soft_reset : 1;
  	uint8_t is_dmcub_secure_reset : 1;

--1xyyDdluTB4AlgZZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYCYYACgkQJNaLcl1U
h9DxoAf+KQkf3cqWmmqrXn+pNDxW35zVFKQyJkUPq1gdP7u8bSjP4jUpJTsqeMoN
6U5aLoqLNF/11hxnnmPEO59A0QMdZDbPMl/WTeG8xm9W1bswL+MS8utYY2fDdm0C
mXCsUj12V2UWV5YgmcdmKuhroIYPdIkaMfEP+r+spyJ5xtUdxrYfdUwgYqUiDsSQ
271D/nkRfGkUbYWzbh0RaZLqjHPz9u7SCe5r9BpfFYlmt4vbjk2B/yc6lAJOBjV/
XqvgFnvV+u0WxboFjmY7X9JL3iUd/vqR6U7ZJL1lwFbdsXNdcKUO5Eph2/3l3n9h
3kx6C5Yn3cWcFqElzw3pMbx0gl4r8w==
=Bzc8
-----END PGP SIGNATURE-----

--1xyyDdluTB4AlgZZ--
