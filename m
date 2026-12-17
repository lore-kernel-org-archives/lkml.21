Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518355;
	b=467PayFvGYeHoOqz2lMw15a+my1za0896lAhMQRfz2hRpENOZuTTrIQxzM9f7BRYA4HW
	 /1PfVD9HET+GnKKKoX6tWCpec8RyJRdMmgjm+CeoP+5+T1wuMVKfEW6RRxwdK0TNgqGS1
	 Qyb4+wMR3ionnDA/fV4L76E0+KgZuJC1dHz5SJvA22SoXb5SI9XQklbPIuMJ0nTBm1mIA
	 lF/uvSccM2wNq/O7W+qHgA6OGqCYOjWO7VmmRxo7eZRLOjDTuqy8iViR0l9F3475hWkxH
	 sWnr5vrXA4Tm1vOAESWD3qjTM8yecDXTCXDB5lHf4fpqN2iA2Ow962dlNd3+8kyYlSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TOC1WJywUxhCtid586p5AKjphQeRDWXyBFWlIFrbOqo=;
	b=kya3dtPKBox7Q4utvA6aP1SSGaEwCGAA6GMpG+ES3+m8I8sZQYBDBS2WcikWpm+qMqob
	 1ZwcurUfjRijB8N6EuNVHxY8ZGKeieX5ejzZ9ROrLcv2LvrhuDGqhvVicMKUu+VE3U7DI
	 lU3ssMFAacm8GwLLt/VCespj1C6NxLCIM77kobkPOKIGq3fqs4K8i/FzimLjvJQYoxi+M
	 R0N9cnIrEG3yRKR/OR9J8MzUgPMzrK5VatoMgSBHiLmCJ6QnoMqfgG2LgSeAbkOxb+DnK
	 78tvyV8FZJURMZvAQrXrgVSiVJyDxt3dnBiIqZhEc0YQ0SXhlXBwv3Fcd71b3ABI/Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UVajJ3/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B86606A31D;
	Thu, 17 Dec 2026 14:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVajJ3/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5EF81F00936;
	Thu, 17 Dec 2026 14:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518355;
	bh=TOC1WJywUxhCtid586p5AKjphQeRDWXyBFWlIFrbOqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVajJ3/1lhTiKhk9uCH4+j6X2dF92DvNEtk9nEBn2wOkwGOu+rm9kf+9KmWwyOfW/
	 G2AbyXkGyTHWVFTaQFLzqVWO0m5PUioDqP3Pg8nuwRUY04uq0pgDHtjr+W+XUYHnkQ
	 qteM1dLvLmeaP8elaRDiUUr4c6Bjcd0fgV7Hn8BY2otpinaSQtoh2y/gbSpnGduTM4
	 JGNf60Zws5phw3poepK+ySedxQmbdQGCoJJP3Psnq1hUjEzajMKELMfLDJ31pENsvh
	 z0/iJztvWiG0/FaMpVvNkJr59Do9x7L+7dTjserjROGpfii1mMpLOIUc6bOUIF9Iw7
	 4JTTO1qUrvAew==
Date: Thu, 17 Dec 2026 16:39:06 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <ayP0Ch9YPwchStvI@kernel.org>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
 <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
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
In-Reply-To: <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>

Hi Mukesh,

On Thu, Dec 17, 2026 at 06:25:22PM +0530, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
> kexec_file_load() only has a loader for the bare Image, so it rejects a
> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
> only interface that verifies the signature, this leaves kdump without a
> crash kernel.
> 
> Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
> option: verify the PE signature over the whole file, decompress the gzip
> payload in the kernel, and load the resulting Image through the existing
> Image loader.
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
>  arch/arm64/Kconfig              |   1 +
>  arch/arm64/kernel/Makefile      |   1 +
>  arch/arm64/kernel/kexec_zboot.c | 271 ++++++++++++++++++++++++++++++++++++++++
>  kernel/Kconfig.kexec            |  10 ++
>  4 files changed, 283 insertions(+)
>
> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad0..46cc056acd8f 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -120,6 +120,16 @@ config KEXEC_BZIMAGE_VERIFY_SIG
>  	help
>  	  Enable bzImage signature verification support.
>  
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	bool
> +
> +config KEXEC_ZBOOT
> +	bool
> +	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE

A comment or a help section would be nice here even though it's not visible
to the users. Other than that

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> +
>  config ARCH_SUPPORTS_KEXEC_JUMP
>  	bool

-- 
Sincerely yours,
Mike.
