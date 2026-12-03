Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317508;
	b=eyEH8KWXE0l0R2Xm44nIguLOrCwfISgxEsp1XXjcuekJuSM5hoTxLXWS25urPuO9YlgY
	 rJySroA64zEJ8oxwDP1XltJ8LysueQCy9JoVwYV+MMH5RXwz/n+XPPwgllo+W25KTpFTZ
	 rwlxZjO9onzCe1DU3h+7hwJ/164YPkCSAoSmjAONjkAZzlwSYddSUNgfySjxeQ6Vu3W5f
	 DWLp90E6TxXiVY8vsFhC+NYTqA3Ex63fBUbrfJSqlEbwAl41l5rXsaM6zFGrTPxjLpLuf
	 pJm8vwbN+jo7OJlPTmB2I2v9iY16zBCd/CP7We4ADQB64tSq6s0Q6Bh88jSj9FpXJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317508;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=19fDuvE+D1sDCOteoEkqL9fjmRBMphyt2bpB5sO/D6A=;
	b=HFuVyOkTHinL+w5KGK5CvJk6nXA+Gq4vfLBCqkMxmmwbvBJVUic9H+r5GWNmWLzNlZh3
	 DoDieRvxFO4Fl8GCumfb3+nWbT6AoqRc/f1c0/QCRTatEpt6qbgSUfHhR9v/2czJKqWoH
	 gxe0pzyCKSarsQckocG14MXrXDhoAQD93bzfz6D43bnvrYsi8Vp1p4gWycSKgDlFHlRvB
	 42lirhNfoHUkC0WpBs33lCe6HJ1DC7KWdZgOuOhIN/dH4JIlhx8IKf9rEMX5bk9kj06E8
	 AfEC1b0EqKDVdIOCB99hRHa1MidoQppiqSc4t1Yu3ODe3+v4VVQCEAmLVd+OicLso9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4gY9Gbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07438606A32D;
	Thu,  3 Dec 2026 17:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4gY9Gbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54F31F0089F;
	Thu,  3 Dec 2026 17:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317507;
	bh=19fDuvE+D1sDCOteoEkqL9fjmRBMphyt2bpB5sO/D6A=;
	h=Date:From:To:Cc:Subject;
	b=K4gY9Gbt9u/cLVOP6LQ6j/kDQJzaH7d/0NHuUYVDd1KoaBgrYzAjXONo+yAK0wGln
	 WeVD3ZDvVA/wO8XB9B5lqo+G8HJSEKBc8uc3whHtnLyiF8iCK1/t14Y8ycMPPSeCXm
	 jRQSl8pP2Y5wcuQti7hT0dGRFOzq1ZbxWkDIkZSy+CrHwXo8FS5wUJEcZFUUFD2dMq
	 +zTP9ST2Vk9JQSUKwY1+OLRQxfqirMtB/wZXn+2R0VLLnqVAe+Z4S43imGimDlf/Dm
	 jtAwLNsREes2E2Ca8e8sjZt4TVIuXZa9mhyc9PEOg4hmlxF2LsbmKq2I8w3ZVd+eWz
	 uesEhNGPt7ZWw==
Date: Thu, 3 Dec 2026 17:05:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	DRM XE List <intel-xe@lists.freedesktop.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-xe tree
Message-ID: <axGhPywFaFB8t_vJ@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="CCINN4gAfBfc5EI0"
Content-Disposition: inline


--CCINN4gAfBfc5EI0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the drm-xe tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/gpu/drm/xe/xe_debugfs.c:124:3: error: misleading indentation; statement is not part of the previous 'if' [-Werror,-Wmisleading-indentation]
  124 |                 return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
      |                 ^
/tmp/next/build/drivers/gpu/drm/xe/xe_debugfs.c:120:2: note: previous statement is here
  120 |         if (pfn == 0)
      |         ^

Caused by commit

   b2d368d1b266e (drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in)

I have used the tree from next-20261202 instead.

--CCINN4gAfBfc5EI0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRoT4ACgkQJNaLcl1U
h9DSEAf/R14I1Ez04bgW3S7O3qbdIUE5JiG05ZocVXqijdWkUfDpWiagGcQQ7fqC
JG9w7BSCFPG4XhS4rFuDbD3zyJGtsUyYJeztGaKbnwCOikpQVNMDEqJhjZDF78Wi
VLQhDmV6sAHm6R+3h29+iFUFLiyrWEz3o8X3hUP2RkdBbQqL7xY1XQNM5UwBomMC
uWZBMDoXt/+fAyHvtMZIKaNxjSJxM+nRNOFM2VPCYmiPXizY8cSseiLtP5AiBeu3
B/fdfeNVxwP9WeSY/9lIQ8TchpZxoYG90yf/U4NVn8dhmXYu5QV56hRHBYQbuCEm
EvJ91NSJPJb8gkRcWF+nNifi1z6LUQ==
=jNYz
-----END PGP SIGNATURE-----

--CCINN4gAfBfc5EI0--
