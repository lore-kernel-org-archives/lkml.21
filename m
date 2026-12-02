Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211933;
	b=EVBbWp11WTb1iJOS/+y2zkBbwJ3SQbcklT93/hrYJuHodNKZnT1x1thSjeNirxwSUobk
	 GsIlkdCGSYlXw6+xxL1FZ7nixhRkEoDDzPWCD2WrACjUXrIbmbi4Uerm6UCzG7IbMI7+c
	 KS3MSo9wSdGlJ5hrHZAzZuwOpzmxufdvGqnVCfkbWfbKV3uf15C4/bDBwlHVIZxUrLqr+
	 fSHG/RVQhkYNJZpLv3rCLMovjFgxYcLUFKts/KUiN/Sdvm+7OQl9g21Axl612StW5kVE0
	 Kmd6wq+Y/kgz1rDgr4qickpCml5PXREFD/g+XulZUadhEpAOp6tprSoYbqSsLmRG+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=IWMm0ew1DI/rs9D8cOEfhhINlIFY3VhyNTzE8aIAIb8=;
	b=qnKb3hHMR7uIjPOKGmatbZzFG209wZ7JhHxpsmX+lUPYMJGertf5Gl6A2VsT8q/0fLzb
	 iXtyzsId80LDqV2WMkd5ObQLB4cqsCTg6w6HebvdghCEzEbAG7KyAxAc3sib9bg7vmpDN
	 kMrAGlYinRfmF5id2ZhmYKtmm5HbNNcOrWcAII2r8SS/d12SOJ+3tNHinJIfUKKJlsc+M
	 oZgApHdrMxs/ijpE9LqfB2V8GA3TFSEWD+Aop3yVYDt3bfmYPH0nvHRWiHUVypO2t9xfC
	 hbaJ1aPnf+zPSMB7dfLritHMjGFMhcVUlHWImsshj8rmvg+8BKIfOiqxaxsXuQzG0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FGbM5b/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C064606A322;
	Wed,  2 Dec 2026 11:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGbM5b/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605681F00897;
	Wed,  2 Dec 2026 11:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211933;
	bh=IWMm0ew1DI/rs9D8cOEfhhINlIFY3VhyNTzE8aIAIb8=;
	h=Date:From:To:Cc:Subject;
	b=FGbM5b/Nw3SQJjO5JTAO7hs7bBAsblMt1qEP07DqahAudpPQSPLHUO+3yYL0je7B4
	 ja3IEBxr4OWznKCMa6pTBxuWhkX11QE19iAoPUxmthHZPRNmnlOVZTxDPk/BKyJjyI
	 xGrH53CbwukpaDrmvuRSw23DaHxVRwUbgDuMga+ixlf19wCytxXkhoKYe0mYI79ynV
	 Erhoh/KemYRU7LAGTQVBa9kWUdJHPnWAhC4Kxt+Wew8KCM4mDEQsdrMV43SmjGR7ZR
	 L42PuinZ1DXdEhh/WjUybpISJiOet/DyE3jw5Z2kA28W/F6l85c7LQffW3KnFUGiRk
	 HPa5fKk7D5Vlg==
Date: Wed, 2 Dec 2026 11:45:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Bartosz Golaszewski <brgl@bgdev.pl>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the gpio-brgl-fixes tree
Message-ID: <axAE2fg1a65qQwvr@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="V9eyn66S9F9ZyhHQ"
Content-Disposition: inline


--V9eyn66S9F9ZyhHQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  f8e9a003d08ed ("gpio: avoid undersized array bitmap in get fastpath")

is missing a Signed-off-by from its author

--V9eyn66S9F9ZyhHQ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQBNkACgkQJNaLcl1U
h9DODQf9H3F8dznGmfQz+7jwWUC9xohvUmAqqrkuvooCOG+lwPy2lvjptuzOJ1EU
dqatkDs4lsJrfjdI0KqtOa17nBQOZ5h5TeT/blt9M75oM8FIHOCsw0bp4z6T5nkW
9/vxnITG6698jNMTndHs3ioyVkduVQ1C2WRv0HnZOMJebcXaS7TSonllZLxdU4HE
94Qcfdx0MGyfkZ/Mymllkiu7yZgwpUPsZ2SX0kheFaH1D93FKZKKZ2i1SqJTbFQz
s5yNFZ6Syz1i6ufErUKOa257LCDfwpnyB+gs6Zpl+64gS/GaHRlwkkzMaI+9Otaj
VMOjinq+R4K7dLjmNklzaPES0mo0SA==
=ozAG
-----END PGP SIGNATURE-----

--V9eyn66S9F9ZyhHQ--
