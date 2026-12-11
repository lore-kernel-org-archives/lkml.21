Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997513;
	b=DxLwsJKR51rfdnK0UC9Y5si+sPWMl4fRwVz2d1MvKeYjm4JXQxs3oWLV5Mozy4qRn8B+
	 jh6C+4RA41PJ2dQZgWxaicR1T844v4jRZGTFgBvtMyLOcJ/bWcs2ZrPhEc2g6lejUBskS
	 GcdHzsbUZLQDnTAVMKgktryjexKD2C7rb2oJLZnXkzQuC4kYoKqfZzrTbeOWiJOakjCx9
	 NtVfs+u8lNmIwbtaunDzDPXoAnWuW13SB7ys3Wnn4J2lDRbVTscMTa/Ky04Qu/Bc0bjnh
	 mjqeiYRztR/avuiJrbg6xYBIfuKoxW5soQkpRhGHnKIgBQFU9x9cghmAkvmp1/AO3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KLP/Ok5LZZRWY4fNxJLkh4W10wTB1qZkqE8WjSdfLuE=;
	b=CQUd+aA3jStt5wDmUDl+Z8NdjTvueVRF+RkqNTOFwXOQAU4MK6QSa5KZob/HYhSufy4i
	 2bnCWtU2ibDYqbbAhY1KUEgCrI1SQgcUxn642YBtGaEt40+FD2QU1ym2mPB8wUFoHnsFk
	 oHa4msoNrXTcOzcVObUfXP7jXjqc8Ot9P6TEAjNOd9ebkuGjxW1AE/4GNy2yGVBjMi3Vv
	 /OiQBY7uGbzkFZRbKKrp4UPiU+2702W2IQWymrovTqDU2U7liovqc7h8YS6YPKO+6GM0X
	 ZJuPcrjc3Qtqka0Ger27dneIFNtymRLI6fMOPNtySX1WmxVC2GRUoSKeNsvN1q2wOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6icQT7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D9D31606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6icQT7S
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E0C271F0093B;
	Fri, 11 Dec 2026 13:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997513;
	bh=KLP/Ok5LZZRWY4fNxJLkh4W10wTB1qZkqE8WjSdfLuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K6icQT7SOUpESdzq0NPwPCgqE8rh3zQOaE0gG1dbwF+VPDzqG2pqrqEA/Kf5fFpgk
	 uZ6t5uZtli/eR7ILAgafQIbdaKoYXRdhYMFdmhB+I/AJdvKJdYRsUP4Rqxy50OHht6
	 M1Cix7BZILCuNEGf+0UifDHvB46EfxbLT1sQy4IjmjAnrX/59lWfQazRqnWyrOAC+M
	 fqDw7loTQJ6dp2B392ZDFrhAM/kiD2K/dud+2yZon2UslTmedSNDUFN5a/fyDSq9gs
	 8H+J5MHgOrfStCvk6BzZC9V40eK3H+LymSXUpS8BNTthlh1CwnU6pJTZyACbP1bZa0
	 sTidVXdiTQyZw==
Date: Fri, 11 Dec 2026 14:58:31 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Anatolij Gustschin <agust@denx.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Carlo Caione <carlo@endlessm.com>, 
	Chunyan Zhang <zhang.lyra@gmail.com>, Dan Carpenter <error27@gmail.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, 
	Freeman Liu <freeman.liu@spreadtrum.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Joy Chakraborty <joychakr@google.com>, 
	Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Orson Zhai <orsonzhai@gmail.com>, 
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-ID: <ru5ddwf5en4menrctluk4qry2y4unfsfc2o3orw4fepmtmos3u@kdybac4gjo4d>
References: <20261210134717.2443039-1-lee@kernel.org>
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
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>

On Thu, Dec 10, 2026 at 01:46:20PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> nvmem core and provider drivers, rebased onto linux-next (which carries
> the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
> SMC size and short-transfer validation, nvmem sysfs attr read
> underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
> and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
> and DMA-safe command buffers, and STM32 OP-TEE session teardown.
> 

Looks good now LGTM.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
