Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795933640;
	b=g7/6EAaV4WCj1vEjOfTjVFOkYkrQnZhjcBvaKUmYC2NXbT3U/edrO8Uj9RZGxc/+tgf6
	 2kBmgJbudrdk+/pVXDICKA9Tgu5+dhsRmwkhQjOZoL5FDacLf8xw5GazoZQzuvCvp/ZPT
	 HunqiZYwhJWRldpwe8c1Rmt3G5wDc/qddCqtlU41LuBG5/McU7YkEF445LIt9FMiPoh2d
	 DTHxCbyD6m6cG/TsK5OSjudSf16/B0PiNNNjLSKlShzAk/SvUV7a2fuqiIdQiCmTdddHb
	 Yw5mxTDMekhSCQ7vIDOWNXp5VPx96DcfRdxGljoQwxyFFNx8dl+dknhlpXZ0W6GDjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
	b=LTc3PdwcaaRq+hSs4ssxxAkNebFD+yp2SyIas3WWdN32gChVYUTI2cYCIbUqM8lpI/ch
	 +HfXvIjY8hPa13FjqdAZFs2nvg4xRmHtzjnoFcji+PnO5P10mc90Omp2rngHd/hMJHSHM
	 GUgKtxO+q15TIQVKKkBwKrcJf6AxNTfk5s8bZMn8ZRYYXL5is7gAFMinSSCwE5zvqwzOo
	 0VncEIYnsSbhjoj0texhf7T9Huf8k1moVP5mW5bTpiZRNMS7slzysyVsQSLozXj7tH4dH
	 QSb589UJ7owDKG9RAwnwC3YJFFyC42ZpA6px60/0kTmSqmfq8kvAxNdWWEbN1u3pM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cm/+1UWk";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079A1606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079A1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm/+1UWk
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so11695899c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933639; x=1796538439; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=Cm/+1UWkcwLgNXQUhwhTK9HXu9JH+Cc8TI6n/B/NDcoEiHHlieeT8qB+rr71H43UjY
         0stQzBBLpL9eWACg0AE45J4MJkicWoP/tGcYALWOR5WAd+tn4eYdXp4NzycKe/3qya3I
         1tnlC1suYdXORWb4K8ejnuRSx6JpScEzXFrfOriih8/c6yrYeIkx6qO/zcLS+Ra1yfZ9
         G8zuJLL7IY73c2VFWiW+/9K5EHiVAgXgK4hp6EhAxuVFfEI/Jrejn8Q3s9PdA5fVdzxi
         oiwRDbXEoqLKOpGzs8RbaGQG/hj9/5U17ewwgiF22PFSfBvqSsy1oFl8Ddl4Cv8rX1dn
         auew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933639; x=1796538439;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=PlAdMtl8xxgDT4uIPyoYej9x0qUgzWl3+66oDWe2FmClofpGiBiOwklWw6ICoCKoVu
         rjM+qs8J/0Bm1WAcoZS3KpUIOI2bB/loJ9W+mzOV8QwaG9I5HRgRD3x1M4htOg20cJQ1
         4kVRC97eAB1tLfRD4tPaItUL9LDLQ7LRRLg+pHKmlyozNHy8TOKBaq56oW5qnUpKfErC
         G9fCnecme+PbiFDKOLEwLJXs7jFrcgs7mH7j1l7i04EzGyRFB6/ZeE6ilTsrnwUGRFYI
         R6LhpWX+ed2JdjsYo3wgt30eV5upEiFuw9rKailA+8Ax3Hl+Yg3ZUXk6plzRQ7tY5Luv
         pTIg==
X-Forwarded-Encrypted: i=1; AL+hErHIrORFzE6sQK0rFejUYNWMImeVsYEfE38OG6ki8sjhhEY97xXH8eItKDhRvIliaDk3oNGa7uiQ75XfKR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FceiheNPRuG+TUm41sxvce0DSHKn7H5GVA1prV567Fk3o1wGg
	nBatO0Y8ZzhyFn3NI47so7MhV+ijduqjQJoP7KFwEgyAT93xLTOrbKw/
X-Gm-Gg: AZFdTZd8VPR4WRPMv0aiY6aH/7T/y0Jhn70a3vVtmUJ5ZvSQHM0ItSf1iol0GEq4p5A
	IeSmLZ9lK0tP9ejLjqI1tn+/+B50/xP442IiZgs52yE2MvSS7MxfjSQiELPPGQdwgd9k9wsHzxq
	9fiL8ZKj/qg8tX2puYtjNECyRZqz71qVZJLC8tM3ylQRq4/ixPlfx2xHhBMzaiCw/fWDugUTYNb
	Ov5Yqpdyq8TGYHFk96F4/ZsIU3/+W9MXpNBncqx4oZXgYQrlhC9RxVYBaypfQRot29Z2HSlfAlO
	gJV0NKxEbhbHLEIr6RB0riA93G8JZuZvo51fazX1lPJw3EOqX3VaDpiuwmQ3ri48JPJY7r+0vnT
	fYv+SNdH0H/X+KiZaM3LlDdVR34rPp+PGFCvRbIpmtUP/scYO+YGYixvgibvPwcnZdmz5XT6Hw8
	PjK/z2zf2ubPrxXjSTjXIL62GuKwq5b3UTUDgqQDYNR8iQ+chqHU8BT6iNSc1oT4ZugLadE3H3F
	SclhFjRrdApOiWE5BO9vlI3dvg0RV+/9/ApCuFZHV8w4HE7CuGmmsIw4O7mhVsVA7s9xqHZPF7o
	0Ia6sH/CnzmzwUPD13JIoNMdjBDbeKcRWDubtTx19EZfDn/2nhTzzC/BdXTrW07UHvhX5Cs=
X-Received: by 2002:a05:7022:1711:b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1b5568ac791mr25545806c88.22.1795933638933;
        Sat, 28 Nov 2026 22:27:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:bb1c:13e6:7cc0:289a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm66948281c88.2.2026.11.28.22.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:27:17 -0800 (PST)
Date: Sat, 28 Nov 2026 22:27:14 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, 
	Jens Reidel <adrian@mainlining.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 10/10] Input: goodix_berlin_spi - validate ic_data and
 SPI max transfer size
Message-ID: <awvFK8MEL5shuSjR@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-11-lee@kernel.org>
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
In-Reply-To: <20261127201050.3532488-11-lee@kernel.org>

Hi Lee,

On Fri, Nov 27, 2026 at 08:10:04PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() dereferences ic_data without checking
> spi_get_device_match_data() for NULL, and subtracts the SPI read and
> write prefix lengths from spi_max_transfer_size() without checking that
> max_size exceeds both prefix lengths.  A controller reporting a small
> maximum transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if ic_data is NULL or if max_size is not strictly greater
> than both the read and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Fixes: 4d395cb071a3 ("Input: goodix_berlin - add support for Berlin-A series")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/input/touchscreen/goodix_berlin_spi.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/input/touchscreen/goodix_berlin_spi.c b/drivers/input/touchscreen/goodix_berlin_spi.c
> index 01f850f484c2..377c81a3e3c5 100644
> --- a/drivers/input/touchscreen/goodix_berlin_spi.c
> +++ b/drivers/input/touchscreen/goodix_berlin_spi.c
> @@ -133,6 +133,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  	size_t max_size;
>  	int error = 0;
>  
> +	if (!ic_data)
> +		return -EINVAL;
> +

I think it is still open question if we want to stop this at driver core
or bus levels or litter each and every driver. I'll sit on this for now:
the operation is privileged so it is just users shooting themselves in
their foot.

>  	spi->mode = SPI_MODE_0;
>  	spi->bits_per_word = 8;
>  	error = spi_setup(spi);
> @@ -140,6 +143,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  		return error;
>  
>  	max_size = spi_max_transfer_size(spi);
> +	if (max_size <= max_t(size_t, ic_data->read_prefix_len,
> +			      GOODIX_BERLIN_SPI_WRITE_PREFIX_LEN))
> +		return -EINVAL;

Could you please split this out so I can commit this separately.

>  
>  	regmap_config = goodix_berlin_spi_regmap_conf;
>  	regmap_config.max_raw_read = max_size - ic_data->read_prefix_len;

Thanks.

-- 
Dmitry
