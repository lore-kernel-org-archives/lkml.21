Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080363;
	b=v7RX7kuZrspb32gZK6ivUOuWjueW1R+x4FKeQlb7ztVc2t0mJPIeh7qF7Yome7jNjKYk
	 RsLgI4lSRYyHHRQ2s/KI8eYDtj4A5NlyRHgptt8JctObN3XL0V0w1tW/SlR389dNLH2TX
	 XEZiNKKYDfOfb5QPO/BaeKV46mwfvNUxdOlNly5DaUL+QjuDlWOBtl10qC6yWpXyMFUpS
	 66q5vRCA5tsvpc2vpkPSzoNn/KmfdCSkg3xzoRx/HLamsBN1csgF7conzg1W0mhicq8U9
	 lSx4ambeNjHsD0425vdCrpP3aVVnRJJmJivVBaVGcyEIH0xVKhw1VccQjI3RYcBNx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
	b=PvTL/XRaVBirZ7GhfgdETBroA/C/Yn9I13mUbnANDWmE3HRvtvZhvxZFvFrO3AYVoxpe
	 ERYsTLpubbf4ykUu3Gpzp7D/rPwXAFpDk/vP+BHUo9CMd1lgPRxop8lEPQmo4eNXybu57
	 mnbG/Ffv0mHDOfnck/FDUvnLY5arcL3PhrQGQTPvJyMB15l4bSAaUVQFErYBm3eVZloXZ
	 S6slwnX6dkLJ5PoE6nYWTQ5TkvyHMJIEl42rHwz8EAml7yySxlN5dnti/LSK1hJ9Sxha7
	 b+wh74T3i9noHObqx0hk9ZrLFmhFYxCWW5G+n8NhnVhZd9v5rfJFYwkR5RBq9lMfCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNTawLsp;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859AE606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNTawLsp
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9539695e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080362; x=1797685162; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=rNTawLspwh4/QyMLSZR08iuMBD0hC7TYHF6Qdz/t9Va3RyYHqSQyRQVqU/BBkrgbGP
         JWel4GlgibsHlbLLpjTXXid6pSGdb+4A99W2MbVNDBkZA+R7gBr52C5g9D5Bke2LXe6c
         ZByzXcgTmSOGXT+BxGstJuaIbRtkVWdZX/GCKFwuDQ2H8ELbxxK64dW96oou5eQdHC9Y
         4gSlEzZ+H/mQY6GqirsSeYIsoyoLcGMmoCVkitVDfwsyVwt1fjqRzsw9QBu7Yq3oWI2h
         4kysvcVVjHsx/+2U5swaCEEQN8UPybaVWdFCH+o5sHl0zQoxWGIB/TtaVbufVK5Vs1l8
         dkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080362; x=1797685162;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=mUj+FtvD0HBz2yF53sfVP/OT2DrBSE5kY/zX0Jrg72N0vd0oBntUOTDp7o6F7DzrHB
         +0hLyWc7aYaygcHksZLyS/PVEt6UOLOG2aENwUb2dqikCTcLG2S3GtFzfNTeDZrjA7ae
         /I3URdyRG/eCqfJWSX1NwhIKfPsr2sCCBWmM7lNQFOXQxGiu03BQtbJOBV8r+FLryMpy
         Yoji8+2p6yy6O2GEf/YkR/UxKZQ0GXxh7hD2ZFyLa4oLjhDYAGmB14yJmVM+XvzHVZFY
         wsFfH6zgJrA0UnErvhF0FBzLwfng1/FMkd0AewosCpOylb0g77S10juPphYyujPAHI6f
         ZIqA==
X-Forwarded-Encrypted: i=1; AL+hErGJV1JfcxDguzSs2NiaWIXDG9MQH5ojqD0f8Mo3ByIvLcWOc9HvVApLxrAzGzoccoDvvLBoVJQR1tuu+Xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IwDMRBQbTEerHxmevyIhqUvjQ6F1cpIQiVaT9fx9BCfVVX4Q7
	ekP9SHEhiaaWxhrD7rgpOXqGLg8xH1ldcR/aRAQiGdFzSVyl7REBHQmQ
X-Gm-Gg: AZFdTZdllsJXq26VAgc/KxJtoqpDRUACqUnnY8UAlISiUEbOL6UAVvhkDRScYd6eHDl
	VUX6AwKKB0dA2+DaNVQSrolXtymJpaKOu5kqJqXX4o2uVF8ruGfZ6TZehfsj+BZ2GQxpCGLZ8je
	T/4P6UXajj8jer9l1NR/tiwyuROrLTEYsxsKgJTTXxb1v4gV7/9UMz/lcysyGEomwaCq8T8loh8
	iN07mhmHinF0i818T7/4xKS1LdEs1Eyf5N5nRfKhG+vDhbTEYk44F9XxenHomE9Meg4wBPBCKug
	A5I0uv0e4P/GtJCghb2uVOKSVI4aTxNukT4E9d53UGcHSviUgDkm/UW759cjOJaBSxA/T0H7jWf
	ByzdoFLJhn4la4qGLbbOnyVK1eM+e9VOId+1sSTvokWf72iRYK6sHYA6UO1R9X9VXnEzv+PZqZa
	+peWcyZQmWw2meGr8YTDIwmuUDsgf2e78VSOxcz+zxODw3m/Ggkmnwafq5dzR7MpUZqHqCmFcEj
	NDs6NMGyQSq9ZOUH5RXAXEodljXP1YpjLqkKJZVd0C03p10h9pLjVY3mZCBSuQ+fuT+HCyM1G1S
	uRCz4AGuwrWXIcFKVmlJbKV7MSrCYynfPTsSIR7OFjIyKs6cmmrd/OzIRTuvLzHZSq6kVUSdwmB
	djtqv2lm/VCAIO6blIKsOxQ6jaBQ0UfViqPrn4RcjWTScAy5eUSdPOcnWfoOI3YOCsdlnhw/SPC
	VhZvmZxLNVpLTiQw==
X-Received: by 2002:a05:600c:34c9:b0:4bc:2406:bfc3 with SMTP id 5b1f17b1804b1-4bc36876bcamr19250655e9.8.1797080361806;
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm13579611f8f.55.2026.12.12.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Date: Sat, 12 Dec 2026 15:59:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
Message-ID: <ax1FJUgJaZDjTYu7@stanley.mountain>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>

Let's add Mark to the Cc list.

On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> controllers may perform DMA directly on spi_write() buffers, passing stack
> memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> when CONFIG_VMAP_STACK is enabled.
> 
> Replace both spi_write() calls with spi_write_then_read(), which uses an
> internal DMA-safe bounce buffer.
> 
> Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
> ---

The problem is that spi_write() needs the "buf" argument to DMA-safe
memory.  Claude suggests that "there is already a helper function
spi_write_then_read() which uses a bounce buffers and that the usual
upstream response is to move callers to it rather than add a new one."
There are some examples of people doing this such as commit abf221d2f51b
("gpio: max7301: fix driver for use with CONFIG_VMAP_STACK").  I suspect
that new vibe coded drivers are doing this for sure.

I don't like doing the unnecessary read.  So probably we should add a
bounce buffer version of spi_write() like spi_write_bounce()?

regards,
dan carpenter

>  drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
> index 459dd7416b1d..92836075e2c7 100644
> --- a/drivers/staging/iio/addac/adt7316-spi.c
> +++ b/drivers/staging/iio/addac/adt7316-spi.c
> @@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
>  	cmd[0] = ADT7316_SPI_CMD_WRITE;
>  	cmd[1] = reg;
>  
> -	ret = spi_write(spi_dev, cmd, 2);
> +	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
>  		return ret;
> @@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
>  	for (i = 0; i < count; i++)
>  		buf[i + 2] = data[i];
>  
> -	ret = spi_write(spi_dev, buf, count + 2);
> +	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI write error\n");
>  		return ret;
> -- 
> 2.43.0
> 
