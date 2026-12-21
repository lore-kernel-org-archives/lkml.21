Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833490;
	b=md0d3nWbza5A6eCHq+Gc7KiLnj4otbSDa6NyBVTu1zTqDshOS17IY2gZbmpw6n8AAwyD
	 EdiL+fGIF34gsrCERoJL5i6/B4EwIj9/6g1yrsb021UgJ+Mi/EnF2JJzLrToJS0ZVx3dC
	 IeVzGkgvrIYtDLBpfhKe+jcvZcbIkIAa/1tAKDaZtPow0ZsQFDf9e1SDWOo4s2LwCLwEu
	 KIbuiVEURVgm2vPeeOotr1mf4NJwExS/wdibJgZ8XM+fAxY/t4eg482/aStAgplMb1p/v
	 /rCBW57XCG+QZiUicSIxA/0stvXW7Z5Rl66A8GAoywt7LpvgLbhJ72io4dRbg3Xfmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
	b=U4UC2wEkiI5kfjxYKFti6bZFKR158Wu9mgqFExUGIM7R0zNkkxJnsgPwQR5NfOebvQVx
	 Qb88Z/bM+iG4x7woexG1VpQ9IeZarz8QndPZgms3Xjjv+dOEaARVF8pKQNcuF30RwwEkR
	 ljC0W7ynUor2sS2leajTiaiJpHQ+hGq+39QiFOW9usQIhiqmd/pMCiNV/jfIotSbCCgzd
	 ABU1vSOblNR/mJ4AIdxlNiLlw95VO8/AiHr5eMu0TDJD5LsHinp9/OxK1FEYjIz+5TIHy
	 WSOBXVtW2VqKeMq18Bm0WKweJJxauLUyNjmW8TW8qjm1CP/tHjKRxTfwrgc/ZxHf/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1dXe1zJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED34606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1dXe1zJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so8263494eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833489; x=1798438289; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=Q1dXe1zJC+LWvsL3gYxM4zfiQ3mD1eD/kPZllJGGa3ES9joNgT3tVSfysE0TNvN3di
         6R33g7SvGQxJ0QUAdUvS0Z3hl2I3hoCatchMxB48nHnwgOxg3V1WgsrJ7d25bimRwl65
         rgL+DhO3QlvFjS7H4boW4TVyB8h9en8xB0hhRKDgGebr8mBBiqcGlF1Y/LtDXcMm6R4c
         DoPk6Ub5tVppLSECWqiNO3xtZbYHSL3UCTQ4+R2h7IRMZY/QP8Oq+ICa1RgzPRRgSxzD
         vueA4jXhNFV/I9LdIEnHh4+2+/o5tdbihNeI/8eNRKF6xohs19uWBT8w1Wstx8/tnAP7
         p0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833489; x=1798438289;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=kWFi5eBJh7/86P95KnqiiyPVMh4Ts+ZMeAkHlKwTpoO5e/rH2orW/ntOGb4vg/G+GQ
         KzmeVWSfENfO5ZRGEvzc1nVEOZAITTI5L9gtaL6evta0xVIGcr1ueA2oXAvGXGlU7RUG
         6piZiFlyDbobG/xkaFJZ02/SXXTIxsoxCci3RYhHfQiYeovv6d+960KLuVZlfndPhuqn
         GXgUDl2q4TmFZGHNekqPmzCZ4/L94nG9OL+J9pVEysty0AyH/0bb7sdv1qwfppDEXN3V
         /BTSUNbR5nxajetM2vJkBRdDxaU5rqZv044PkYZ6LR/bk8F/R8kDAPX3X1SxC3NmTmpG
         uaTw==
X-Forwarded-Encrypted: i=1; AL+hErESALHSr3VcSTiDtQ/vevluOASy2hWt1FbZAtrxsm+FSHYRxohg0jtUMJT+7EZv6o1OkW9UhG2ScAtlPew=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAnT57GaDuzS0DHwWnbRlDgKYwOXWLV+AlcOqOPvhLsGOE3ZQM
	oo0R3LMXYRuApCiEUlSkIbSOoUOLmUhdKejPo+Wkl9f3ibRXnXKgoL3Q
X-Gm-Gg: AZFdTZepT3h0ELP3X4k+s6bjtU56RuXh86RL1kYdxpZTzwLsXWJf+k3QT7GJDBJe4CX
	qzwp/dzqVdmhMOFdj62h0Pnuek7j0jFgGyv+jO+itaA0ZyiUhXizh1G1G5qEjAi69zGezh78rpy
	H8EHYcWVqfJYBzCxbS2yCX1LxcLDqqldbs32xx08lw0vFDSosusv86HMWAHRqB9d2LfWNCtNKn6
	I79tDDLfJhWRkTQu/03IPXo97e++svHiSDhsu7YwGFtiWRhFux8ncmkK0BLwwmQhd8qMbOiH48o
	xuihp0WO5vmjLUKdzXrK8nNxkWRSh7OuplSud8qYaWw56mh3JVlbETDywNxH2kgT6MScOeazHIn
	X0JEK1/6jJDWZ5M+yhgcj1nWyW8AqTjRTC2zGL6M/+wFg5k4CColdj0qwJ7q50sbx4/sP8weMkB
	wOoPxmd6c0IbjbkZC6IkPJSCxesZegqXwGf+TqqDrhkx4pS7VKcrIsHzNO4mxRnvuCblksY7Pno
	npiXqbj16f9SKt0VTlp6Vu80vHjyZcUGO601aEavGS4Zz2dKsT/u0Si2JPUFLZwgjH9Tstsi1fn
	Ew4gMAn4ZnlsyqvWsRtmSlt4iwlOCfRsgbwuFFuc9htNoRGR3quuZqwn5Y/vld+tuf4USiZE8kR
	UiboC9AB1N8YaCO4=
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr9707763eec.3.1797833488867;
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm20811589eec.22.2026.12.20.22.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Date: Sun, 20 Dec 2026 22:11:27 -0800
Message-ID: <609b05ff4f2db717aa07e6e5af4caa80@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/9] gpiolib: swnode: support 3-cell bank references
In-Reply-To: <20261220101410.70485-5-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-5-cyan2254650260@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 20, 2026 at 06:14:05PM +0800, Pufan Jin wrote:
> @@ -39,8 +41,25 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
>  	    gdev_node == &swnode_gpio_undefined)
>  		return ERR_PTR(-ENOENT);
>  
> -fwnode_lookup:
> -	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
> +	switch (args->nargs) {
> +	case 2:
> +		gdev = gpio_device_find_by_fwnode(args->fwnode);
> +		*offset = args->args[0];
> +		*flags = args->args[1];
> +		break;

If args->fwnode belongs to a banked multi-bank controller,
gpio_device_find_by_fwnode() silently resolves to bank 0 instead of
rejecting the 2-cell reference with -EINVAL.

> +	case 3:
> +		if (args->args[0] > U16_MAX)
> +			return ERR_PTR(-EINVAL);
> +		gdev = gpio_device_find_by_fwnode_and_bank(args->fwnode,
> +							   args->args[0]);
> +		*offset = args->args[1];
> +		*flags = args->args[2];
> +		break;

And in the opposite direction, if an unbanked chip is already registered
for args->fwnode, gpio_device_find_by_fwnode_and_bank() returns NULL and
this turns a permanent mismatch into -EPROBE_DEFER forever instead of
returning -EINVAL.

> +	default:
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return gdev ?: ERR_PTR(-EPROBE_DEFER);
>  }
>  
>  static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
> @@ -48,19 +67,22 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
>  				     struct fwnode_reference_args *args)
>  {
>  	/*
> -	 * We expect all swnode-described GPIOs have GPIO number and
> -	 * polarity arguments, hence nargs is set to 2.
> +	 * Pass 0 so software_node_get_reference_args() returns the stored
> +	 * argument count (2 cells for offset/flags or 3 cells for
> +	 * bank/offset/flags) without falling back to fwnode->secondary.
>  	 */
> -	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
> +	return fwnode_call_int_op(fwnode, get_reference_args, propname,
> +				  NULL, 0, idx, args);
>  }

Stopping secondary fallback here also drops it from swnode_gpio_count(),
and gpiod_count() in gpiolib.c does not check fwnode->secondary. That
will regress gpiod_count() and gpiod_get_array() when a device has a
primary software node and GPIOs on fwnode->secondary, so gpiod_count()
needs to fall back to fwnode->secondary on -ENOENT.

Thanks.

-- 
Dmitry
