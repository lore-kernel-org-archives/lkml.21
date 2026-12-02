Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211892;
	b=E6tUXMI5GYEvWcMRS5miBN67NX6Lf05djIoMr7n4dCxnzC117y7J0EufRVIAd1tPWnWE
	 FI1qO8EnMj+o2iD5ibXGygddy35lpeE+226re9AH5fgSMBbnSqdmIKaFwgx6PiB1wy+iS
	 PEqmoL07gLAroKEl1AS52iLSDIUqi6koBmZiJb7xweP0J/ufmUV/+jGtDLvbwZ6VJCT+M
	 zg0QguNtfiPniQY/7qrz5YrfIYRShoJwAa+qmlRw6LN4WMqSgLSGRV/z6UWlBlAe1Gpta
	 Ef9/igfpAB8hkU321vP2meMMw6aS2zt8vsKp0AUnKulqzFZ2wX6TA/nOZkUry8q0AFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=FiIeqJhL0qnH+Ww3DT2IH8WnoPAhzxt/di6Oy1r2Drs=;
	b=s0CHjwZ+3cyqfeqs4MfW1MP9Ef8G0THyV2tdpOkqb2PfTDO6vw554Gfi51gc3xUbYCvR
	 sQLzzqyUz44hePFHcYRhtmEL4mZgd0Mfw24Xw08uzeGxpINFvB7I8hic2HLXwg0nlE1iz
	 dR3BQdcpwqWZPrw1fDvr/ZQeIF9HP9KcIwpM5NFBhssOjUJjWasFGxR1R+xptWosakgDd
	 c/BKbnk09SiDHrzXBy2Uo6T/pFPWbyx5pIDhGpOAjWkwDB5ZulMerCWHdL067yRdTWV2x
	 NgIXSjKVJgEwFMMqFYAC2TvQIds6LhbTIcfwyM3yjLVjCJmYcyKkZRfkLI6JNZbijzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5eTm7yr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E174606A31A;
	Wed,  2 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5eTm7yr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590971F0089F;
	Wed,  2 Dec 2026 11:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211892;
	bh=FiIeqJhL0qnH+Ww3DT2IH8WnoPAhzxt/di6Oy1r2Drs=;
	h=Date:From:To:Cc:Subject;
	b=B5eTm7yr3WMdU8nOkGbwvQVCROrrbPYICeWsnUoA0Wb+lMj/tyvUMJioyzaZaawMn
	 ciMrz0r8KSNJp1p2nQZUZGCzIPJhPfT4+vAxNV7fxIXGZIvlnIzwC24rFEKi6aevoX
	 wtYMRIVhXp3ouz8n7g+MukBNW0HAtutZ905axxPEBZt+dKfFqqSJtz3gZTYi4vq/pg
	 RDRRPjF+G1+ZsiMBifGRD/dvLpwSJQarkdGmNhlRPIv2P25V+xdmrPk101dio4duTe
	 wDF6ZFNxpyEL9uDNTRmu87uNO68s9F3nzF5xAj4HDGAFCOc2/B0/M6AtCGjs+Hq5Tc
	 wV9FlfdT5KVcA==
Date: Wed, 2 Dec 2026 11:44:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the ksmbd tree
Message-ID: <axAEsAP5SCZhWqJI@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MT3eg5+isWyLlAe8"
Content-Disposition: inline


--MT3eg5+isWyLlAe8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  9bedc53d7438a ("ksmbd: reject a short NTLMv2 key instead of truncating it")

is missing a Signed-off-by from its committer

--MT3eg5+isWyLlAe8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQBK8ACgkQJNaLcl1U
h9Cw8gf/aBeCyS+mgeOIPucI92de7+U9EYAB6g7ZWNulxGJeGflAMFS+qyRCkn7f
ORWnJiT+t1Icx+hAcrkX+6zhVUtdAhG5q5nOWdpPsg87yCJLXrgMSs3wpSKORePU
vedf24djKHL7yhXPHkMfKbgzN5ioswn8dUHlkrm6DR7C0pBIySOQzSo7FSjrLkhW
QWVCnOduKtKzTxHnKpaJNN9y7G9o6iK7dhjd6nHupCNgfs5ppkz5CBPexnhxDb58
2UptXrHH1Mc9BlnBDdEPkl9u88LitGoJsg+Yu6+lWsHfmz9PY1O9HgQrvnpvYKS4
YtaY/Jox+bnwMBLoteaoyW0RsxUAAw==
=Czty
-----END PGP SIGNATURE-----

--MT3eg5+isWyLlAe8--
