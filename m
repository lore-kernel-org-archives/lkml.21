Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449211;
	b=geIcYzk8CJbWdLMx2EEJyMBwmznZqJjYrFfhWhMP4Slhx6Jum9QAsZb5lfIRloFoy6cw
	 GEN+hDljJICSBjMCl3oizNdN3EIIlI0eMP7Z9mIMpszh9mPSioCV+lbEP/OuAX+OzcVQP
	 7kxtLpM3YE1pu0MvZhAz79/aEvnKXpLAcRtiYO8FWfHSJpP3bBOnp8+gpGonnT4OMYGo6
	 iNkLqYPl6tA3Lb0QYnfBzGPk7Rv9bu6Bx/YRv6bdX0yr/h0iV25SIULyJ+EOGQ+42gDWJ
	 d9rm24B7K1t9pNFVnMEDUeRf7BOJpnhCzEsw37Ssau1Ln0NA6B3AxA9CHTVq+jhPBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449211;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=;
	b=Rqg2Tw7sjGX/mtf5YnaezCfjhN8PIRMfkG3oXt2uUSHHn6plN9nKdXLYAhYLFzz7waXS
	 PKfyqpUnx0R2Jayo2gH4U4DWYH1Zpx1tr07uPgpmTSnxfBtY3pVGUkVCtKkmlSs3+pO+T
	 fQKycaAKgmJxZkfvG1uT0JYI+Qkvci8fo0TQlyCOY5N5OOB6S20BKnd892kEijQcKFNlu
	 Y2pmwzofS+7o0z9KXENRlEkHgcS9KoNQEaRamLvewU1icifvfR+oDyszo9y+wl9LrPuc+
	 mvS/ww9JuR806ryEs914oYLxScVLqMrAj2P+Y72bkYtLaO/FoGM8UdIjCQOoqXBHByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtRs1gSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9164606A682;
	Mon, 28 Dec 2026 09:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtRs1gSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BC01F000D9;
	Mon, 28 Dec 2026 09:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449211;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jtRs1gSwqHFehlkRu7z5IwQtEVp54D6+kannBn4Z0RTHcMpnPsSKKKXXhHHOi7RO3
	 eSC6pv5wOY6stSqNMq6pU2tMQXCXF1jyp9Jk49AsszDYXO3hicLWKIkYFZWWEDRwQX
	 4dmgiUq+/vu+BQFUo8oeVC82y0jryecxn3R+LL6TB7x60icEhLK3B1NFC2WSzmMHY4
	 zyJWurV0LJ3zig/XoYkOLwR/hyneBOthM4gKQ7P4YYY/gJ9Qsr2maUew2PU/OCXd8E
	 mF9VYRYPhCLFL4wKV2iOAGkyCKxsAB6y8St2fDZjI4h1X9kYIKFOjl1iqd+3TbHSk3
	 VGfiMiLsoaLcA==
Date: Mon, 28 Dec 2026 11:13:25 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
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
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>

On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  drivers/of/kexec.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..2c5e1edc1ed1 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
> @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> -	if (!image->kho.fdt || !image->kho.bootmem)
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)

Can the new case go as a separate if? Would be a tad more readable.

>  		return 0;
>  
>  	fdt_mem = image->kho.fdt;
> @@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Sincerely yours,
Mike.
