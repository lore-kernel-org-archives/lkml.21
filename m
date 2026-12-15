Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354191;
	b=JBr6lNtbNZK0GYGy81tPoVIOjidJgnydmspn8wVwrDVO4Tj3NRGmGDvxWtoNyn0UFGSQ
	 l7jo41++X43s/bD3SYOy5/55gSFMQTR5ASwxkDYCNshi2tce9bVtrlzP+eNYK8/nUt0l6
	 FSrfIkKZROhYhXlX0R2kGwJ72Zx+MN98PXX409DiXRGq5aqUNVvjndVeqrg8bsK3YpwGr
	 rrejitjAXcQh3mod4S8R7cFlBIADUM7AkNGRyNdvY92ausexdEziBX/wpzM9H+N7LKfPO
	 HlEMcGG8++18MdERNZvO6LuOf5fdZRIEkHRC+24/5BW8IX3YkwHCXPVRhE8OSh+Nu0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354191;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j9UOCmJVE5E6WbBxsNf+CQf3IamBzPvSh+pGwSGP2/g=;
	b=iBE1qHmMXOzPVBXhO2vRD7DgeMcBHWK1f2xqRacLBFvcGX5ay1aZhH+ZR/RGz9kf2NMT
	 1XqOfDaVrhn/wYtkeqC6lUH0KOest8iF3tRmW6HTpjZnZ1YYglNKvpfjSTt0eu1nZI9Qv
	 V7bU9wwIap8j7tmJJIILq+uzPZYnOItxbBHLVcfO+kbsx6Jp+Ly1PSypEbdHrTMM3uhRH
	 1cWMeAz5LlI8UBHD6zXxq5ngfE9Nt5gFQIqnuAnXwxN6u+33JMHRSypnIB0L5VpRWZwkc
	 OZ/g2kC5AAQR7R8Qn8BP3aL6dW5jCLNnDxGUlSYd8TWifKSZ6pkZE6SvcvKmDXkuiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqIgq+3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E7F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqIgq+3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED781F00936;
	Tue, 15 Dec 2026 17:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354191;
	bh=j9UOCmJVE5E6WbBxsNf+CQf3IamBzPvSh+pGwSGP2/g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kqIgq+3ogz1Tl67EY09Abrcgo9zRUVr/IwVpJOWSXdsXcBITvo7ihzhNOQSPZjbwz
	 Ujz+vk+b8fKN3ilvCqjq2pFFvg/Lh9mjeJ0BcXgfAxj/GwnTT+Qc/J8xz4l9Q1WUNc
	 OFds4stWWXln+GFnU0wZS8qXZfL1XYgM7jq6oMQ4xCbaKxqDtiNHbN2C1uxtWW32B0
	 ztgeL6vYJVDbaEri4E/qLL3Ypgp6JP1qBYE1vYBZCJ5YMCQJPnm60OsnvJTsTJbATi
	 rFIW+3O3KG+S9ZIfoJb6sSYdi07l9UXcKqBYpj+0NA50QnCSAUIclpDkkO7u9ffRmt
	 DHcDRMUzk72WQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] regulator: core: report suspend states correctly
From: Mark Brown <broonie@kernel.org>
To: Chaosheng Qu <quchaosheng000406@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <1797343273.110868.107083561148464@gmail.com>
References: <1797343273.110868.107083561148464@gmail.com>
Date: Tue, 15 Dec 2026 17:03:06 +0000
Message-Id: <179735418677.5619.1602464399834261161.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=690; i=broonie@kernel.org;
 h=from:subject:message-id; bh=YAi5EAEDYnA5cZRvuQVxwgj+V19IhEWmznHYKoWe878=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVi05HveQPiFshGlS2g0VU+qTIrbNK7FKlKrnHZK1vf
 LD5fl+wo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMpMWVkuH9UM/xoWca6E6Wh
 dy6tUuY7eC3oy0W/52p1D01evmNT/s7I0D1f4sfbA/JTz72usA2v0xeLNwsQzJax0Fwk2L2nni+
 MFQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> suspend_mem_state, suspend_disk_state and suspend_standby_state are
> printed with regulator_print_state(), which interprets its argument as
> the regulator's on/off state.  The suspend state values are not that:
> DO_NOTHING_IN_SUSPEND is 0, DISABLE_IN_SUSPEND is 1 and
> ENABLE_IN_SUSPEND is 2, so a "do nothing" suspend configuration is
> reported as "disabled" and a disabled one as "enabled".

> +static ssize_t regulator_print_suspend_state(char *buf, int state)
> +{
> +	switch (state) {
> +	case ENABLE_IN_SUSPEND:
> +		return sprintf(buf, "enabled\n");

It would be better to use sysfs_emit(), that's more modern and robust.

-- 
Mark Brown <broonie@kernel.org>
