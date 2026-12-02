Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204394;
	b=0cie5EBl3f9SZZzbjWoLPaW2mwf5x13uS4H5L7igx5rS0rfhf+twiR+hwbxKu5K1l/FT
	 8u0DcPnHNOC9eCNbbAesiooa4yTwLHA9N1vdCnQVFnvZeu3beh638oXk4G+Wz3pZiBekV
	 n3s1abVBkiKcrnpUdzK/QlhNvDj55Hj1a+8OQBmoh2EXFOCSc3rlnsKAYAGeVzXWZuEJ4
	 2Lhphg9K5mBnx6UiZ/M6bzmL4KV5Xav+YCgkVsl7NmH+hiXbWyuK2TXwKcOQ5COCiPfT/
	 5MuWEmVSFAa/21ZzJ1VuVGf5+WQFTQbeR+EsMvyGgdo9XSjMNIY6Z4//uxEcQQOM+oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
	b=pMczWjQpPeChM8tD30gqzLPhQYW8ft7ZQD6DiuGrrRCLOnGui8+nlhCp+38JVNNVv17I
	 izPqoY7ZbSV4Grqcp3OTlPKtZ4NAPPNgt06ZmLPBPnAQViLm8PRWN+vPfa/B0U+eAo36g
	 psMvsx9F3Y1+gVNaE+A7k7uiRbe8rpHON/O0kiPJy4I+cjW5SMwBgZiSPn0VQazhKT0DL
	 MKlkLzYdOaGomYi0lP1zZvK0/XDXnNsYiGyCicvUBD9r80MQ11A7ZwCAAzT6/ceYC+ikd
	 N0iTAhaomXbuGFEbYtfKIGvPDhQJPOgK64Sv1yVzu96J61I6F2k3VI0sylT4e3BWCxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1fSoy1O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B21C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B21C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1fSoy1O
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-451a49abd8aso11965189fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204392; cv=none;
        d=google.com; s=arc-20260327;
        b=shJrohGltIND2Tyt+QIgaBWZxIkv15NcdN0wWN5uJHkLlW1FIhs5nlgfantYkvcNYq
         1Hm+pahZZbAACi9r1TWyDzjaYoNZjdG/HNPJVcDblUBOXMFlkp47dB61wmOo/Pd+x4rB
         iRADfvMye1ybuK3NeGuVcMxzaReUPJHaR6jCQOF/3CY24JIkg5d9EbraPXBG0YDGtTi9
         L0J0Z1TKlzSz0WDOVE5vlsdV8rbhSCr8Ovuj+CEjQSAbnFah9WBoFF9k8UA1DFXeNSP4
         CLEvEf09XDd7JsgW9SlxqSij1sgI4kltM3D2aCn+Yb09YSFnwQMIgIdBw5IIhpE8ZcuH
         M55g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        fh=NLjZ0RvurN/MBQIJVlbqk9/UeSOqIa7QMuDhdBlR32Q=;
        b=n+fB91xRUyRyXFnJQyy1aPAD0auZLiGmc6EjyDWK0LIo7GWFycCw6D2T28TGJ4IHid
         cNB0P7zOvA+/n9g4iwvZBLBccAuUmpETse2P228ZGo0waNq8lg9XkNU8z9F9wKDvPWKS
         Hq0xZgHGEQAdRvDbimGOKpHEfTpCFS/1gQQR9/OHYdzZhQrM59PmXuS79kN/rqPshF6h
         DXNVA0UEusy46hunIu78cCN7W5ZDFKR0LUdrR6eAfjF/zq8Ix6rs2jaoOonEMLwLjF7g
         V/7H9KJvSczCGzL3RgWlc9MZwlZG8122hxMWYj9Psq+mxiVIoG3y/VtIkGPYV39EIlan
         C1DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204392; x=1796809192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        b=L1fSoy1OioKb1spxcLcJ2zg5q2GJINmD5q2SGqd5A0SEUnmCSsZyhvl2eCFZmBDj/Q
         cArTyDWyp99IaIsm0vZ3xWGh0nEMqy58s1txtlANkIHi1V2z4ndWOCIVojTar6ENH85F
         ttOd0scS49Fn4hKkxnzC43q8bIs75s3rqmkYdevkZzLEtbfZ5+gjnVpgWrutDM1uINTU
         vS2BWTNcZpZD7S0WO/VCqwwWqKoomdb8JkISCipA+jj3lIrJGWL3BtkDXNW8nfqWkTXp
         wboGx0C1D2leuuIJR+B7iPO2kZHZChtNJoDnp6cOMU/lLObFSruO/qOMGxzXYW/hl3W5
         sO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204392; x=1796809192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        b=N0+hULG48AGEIHh+gMYCSsUzLS0VmMAuvbwv6q+hg0YpOwQHjqutuPjsu2Orc5ak3C
         SM2xw0J2Kh4GABgu5JqL/qEUaotTKYaT+X0Xr1V4PXUUE1nZqYKJ+sZnf4zJljEuSdAa
         mrVS7jiB0tpwkHGoffGOWviAbL2ZBHANeWuWSMhfunIbrQz09m2QP1svGeX+FhEqVWgs
         c5z3Im0C0+3NH7uELok0qLFeQd7wSQx8ejGlsurQpxOfnhma5sSY9yye3oFX8oLcAEh/
         nMttNj+iBnEtK7YiehWz0AenR2x0+mFar2Zdrmmf/Qbd7MrpMWkPC1hOoLrbgcc6SmEe
         hxxA==
X-Forwarded-Encrypted: i=1; AL+hErGiHsSup6F4T2qCDDNaXd5Qx0naKoH8xvbMk4dHBfp+URLCR5AbNozv/ayYnW8dLxQLH3znGMeLw3Gl3YQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wJyhSTG+7RnEae3FMp3Gy64EuDzqPXGj4SjhFs4+QSrW6DCY/
	F/lWOFbMPzUsrUUbvfzaqR8pBMgyXrfAZ6Spaxn1T1HHTR3uRK90+bersr+OlL37c7gglGlOm1m
	EwoCSCqsjXlsn9VPKEcajRZA3Sytcb0g=
X-Gm-Gg: AZFdTZe00JPaGpoo2l28IDZKdW3smZ48rylQ+8rmp1cSKIsbSx9oy5hO+slfkp/LXif
	LoNab7wy0vVrrHElfgm9hbELPbGzKXv8lz+ax4G6wE6oNS0y7fx6n454bEq1gKKiHXXbb9MGAVw
	ke8zG9l8hrZBhQpkzkxTVEf8FLix8CF5+/rfw8N5O+dJTZSFvS1DMo+AKLevaAws3m6eEiatktI
	pT+w5h0uSfMdS1wt8BYYgTigCUdAzSuetBd3X6ueHm0tw2NwUZI0mgBSTCYOt9Jm4KHf2NPvEPO
	iSyG35qW8UP0nIoh3jyjUEWwBWBQlJuWBh/wLs+4xvLO0/wYACVX4Swg/aX3xXZKAYG1hVUA7qI
	j9gfHzI/KylEykvoU6E29xu3pQmzmq7doaJEgJ/fNbvTrDN9IcTG5yX1fWIjSzpzshi+kN5JTtv
	gwAKWxUhXLyLngEL6yZD8YJH/G4x8jWkajykxH29Zc2stqPQAIryMd
X-Received: by 2002:a05:6871:5306:b0:4a7:455a:b186 with SMTP id
 586e51a60fabf-4bc82c91abbmr37377003fac.26.1796204392464; Wed, 02 Dec 2026
 01:39:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Wed, 2 Dec 2026 17:39:16 +0800
X-Gm-Features: Aa3M54qeW5HBsr2ZsfXVFIUYoE657UblCNhASzLl3K3POk-B45R4Is0vyaLeHiI
Message-ID: <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-mtd@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com, 
	David Regan <david.regan@broadcom.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 17:33, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> From: David Regan <david.regan@broadcom.com>
>
> Add support for the FM25S01, identified by device ID 0xa1. It has the
> same manufacturer ID, read/write/update cache variants, 1 Gbit array
> organization and 1 bit/512 bytes ECC requirement as the already
> supported FM25S01A, but has a 128 byte OOB area per page instead of 64
> bytes.
>
> Unlike FM25S01A it exposes an ECC OOB region (64/64 split with the ECC
> bytes in the upper half). This is the same layout as FM25G01B, so reuse
> fm25g01b_ooblayout.
>
> Signed-off-by: David Regan <david.regan@broadcom.com>
> [florian: commit message]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v2:
>
> - re-use fm25g01b_ooblayout rather than create a new one
> - update commit message description to be more specific about the
>   device's geometry
>
>  drivers/mtd/nand/spi/fmsh.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
> index 6352e9c9e502..a2bdf3a44503 100644
> --- a/drivers/mtd/nand/spi/fmsh.c
> +++ b/drivers/mtd/nand/spi/fmsh.c
> @@ -216,6 +216,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
>                      SPINAND_HAS_QE_BIT,
>                      SPINAND_ECCINFO(&fm25g01b_ooblayout,
>                                      fm25g01b_ecc_get_status)),
> +       SPINAND_INFO("FM25S01",
> +                    SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
> +                    NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
> +                    NAND_ECCREQ(1, 512),
> +                    SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
> +                                             &write_cache_variants,
> +                                             &update_cache_variants),
> +                    0,
> +                    SPINAND_ECCINFO(&fm25g01b_ooblayout, NULL)),
>         SPINAND_INFO("FM25S01A",
>                      SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
>                      NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
> --
> 2.34.1
Interesting, I have the same patch, byte for byte at:
https://lore.kernel.org/linux-mtd/20261123165702.641230-1-hjf3108@gmail.com/

Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
Tested-by: Ho Jie Feng <hjf3108@gmail.com>


>
> ______________________________________________________
> Linux MTD discussion mailing list
> http://lists.infradead.org/mailman/listinfo/linux-mtd/
