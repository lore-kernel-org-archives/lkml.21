Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946354;
	b=QhkdeaMmnD9DKgIoRlrYO3+dWiRLNvwbZkFSycPnd3hnBzCgvWnYwF/ABksbvVs+Lwu3
	 cCbXU1BKCNv7OS0Krv6J49+/CAauNdJ6MArrGWvytJJlRWwl1MQxQ9/dqLx/12S7vpMGV
	 SvwLu+LUoAillADYx5Eu6T3AnYcEQo59Neal9B0X3q+J8F34mf61IEqBENogWEW52n7Ag
	 5/UH4xrcMqhgulY5m87dv2BA1c/V9M/MrmFVcMZvEyxPg6YzIqwvEFdQv5Noeshe+V97e
	 48ki7AQMKnNnlkBDKUyI2zfvBisJnpDGIfCGTpXpQZyWqxDIn6MRp3+hRZM9ruVZb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946354;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Tgo/t3+KczBR2eoUJDI8De3h9ojDQeSNtdqgdMUII+o=;
	b=E9K681x6VNbwCK0+YM04wUZFcv/yvZCBnOuortZwt/nPTr6qhwiWcsdyULpir4vihTz2
	 3a50j9YmD7y3CpfT3Sq4cQi4ar7dT/SPOZ+rEj0yL2W6LBedcgKUeBZQZJ5NTnCAcgwsk
	 eIwoGLZ7m9VeRFJyRH5i6cn3s/oG5JqtibAS9ythDf+3Z3YRK/6vGgEw0xu/T76jY6pW9
	 0kiqiJGKRG/kF6rRYoRMrdMPeQBac+SB0+ner5r0szzFO0nVgfP5SNdJkZEN2F7l8YghM
	 WdoErOr4Iz/zMFqpgSmFQny8SeRuOZjbEEXe3ZXFwEYxOl2sjyF4m0LJrP5SBlsMoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQdtFUE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A906C606A31A;
	Tue, 22 Dec 2026 13:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQdtFUE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FCB1F000DA;
	Tue, 22 Dec 2026 13:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946354;
	bh=Tgo/t3+KczBR2eoUJDI8De3h9ojDQeSNtdqgdMUII+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hQdtFUE2Ei0aoOSeESEVsGaermgTSCkloBs3NLpxhuL7g78uf1MncpksvAxKthYWg
	 YgPR7uIvo6X18fvUHknLpV9DX/bo4KWeCceUdT1G1jLWn+fjZynT5b4GvLcvsr/64E
	 rQ4e5DRYisRGlJUaAtD2pQwuet8SWweULFezEb7r8xJyG1Fep+rEtE365a4Oii9z4n
	 qjEU8tfoC8n5ZXTGZIuTR7mRsuz/SQiZqjIHQvQMRb1eXrJoZWOZhxPEuUt3WggsnH
	 LOygHcOdAHKyvqCv/PjZkeLcrkduvZ2IPxi//vU5x+PKWZETHrmVRbgMf86YZkHDCP
	 tMIRxQb00i+Ug==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BED9A39F5C47; Tue, 22 Dec 2026 13:32:21 +0000 (GMT)
Date: Tue, 22 Dec 2026 13:32:21 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@redhat.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	DRI <dri-devel@lists.freedesktop.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
Message-ID: <7553a6fe-b8b8-4197-9722-cb881f55b713@sirena.org.uk>
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
 <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
 <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Dveczn6Pfq9yGBFy"
Content-Disposition: inline
In-Reply-To: <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
X-Cookie: Phasers locked on target, Captain.


--Dveczn6Pfq9yGBFy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 09:38:31PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 9:34 PM CET, David Airlie wrote:
> > I don't think this problem is in drm-tip, but we get a silent merge
> > conflict when merging into Linus tree which has to be solved on his
> > end.

> I think it was, I checked when I received Mark's mail. AFAICS, it was
> immidiately fixed by commit eb0220c1e994 ("drm-next merge fix: drop duplicate
> amdgpu_vm_flush_entities definition") in drm-tip/rerere-cache.

Yeah, I verified that the issue was present in the source tree before
reporting since it was so obviously a merge issue.

--Dveczn6Pfq9yGBFy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayp74QAKCRAv73Ows9A4
ieYfAP9B75YGnj43PBa3apJ7LGhZ9PanT3roOu9tvj3L8BW5kQD+K39N6F/tqiKe
5EtJH9gOIxpXjddgyIn7t1IK9ukSRAE=
=bYB2
-----END PGP SIGNATURE-----

--Dveczn6Pfq9yGBFy--
