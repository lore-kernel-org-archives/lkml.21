Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517176;
	b=a7vEUgq0XSNxRZPYKBRB9iAJ+4sur7LOlQcqtCja4Wyj3wAug7ExPByVuOYS9v42YL27
	 hw6RoYgRimVzrkvmdtNf5noN8ymXx/lye6/kZD6uVj+YIENGmMlcmryOxDPELN9+lsGeE
	 FykayF5kTa4f+wVF3qXGbezuj1gPR/nt0uDCgBDBfwj5CaTcTQTo/SmKQRQ0lmDrAcSMy
	 7SMSUNW6AtN6zOoxxcJ5YjSwftdnLxjuS57Ttg/13NibWHQk6doea68XarlpeS+DQNCAp
	 ujfppQo6QYn+vAlPrf+3pnoz3DK7i+ozadsrDqjhKSwSHsG012QIVCW4MTk+VSZpXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=qxhp8nrptwocUzK9TZKgNBrXHJGe72kxwFtUonBWeNA=;
	b=5KHOKqXzBR1uy983PzgIP89wbvjH8FitDgC/lbPKuIcitBy8UgWNgX72jEcmyfUVhhHr
	 O+PkdmORAH3NY02JRs3ATph/dpzctxWzi7ZqYwpv1yI1wbqTPQUQDHy71HaIhBx67z7Fn
	 ZSkXb1Zv/euXARoFI1c7SqmHyoLwHR9BvF9ma2kUj9DjW8ZA1/RUNvw6bALEET2SAegRC
	 OlfmWEOgGNWcZQ+HIwI0PHIYyJmW30n9oXkQiMm+zJLMn7IPRy6QtnAUJ7wIkns9ABdjv
	 PPb1hrHQ17tsk0wH1USO+mqq0bBD3ZVCjwfZOmBTL4nlO4z6V7w/AhXTw64mFkhmrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCpbvvA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCA6606A332;
	Thu, 17 Dec 2026 14:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCpbvvA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5031F01566;
	Thu, 17 Dec 2026 14:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517176;
	bh=qxhp8nrptwocUzK9TZKgNBrXHJGe72kxwFtUonBWeNA=;
	h=Date:From:To:Cc:Subject;
	b=kCpbvvA8168LK1R/tkH4xXLhkWx+ECirdPD3hNLIgS4KQ8kCfl1A8iz2UygDYG1dZ
	 KNhfDLVAMONsac1vP3wN5/gMLrxs49v/bB8Es47kqPfY5mmDo22UAoknHNfoz60f5d
	 rVV9OxehYFFX8B6ES8C/ed8KEx8U0s91Q8x7FCwwK7wNE/jlRXmTtKqWJXJEo1fYYD
	 AAO3ItzAWbi++dVIgxgo98o/V2hA8VfNhgojfrZPn0ddFhGVHsb5dslYRzqiR5ZoS0
	 RI3llgmd0m49G/gqdGcAPBXrIGPg6VADkqsfxzDIBol+fMheVvDZGERlnGRLtaIJ0N
	 /QW3PUqO+jwxA==
Date: Thu, 17 Dec 2026 14:19:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Matt Turner <mattst88@gmail.com>,
	Namhyung Kim <namhyung@kernel.org>
Subject: linux-next: manual merge of the alpha-magnus tree with the perf tree
Message-ID: <ayPvdAOy6NUdTAgv@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="pZdfxz8eegWeexDA"
Content-Disposition: inline


--pZdfxz8eegWeexDA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the alpha-magnus tree got a conflict in:

  tools/perf/check-headers.sh

between commit:

  916894832f20b ("perf regs: Add alpha support")

=66rom the perf tree and commit:

  d2e9d78b903df ("perf alpha: Decode ProfileMe raw samples")

=66rom the alpha-magnus tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/perf/check-headers.sh
index 5e4db2a693769,de66bb1487549..0000000000000
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@@ -37,7 -36,7 +37,8 @@@ declare -a FILES=3D
    "arch/x86/include/asm/msr-index.h"
    "arch/x86/lib/x86-opcode-map.txt"
    "arch/x86/tools/gen-insn-attr-x86.awk"
+   "arch/alpha/include/uapi/asm/perf_event.h"
 +  "arch/alpha/include/uapi/asm/perf_regs.h"
    "arch/arm/include/uapi/asm/perf_regs.h"
    "arch/arm64/include/uapi/asm/perf_regs.h"
    "arch/loongarch/include/uapi/asm/perf_regs.h"

--pZdfxz8eegWeexDA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj73MACgkQJNaLcl1U
h9ClGQf+Ob5ciCBFQpVttkFAOj8wIdQNbQ0tfxAaHFD4BAKNYVS1+RyaRswy87np
96TQI+F2/CrRyooKBERdgwCH9ADHrv01OYI7LFNGrVG4jFfEHsGHB/SXBJ6tIssX
fZR19ths4u8vEblh+nU4PwByLsxkIeCiSYrdSKQE7me4oj7/oWiPW4AmIAx07CJQ
52tFFbqbuH34t3SBiU45YEkJm54YxTbJp+JZIPwt6evY0muW9RQaYj5DXtn8/NBN
YQnmVL+j+qJJHOY3JD6jVoOLZq5BHWkYUXLEhH9oaME9cq8wdd0IwUbTih/n0bhT
PpJFfVZQEMZm2KC0lH1/AEso/Sm+eg==
=Ri19
-----END PGP SIGNATURE-----

--pZdfxz8eegWeexDA--
