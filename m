Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343171;
	b=oZSmWa+nBwu2tvN4PPmW6UCkjBhaj4ihguBCKvVp89ZBH0pvPTkZLTD4aXpeuDZ7+x3r
	 dOS+tNQ/zQliBKrf8dB1Tl8c8U3gPza3NVyem0p+s0HKbtfp9QE7YJ7RBNaimELQE56Yd
	 2wiWi7q3hqulbKKh/efeH89Vrk8gOY/1SDSYD8c37gn/AXGZCwuNwMsPWhTcTUWoUvVPy
	 vG7QK3PhhFGBl4INK+3zIqXAa+uQTiBHuCz8TTX/kX/pBTHM0Sq55MKj69QPUFq/XaaUe
	 h/rvlO+EUU1oeKAX8KUfYwv045MlkxGeobw0HjjzbIOCYhM41cS9CGrfj0+xxA/yfVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=MNAQmUC4HEzBFAp4qWS70MtwPCMHG950oZ9fmZaymgo=;
	b=vDtoZoxNoJrGZssU4n2YKiW+h6ffmXHhQb44mF1F2JVq966FauNruwbT3zwNbxf794ys
	 e1wTSOmak3k+muzFW5oX1kt+IDgy7rMILzj6x77rc8H1MtcLqVudtf/tbc4r9EnA3dV1d
	 5qPZT2SP5yCqTEcrfR04+ijVRjuNwGGbF11mC3YB8vkQ7FJLtG/TmE7i+Q3Sc3G6oDKF2
	 VcOfLffD6ZKi1FbTuAvWhtJGTdlG31OwW5GDKntgN1Cym9eahqya2RZHJGL4oQt/iZP52
	 yjFOyhFaRvMD+vGI2foE3+QVwmnrhYFPYWcwgW3QlCbTEH00PCMjgNvyYF4tETyp8Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3w221Zs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE579606A682;
	Tue, 15 Dec 2026 13:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3w221Zs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5CD1F01568;
	Tue, 15 Dec 2026 13:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343171;
	bh=MNAQmUC4HEzBFAp4qWS70MtwPCMHG950oZ9fmZaymgo=;
	h=Date:From:To:Cc:Subject;
	b=S3w221ZseryCex3QQ8UIHwDOgsx7eLEIVbAxfKCM1n7jrGCVw4O28D2dNffySryFE
	 oR13DFn7GYzGxKB1QxV8KGZXQQ6p6ZS6zydkJB1qkP2+hLe0loAxpgox02TIUQOFOt
	 MbqVU1iZT25ktsIxan+CC/ENYgPvJ7QN1MZEigu0IltR8xNfYGKXYtjznx3LPs9LXr
	 QNWEws2dtxSvLm+/Q8zZgyrJZY1HRxlGnf4hHr+OlpHurSaoj2uzFf/bfHxU2PCkvT
	 buVZlyGpaD5sMg+lSTV5X37fkLCMn2YXG7ydxpb//oSLO9E5s0p9rUL/dUdoKj/g14
	 4Db+rJNkJ0U5Q==
Date: Tue, 15 Dec 2026 13:59:27 +0000
From: Mark Brown <broonie@kernel.org>
To: Wei Liu <wei.liu@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the hyperv tree
Message-ID: <ayFHv7KcN39ZABFh@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="+UzEl09VMOU4vNh1"
Content-Disposition: inline


--+UzEl09VMOU4vNh1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  9dbfb5af168c9 ("mshv: add ioctl to get hypervisor system properties")
  9b73dc713f149 ("mshv_vtl: Add a per-CPU transition statistics ioctl")
  48c9f826809f6 ("mshv: Change parameter passing to hv_call_create_partition()")

are missing a Signed-off-by from their committers

--+UzEl09VMOU4vNh1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshR78ACgkQJNaLcl1U
h9CLBgf+MkR9pFmJ8SseIfpv9jU9lXBSjg9zM3/KaJRkUrUatbVmMlR/zcDj0HYl
t1zGrM9pWAue/4JOYzIL5cAmXg82nOgxwOaSXhx77DtdCQEEQEbYmH6H2wb7OutX
pKqAeqKqSnDwsF7bwsoPk9UT8oLhaexqa/vKc4z3G1XA/rP9JvUh8jAvXMDhmmnF
nb/CKnN7ugocg2uvexnLBo4arIATv3BereYn4cyvmXi6W+mTFoPtnvMcQDnndO/c
StP5AANsok3yIH0SxukaOJh1jZwDX1T4M6fU1b+JgAurxYkaR/gi4p1hdWUhEy3v
sM9LpKnhghqRE7qJCi0C8gebMD1P5A==
=6wcq
-----END PGP SIGNATURE-----

--+UzEl09VMOU4vNh1--
