Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388795;
	b=gN+4ntVW1RyGD6bigUTQg8TVvlla5/KkhIgE9cNFfXyZMS0IMksum0VhrFsqT1KXzpoV
	 fIG8AsIAn7pWXE4N71gw0j/3EmRmGGvVwAvmCskViHHJFML7FU+XTfE7rpC95rWxCxGb+
	 eRTXtIqsBSU45dHccweg4pfH/gJfvhX+YEM4O3RH+cYVIftvPHlofX4mzzLBAXzgnrraz
	 0CRJ1mNjmZ93R7QtEKTVU8aQhqKKu7AE2mHFu0IOr6OEeGjY3Rqd21pofjai5l8UtG1Rr
	 wpL0tGoFePYljd6EF4i6qwVtf4Dns5DmhBl7BdLPRtSB50woMzOkk2gq6fT45smx+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=YeLWsTotPwZ7jipLpOMxlU13p5cSFqoU+c3ZmJLahIA=;
	b=q1NnFqe1Iyi78YJCJlyibXUTk6dbNv1LLuqnY2sLJr+qyaeMg34Wr1Bj8L1an3H2RNrS
	 aWZ/FDG8qB/OvUzgTOWA7KN66ne8Af316VWn1GdSa8QZEJkcvxxidJE/Ps6yQaKNeqOyN
	 BWYOorS4QNH4fhU/8HNTFbyloVBJKxQwN8DwGdJl3nvJwFfGnaLwtOt8md24SW8+2BR7/
	 haB4aKcupGD1T0waDrZjQjGqBvVLkAB5ZwPxE4Rgb0AGQqNnQMhwnBC2KCXcuZ5O8GJQN
	 yZV9QHyOzk08U0stLDxfCV82sV3CSjNaB5gXOyVhZgLPs39CRqd3XwwipVkbtzitJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lb91dt3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18A6606A32C;
	Fri,  4 Dec 2026 12:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lb91dt3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A381F00931;
	Fri,  4 Dec 2026 12:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388795;
	bh=YeLWsTotPwZ7jipLpOMxlU13p5cSFqoU+c3ZmJLahIA=;
	h=Date:From:To:Cc:Subject;
	b=Lb91dt3eLLIyoZLZ9yO0m6CvjgnZQWZZCe2uEnRhHJI95NErnjcE1LQL7qzT/qfJS
	 nBRbayAv46cjumrMWmu3hnGOjwYQ+j2WpDcdboJO8ic2ST0IgbnSQdd3a/tmXOGd2K
	 Wwkeyf3RUZ7WJDyvW9DxClzvn3bud49X2TKg+V4E4/s1098kwuX9fA8Wd4Jdnhh/tT
	 Ch9snKzRI1030AAoE6yQ18fwE/Ap/2h4S5gioLTp512NKm1wy5rLG7vF9P7Os/oJkt
	 QmagS9jH26BvG0tY/dwUSNWEWVuVu+sBFPNXTKRC6m6lYUy64M8G2kEcyDfmksb7KN
	 dwnCV+MHpu7zA==
Date: Fri, 4 Dec 2026 12:53:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the kvm-x86 tree
Message-ID: <axK3uIq17KpkKyQU@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MCgfLIaXpnre1TZy"
Content-Disposition: inline


--MCgfLIaXpnre1TZy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  f2579e5bc64c8 ("KVM: selftests: Make the x86 SSE register helpers volatile")

is missing a Signed-off-by from its committer

--MCgfLIaXpnre1TZy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsSt7cACgkQJNaLcl1U
h9AwTwf9EO9yT57Q3FCdxGIAauigWkBbEmaTUjCXnDB1ZOnGLfDhjPmkIhUnhDdQ
v66xAEGbXOEejOPYsD67mhhBW7Y/ZuuOsLRulpLGuL8RCW3xbaY7GTAzZIGTo6Bf
/hZ+XY46+R2q3eUz0jmhuMMIHzGUAXrjGQoyWIEVN12V6UQJoFUWCSDbuVG8RiC8
g+gpzkPIdhV8x6lig0/2NTT/zFQp25yS3r6ZtxEJhVcW4S4N66fZfTztXz1/yxb6
+aqdp2GcGsv3ebxv+CQyt6bnk34AF3s+p1gtLwPNHrFBHbAp7mM5SJBYKoS3RvqF
wvSznCp2nRduHGwwlO8tlknhqybqHQ==
=lInD
-----END PGP SIGNATURE-----

--MCgfLIaXpnre1TZy--
