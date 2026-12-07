Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651235;
	b=A3hqMJNbqaDsWjjx8KpfnHbod9wPMFbpEXZDBpa76ycgAz9LwBJQs86xI0r6KN/38n8o
	 LeOs4hlwziwqdIgIZWT7aBySQa5ivPU+6W2ZcVH9oYih7+APOcH3S+RrdIMxETVkzMkVI
	 9NB2bDCxz2zyaU8ROxrhebFrFlrcMRUCqzduaOqKJ6i6f+2hkFX/OYLB3OQaR9ZDZnUN/
	 fjmhMcKcpa8mmECW8/YnlVvNK8wpll79WW+9O+IdG4tp5e+h8com27Xx2sY0IjQJBEZdH
	 GnRYkIlib/OnriBW5v1wXTK5KVpjj4KlVP5Yx4//NDb8MyjnyuVsaGrHjkv8jcWE4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=VK4db9fFt3bquyBHiXAx9eHqKEx4KGq+puY4zH+MTLU=;
	b=P6+uVxC+PwTUb5876eHAEzIiwoxfu8Dg//6TA5mOZeJ9VJsCvrIk7iiO0aRmjc8u1ysZ
	 VyOC1i9CkdzsbyaA1PEHp64hxnqD92BQFee45gWtCsO2sOAXuUk/v24aF1OOmFplwZJbS
	 9ITAv9qoITkdpwdAm1daOk9C6FCB/fonVTP+B0hXrbJB+gDDPEzJYaYMhtmxQlgi7z+7F
	 FsUx+7YAHfDzIOmtWyFqzsZc5VIuFLG3YTYlIMvdZKDJKC97qSPJb6LZDTJPOExftL/Iw
	 rOw8ct0qBgTtAKshWxMwyHBWydVA9Z6cI3NG0Gm8syy+yw+kzrr7zRNdt/Kzj3FK82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1LU3LaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6088A606A32D;
	Mon,  7 Dec 2026 13:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1LU3LaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536951F00A11;
	Mon,  7 Dec 2026 13:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651235;
	bh=VK4db9fFt3bquyBHiXAx9eHqKEx4KGq+puY4zH+MTLU=;
	h=Date:From:To:Cc:Subject;
	b=L1LU3LaCuOr4Ltp+8xQdR3T4pfr3h8qLJTqOBQh7NuQ6RZ9rYVKxUfoSSgiMlEZve
	 PzsOvVM/w41uxkkemdFYfrCT+TEFyxtPZw0QnvcLH9xDq+Pw5ufcORAaBhiZXcRgPp
	 cItMty5EluJGYLlkucJUgyTFOS6JR+vx0lg+567Qj+RqyFJkqnmVm1jBVyt2QIXAQD
	 8cF7b+1FZL3o6IYoYnhVbJCHcC5pJRLm+K3BT3OhvoWk02mJpAZCCk0IWwZKHJWpig
	 i5+lHIQIIT7a2MmrXT4cRr18vm21ujR+H/HOxnj5YgGpsArGlV9OQcYGjGZsdhxm3p
	 ysKOAoyeZuLgA==
Date: Mon, 7 Dec 2026 13:47:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-msm-lumag tree
Message-ID: <axa433R1HxvMzz7G@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="qTWIOO3DjVGHcbiG"
Content-Disposition: inline


--qTWIOO3DjVGHcbiG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--qTWIOO3DjVGHcbiG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWuN8ACgkQJNaLcl1U
h9Co6Qf+IWhJlpYCgxlzwC2rzcaMgLnscu6cthdFiw5RWSTh3XnEdXFlTMfIRGTq
S0bqZhh8tolrN/1OxhcllAzigq2KBycdlhTe1csQYQgd9RZ4DlT6eYBEEW9ltU28
6xJ6gMI0YYVBX0sJ9oJJCtmXk9Sj8lgTdxthPFF60NPAVEtFrVE684Bnjs9Mh5FQ
TTaxZ011+P/ANdnEU61vWZoYl5SR5Y2Pz4OXQ+tF3OYBPEgxcEFa9tif2ff8uzYP
Erf0XrLKSlZR7y2pfamQc/wRF+CaJNYzmkU2sXmFNyuP/c2t48IJ7UXGMm+bNoLV
UQUGwUXbOxJoC8ytwvtCvPoGChZosQ==
=2Jpf
-----END PGP SIGNATURE-----

--qTWIOO3DjVGHcbiG--
