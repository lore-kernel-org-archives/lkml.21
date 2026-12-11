Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999711;
	b=ESlG3gGmmzyfP+8vHnxIvO0glD/Uhee/Wu62C1dd4XhjbfYWJ2swv1JIw4zjswfwzlrH
	 uOMv4goksV1r4BUoRJtZD4f9A0dl/7BhGFEfz1ui+eOsbGykI76cHovCnyv5a4xqu8Hvz
	 /XtHPvo/3PG4L2BEN0bCQO5QtXVyZwAXq0W0J72iulA9AaIYfi3ln3MsqGn17NYb81lpG
	 EHROo2yEjonW5VPtfl0lh33QCkYTRN9/V/WTcXGTxsoJnaJQVwaZUogdPXvewoc1iCcVo
	 AR+0V5qKg5vTY/+L7m5OdwolFjwQhD6QSoUjbFcz7gJfzoKpE1nLuZONy++vM1Rl8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999711;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ZMM+Dtxfyi6chkdF5q7++k5u9O7ICoXnK9HvnI4tgsg=;
	b=ZJoJcfXwP3w3dd8lG5M4qIE6S9hvsf3Fsxto7otQulV2ufKooKoLQToAZAV3Dm8+XIA7
	 rm9Gk/dTK0Yic1njXcYSCkO7zrui099KhYQYGKTdoDAJ8MHi04ftcZ/C6SamtrzUolfhL
	 F1N3bi/KalGw1aW9Kt++Xx1RorU3j51vzvAzv7fSdeLo+aQ1unaJFQausjqEaassHvgmE
	 Oww9oIQXKJKjTKpjHw7KsCs9ki8Q9zhJ5/lS0xPv9HihhE7MshTAMKfrhS26bBNxWkgUZ
	 TDQD16W+hTdnWwg7DDrZKan3mcrNw88AZDRd5ToXiAAfqVE5pyjy1nLJxHgdBtTOeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9nmZf7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92926606A336;
	Fri, 11 Dec 2026 14:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9nmZf7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDFD1F01564;
	Fri, 11 Dec 2026 14:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999711;
	bh=ZMM+Dtxfyi6chkdF5q7++k5u9O7ICoXnK9HvnI4tgsg=;
	h=Date:From:To:Cc:Subject;
	b=a9nmZf7VUz5uwGNP5gDDqSn8zcz7sBSWp9ulB1pinVS+lewJomiQ7rbiGW2PbJS3S
	 Nse74dFIsmqbcpI3Has8GAirjaatmHnt5tM6xTk0GTljEMu8cqmlr2JRDFVQQBdDuv
	 QqCR1THl3SiSvpozRpuSITIyxG6ih+mfeOYmnZ4C8IQJ0fiKol+NTWRjIAVGDqqPmt
	 so/he8h4+aJnqqpCa3Ejj52QEybKp19LCL+eD+TrGK2skYt4lFzdUUpIgW6zAqzJP0
	 +NT4lrcv1ehM1gtfz3LD4POTT3ltTQQWAJbOEkMe1Y8vKYrAXaTrUw8EtHIieWwb7i
	 UuuAZ+ZJpMR/Q==
Date: Fri, 11 Dec 2026 14:35:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the pmdomain tree
Message-ID: <axwKGyr-G_p1b16m@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="0usw1/KsoMe8BQE6"
Content-Disposition: inline


--0usw1/KsoMe8BQE6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  2625f1ed25d0a ("pmdomain: rockchip: remove subdomain links before the domains on error")

is missing a Signed-off-by from its committer

--0usw1/KsoMe8BQE6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscChsACgkQJNaLcl1U
h9DdKgf9HJ7iM4z0bNEyHTvC8PHfOmc6OjPBPTP+C8J4lgbn+5TmYA3nRO+m2tsD
5UjehIZOsp8m/tkIBEuW2DzBPFP13tLOuh0SHnwu3nHcgtKNUz/XDdFuv0dct58/
65hPLuo1pKzyBOnh/Qa6Nw8ygn15/ke2LTR4Ubhd9ZAMgISmWbKr4/AB35bDHuSX
ATsoKReD0oKph6JIuJ/vHLVZ60ofZHFLZMmw6qGVlQB0THbXtZd0Ybit1s/o9olW
OrtxuUPm5uZEBb8vhlOK99r7Bh62WDYpxpCq7gZxprlMeK95+8NBEqvWTMEKQBRE
L5raciCRXKVXPEgHiHzzI6RoXIBFcQ==
=S+U9
-----END PGP SIGNATURE-----

--0usw1/KsoMe8BQE6--
