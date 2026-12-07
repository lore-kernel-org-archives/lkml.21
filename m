Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647831;
	b=eq80QEdfE8Y4k0ctrF0WMn+d3SoHlpE0/BpZeOlWyqZwQCQmbkCPOyMnwwyU/mUyuIRA
	 dGHORIUEaXDnlNHeScJ2nVtwFsONSgwIKsj6vsvuTmZd7UFn/Z5xLn2kwouTb2/llJ1An
	 Mcs+/ebbmPFrbWN/7D61lG1i7pPhKWry0oMX8DExcSyJEmCABHS/QM8tYnZ/HIG3a4Gje
	 p4K/kCnkL9eEEOiWClvGffz8DrgmoM0s5cT5YoYu/tEYNKUzIRdzHqPA0TRO1AdbldYXr
	 3xpigzoeRTntpsvzpLbvhSqOH3bih0D2y02jRcohxJFyRsZi/FIZOqMQuLpkv2tgkQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647831;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=HM+HUtcVxVsjbwe9+vIsL6sRCIuoLXCuxUUExNPDOz4=;
	b=wkiNnGOBCfWML1PDd3/BKghlym5GTVIJhqClGJymhBuGNzuRxsC5JsZ1dlxYxBhhhY5n
	 reju3jPqMWMXq4ybIE71SDFIGGYJnUjDefHgJqRD36pzuEsBvboLLpia5etiHE67de1VN
	 4pOFSRy29TjofjS5n7Sqcm32RR7XssH4PZf6R3DuTvNo0pVNv/D4Z7XEMmOC8YMYL43gB
	 DWkJW4NvE8nQXBPePbYHGtN6NdoNSUgs5skrEmVeoYy4ezRlYn+Ya5gbNyPv6q1j3DmRk
	 ygrpYH7Yt9+FSH9wti9RJklFnE6FXHtokQgIv9KweW/R4h9R0Og1ET1NIr8k1+i0ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDTNFgOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3858D606A31F;
	Mon,  7 Dec 2026 12:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDTNFgOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8621F00936;
	Mon,  7 Dec 2026 12:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647830;
	bh=HM+HUtcVxVsjbwe9+vIsL6sRCIuoLXCuxUUExNPDOz4=;
	h=Date:From:To:Cc:Subject;
	b=iDTNFgOQAGDTXzkJ2az9dGAGnHlRGRg2cIw/z76mY3IId0Wu9+F9hlJsPBL6SHm1d
	 GqYLbB/xHYBUCkJ0LzbhrlHhESyJmTRf1tVFhn1Vvx6sTMefuyWsqnJ5GqmAmNLe6R
	 NohgYKmS0yiqieuL34VxSIP4d+hUE4CDCTo2vF/iYz6COurIY7evBVu2gUBoIP+md8
	 OFmWCOotnEa4BDzuJGTkW+VD+6N89KC8Atr7NEfM0oDsCppdkI+HCrZdyqxvVgnt6k
	 cO8DwWez7p8XA4q9uooTSDCNBY1sKIJzbx5YyzKyAqTsY7kniGJMb+IceOw85FlWnk
	 eH5LsUhBzT39g==
Date: Mon, 7 Dec 2026 12:50:27 +0000
From: Mark Brown <broonie@kernel.org>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the ieee1394 tree
Message-ID: <axarky4tRO0YvjsG@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MbkzQBoWz+O5kAIU"
Content-Disposition: inline


--MbkzQBoWz+O5kAIU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  33fc113b2ccb4 ("firewire: core: use IS_REACHABLE() for modular KUnit tests")

is missing a Signed-off-by from its committer

--MbkzQBoWz+O5kAIU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWq5IACgkQJNaLcl1U
h9BmWwf/cQSgwwSp4vQS/5vexwtmYCdgj9BNjiAKh32RkSRBGwFr9t0r9xV4sAhZ
v2EaDbn4gezr+TOJX8xujQdLK01DeiXjdgXr/q/SaRZoyI5zHGJDFV1K/24doquN
TCntXmVZGDhmV9qUB+EtTY1//0yFlCLDOvtCkP4kkmM3lqcepcy8Xq//p0B/KJSS
uL5r4CjAEky0C9yazUQZNdRKX9yWRE0Yztl8Lf0DfEm4Hjh4dz/XEjJBpCwiWDj3
omR5SurbLwhc/VOByYOyr1SGighiIOCeXsp0IvQIoj469FeqY9JbeuIhsgwrNY7H
w+Z9jRuNDOZp866ty/IK2H9vYZv3RA==
=gy4W
-----END PGP SIGNATURE-----

--MbkzQBoWz+O5kAIU--
