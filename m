Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009911;
	b=3OmDloLEMIauSCsZGyBkHPnMrNopnhmLc4xO3kXBY5sjcKPLido2YiAi4xSeLgcswZz+
	 tIBz9xny6CXIe+2i5naEicN5s6CVxDluouWLTBfNZqD1/IU8AfgWauKmHlJwLglCgTflI
	 Ge4gbLSDgTf//Draqt+xU2MUKkTc8ZgKlcnWLUz8fXWEz4DL1voByMeGkZ12OW0A1YLpx
	 FRS1G5EjLpJEhEYE7Sa8aQuM+lTJJsfAMaprKKNjUPJKB8o8Nsr0LXtTWO57U7FatDDxz
	 sow+ajHan3vl6+a7wbiXbcd8bcTdSXBsh2mkI2nrsvtHcVr6cPIKVqEe5fbRiPzXgMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009911;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=oOTEs++MIyyqwCBsf5wR3pN7ETxX9R4+j/ecaS/3wAY=;
	b=rkHheEqXJzLSzq5Ll5VAISKC0vxHWoVgc5GFovADe5K9gqnd+2Nl25A6pwcg6tk8R9wT
	 Ra/w3GeP2UnnccJ40g/f3o/40fCeWdfgWOqSf1C/YbN15msgHKcfcjpJHDDBOXGt9ehQU
	 srZH2hbLR4VpdgSzfM9mLlh4nwytvboICU4ku60lSbp/uQd1j1nSch4Z/ImDfDlvxJ24R
	 EfLDFOfXSiaGfK6A5F/1mwSpdhKH6aivV3lGviafKnYga0xFEPqcNRyvc7wxU8v2uwgKx
	 yiFKpP9npI7kCaWW2iS5I6e8+05sDIqUL7ai52n2PcsdT3UcuWBTx6Z5g2D1tPHWR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI6Nir85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF460A2618;
	Fri, 11 Dec 2026 17:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI6Nir85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49DE41F01563;
	Fri, 11 Dec 2026 17:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009911;
	bh=oOTEs++MIyyqwCBsf5wR3pN7ETxX9R4+j/ecaS/3wAY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QI6Nir8545GRSG5auPMKWsSjQ+5H6kwbMiGPe6u/JCqc7VzFyBA/H/FhEaXUDMXMK
	 Y2p7ig6K2TJKpf9Hy9pdwlq3DWdSGnvuIetzuTvgsEaFq4TlvEH5aBKrCihxrPixRc
	 GgdxA9cgyf1piAPfJf2qVU8g01+0aE9CPvdkxEBxJhIbka4D+GwAt8J9UL5oRdjrma
	 4h68woF3f0n18rrAxp6MVEJQLMJpsO319pQoWt3kDHMVQnMbqsKJCcu3pzBOxhGTmR
	 V7n6izDOKRx+uzrumRMPGBDqT3B7bwxYmDjll5bj1JcIsF70ZjFydH2khuTFYjCtJn
	 I0VGmjsjF9D0w==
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
Subject: Re: [PATCH v3 3/7] drm/gem: Use cleanup helpers
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:24:34 -0300
Message-Id: <179700987446.429129.2938569858781126105.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:10 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use gem and other existing cleanup helpers to simplify the core
> gem code.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

