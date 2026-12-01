Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123928;
	b=wh2kQr34jRhtjiqQEYLU2EefWuufE9aHahrqFNWaDySAPbCRglxOWrieP4KdXrEYIeJQ
	 7WxwmXsVn0KYqMCfrlUX3gdn9Jj+1W9MjX1Fc4r7rLMYkGor4N6qCI+IFpoUXqzr76bN+
	 hb28xYFLj2vNoovhhv1Nwe/JJWCZzZl/5poXbaSPGTSbyEUVoND51OwNlaa2atZhAwDvE
	 X1SYsrgF3dyeWJzZKtR4JdK3RamHsXtLlo3jjN+XNGeX/NoboE7+lSmsrZwaxDSSfrPgs
	 iVzeSfeRrT4C9gDZdoiRkNbhrsmRrlR0mr+t1K4BP1mM+jWuOybeQ3Hrsd/Qu+fDYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123928;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
	b=y3VATdCsgVHU0kisgZfyC475dw9pllA5puDGTo70BFfx/m1um58TaB6/WS1/Dv7vGELr
	 aczx/eUPg6/XbT/B+JncdazJ7ojB8uVggfdVxLFm0NYZ5M67XnER6n9mjIz4McGpAgwLI
	 CX1XIO3h20XMAr9qnva74leCJ/jS6xj6p2A7p0r28WU5obhGjZvGuoiWhXwB3L66JElJy
	 zSC7F0Fpa5VY4z/KbubCoqfVwKpvMOxsXEbkSwZxwxn2TOxyTS+Jm5gE6nwomVcvDeNdx
	 /7sMWbkegHVdUfqw0qCD+YmPz4FoDhCzNt2++gqh8tYNXwtM0EGkw3PNW2wqe1/e/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A932606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A932606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5edf97136aaso6875203e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123925; x=1796728725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
        b=ZaOznTYPUZoNYfsXRkuyyCiGb5odhdyoqjI0CngG9ZO9SWimvdgYvYRFO5+pkFomua
         JixHBYcPRzWfRCgePnsXRntFGZ/a1V5MVjMtk4AZevl5aBlY3/NOuX0JLB8OnfVaRxwb
         8+3O0ncg7GtcM7g/Rgnvfn+4HX05FFcPKCSYFFwmw1ooPXlkorGKfcmbc4WOPQ8YkaUB
         +et242IMCnPJNQy9Bus/cTt0w47t4Myo1+Yev2N1d5nk3ewd+ygj9QS2/nCzEmm9ZMGF
         wha8g5KL6Nf6C9Nww0FbKe81pfp6Cypx4M002Xs/BfEQ55zkpSD4BJwwHjLRpXQoqs8k
         DawQ==
X-Forwarded-Encrypted: i=1; AL+hErFjBmlSCXdEPKKdsdRu0ccmxLFSwOV5mS5BlKncINM7bI27ZJZA1Yxp3FoxQG6xphbpX2bfzGeSyGmXTyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z8we1fC4ftqStx4rdQ+L1TiWwftqgnTHCV1WXm5k222WVGHyf
	WpijfjfPDPXD7O5/tbf4CkLK3Zlj5JKW4Ba0nuO+IAo6ObFkYEQoR8g5rBm2pMGA
X-Gm-Gg: AZFdTZd6XtwXjv6XQMvu5Fu6M61OjzYH/5ciqERu1YgF3xWRdHnJFmUCcXNspFVCiu9
	cyDA4tllnfTMH+VrJ0gq11gs9WaZwpcwsmzBe4fBiZhWAyUDzC/S/CPbYmk1Mgm51sMPui9SYfS
	yUsQSVugbKFYmjzm9PPFuhycX0+nSNla+d+CQalx3dg+Xn8zwQQAtzDA9k+uSqxvKG4Sr92nnB0
	cJgPkZ0ywRrdX2vyOxqU/AGBD5cmLXSOlcBEkCShzHa8j7wRnJs50nthruGrnx1iz/1/Qnut4pP
	cvF7A13iLeh+9vjVYO/wQWtiYFm0tdJs45RvvbrI22LX1jGaNk+fBxp8ROXn+gNm2c6kBYpxyhh
	J33cB6ZlJfRJBaWccurH+h1HzEIQAP/+7+q4QXmkLnzLUvRGM8Z2F0wcDQSxEgFT2ICGf/F0qwm
	QtH21403JGpKz5lwSJxz7i1CfDfhGqOEQzINlL9gUHBU7aneYsQm/3OAmn6we9Tlo8+4IegOg6n
	892rVr2ymSoKia1sySwCERb3VqcOheOwYQ/Wfluga9z78Jh8/wYNmPMkI9f7DRujcpbzVERgNJ5
	3wH5xDaH4c9/Mkt0WX4dC6cMw92dtEzTy6vPC9NtST/BVjyFO9Wdo3LTvT0aEVR7Ag==
X-Received: by 2002:a05:6123:14f:b0:5c9:c60e:3a48 with SMTP id 71dfb90a1353d-5ee8afac64bmr26189565e0c.20.1796123925155;
        Tue, 01 Dec 2026 03:18:45 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b609bc7sm37355644e0c.12.2026.12.01.03.18.44
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:18:44 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2da166818so6955754137.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:18:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzb3OmhGPQNh2No6lNgV57fzeTvi0KVZ+gVRbyBL3VahmC1lfqk60YW2ESN80l8iA1wCNZLQZeMtZFbRM=@vger.kernel.org
X-Received: by 2002:a05:6102:290b:b0:7cc:828b:421b with SMTP id
 ada2fe7eead31-7d7393aff24mr24595410137.6.1796123924681; Tue, 01 Dec 2026
 03:18:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1792792325.git.marcelo.schmitt@analog.com> <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
In-Reply-To: <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 1 Dec 2026 12:18:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
X-Gm-Features: Aa3M54pJvAiG1HGIP34evPZCz96s3fgZlxfnDI3rdxmPPrJ8pgjTQmAnrPSDvFc
Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
Subject: Re: [PATCH v6 15/16] iio: adc: ad4134: Support high-speed data capture
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux@analog.com, jic23@kernel.org, 
	nuno.sa@analog.com, dlechner@baylibre.com, andy@kernel.org, 
	Michael.Hennerich@analog.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	marcelo.schmitt1@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Marcelo,

On Sat, 24 Oct 2026 at 00:38, Marcelo Schmitt
<marcelo.schmitt@analog.com> wrote:
> Make use of SPI transfer offloading to speed up data capture, enabling data
> acquisition at faster sample rates (up to 1.496 MSPS). In this operation
> mode, a PWM connected to ADC ODR pin and single-shot reads can't be
> supported due to that.
>
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>

Thanks for your patch, which is now commit 12c531a201c92635 ("iio:
adc: ad4134: Support high-speed data capture") in iio/togreg.

> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -123,9 +123,14 @@ config AD4130
>  config AD4134
>         tristate "Analog Devices AD4134 ADC Driver"
>         depends on SPI
> +       depends on PWM

Just wondering: as the PWM input is optional, would it make sense to
not let the driver itself depend on PWM, but only the code implementing
this feature?  That way users don't have to enable CONFIG_PWM to use
this driver without PWM input.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
