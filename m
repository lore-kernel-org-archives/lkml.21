Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255547;
	b=vdD4zhlzZlAOEfL11S4cs9CaxHx4Zy4/43t/dAwZ9HjFG9HVzJDrKjydi9NDmMqjT6pV
	 axAOFCZnW5GTDTQGJ1IQZ0OEj1BOwczOlcfpF0RPwsPECpyhyse1oojmq1fwRIUSZIx4S
	 L3gar+zme3/AcC/9ZD4vdjVjtd/QuB7mcEoUipcEQHqk88YPG2v9z1rzxwHiYumPW7Qwa
	 sK6/d8FPruZtbhl9pis9LyKhjMAHWGzv+9X1jXHZ1lpPZDs9Hah8C0IFdCxto3iMyT6h6
	 xkduNFBJho+InmypETaMlHtFJK2A4z1HE96kKPns+Urf4Fpf6MIKid2UdolTqsGMcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255547;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=mvcHqYhrBcQHzfKcSrBHduXc8sHZ1df4LwEGDfSc9J4=;
	b=NPw8AhdlPwntD6+MCHVj0DnCf1074fWGhFyeblTpZlpE2kM9pm3Fx9AJfTSpj+R1EF6c
	 Yp6VeikPyEmVAaGghsoGiHzGv0GsMh+m50uipDcbqp3plJiljWhz6QE3KrSkCwBzEYsdI
	 jTEvnYQE95PsGtYOQAWGvXX4v5LcGItPehXK212T28TBXmNYDI97Ljw/OXeLzfd0Mfxeg
	 xfQPkPrxZoq9kQ1g+MwxJdnIvgbjaBu1MySRU8hRfUV/kmrnavPvp3szj/cNbVB/FtII5
	 G1wA3ii8U6VKy2JMMJtcskzzd7k2n/9VDrGluf37FV7QylGb6cK/Cw4B0/iYheOJabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQe7wA4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCD1606A31D;
	Mon, 14 Dec 2026 13:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQe7wA4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AD01F00936;
	Mon, 14 Dec 2026 13:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255547;
	bh=mvcHqYhrBcQHzfKcSrBHduXc8sHZ1df4LwEGDfSc9J4=;
	h=Date:From:To:Cc:Subject;
	b=NQe7wA4mzl+7FmvBOvi9u9r0tyFYv82z5iUNbenI0N1enKLCuyByxKxQVdB7IYQ6Z
	 LbbKta+gxnxguf4aup3Sc68Ju9WHFr+PmFoQFQP8fDVKSAuWg0JijX9tx80jLWgdO7
	 SNqw050AOdtfc86Ak/jnTqWNOlrXoeIsZBZ1Wg/4wMeqHz3TTT26PNA0O21lBrTj81
	 u4d2jChp2nXPeyE+gPXzC9MefJsa7cISHzr2iaCtbzGuaVYhEdRUeyDu9kxnrydwMm
	 Xn0ebRE24M2/Ao9sRBKjHHLEdcntekisBhWjcyLII6aJ6d+eTgz3iRELqI7Msfk6ya
	 cWa/tRPkLJN6A==
Date: Mon, 14 Dec 2026 13:39:04 +0000
From: Mark Brown <broonie@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the arm64 tree
Message-ID: <ax_xeFs_1xgORY6F@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="E5zqYpSkrkm/MOQZ"
Content-Disposition: inline


--E5zqYpSkrkm/MOQZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  4f3eecbb246f5 ("arm_mpam: Fix the RIS index range check in mpam_ris_create_locked")

Fixes tag

  Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures  for firmware described ris")

has these problem(s):

  - Subject does not match target commit subject
    Just use
	git log -1 --format='Fixes: %h ("%s")'

--E5zqYpSkrkm/MOQZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8XcACgkQJNaLcl1U
h9D0Vgf7Bhp41eLZoO3gE0oNlUVvvGICTs4pri0S1e7v05+zqRCn0W3tT20xYsvi
24D9WpEcOMqbMngxWyznCCwDqQ49Qc+c2xL3dkUCZKF53bS/5Rc5yk1y0NW0tt59
6vphCUYkprYYHKPgPV1BFaCLinBfJ7PoWzqTGdn280wHaeNsrO/IjD7utW7JREsV
xx1lsIhBpvK/5t1PwuycgEU7gMhVn+7XQrgSnk72CrEM80XJOixl8iL/SweVnLb1
WzUWH7Hs7eDCDUm/GkY8grWKBvI6l6+SMKMIvIsxhj7sNZOPJmBLNU86NtxaTbUh
MrCpLiTsIbvcybPwfh4owRY0cQ5Ziw==
=fpld
-----END PGP SIGNATURE-----

--E5zqYpSkrkm/MOQZ--
