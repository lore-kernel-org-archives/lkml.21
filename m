Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397869;
	b=pLLCw6TKE0Z3yo9yeH/dwwHTAM7viW40kWVIteTZi3XRd77qG3muai7iH81yWLXJIJRX
	 6ypRGuLt8QjNTvrvo/TYSyQ3zW38Lz1+b4Iju87d855JbwnbFJObO2VWjo2nJ3cMPFicP
	 mbVRk+IOe4K91jm0DWmwbkpsCPiVNqv6r9j0RDoKWyT7WtDQKdmlGMoeV6i8F0PVEUJsX
	 RkeImMh9oE0rk43oiXfdHBo4Tr60twdQ20ZjzlxJ4lClQ9NiAB7KGQYRsVZNX7FCbqQki
	 9zxYcRE1eUqEmv3Qib6lm574NZx/SxIN5BYArXz0FniQGkdaOB4uo6l+o0AIyrHM5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397869;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=NbF2PV4OsUdx4DUZAsZZ6vAyjf0khVqZZVFtqTPpvlc=;
	b=XQ+kbouFC99mcbBtQkCiZCtYtqx+8L2QNvZfipC27o48IkFJBuVEcjBdgBNhGxKeMmTL
	 niG2xN4sxcqoIrH+sHTIj5+BnxP0jLIosbND/wC/t0Up4HcRqo6OsA6DiWBcfgInm4Wjj
	 Bg8PX1gt8YsbZaUzgH1+3DQlD5HEhR5J5HMrwsV6sAmURPQ7CG5aQ1q5G19/umgUXEzp7
	 c7NqH6gs6lXr3yR4+a+TSAO4fnxKK9fGCpsL8yrXSCcZVdfNjOzEnVlFtnLd0Ghid1b1c
	 Ijqvv5z+tY1/hMmNFFNBr2wOMSs4lGEQpWqRAB3zEFBuGsLE+z33eO/IB+IHQDb1aPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUThWLXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C72606A322;
	Fri,  4 Dec 2026 15:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUThWLXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C30E1F000C2;
	Fri,  4 Dec 2026 15:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397869;
	bh=NbF2PV4OsUdx4DUZAsZZ6vAyjf0khVqZZVFtqTPpvlc=;
	h=Date:From:To:Cc:Subject;
	b=OUThWLXGMebiuo4qOfr8atOQxQnSlVwyeY2xpuVhM39palcOB7wyB7RYMSi9tM2IH
	 RhW7sb0WQMKwj3aN+VAib75isldPrPwWtfOr/40+F6nzcxd4WrUw7r0SwvWZ1GQsHT
	 h8fMd/twjJmj6AElgUjT0EiCzfey9zREvmfO5PvyiavSMRSq84H4eNiraezOs13NB9
	 v9+EpPEYDM7houPjfHSBKOcLv5/uuuDUTimlvG2JTnqsTu3b3Cd/TqPxwzLLSayobr
	 sSKHibfh7mjZw2hlPipTPSUl5YH8xtClc8Uar5hKcmP3ZMFH5gMAWYruN/e7KimU2B
	 LYkKznniFKWAQ==
Date: Fri, 4 Dec 2026 15:24:25 +0000
From: Mark Brown <broonie@kernel.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the vhost tree
Message-ID: <axLbKbYtJsIw8iis@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MIGhHTbqZe3kXQdG"
Content-Disposition: inline


--MIGhHTbqZe3kXQdG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  d849109353abb ("nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails")

is missing a Signed-off-by from its committer

--MIGhHTbqZe3kXQdG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS2ygACgkQJNaLcl1U
h9ABKAf9FrEN2b3ZXM/xBySu8dlt0nKrXhVyscNRNKv+cjE0iAFB2HIkW+sxCjAs
qDmgQsWlvWN+9akuMu3o013/uTzk5UaI0HCIgN7MhBJsjzRptwh6RKin5jYT7L8n
07YNH7oUu2znPAJ5PP+UHThyyOmdhQF58+/kk9ws6lwao9S8FPFao0thN6Tye/Xk
xJZ0w5x9D3XVfaYjDmYs2v2ovt+O6maBf7xsgnR5VhROqUpF4yQdeINj5S1uohpb
xyyvnSg24nPve7AhH0aocathB3WDoVKj9mn4T7nsAnCyBeV/E/pwwkq7QvaGPNAc
ZMLCVJkAL86tSKXqiHfzz/6dWZFgrQ==
=XIM9
-----END PGP SIGNATURE-----

--MIGhHTbqZe3kXQdG--
