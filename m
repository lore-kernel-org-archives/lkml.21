Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833272;
	b=F7iAfDr8+vNt+LEvTwCrA47OpYckfJOznhwuTytemQY3/UnmoF4gUN8/v7uvFrFwHNzq
	 SgjfTfoVGG8xh6NPKTG0H4zBuqCMNymCh8vzZmGhoOAxFAu5W/E4FRZshx+jMEsufik1g
	 Ymr7jmDKcOf9qQSPghz60SXV9pNsLsSrftmuJ+0TVGoaf2jJ51bADInJS5Onv229bxVwP
	 Mep7YDBrD0DSMvcN5sUBp1ItirXZlBzUfCi57bn6he94oyHZ+1hhvaBRk1sDBRHb+9kVb
	 1qMOV5ltE4HnlVSmliO9XnAPF80xMTU0kpyawVpjCovv3JnIJXoAlWovLq7gBmZRIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
	b=SNd/M/zE+kWi282zb2xbLZSQFNDWnF28h2J3zdESyodsd06OY+6cz/fWs+Y+SHuNM/9p
	 YdJz5kkC8uw72etVWCef8wVte0tLfUCVaNNrV+VEfPKFxU/ce6avGjNqEHHsQvUB0WrYf
	 VqKkTIHpDyzxVQAhTetCbZ3v1KwkcuEE5B3AU4n6EVyhlPVMGOceBIo3JGxS32MLnPlr4
	 5KxCAsqTAIe/uaz2vn9zsBhQnfdxnNTfwWee5rsgsFEefTBQyjBseBy1ntyPBxEXbYvlP
	 S+tZNzDI9frrm9RvJTRClO5dzrIFiXbyp9jT6wFlKBKyFW55kRjljn8OcKnEFiNymAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChsddyyW;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E650606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E650606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChsddyyW
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2444455c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833271; x=1798438071; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=ChsddyyWxcMSdxSRyvFzYzNgr4ZcbOYXE8G1D+AaHaWeKTsb40KEihXcbQPxkl7jw0
         u5j5RVUMddLR8WUlKT0fWL8+g0qwWYdB3B4VGTuUBW/zEQ6nsW5OGuH3R5unt1jqcypa
         9VwN6UE72UTx+Uh8bREwFeV6JtM+LuPepdXbJe/dqZFKyPRcG1kRxJgjRBGpA1X4o5qe
         OAybd6TRKSQ4FsrcZaoMuGTmcEHwxu9cKj3fg/W6ts44ukZUXU/q7UozkF1eQ8pxicjk
         mo0JX4dDLgCNABhV9zQppW+7uqxeLvfdfdOepRryTBeOgbq+WJytDy9GocwMSRYhWDMM
         DFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833271; x=1798438071;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=kX0d/5vX4cwE56RZlF3hrDMOvXXPYXG7DN44URJxim3OpMR4LdSG9deB9iHAczucoR
         s1FD+4ItHvQoEyimpRvQU/vZ6G7YY0XRqmkcZ12ctFveRdcyal2pF388viFnxDALOLm8
         gopLzg0OurCEs0z8szdTRnwoVTBRXykuHvBklhcvgrP2ISAqIgnpgyN+/wT0xPEW6P97
         VWc48xO37uAJg56OnDOt3RkIIJ5s7FRMXbIUmVTL4GglyqTvL0k1aTZvkRtTVumOXTpD
         /9XbNGwQDW59lnV54En8x8t0mboIYVuYOFYxFVLmUTQDDx8RcDT8E/JX5Usj3+E24imy
         mL3Q==
X-Forwarded-Encrypted: i=1; AL+hErH+N7jdAzbAqSJIZlk/0z/wTQKYzsnFepo1TsljAlcBzgowq9X6ldcrn2GL6vPiW0Vz9QXuWbpuFlkAIDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi1AeyA7KwkqTczm4gS67hzafXGjVKndXgz+AmnNZjlyyvKCXZ
	0cD8gWvZ/LLCrfcZgJ6Nf5Pkj02to6MLSTeTycjiWwPl15VDPSfoi4Hl
X-Gm-Gg: AZFdTZdWGkH/NV1bBeMNxHtiKhwsLlQrwYX+5TkPtJ8jiipmMn5rmfbGIT4tYTPsep8
	JzYKjn8ZgtvNQCM9EVezXqN0EkLmeyy8mOgOo+KxhSBHawvZ8963zothAKsk01vgPWWeoaEL7hx
	Q27YlXkzeD5YOycGrms9raus5tbGyenY2JKXLFBKN1ldXgvEsHAwVdhpcs0/EQgT+Z28qlgzvIv
	Ierzv/5mC5svFuN7Zc00Oqm15EJrjnrccydiVf7qdOw2DunFuFtdyHQOjFaEnfPzeI4rxDyaAhF
	Nxn6ozSCTHDoKw8MYW3FkuGEud2FkgFetrwMOikU417OYn4UgkDb2ln7F2ND3gytHMX/0BytYva
	c5cHEAlwVFdrN8fboCt96to8E6ZZm0UAMDX/JxiHSh8b7/etuKa8MPNuVmEJB1WShwhUu6+O6zO
	oMbx6xZ38gecXVnIKp05I8DbSIP7u//Wo+wmr7Y6lN9Uqb9CmO6smCEyBves0V552ogbohA/VWf
	iD1tpj5PhZNrjJcJ/ROlj7GyQq0EHyor6pHpZX8z84F8DwiQmRkTbiTZKp3B0LOcSOKdTcVg5IL
	Q65VXie+MIsWUxF/Z4OgIqW4pOaTuJSscpVrDZjSJ109rKXFLh6+lNdg+/56x6Douz/lh/KBKjS
	Bus9IqdA0RhP4wYqdNyG1sS+iFBM6wS3Af9Y2
X-Received: by 2002:a05:701b:450e:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c150a8f690mr6181027c88.13.1797833271348;
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm20655506c88.9.2026.12.20.22.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Date: Sun, 20 Dec 2026 22:07:50 -0800
Message-ID: <1c62c7bcce59aaeba28fad1fb80a37ad@gmail.com>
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
Subject: Re: [PATCH v4 3/9] gpio: use explicit bank ID in multi-bank controllers
In-Reply-To: <20261220101410.70485-4-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-4-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:04PM +0800, Pufan Jin wrote:
> Set the explicit bank ID via gpiochip_set_bank_id() in multi-bank GPIO
> controllers that register multiple gpio_chips under a single firmware
> node: gpio-spacemit-k1, gpio-lpc32xx, gpio-mt7621, and gpio-brcmstb.
>
> Use has_bank_id and bank_id directly in of_gpio_threecell_xlate(),
> of_gpiochip_add_pin_range(), of_gpiochip_add(), and
> gpiochip_irq_select() (also ensuring gpiochip_irq_select() verifies
> d->fwnode and d->bus_token before matching the bank index). Remove the
> now-unused of_node_instance_match callback and
> of_gpiochip_instance_match().
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>

Please split the driver conversions into per-driver patches separate
from removing of_node_instance_match. Once 2-cell lookups reject banked
controllers, the driver conversions also need to be ordered after the
swnode, gpiolib-shared, and reset/core updates so that intermediate
commits stay bisectable.

...
> diff --git a/drivers/gpio/gpio-lpc32xx.c b/drivers/gpio/gpio-lpc32xx.c
> index dfa18058ab..8c92c727b7 100644
> --- a/drivers/gpio/gpio-lpc32xx.c
> +++ b/drivers/gpio/gpio-lpc32xx.c
> @@ -519,6 +519,7 @@ static int lpc32xx_gpio_probe(struct platform_device *pdev)
>  
>  	for (i = 0; i < ARRAY_SIZE(lpc32xx_gpiochip); i++) {
>  		lpc32xx_gpiochip[i].chip.parent = &pdev->dev;
> +		gpiochip_set_bank_id(&lpc32xx_gpiochip[i].chip, i);
>  		if (pdev->dev.of_node) {
>  			lpc32xx_gpiochip[i].chip.of_xlate = lpc32xx_of_xlate;
>  			lpc32xx_gpiochip[i].chip.of_gpio_n_cells = 3;

With bank IDs set on each bank, can we drop lpc32xx_of_xlate() and let
of_gpiochip_add() wire up of_gpio_threecell_xlate() instead?

Thanks.

-- 
Dmitry
