Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=ew36939W+FoXAmnIG4Woio3zgiB+WPugjnmaa35U6lnl8EqXZWqUOHPeT3mII7SWar91
	 kVDPNa4SvUd+gocdW54/rNKGMgjEQrqOWkHfv+q+JdviRRlCxSajt5UtEngU0/17REtYz
	 YHFJPPuFGomFDfeeDvJz2zJhJu0gmw4cegCMD9I0MRsgF/7MayvlikTBeNuk6E+HQvWvb
	 Dzfek5u9qrK0ROueBg7+ljtOPvZsbWJZIIlZfZbYSIOo13lyKRYZigmY4+vAQTsVfipVu
	 uKVVwS+H/oRFK5xE14PA2ibWOfH7J0heLWafPv+HyYyRAl8c3whjEgSKqw1wpq0EVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
	b=tlzLR1XmvCPAcSx4URAJmeeZ4YOJ4thT86UhqR64lDg8Ia6Uv7lISW7EZTebxD6uaBiT
	 bYvO7JssT6/a5ISIUKEq5T+FHnJzCyP8kqifKMOoub4U0DgDY+oG72Vtg8ub/UH5DQlmZ
	 jsvQQo7L349pf9WOBm83AoUMdfP7hDnrJ7p2XnXoPNV2hBqpswtFjQ7IK6XHuz8WLqdYE
	 c9ImxMGWoVGDBe3MUbCI016mMfu+4gjURquIkmMZLmCM52wAnU628uQG3zWKqtu29SFhn
	 RonzO/Z8oxg9HCAjRn5JYgKrIB1qCQPDsZ7wacahc9NMxlFRlDc6VgMzrlOX8S58G7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVHCpYiY;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E10606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E10606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVHCpYiY
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so3245218c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=cVHCpYiYDfo3WhEkX+zPAOKGEary5b2wjhHcnzG3gnLOuQzlgvaAN2mx1YVyOGvMv9
         TNHYxOoWA4NUIDeD0uxxjXbXl+l2cbxYvwApTIhlZrl6WhIMvT26Jqz1llfsGSgUQ7xX
         oCcQVPUotMBjEasOwYmpguD4AO/2RqiqhQMKF0P+xfCbkJhs1lQw6XtkjmZnQxGo74md
         z44R1VeoYfAa4h0iE3wuAUD2qNlvHIhoF2rKGL9+HZFlWJSzUBI6hT9S7JyTUPewEVxS
         iJg+utxFrI+41fN34M9xUiqIbJr7r1yBtPvA/WQzIg440I3yQZiORE5r8S6MsLuNiqLG
         M1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=l6nPIfLRsL9apAg3AEA9Up0fbSpJdDR6YHsGRoDlaD9ji/nEPBmsWscaAd9QVwKggE
         IKwnyBO9h6ypqOYBhVRlbcDgHj1lcoE1X8+ZxzqyqPWFaV58VpB3Dv+2Rg+GznFsWc9n
         3dNvS0zFNdNaFmGOPa8Nr7S8nePefhyJ3M89+5XJGfPghRbAjoJtay0jAlMCVAspmQtX
         FjpjKo8bOBKHV8DFVt8elXQqmlqt94r/jeNGbmBBf2aaZfTTqg6AtQBuabvVWV9RpSJ0
         m55MNkPgdvITWwzuD4+eJPbY7LXlQs6ePHsXRDz73H117LWIEXxQt125Xpd7HXdSokYv
         iSXQ==
X-Forwarded-Encrypted: i=1; AL+hErFgvhDscKG1BGawd9HdesuXe5PWohDXwEzdJRN9ssknzdTt4b/m0+cPJvCqlv8ISU0eGwClSNktgfE1YSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEsh07MkmXmPgSAS8hb7wB7Hl/zCLTKSBq7gwRg2k623pmx1Ai
	fbuO4K47BsCqNGfpWwrADZkJvneRVLXw1NZaAh666kLMvmcirYdKecTP
X-Gm-Gg: AZFdTZf+qkEAYExmuik6iw5JF4O8ysbWvqI3pI4M1fU1q9z13dLjzMztlpUlQz5rZc8
	a9PcQbRP0ZYjm2zqzNHX3SnqeoYatT+ED8xbpyWWcWnQtbh1GfNUahtlzYcygKl9XeWm1HeeWDM
	Wn1vqVdoUm2oy8bnmtbDlP+KpsLcR2VN0Uj2aGtnN60VgtpWeb2hlVTtVyTcpDpgCSfsTq6jV68
	5fynqiXeeIeAPAHOwqOOJnD+PAmnKcel/o4uvmN49MyR/TECD7b0JzHuJkWijXonlViUS/UUtXS
	i6RvEOV2sVxoAn+lNaEdbxzN2mHxta0M+dQ0OZyeyiPGnqW1x8iEmG3G7+Ay9EoP72WkuSvFp+G
	dYE/Ypi5RDlpG1Pw3fwfrU6Iu14OJTiyAQGUQRL1RUpISJXA5uC1KqxboPxboCaCH3MRXuqJM+t
	hWPe73cCKsnyRdUU77GFiN5yWIpq1EgxJVG5pm6y33JDW4iZFZU5PoGk/wxAfgX1IBDjka+vzbm
	mTGfO/J5vpki5dTsKa63JBBHwVkz9R7tlxJd0IVLvtJd5OIMKNiSZQEpuRTOqzKFcQp0RoFGs8x
	sW85zofyxRgdQmxa9IOIxInJHefGuBn2SJzJ5jZMaShBOv964DSc/9VRllweYV1Ku1TUM83iXei
	engpkW45w04kd/2g=
X-Received: by 2002:a05:7022:b18d:20b0:1c6:fb26:83be with SMTP id a92af1059eb24-1c6fb268848mr861349c88.18.1797833767853;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm21477054c88.1.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Date: Sun, 20 Dec 2026 22:16:06 -0800
Message-ID: <494382d239adcb7df8157aa72a6ad766@gmail.com>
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
Subject: Re: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
In-Reply-To: <20261220101410.70485-7-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-7-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:07PM +0800, Pufan Jin wrote:
> +	struct gpio_device *gdev __free(gpio_device_put) =
> +		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
> +					      &aux_args, &offset, NULL);
> +	if (IS_ERR(gdev))
> +		return false;
>  
> -		fwnode_handle_put(ref_args.fwnode);
> -		fwnode_handle_put(aux_args.fwnode);
> +	scoped_guard(mutex, &entry->lock)
> +		match = (gpio_device_to_device(gdev) == parent) &&
> +			(aux_args.fwnode == entry->fwnode) &&
> +			(offset == entry->offset);

The bot's point about matching entry to gdev is only part of the
problem with multi-bank controllers in gpiolib-shared.
gpiochip_setup_shared() overwrites entry->offset in place and aborts
registration if gc->of_xlate() rejects a sibling bank's pin.
gpiod_shared_desc_create() also always matches bank 0, and
gpio_device_teardown_shared() tears down sibling banks' entries because
it matches by fwnode alone.

struct gpio_shared_entry needs to keep the raw DT offset alongside the
owning gpio_device and bank ID.

Thanks.

-- 
Dmitry
