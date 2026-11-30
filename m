Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058264;
	b=BrH4uG62QbDQNCLJJVsTrWt0BKv0zXEEf71a6JYjBX+npUd8HtzlQ1W15ECaCG/nvCeI
	 jGM3G/XwN+u/bFyc2J7TFMdyWxZJ57N7qYaJ69L0BlLoJdmoRJTFS5vbg1b7yQ/1UTnjW
	 WEFpUc1+as9U0GmvnBCm0l/yHkqZJN1m3hs9IeLuPe1hwm5V972CjKewuWhiLcvu3ATa3
	 jKLs2o52dizr/+2K4nZ1tq1oA8hrMv4byTMOJFJ15iiJ7P/TaFLJ41gP4Lola+novuy7f
	 UJ33h4G5Pj/MSP6pyn181SGZgaoIaUF6YxCd7FLIsfwVllWdhjZhc5Dxy/JpGiAfzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=oeJ/qwzbSCixQYB0bjijPguB8ue5KztJa1gaxbLRiGQ=;
	b=C6b5yRr0xCv/doLVu8GSvztYErCfMZKRSRQZpc386AkyjElHGNN0a8a1bPhZTn4OBp+a
	 9a303Va6KeX43J29E+3msS5pYtFppbK/O6IXvtgmcn7sj2OenERf4HybiCJ6EG9V718cH
	 Q4+5iYeqECRDKIUH0BgBD3PC84z1CUDOlOlLrlMWxu72RFntZpm9NI/LWq1ViBvPcVhyU
	 hckRaJYpQ0rfdDDhWtS/Dndf8OyMxGUleVFkDWJ+i8CxdpUFhY6+/oN/PsQjLvgy2Ba9Q
	 F+EF0XEZ56D4XVi6NjANzMvAx/DfjtA/xejoqzI6deRwopdOz1OlM9scSBugyL/5Rlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J22GB0uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D6D606A327;
	Mon, 30 Nov 2026 17:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J22GB0uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3829F1F00923;
	Mon, 30 Nov 2026 17:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058264;
	bh=oeJ/qwzbSCixQYB0bjijPguB8ue5KztJa1gaxbLRiGQ=;
	h=Date:From:To:Cc:Subject;
	b=J22GB0uK9mPm6DLhRg/+PF0Ee9cQWULHS51ua5znk5g9U+32ONRBwYpAetgN+ta0v
	 zZrRRAYr8K/WL4V9pr3vFDdDlxIZx5UkuI6I0ECrq2FCVzW5d6zH8orDgtnAPKdxQR
	 Ousyl/BccoHf0k4zuRJbD5zrH2ZrUtsUXsKiYkzFEG/sne+WUEQlfXPhzovuR3/0FX
	 8PhqrgAx2/benS9Pggbx0cr5FyL0DlSxjRNPnE1gA/DihLrR/JJZ4esfA/9ZW7cXHk
	 5PGNGH36NHPq237vmVv3J9oPjN6TQ7qAvKGr2RThvNn3O3a0gTSXw+39kpoM375HhV
	 8bahxAoz1fruA==
Date: Mon, 30 Nov 2026 17:04:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the mfd tree
Message-ID: <aw2slK54CQgbSUcL@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="dlU2fA3idNYvVGJr"
Content-Disposition: inline


--dlU2fA3idNYvVGJr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the mfd tree, today's linux-next build (x86_64 allmodconfig)
failed like this:

/tmp/next/build/drivers/mfd/cs42l43.c:546:2: error: call to undeclared function 'sdw_slave_signal_unattach'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  546 |         sdw_slave_signal_unattach(cs42l43->sdw);
      |         ^
1 error generated.

Caused by commit

   54b3632c8ec08 (mfd: cs42l43: Move to core detach helper)

I have used the tree from next-20261127 instead.

--dlU2fA3idNYvVGJr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNrJMACgkQJNaLcl1U
h9AStwf/eLLSo9oOEX05iakqCO5CKY1L5q6VpVobL9lcEYNb7fnb14gz8Mpac9Yw
8zup0txnX24ZxYdVZcYqcvuwFDMllr9tmpeWJTcm3vGNOKfOIP7/94KN7YvVb94B
/XM87cdHgjAFDAGL+f5aqYMFIFlo+ORs0H1yhfZmctygLVjUAyKvtZMhj4p9qx54
c9JXadNvubhcKSqBjvIohc4WxAjBsnG3a3vpNGNr+6LQLuVNwBv5cfoVjDC165Oc
KArImx+H2LMLUMPVVyfLJ37nHoUrVnFEmNBblUS3bIQpnjLfa/PoSVOubOPw5axo
AO4tiGtT5a4yth7N81DeYU5IYx8WlQ==
=JDRU
-----END PGP SIGNATURE-----

--dlU2fA3idNYvVGJr--
