Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582963;
	b=UnyEMBafdlxR5Q/aR6qp+Z85Yst9Y/zEdZkrWxmn+LFpgPIyQPUfqAxirS32gsYbPTl+
	 p1WEqObykDud0GIuoKQRqZjUMT4XJoPcUICkqX9Vfq8a5weGpimFsmUwlfR7C5j+zJ00p
	 3RoFkzBeQs558ikG+9DTeBJr01SaLkCOPkjLLQSIeB5MTEF9vxpauZ5pQlbRTY2SXgaKW
	 T57oL4xkGB0xpYb9BqNUsCt6fWJWXPf1a5f5BOeIXmh2VffTfIel7+f9slqAQbwTj2pvh
	 gDETjwnJtZTHe4fTMkV2QN4cYu1jR+WIJXWZrOCCQj0G8NlPBshtfkBxU9pGniCGvcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582963;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=RRM1myuywPwKpOKX2rUe3yx9CucMAQFyATTdtfWvHSs=;
	b=4Nszf6nn8M28JOGFSrp1Em7uhD4mpFAyLT0H/34sJtnFp/eR5j+cbX9yh3mTAYkYNG29
	 +ntZ6tDR4HkXBGytxWGgl1Mk1Ad0G5+Q0/xMXwg7pFZZHBwMynWkq5WyS94nI2NPeLI6Y
	 dpk218MFQ3+MpfPu1qWYumRHcleTPlAElzvRD7PHAdI7STPwwVFCBE/Dw5NbuWOChSWEo
	 1p5s+QEoHZr7KChA9LkRjDiDNWHWfrh2bbyU2hIVo2+xUfDzxNvpqP6H/H4/l3DfG5tAD
	 Qb2Y3zpdOdVHdTtoY1VYptdjxdafSgKM+aIaFur/Vak/QGuBo3DHWhbqJpIokcK0x6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ELHdTKnC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qgovbKNo;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB93A606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB93A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ELHdTKnC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qgovbKNo
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 3F957EC0285
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Fri, 18 Dec 2026 03:36:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797582961;
	 x=1797669361; bh=RRM1myuywPwKpOKX2rUe3yx9CucMAQFyATTdtfWvHSs=; b=
	ELHdTKnCFg2hqYgodrmsZH/afR7xZQoVJuyjnzgzgqXZ2NTNZjHy1kJp9rsTEvt6
	nr4Dr+ewD+T/INItJL2EPDLoemOeW+txNshIntmal31jTXYtplDefpyOZLNrQKXP
	UwO/qnZI7CkLOYoL5mQEa7OzTmPASHB+Iu3TTV7Exsl1X8agaWig2c1I6YwwjPKW
	yusF9Gx/OcXgGAiV9aZLMbH/y89D+Mky/2gAcQpDo/ObaisM/OucM3kuuRB08GQv
	LXitsvYVZyGF76ig+peB8Azcnu7+69wgIK1Iktd6QaiBgDrHzYmt7CqIUpVIQhmT
	WnPZeLhlYZ0ttxMKuQ98wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582961; x=
	1797669361; bh=RRM1myuywPwKpOKX2rUe3yx9CucMAQFyATTdtfWvHSs=; b=q
	govbKNozfWr+hcac+VlTb29+OTLe49DcPpHan8x1qoT91tkbXAKipLaOwppf46GP
	/TviXfYMGtnNrgM0Kj95629jkBcf9aZITRnxTYH272zNSr6LCKhFs+G0QYexdlhx
	FW8UAIDCRnVIrYtzqqm52ST1u/VdMqSM0/RFUaYSWl8BX2/yvJNjTwdSXg4t9dGH
	4Sziu2DVYrwvJESTVlVMQNXN+ocQvIJVTLXZEWS2CUnSoJHzHsayRGeDY7yABim1
	bD0RKvQqxgs2qJAlM8C+xN56TA2QetljNgSIXVFawagwRpFsp6bW64GHpxI4WNb3
	ytEaP8zzrK562j4mkNw6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582961; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ajRUb4E2TqJWjQ+oavnokMwaQDvBbiFL9P5dMZw/ZQeihtb
	GlhJYzb5nuw3dRv82+vR8pqeUJ3jn+xQo1MRIXdBo3gv023YVJDG7p/HD5IRdkEQ
	Iv2a+wfFIHPfQxbKoGbhKM5Jdqwpf8ngELWwyZuL6CBVTuN/cbgY5WiW/2bcZ13B
	WDfFLL5/JXCvyMBmbZNqbnb59U4varyzkVqq8SINMvlgSBNF1rdc2LTdFyfTkeBF
	0hyLw+iFteelD15YEQdmagOrSE28Otug/wOaJ1KlXfX3O8hP5ieQVplfK02WRK3v
	EZcwmQ/1prmPS1lagP49HBvUlI+Vi0g5xVkUCcQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PoSLN6SkOH8ATZ6rID2FMSKLgGcVL7MHuC+dgd1uWuk=:g04L83AAjlZOIL3SL3Ptk3YQLeA659GnR7lojCjskY0=;
X-ME-Sender: <xms:cfAka_U-2b8aumrsYsrLhGnNEGMAc9ypmO8MeZhOKDCJWAFlFBkxfA>
    <xme:cfAka6LMn5CtVM3AD-86k5Ta-mONpeA0wFziElNY-DHMhPboIDozcuWLVBfHe9QyN
    VpzFVXSlKQFXQ1BQ7Ls5pOXsuH-C-CpM_2mzYj8CigszLrEYHyJrpdC>
X-ME-Received: <xmr:cfAka_CBWc5srxJe4_96guUdUSnEicAR6uAGB3MZ_JZcnuu5GyNGPWAtD5_dEN8elWdMNg5kDzEDubxJkj5QRAKYbn1uFG8>
X-ME-Proxy-Cause: dmFkZTF+owhYbsGrXBUwjQSGV7lEBd18Ya59UKENpv9wwK96IseE0UNsZ1phzV3X9azeEW
    A7WNgYW7moCPT2bJKRNvEHLrCxv3/oW1b8z9yvcaCqqB3Vykio6ObRE7Bu+7yMjSGQ3TAT
    9B+bm7fT2MDDtu5hhdW2HrhAXjhmdFQV3Jl7cPW9R/NewK422Yw7ZBJkOF9u56PrS5Mtlx
    XnO5vax9wxTv7EzV1SbSAwb0IeUrlx0h8FImisaGbJ149daKNZ+/xNvzrCqrXrxzzATjgv
    udcNJYKB3UC1c3d2fdEzR1IQa5hd5t6ChI3VKR6f+sBmLYypSG/++XKHLh9ZRLaii3uJHp
    twGBWwGSJ5axk0y3h8Vjdq+6HYvRKC1FGdrQIAV3+MBkwbhY+hOvrT/DbpAOUuNzbPtxpc
    6Dd62moVHstd1NGafpba24UJeeLNlttZ3myONZw324dR2k2hrq56vyeAdJWN+qBJm8ioLm
    VNJtTC/kXoSoqkvHewiTt5Qj1MgmZ0CYDqE3qLMlPhEg9xswI2Ci9I7pj5xTmCAHMhsnny
    BQQ0Lf2RkOTA0lwwWvSTzuRe4LeCCJTKHfwr+OumaS4CKApexESbg3hHyAzsvSz2GIKMWE
    748QNwCX2Zv19FQHz+VxsBvcRa03RIiZNg7rPachHqhlqGcMGjSb6Y6t6Nxg
X-ME-Proxy: <xmx:cfAka6eopj3jTguo2oG7Gk-ResypgP1MDgW5Ab65moFqNOlRDPqt4w>
    <xmx:cfAka-0I8MgL0iibcGQf9ZzJR3h0Yp3mva6h7peROMSwdD6x1s7_zg>
    <xmx:cfAkaxhxVgjYhvi9CsFUGDDxHQBasj7XOkEfmnyq4MJIk2QfTrR_Hw>
    <xmx:cfAka3mzkBGvfJ90SJzcOPEwZDPJMClCBv4Ig2AoPIFFzWwap_6joQ>
    <xmx:cfAkaxU0ir0n0zCbREWyNL13YT5TDUAmQHYbyRXjlwTL8xA1PaNxvBha>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:36:00 -0500 (EST)
Date: Fri, 18 Dec 2026 09:35:58 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] media: rcar-isp: Fail buffer preparation if the
 ConfigDMA buffer is full
Message-ID: <20261218083558.GH1104229@ragnatech.se>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
 <20261218004914.72493-4-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218004914.72493-4-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your efforts.

On 2026-12-18 09:49:14 +0900, Hyeonjun Hong wrote:
> risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
> full, but none of the rppx1 block handlers that call it checks the
> result of the write callback. rppx1_params() then returns 0, the
> remaining register writes are dropped without notice and the truncated
> configuration is queued.
> 
> Keep counting the pairs in the writer once the buffer is full, without
> storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
> the count is above the number of pairs that fit.
> 
> As the result of the write callback is not used by any caller, change
> rppx1_reg_write to return void to make that clear. The rcar-isp writer
> is its only implementation.
> 
> Not tested on hardware. Build tested for arm64 with W=1, and the writer
> and the prepare path were checked in a userspace model built with
> AddressSanitizer.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
>  .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
>  include/media/rppx1.h                         |  2 +-
>  2 files changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index db741d27b844..d5a5790ca1c1 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -503,20 +503,19 @@ struct risp_conf_dma_write_desc {
>  	unsigned int count;
>  };
>  
> -static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
> +static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  {
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
> -	/* Bounds check, the pairs follow the header in the buffer. */
> -	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
> -		return -ENOMEM;
> +	/*
> +	 * Bounds check, the pairs follow the header in the buffer. Pairs that
> +	 * do not fit are counted but not stored, the caller checks the count.
> +	 */
> +	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)

Please don't increment count here, it will become very confusing. Move 
the count before the if.

    /* Increment the number of data pairs in the buffer but ignore the 
     * write if it would overflow the buffer. The count will be used 
     * before consuming the buffer to check if it have overflowed.
     */

    desc->count++;

    if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
        return;

> +		return;
>  
>  	(*desc->buf++) = desc->base | offset;
>  	(*desc->buf++) = value;
> -
> -	desc->count++;
> -
> -	return 0;
>  }
>  
>  static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
> @@ -541,6 +540,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	if (ret)
>  		return ret;
>  
> +	/* The writer can not fail, check that all pairs fit in the buffer. */
> +	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
> +		return -ENOMEM;
> +
>  	/* Fill params header. */
>  	cpu_addr[0] = desc.count;
>  	cpu_addr[1] = 0x0;
> diff --git a/include/media/rppx1.h b/include/media/rppx1.h
> index 2e761046db38..0ea4c7e41265 100644
> --- a/include/media/rppx1.h
> +++ b/include/media/rppx1.h
> @@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
>  
>  bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
>  
> -typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
> +typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
>  int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
>  		 rppx1_reg_write write, void *priv);
>  
> -- 
> 2.34.1
> 
> 

-- 
Kind Regards,
Niklas Söderlund
