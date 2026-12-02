Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221099;
	b=i10knkBZJkU2BSGa8E9xcBMHT3TfLa0AmQGCaVi+ug3TsoegLJYi4uaxuKtQtGpozzi+
	 VjmvEfh7sIe3BYXzRsjf9gt3NgMby07WhG9sESQKLZTCq05+Q0GYzNwOjIf08fVozntwN
	 5OQioMN8IxyWMTN2rYYOyyWBBVNAeij8lkGjq87T+PeaMWafIEqonOk5yBfTphQD1xUCy
	 U2CliPT9lXUGWhPwSCuC41QxFCbWfasWahfYNubLNDYsY6KfOzhE+WxB3ptDW8j5Qp2dL
	 k6ucxgcWDAHtacY9MufmFtEhtkPRKQLGEhje1FU1VKLJmanLq4CSLj8zkBKGSqtlrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221099;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YOdKdFkliUb+r9PHHOHWcpFmnZmd3EftvXaWw3QGlw0=;
	b=iOhzatVDD1hOabxfVmDQDsuHMXAH7SxA+On7+h+xdf/5DHpvQ/yO0Hd5+Rp0xC4eu28o
	 trPcfePrI9O1Qumr3E/fxclv/K4m4dv9aiRbpvCNZNuujGH5+epRYvWABQzuBvGTqbvcV
	 DN6YGwpJX88EZ6emanqlaNTCng7hE9n4fjpizJ+NA3/yQYu4IIKkSEXyTphCU7EXUrlUL
	 xvPVKOTk5ZzqTlnXqu+uF3G7J4AFAWwTDwX5sZF+Rg7vlUja3Fre/PS6yYaZ6llimAlcL
	 xCrfJDqos9aM7o8gPBWMCmne6rz9/+VJM3aIyLBtME+t3kgjUdZUW/aTnzAqbDwjEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpbRdGtV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE4B606A32D;
	Wed,  2 Dec 2026 14:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpbRdGtV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B611F0089C;
	Wed,  2 Dec 2026 14:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221098;
	bh=YOdKdFkliUb+r9PHHOHWcpFmnZmd3EftvXaWw3QGlw0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kpbRdGtV0NVhNEYTgu527Rg+kFTE4alkRN5LO9aBhSX5ZhU6gUaCCntRVBMtSLKGF
	 2ETNw4nZ0XFaJ2B+vo5ChO5gMqqEWTZNUM9uAuo7PEi99dKkLHM3+vTyekhqk7TTTH
	 H10hmjJJXs8YJoLMJTvEaXGvzK9iFPkktmkVASMUCCnAfrx5ud9thS3vorFWbagCz8
	 A2aHE6+FimS+cecSpy/slUXaQGOnj6KddVJWgSiTSQztcB/qSahE3P3Pt9SHBpiS/+
	 BgCKx7hdhqYSU0mEVduFdEFA6wGOWpjulTTT0gG3HzOVMDRvvRkK4n+iABu85DScgw
	 9K3Akqr87cstg==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
In-Reply-To: <20261124-max77759-dma-mask-v2-1-19a5db3c7a28@linaro.org>
References: <20261124-max77759-dma-mask-v2-1-19a5db3c7a28@linaro.org>
Subject: Re: (subset) [PATCH v2] mfd: max77759: Set zero DMA mask
Message-Id: <179622109525.66185.4769534831044326876.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:18:15 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 24 Nov 2026 06:12:06 +0000, André Draszik wrote:
> During probe of the DT-backed MFD child devices,
> platform_dma_configure() calls of_dma_configure() with force_dma=true.
> Since the parent I2C client device leaves dma_mask as NULL, both
> DT-backed children trigger warnings in the kernel log:
> 
>     platform max77759-gpio.0.auto: DMA mask not set
>     platform max77759-nvmem.2.auto: DMA mask not set
> 
> [...]

Applied, thanks!

[1/1] mfd: max77759: Set zero DMA mask
      https://git.kernel.org/lee/mfd/c/93360adf2793

--
Lee Jones [李琼斯]

