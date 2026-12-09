Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829537;
	b=IwFHpZ31F0DqG/5YYVQCko/IYbuWzThn/lrSaCR1tjv4MeOwZVEj+pxiPs7npUci587P
	 QOb5sw/JpiNH3PCKEFianmV7e6++OWsu+MyPlllt8dXa8qfUk8Z3ARX+cVBqHOwVsJ9gJ
	 VxDqVT7gmi7g5/XOU+uH7qHMu0c2EfDQPA16e6biUP0FdO63cVntYTOtPM7x11BFiG0eG
	 Cyu7yZ7SfmaOgxH02C36o2LNdDRGZ+E51i8b696ODI/3pUuiXJnzH1EcqvhuiJ4z5wAqI
	 Xj8VCGZwWthAslBt01z/aZl22KdpR2eB9CRt8oxF3lG8GiKd/3JnBxbSzbN5VOlvW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829537;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v5pefAfDUYYoFExcrr2xSqS7RSJA35lViDWLj5RPWnA=;
	b=5kdfIwagblthzqHRo6gjzZfRVrx559Yr1t3jKHi3GGkBTSBU97viGtI2foJNr5Ujcp/y
	 S7Laf4BRR40ynQG0S1Ps7BwqfGptbzHUoj8MSz4BsSxEWt9caLj/RDn5ovBxm8asQGFW/
	 b3lojwm3AP2I57nSvBpAkeI1lJf6xMEEVz6PYVJbmR6dhfLjiuK3FsPzYIXUi3Zcd1I07
	 OZ2YbaFnbp4ZaYvG7c8htEq8FDMiXf9YNsz8UFsxUqB8TGkhYhYxT00D25CVq02oBwajv
	 qcxtSsrq9b2esj4eSo/vNK5x4ljV2nGboi4AdUz2sZm6F737HoV1Crxdki5Kjr4sltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li88iGUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF17606A32D;
	Wed,  9 Dec 2026 15:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li88iGUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67BF91F0092B;
	Wed,  9 Dec 2026 15:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829536;
	bh=v5pefAfDUYYoFExcrr2xSqS7RSJA35lViDWLj5RPWnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=li88iGUheBdv1U128g/tg6Rfs6c63DXoD1grh/iAbDj1PgvBR8Vf/aCM91/0pDcLr
	 6wCYd/2AOZSVQxvD2U9lEBad4nHdbuelNfB9xNBRa7oRoFQ9jBuerh2FDSWSYbzN8E
	 M/17sHoASxVOXsdspb/OlizjEonSCjZJkU/CVVtIicKVcTkzbpX96m8ZY1SiYkhDPj
	 JAt+BuTn6O/eZ+8jB3Cw/hBPTf8pT6010PBJPXb0A6vkpQmlcOlltjmN4ujjmQ2rVH
	 GJtovMqM6OieUjbvyNb45Yw7T5K52rAE/CukYZlGJquLHSO1SncxfJp0Agd+4pkStl
	 n5Zp+8oCh9RLQ==
Date: Wed, 9 Dec 2026 15:18:52 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v1 0/6] mfd: max8907: for Lee
Message-ID: <20261209151852.GL12361@kernel.org>
References: <20261127164044.285910-1-clamor95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127164044.285910-1-clamor95@gmail.com>

On Fri, 27 Nov 2026, Svyatoslav Ryhel wrote:

> These are all MFD related patches collected from my MAX8907 related
> patchsets.
> 
> Svyatoslav Ryhel (6):
>   mfd: max8907: Remove platform_data based probing
>   mfd: max8907: Switch to resource-managed versions of helpers
>   mfd: max8907: Convert to use device managed poweroff handler
>   mfd: max8907: Add restart handler
>   mfd: max8907: Add ADC client support
>   mfd: max8907: Add ADC cell
> 
>  drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
>  drivers/regulator/max8907-regulator.c |   8 +-
>  include/linux/mfd/max8907.h           |  57 +++++-
>  3 files changed, 193 insertions(+), 115 deletions(-)

Contains a Regulator commit and still does not apply to my tree.

Why separate the Lee/Mark sets if you're still going cross sub-system?

-- 
Lee Jones
