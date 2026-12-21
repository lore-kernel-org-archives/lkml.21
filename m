Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832981;
	b=1PQ73e+LA+vKnZ6XDYDKxdc2+YamFvQjkOsmTFJwGp3PFDvjbnZ8136DYMPJq6K274Ae
	 mF8PnR7t7cGh5OYCj/8YfiuaBzZeNPeRXeRL2lfYz6llZUWAyKxU8P1v+sBL1LF5hGeks
	 IBLNJr7qSBzNfMWPT6gRd5NzvdH7XqfNxBn9F3mK+ecfj/T1VXLwetykrUidIZ2SqsUk1
	 swTnj467/NhhedSK+pYRkVGw77hj83q8If5EPou5LLs49SN3X3tBbPI1EGMnASPsoizUq
	 AklUwED1tE+8psjDhRDuh/bIqh7g0E1QDJcqcxBTSmIlbV0qHpPJK2Ot0WJr+OjlcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
	b=zaEcYyj4tp9bLnrdxgCWi5NTAdJUtDFewRrE4O/BurWOb/sSqBvzI1Pv9rWj6l28H2g2
	 naWDEol4y9WzHNrUtpbcEHZIriLQsz7ttQMF1AajETk0DOxYEVPaPIbI0EvhV3Jt12ut3
	 aFpGL0pwl9IoIIyuKm9GNNUwH0LuWKCu4sofdwIthrVBeq6hbH2sbSV5vpvWJ54mQPlua
	 AcLJZsnBXniq+/q48qRRBfHcgmA5Zg6g+p0IonWZmon907s7IY7//rNKFnqRjigHxeAXW
	 kc361Rkv9jM0qU0FfNlKxN1O1NhjuSUn/YHa1z1vsN3CuAqxB9pmxzyt6AJzwtwR30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ7I62Sb;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F75E606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F75E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ7I62Sb
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6635178c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832979; x=1798437779; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=SZ7I62SbTgjc2g0jYC3+YgnwD49V3DtrIjhlF/kh40tdk0jSWEOd5brGCmmCU/6GPl
         uDxXCGuczS2hB1a/0jR/nR52w4ovz62Di0Zkv5AfdGKzZXESsRoJ4zzcDG9qhab5VC8Z
         vAYvbCKNvc4TpTCvXMMjgD8mNSS70ILKFEU36LSsBGrYA7i+Rhdx4XH0PSWW3hft+4hp
         tp9mk2aoWarF93rnN+5YYeBqEKNJOEao8ymb+0VVn2LiniC5YcrBf0pVEP3Gm5IkWqXm
         NVSJdjkAZJNTv9mAk1C7FoKZgZqLzTTgEyIPTc9OyuvyauqLOYAfrA8qb8gPS9W85IE7
         Vphg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832979; x=1798437779;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=AoAzw5rWGVTtOzv5CGlXueEZqtrVSfQIHHq9ZEmJpw3G7QupxuU+m3mfagPJHhwvqR
         oUTmN0niQtiDRP14eR4Ldpem9uJ/v2Ca3CmkQVUdGRub0EAvfMd0qJO2FwChleSx+4k4
         Ot7Y2i0F1SMSjUVqx/QPfHHHkyz8F4dJhLL8JtP5GZVqp9sexsPFZZ6vnnxv6JjAKm7w
         VvXEYORWFFQNb+rXnP4z46u/CfWl9W0kOReA3Bxfv+WZeV3rW93oRDW6zAeRf5jnksm2
         ozeaQfxapAw01hwDc9OPdIbt6xfmSPkLRFrcbUaJwpAoURhtR8FS6ze7wxIDJBRn9OzJ
         pkQw==
X-Forwarded-Encrypted: i=1; AL+hErEWpeDT0sVm080iaEoodAOcN9umAiaXRSde1fNo/VkfDMvwz6g+y1E2EdASdX/Sb0o0LQiLcC7cc7y0xOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWsqt8a1TSXFGRuvLSIxSJDqMAO3kG9s89oORCs6djgyN6MVS6
	6/hrZZXZi9wfjFtV5nX1hioYj+3JwfS+7gW66SXViRGu3c14mt8xIXR8
X-Gm-Gg: AZFdTZdwo70ySKKpNya5yPPPrz17laUotKXn6tORZiuWJqFxwDQc32ImvVCS82EZ9Ta
	K9jHfJ6SWhS1A+Iwlf1DC+Z/qacIW8TVCUr+oRT/8gWAslvaqoaVBorm9w7ntS6Cy5gTIW2XE5n
	aF5tDt0w3ov69jviUjVdJbXnWCIjHH2gKd8qWdXNR+eIx3SDCgBVFlq+4v8R480wwXW4RZqbcm7
	SDim5WwjwA9GPtCcGmk/zuDtr9QgOgzyakLSlFkewMmnuFKV2UrgR1D5gh8PMW/q+IkIxYCcAvZ
	yXNtyBf+8fVpNDBEvM/CZrSGCAZ8ZG3Le1BG5Q7P5kC4fBUyY9rAgwQRx0QI9qtSELipfiWJBoB
	eDXjjowNEXhOG7BKpHr72kn+GxtPVEfX27D7eTLJk6jRcUEZeix4brZJLnRPIL+9LjBmmRthR76
	YdkVQdLMqG66Onj2+QYz5TBKg4jlJ7hTgaBi9fAH3GzaxGr7Y4r3qToeeFu/mMCr/+Kx2623NHS
	t6ly7yAKySUk0aJnF+f9NK5HXEXF+czPr4mo5K7IsGyQU/FdoMdfwsyKngPfvte9Oh8Z+G1cE+V
	tmbXOcAo9uzy1CMxbaYE/KSszcWoZHGZ2b00Jce/tTao0sNvB4nmIDM01WyHLdtHN1NrcVgIOy5
	W2ebke9d2ixptTDc=
X-Received: by 2002:a05:701a:cb90:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1c14dd4c74amr5731751c88.5.1797832979449;
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm20645546c88.13.2026.12.20.22.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:02:58 -0800
Message-ID: <e609899fafea2bcb4ee5da6bfbd8f57e@gmail.com>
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
Subject: Re: [PATCH v4 2/9] gpiolib: add explicit bank ID to gpio_chip and gpio_device
In-Reply-To: <20261220101410.70485-3-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-3-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:03PM +0800, Pufan Jin wrote:
> +int gpio_device_get_bank_id(struct gpio_device *gdev)
> +{
> +	return gdev->has_bank_id ? gdev->bank_id : -ENOENT;
> +}
> +EXPORT_SYMBOL_GPL(gpio_device_get_bank_id);

Instead of exporting gpio_device_get_bank_id() and having reset/core.c
open-code the 2-cell vs 3-cell SOFTWARE_NODE_REFERENCE() branching and
reach into parent->fwnode, I think gpiolib should export a helper like
gpio_device_init_swnode_ref() to build the software_node_ref_args. That
keeps the encoding in one place if other callers need it later.

...
> @@ -1254,6 +1271,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
>  	}
>  
>  	gdev->can_sleep = gc->can_sleep;
> +	gdev->bank_id = gc->bank_id;
> +	gdev->has_bank_id = gc->has_bank_id;

Once the existing multi-bank drivers are converted, it would also be
good to warn when adding a chip if another gpio_device already uses the
same fwnode without distinct bank IDs, so new multi-bank drivers do not
silently break lookups.

...
> +static int gpio_chip_match_by_fwnode_and_bank(struct gpio_chip *gc,
> +					      const void *data)
> +{
> +	const struct gpio_fwnode_bank_match *m = data;
> +
> +	if (!gc->gpiodev->has_bank_id || gc->gpiodev->bank_id != m->bank_id)
> +		return 0;
> +
> +	return gpio_chip_match_by_fwnode(gc, m->fwnode);
> +}

If the finder takes has_bank_id alongside bank_id and returns
ERR_PTR(-EINVAL) when a chip exists for fwnode with a mismatched
has_bank_id, gpiolib-swnode can reject both 2-cell-to-banked and
3-cell-to-unbanked mismatches directly instead of silently matching
bank 0 or deferring forever (see patch 4).

Thanks.

-- 
Dmitry
