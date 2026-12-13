Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168194;
	b=kqE/KGfR1mBu16npOUP055kaCzysaPUbsRIUNRQZSYJzh0GEgS84uD6NuYA5SaJVIFy2
	 z5pfCYDDRElaMMceTpsD0VI8NNaZXM1ymEEKSjyXKOUKK7FyEFYIPpWO2pqfLbkQdz9MY
	 DjgZAd7mm/wnme0NLC1Wms1Jvjn/1d1nwC73ICsB/8HG7EK185W7VFcp0vw/DaUOqgSfK
	 CkOORHWLDshKxZYv/RMnhfaY8LuRqN4MzgZOv7w5rcBJEIdJJdBKEdmbN2y4XSQsn3f3a
	 KKuIXj6zJu1XeJUaqA3Z6eboS867xBLnpcwXHHmfpl7/qTPmSU6KFgg5D3ni0fB30Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b6DeeCHwF37lqDCBSxlT9rmf3lnzs6L5Dfn/bXkF9iY=;
	b=tEdGITJwNJWCS3pTW+STzw0X1/S8ANAWAW0Kt2B1/490w7i7mLI6P2d9/Dw0tfv5/3z7
	 m4mEoz6fkOtJhWq4LwwyqWNQxxlRFyp5xfQzTsP+jCCYJ6+PRlITtZjjHOW9FlXc85Nrg
	 4b01zOcA5yqzzUH1IIey+hWxEpFYGImZf78bVXBnuW0UdqaSTKkjaGF1ctZ39WpM7csZA
	 XBin9L3Lh6z6IjXi0FodbW9ch6HswUnE2qcniiEFLCUTZE+zE1H/1IhOpBmlvPMzBBecS
	 muiDtjLmj76Osj+zlG51kGhy+CezmRl/i2bIHEvb/94osFlC1wy2GJqdp5a8p8M5D7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIDTx5dH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D704606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIDTx5dH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B711F00936;
	Sun, 13 Dec 2026 13:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168194;
	bh=b6DeeCHwF37lqDCBSxlT9rmf3lnzs6L5Dfn/bXkF9iY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIDTx5dH51xqks4m12cXT4C2HwafJT8b8YUtsQuibzijgckY5ZKsDg9Y8dmg1H289
	 jvcCQGXWSoI1S8fUllmOklgAHNoKuIDergw0uUsPSCOny+GNGZOU82C0LFExwxSYx7
	 b4vWgGrdqzZuepRiA3pD1sHM08AU0H7CDviDN3sH/HCxpva0sOhfmr8wbg6EJU/LJr
	 SxesFlJq/7Mk2fndMHhklFEGX+XIuw6uV32/zkit0c0nXWwtMb1rVXL9IqjTbRGIZ3
	 2r23zZ3tU0ne1AuEvzEHvlEkwwFAtx50yvv1rTEDuHwT1kbVSyJW3eCl8W5ezcPLEZ
	 MYNjgSDLZPM1A==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Bradley Morgan <brads@mainlining.org>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] arm64: entry: drop the unused tmp2 argument of mte_set_kernel_gcr()
Date: Sun, 13 Dec 2026 13:22:36 +0000
Message-ID: <179711419957.3217218.8984086195684698537.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261007185512.2.mte-tmp2@mainlining.org>
References: <20261007185512.2.mte-tmp2@mainlining.org>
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

On Wed, 07 Oct 2026 17:45:01 +0000, Bradley Morgan wrote:
> mte_set_kernel_gcr() takes a tmp2 argument the macro never uses. It
> used to, the body passed \tmp and \tmp2 to mte_set_gcr, then
> commit 82868247897b ("arm64: kasan: mte: use a constant kernel
> GCR_EL1 value") swapped that for
> 
>     mov     \tmp, KERNEL_GCR_EL1
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: entry: drop the unused tmp2 argument of mte_set_kernel_gcr()
      https://git.kernel.org/arm64/c/acfbf6869f80

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
