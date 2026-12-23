Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037221;
	b=bPLnyPSogz++fz2kQS58DEIIZ967XOD8Co3x/eXUScVETASckwJZxfNwWrHBRXqADhzx
	 nLOmF3bqNRyVhY82qO+X98byzh78shtLVF8nCwW+Lm/gDLOJOzcPpG2sgegn4e22vESZx
	 s1vujVR1SRqzreJxbEE822ZcYO/Xmr+YdvN3ksGx648NmI25qtJN48E70ji5wtZ1zMd3x
	 Ua/Ryz7VEKCIXUJ8tWrARP+trZwSqqF8mSUjuLQ+hDEuRuxH+GZQcMuncG3MPbkoeuy9i
	 XZ6LPtf+XFFe1ZC3njlQMDtlCWT7ZdLMFPn79TkTVgWQItM2Va2RaIF6e3rqBtu2VDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037221;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ChuxoJDEKFfTTp4rojaZ1KfpqhHOKcDD4t+cHES6NCw=;
	b=kQCSdSWQXhKq6jbFLdrIrzPsq6dAMTuTkRnB0C3EXePCYcf3diZJkd1FeZPBnHGDa6/T
	 VFYFP0A3S5dSwFks5uKx3kp9BTMmJ8a7UQbGyHw/GXaG2zPCFkYYskLJXoFjh5JRjBJw0
	 f0n3gl0RmVPDSrAyjzFE2TkevOLw2rD0uMsrPd7pDXohUGnRiPpWTbCTZZ6XC51cew7hf
	 mDWheaqMdPwCbodwgL8bilbsOgFBtaUZKzC+q6dEWem6/koI1P/M/AuFuC9WIudw5TdfQ
	 L6rAEKIET4yQOaIix6nohcLYYvZxBOkpbzINdBSQU8sTvEjZgBfS8vS4Rbb+97rI9WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NH2gTuVX;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EAB606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EAB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NH2gTuVX
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id A291D4DC;
	Wed, 23 Dec 2026 15:43:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798037037;
	bh=G7GMe8nnQKqoiYdQ4jhuZB4Jt0kDfKUrE34scEz7yY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NH2gTuVX+D+x38kFEme8xXIFfAmIIWdMkCuRFyEu1djm/OrE5ujxZG5xQCISBK3nB
	 7/QuttsSJl1RCPvRjORr255vDPY4Os2My3GY2MjgZBMhzY7gbZ2qOtu6bxR3HxYhKa
	 7tfzMBGBVll7h3RlFpKWSBIQNgwVXTgWGVa97Fb4=
Date: Wed, 23 Dec 2026 16:46:51 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Bongjin Jeong <raum.jeong@ucgroup.io>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: max20086: Fix double put of the enable GPIO
Message-ID: <20261223144651.GC44382@killaraus.ideasonboard.com>
References: <20261223141650.801-1-raum.jeong@ucgroup.io>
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
In-Reply-To: <20261223141650.801-1-raum.jeong@ucgroup.io>

On Wed, Dec 23, 2026 at 11:16:50PM +0900, Bongjin Jeong wrote:
> The driver gets its enable GPIO with devm_gpiod_get_optional() and hands
> it to the regulator core in config.ena_gpiod. The core takes over the
> descriptor and puts it when the last output is unregistered, and devres
> then puts it a second time. Each unbind drops one reference too many on
> the GPIO device.
> 
> With the GPIO on a gpio-sim chip, KASAN reports the freed device after a
> few unbind/bind cycles:
> 
>   BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279
> 
> Get the GPIO without devm, as fixed.c and gpio-regulator.c do. The
> outputs are registered right after it, so there is no path that would
> leak it.
> 
> Found by code review. Reproduced and tested on User Mode Linux with an
> emulated MAX20087, not on hardware.

Test on a real device.

> Fixes: bfff546aae50 ("regulator: Add MAX20086-MAX20089 driver")
> Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
> ---
>  drivers/regulator/max20086-regulator.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/regulator/max20086-regulator.c b/drivers/regulator/max20086-regulator.c
> index 8c3ba372d..6399dddb6 100644
> --- a/drivers/regulator/max20086-regulator.c
> +++ b/drivers/regulator/max20086-regulator.c
> @@ -262,9 +262,12 @@ static int max20086_i2c_probe(struct i2c_client *i2c)
>  	 * avoid disabling outputs that may have been turned on by the boot
>  	 * loader. Otherwise, request it with a low state to enter lower-power
>  	 * shutdown.
> +	 *
> +	 * Do not use devm_* here: the regulator core takes over the lifecycle
> +	 * management of the GPIO descriptor.
>  	 */
>  	flags = boot_on ? GPIOD_OUT_HIGH : GPIOD_OUT_LOW;
> -	chip->ena_gpiod = devm_gpiod_get_optional(chip->dev, "enable", flags);
> +	chip->ena_gpiod = gpiod_get_optional(chip->dev, "enable", flags);
>  	if (IS_ERR(chip->ena_gpiod)) {
>  		ret = PTR_ERR(chip->ena_gpiod);
>  		dev_err(chip->dev, "Failed to get enable GPIO: %d\n", ret);

-- 
Regards,

Laurent Pinchart
