Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698405;
	b=NfgMcRcYNk2N3ed935ZQSpMaJm7XGAnBZq6y+//H3wXGxIW/ZkRQsepbfnYN8AoeLnue
	 IFzeUXJGEQopMy6bvdwZBRz/p/HQEuJlLkd1PINjV7hWUgIhJZtzY7OPd/GRiJ9plRB6j
	 0rKmMusY7T03fGDWRbSdKoN5A6HYaV6bnw5Wo+R0yZkhzha15BzQaP3w5Ewz99257hWit
	 ixdcs1K2G/dAXG9WDiwTqsvsQsDMNdRUgVGtJbRfcyem8EeAxt6EW+JL9FxtCbzf2CrzF
	 IxXsCfxJ7lhVAIgvLZnrBFcWBaXaVSnp9aZq1Z4QPCMrmAoH9lmdP+wfZI1BcNlwePA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
	b=euWUMYMWxO06lBKHMqPPKki1WT1gmvhjSiJ1T7YHj8xjCpnXGUsG0d3np78UOLavzet0
	 TNIx/cBC0s8zyisIO/RDUgbPtQmse7k/ew0W5RThSyXbop/0zrnEP4GUOxWLxoIxqwF0f
	 OLeLJdbXaYZJLcDfCkKrJL/RbJSkf0LKy8lIc6OIYFzQmIXOWR4WyxQ+DEAIw7Q18xwbn
	 RJJL3AvWw7/sfV68AXJc27AhE+Y0SbMMnWi5Y6yxSiS3vT7QsQag2bjqV4I2A9R19po3U
	 8TU3KU0n5MmL3e0hcZN8RNTWKnEqiG8AvbOsfHYYB+M0ANiLlMxLBGIlW64QI3lKujw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg1PGrcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7773606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7773606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg1PGrcf
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00804c30aso4079681fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:53:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698403; cv=none;
        d=google.com; s=arc-20260327;
        b=qeu8XUEJB3bVqcisSmqAId8UvItut/SHVxRK2uzi7C1aWDZ39Qw4Kn5VzpwTpeQeYz
         7kneF/rr5PdWI2fDiohNwpz1+6Nswlhh6+S1OALsxvNs5YwvA3QDIYyObCM2sLhR/pNh
         DihOqugwhII4kMuyDZX0O7/ZRN52QZBne0rRyF1OujEqfYG9xV5f4CrNgvRPim2YK+j5
         gEqlTrbB2qZVEBliw9noCflMP5+ouyQ7I/mUAudiWFhdLtiaDJY+rL2dkXl7a5TKvW+F
         moo3nA2AreJJf+tDEEM/eBXiFzmnV+Kb/ultGtOedpepeEmP5WJAwxfOgGhCJ2zof+zY
         ZKIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        fh=iTOyfe7l28N5LRJgAmRQchNXYczG9RP5Mfsx3ABwIBA=;
        b=ASavYkbtE68jjCLZccFroOzQqwHd90ZGl9y1G7hBdgENalX3+/uWNOuR815PHYEKGO
         8RXhFLH5gQlPiHvbsx5YUvcY6ccoAH/w4pq4dDI5CBpuvaDNESP1A/lFcre5vOQUL7zM
         aLC2s0VvkzFz6EwW+AqFCdx7q0cI9EXBpzLx9b30KY9ogl+iZ644Co6ov5nfYqh3YjBV
         UIYuz7JGdvs4Fnf+wvibJ2BD+gz9Hg1oqfIe0fi9NH2qnI6nrIN3Qbmg1ExZMokAaVPp
         dw0kjdbKjk1OQSsYSIO+Hd0Nzr6AMsrwkdh9OBFTMAu61Ka0+xG5v/oaTotV4yfAvZHx
         3xqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698403; x=1797303203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        b=Zg1PGrcf9Md6+g3WtVwE5a1ZXhuGpSJ6DHLs2ok1IftteOzXUhk3hP0RxKVf4KWpvz
         7eTB/HYeAl4lCEkd8/0cLID0k/j7/nbUZGfMpUCuDR4/Z0WiGxmzb15Z24uH903QJ6np
         ABSg2Kc8RJorxjYNUhvF2Uto64qZ4BHtkreesumWFLMtKxp2xqS/scM7BVZHjvbhidtQ
         2GCfzPB4xT2k1Z2k5XreNqtJxpxq5UDVCa6F2VyxY8owUhvYezOe30htzy69CTLRMNXQ
         4OibH2EpTpUJxCYiKpC+GsKusU8zyKce1ahGIRSmWWHAuaMKDuubutoxzgOYQ3dSS9Jp
         BqQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698403; x=1797303203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        b=rZ4E+BEcsMQT6Xdu6bJUoa5VjQnGb7aXSw1pY/MFdOEnry5jlHGYWZacD3Gn0JlAmy
         +7cAgoy5sVqdGj6TA1nYkMobuog1pPkQjm86BKjpvX36cq57q0WQa7zEN7uS/6M+Sf6n
         Q3M0p9TM4FN8okAr3YCwr+2x6Yc5f+h7U3svQzUPwj1da/5L+m+DNQdIuBaY3S0DObM+
         YgSA5mBz0viIdh0fIkM+SC8RUmkSaD0V7ruKWGMjyOYZj9AzVXvNalhw2/V87U3MwxnZ
         K3GwCTX5dpVpoBuP2lJ0gbYrN28rpxMkX9S/BgR21Wa5zUyQA2FxkArfBDdn/csPujjM
         TZog==
X-Forwarded-Encrypted: i=1; AL+hErGmaAZsLozTY5O8hiDwF7/19WolGGBj3P9ugWF1FIvyCDwKlw4QxX2Ej0kHg1/j5dUpvwKRTn4JJgdUmCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPty1uyNZ81Av9rAs6zUZeHgJRw4TYSupARDjvNS+/Ig04fDvo
	vNX6syQkSHbgTd8beMKhZF3JcTWcwFn1sqif6PWs86V5NIjdZCfNcsC6ibQmVLvwEndJeepdCdD
	t6l8lO3iEtmF/PBm3TFKqwWa8AxEkfcQ=
X-Gm-Gg: AZFdTZc+14wh9+C4p4S08w6bhk1K6pvR2Wpu3J9+zVSY1VCk2sanwWFV5zqqX/Xugq7
	r8ylQa1xwg2z3YnTGlF7JXUetMU27iLnHIBlVX2JIp7XsqBn3y6OGAStXTDl2IZJ1A644CWn2sZ
	4IEbjcQTMFvFX/iDVHm/6HNLL9nwaIsjvoK0uUdj4/2u/rsADSld1adBxtc4a5Mq4jd59lnoFxE
	J5o4c3CcqwWqa1RqOX5RKQBwEotFM6DZiZR8q42IDNJ4A1Opn1bOA7o9ng0JGbq7mpzcuXrP9Ru
	Hjrntix+t5RvC4VZd9pmNBdO1VSEiWkgEKeQlBrlzmfQodvOhSX/lJVcqLzzy8ImTurFEoHV+Pf
	RoLnINjPOUppKMUp6xBHZfJtyjJPYVCWoE8J0Rv+HTOWUHRwxxQJl5o2EZnAxvnZPvzGkloACL9
	JU2g3xCG7JwNq8TPRH9OZFXcObQsrSylXSKEpNDgjSECz9uTmdkVM4ImCOj2ooX6waAulRVWUvW
	cbs/AYH/ITLqfFE1ME4oDwsiY3WcF9txsw=
X-Received: by 2002:a05:6512:b83:b0:5c3:9dc7:153d with SMTP id
 2adb3069b0e04-5c3a90007c2mr271143e87.31.1796698402909; Mon, 07 Dec 2026
 18:53:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127165626.1352471-1-linmag7@gmail.com> <20261127165626.1352471-3-linmag7@gmail.com>
In-Reply-To: <20261127165626.1352471-3-linmag7@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 7 Dec 2026 21:53:09 -0500
X-Gm-Features: Aa3M54ruNqPAxjgaIVMtyEkprxMJOs2VEHBdNjSbEasjLCZ6BqAbc8Vu5I8M1jA
Message-ID: <CAEdQ38EOTQDedc8Z2ky0XAmstJgtJggj5uYXaUVRbKOrpkTvQQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] alpha: enable contiguous memory allocation for
 coherent DMA
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, linux-kernel@vger.kernel.org, 
	linux-alpha@vger.kernel.org, m.szyprowski@samsung.com, kuba@kernel.org, 
	u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:57=E2=80=AFAM Magnus Lindholm <linmag7@gmail.com=
> wrote:
> Select HAVE_DMA_CONTIGUOUS and reserve a default CMA area after the
> machine has initialized its DMA windows. Prefer top-down placement
> below the direct-map and usable RAM limits. Skip the default reservation
> when no direct-map window exists. Explicit cma=3D ranges retain their
> generic override semantics; top-down placement is a preference, not a
> hard lower bound excluding the first 16 MiB.

I had to read the last sentence a few times. Out of context, "a hard
lower bound excluding the first 16 MiB" doesn't say what it's ruling
out. Maybe something like:

  An explicit cma=3D base is still honored. Allocating top-down keeps
  the default area out of the first 16 MiB in practice, but doesn't
  guarantee it.

if that's what you meant.

[...]

> try_again:
> - cpu_addr =3D (void *)__get_free_pages(gfp | __GFP_ZERO, order);
> + /* A low-memory retry must not return the same unsuitable CMA pages. */
> + page =3D (gfp & GFP_DMA) ? NULL :
> + dma_alloc_contiguous(dev, size, gfp, dev_to_node(dev));
> + if (page)
> + cpu_addr =3D page_address(page);
> + else
> + cpu_addr =3D alloc_pages_exact(size, gfp | __GFP_ZERO);

The memset() a few lines down now zeroes both paths, so __GFP_ZERO
only makes the buddy path clear the buffer twice. It was redundant before
this patch too, but now the memset() is what zeroes the CMA buffers, so
it's the one to keep:

cpu_addr =3D alloc_pages_exact(size, gfp);

[...]

> + if (__direct_map_size) {
> + bool bottom_up =3D memblock_bottom_up();
> +
> + memblock_set_bottom_up(false);
> + dma_contiguous_reserve(min_t(phys_addr_t, __direct_map_size,
> +     PFN_PHYS(max_low_pfn)));
> + memblock_set_bottom_up(bottom_up);
> + }

quirk_cypress() in pci.c can shrink __direct_map_size later, at PCI
enumeration. On a Tsunami or CIA box with a Cy82C693 and more than
2 GiB, the window is cut to 0x7ff00000, but the CMA area was already
placed to end at 0x80000000, so its top 1 MiB sits outside the window.
Those machines all have an IOMMU, so buffers from that last 1 MiB would
just get SG mappings. Probably not worth handling.
