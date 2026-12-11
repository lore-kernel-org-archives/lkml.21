Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014116;
	b=Q2W38VpiwCxQsUiyux4YV2ym1zDJK8L6LgEFe4xmI6v+5DO/c//xKNLg9gFfHaELybiz
	 KzFXnn+hdPI15RIAlB4f8Vkuh0gm3mE5t/lwq6JPLeybxGbuv6jChjjbbCSWypWU8fJYU
	 l8uPW4SsclPx3ySTcfROQqQNH8xK74X95wBpG+zsn3mb5wgqV3JyhZxVWTSkN2E3n1yQj
	 eY3AJJpcH6+ehr4SDSc2bzPhX8eh3l9kmiiPDYBJol7BrHYo+jM1CBrCfXgV1t7h513EX
	 NUkTzw+pVbH+U98g/InXpX2MXBW0ekRLPgQAReNDefdt8IfnHgf+cmnjR1cYdF9Xn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014116;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=jcO/F/AoGJFDKsn9Pjrqwuxy9t76iMJ6FCimlqCIayY=;
	b=5DZ/4Xwl+wzU1f9SKV0i9DwSh+iFKfpBA6oYlr8NbmJKBZj1UJ8mdb1vWY4zQKCnZGL0
	 w29709CDJWgTrDPo0+rfykTdIBKcx3+8b741pfqYHrRPryO2d3jSpaG9KADwrsCdR8qfv
	 UQUz+BKy/lytJSKFCbkLyMADW7Hyhgu7DXM4Fxq8DAbaIqBmZ2ulM9aUs4E1YMumaLZD8
	 lOJY+UI754rGawlmmNAapKvXNAj2e7N9ogEQSwOcSYvv5HnJvN2HfrWQUvzptsASK9aP3
	 eeZN1Qjt2HWcwbB3FG1B1AC5aVGY+7XNGVpc9RjnXhW8GvQ+rgNrDbHlymejSPmwtRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMetGFc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B47606A31A;
	Fri, 11 Dec 2026 18:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMetGFc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EC61F01564;
	Fri, 11 Dec 2026 18:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014115;
	bh=jcO/F/AoGJFDKsn9Pjrqwuxy9t76iMJ6FCimlqCIayY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nMetGFc0UPkuvjvzlhP1jv28ELLfBe6mHNm6wBpGXy8XspmHKNzcAJTmJWnWAsMsg
	 lgYj7yM5SP3TsZtfoNVNsoEJJQMEzLy8Cw4rXyiK4btC9sdD6Alrc7IR9D8XpSeb0v
	 NwG7NG/iBXXSVwDJNQOrJbZm+KOMQbt7xvIFUjWpV3l6eLZtQ+guL9PZLDM+URLPp+
	 mzpTADNMN9qIN3MnOCiQ0DRqi0wr6+sq3aPksKrMtucRxcAqrIufxxiW3R5MmHrY/M
	 zLV+AkysWsgKajs19l5WjyPgJLW6DpUSuGQ6Gt5bl4TMnzbeYcDRWqX/Nakd2W9Zw3
	 TDGEb1qVZptiw==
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
Subject: Re: [PATCH v3 1/7] drm/gem: Add some cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:50 -0300
Message-Id: <179701409080.429129.10424397904916032624.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:08 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> This lets you do things like:
> 
> 	struct drm_gem_object *obj __free(gem_put) =
> 		drm_gem_object_lookup(file, handle);
> 
> or:

Bot seems right, this is still using the old names.

With that fixed:

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

