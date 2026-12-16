Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434040;
	b=03+c6Mcn9xF7rh7cTipCP+viYq2mmaw//HnBs3RPTglEOkfSEZ6EjQHI43e/x/I5tR/V
	 abEWZ20O8Qu1SdD7wGF7NiERfcosGX8OlWsoJxZ3mzhpbJonyZe88R6epqFGcqSH6isCL
	 isSZTUlp6rGMMNgLdJXNTNuvAMDiZeC+EJTO/orAtEeBAeZ89BQkh32zcEq0bXS74HeZh
	 oeW8ZxTzoU9uOG0Pirql+nwW+3heC0ZhN8KUksn5q7haz3WGixolxxUh7lwbABgluZO5g
	 WPdJqcBX0skssB0MHgPz17GLjezhHEv0ZK/GJwjNqqpwgUYFPNml2zsEHP7GYr5DWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434040;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=IKG26T3IoSsDn38VcRiy9uRuGEvPkkYMxdqAFN7zZa8=;
	b=o+f/qknEi+C/Hi7HwtWDYlHs/9HHeLK60Qt5RMIPGpQH+7HF7J+fwXNVQIO8sBpxXqut
	 wH1TO2pY1DMG2iRqXDppiFXr1BkcJmkXPpFjBDxSGIrXLYK+vc5GhQmR4nzcElBDOHCvW
	 HW1wFOrVbqmosJZKXc6cqhlUeyHlehWjuaMMPKC9uxOwloy/Bqw112lDBJRYZjZ9Dfivo
	 iOM15fiIIa4cpEsqwA3Cm/jWr8RwIt1RMDM3YMov/3THkQ4XzJ0augVV/TZLA52sb6oXm
	 Xelev4Yu7Cz62qAv/libjfRmsSANLdqi+mqRvuKiGSX6B5Z1ym1/9v1sDEnD84+OMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sIfKeJ21;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4EA606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sIfKeJ21
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BE536C07291
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:14:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 93BB860887;
	Wed, 16 Dec 2026 15:13:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A3E9103C1F43;
	Wed, 16 Dec 2026 16:13:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797434037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=IKG26T3IoSsDn38VcRiy9uRuGEvPkkYMxdqAFN7zZa8=;
	b=sIfKeJ21r2wa+w/BEj/KM7mA+iAC0qvvAA4ZfTcarBE1HrnLpQiFW5ZibI4fmQs3YPF1f6
	KXVtPk1eYGgc1ub+nrxhIbg3bglQGiJGjYudzxkoMGLe0JKtn6zaPFlhnmePNq1iulUFOh
	PrimHg6jQ5tnjl0YhSVvgsOdeZhPsN8tKEEH3dEDchLoIsVu26sJtyZ6H+W+swUTy2jgSZ
	KJz3F1Or2n6Pdy/awpYMTSmyDTLV+Grgje8y0IHfjr02AjLReAz4N0BK4vzqGmaBusQGn/
	yiFx/p4mYezOeOoF1HIpE7PV8/R8uXJkS5WY1Y3yyQAmnU8GcaVsxAFSibO3xw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 2/3] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
In-Reply-To: <ayD9ts3u/ake83gl@gigadevice> (Teng Wu's message of "Tue, 15 Dec
	2026 16:43:34 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
	<ayD9ts3u/ake83gl@gigadevice>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:13:55 +0100
Message-ID: <87a4m58dho.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3


> -		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
> -					      &write_cache_variants,
> -					      &update_cache_variants),
> +		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
> +							&write_cache_variants,
> +							&update_cache_variants,
> +							&cont_read_cache_variants_gm9),
>  		     SPINAND_HAS_QE_BIT,
>  		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
>  				     gd5fxgm9_ecc_get_status),
> -			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
> +		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),

^^^^^^^^^^^^^^^^^^^^^

>  	SPINAND_INFO("GD5F1GM9RExxG",
>  		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
>  		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
>  		     NAND_ECCREQ(8, 512),
> -		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
> -					      &write_cache_variants,
> -					      &update_cache_variants),
> +		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
> +							&write_cache_variants,
> +							&update_cache_variants,
> +							&cont_read_cache_variants_gm9),
>  		     SPINAND_HAS_QE_BIT,
>  		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
>  				     gd5fxgm9_ecc_get_status),
> -			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
> +		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),

Spurious spacing fix here an above. I believe these were introduced in
your earlier patch, no?
