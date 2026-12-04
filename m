Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394786;
	b=NgwJzWNrlXI4VJUJ0837VeUiVtwCmY6wcFHSJJpK0QvoM4u2GAlurKdviPoj8jq/Dkj7
	 cVrn4wb7qvD9jUo0/qwtMuU4GzIctt5pojF2K53MrfNavS0KemsMef/elUrhUD6SgwV8c
	 P7vX5EvQdDrudedFqZ+7G45HlkvAfxU+/V4MQUTav3wU/idVjpQeGu0982Aw47z7H4YaE
	 0MEwskYYGn7d0Roe6hn2XPn3Ib2HP81kg1GWjJo+J/cFzf0QWyiWAim5q9lvY2uPwUSL5
	 gYjbPczFg05Ai5Wwi9+pUqAbAfYXpCU9qd+dEr23beDLea/5AP3h5VdzMIh0qLRE7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
	b=Cmrxs2G1CE0FktSiHdSvyjIuZ6LgX3VSM8EQfRNhT1oBcnGWWJ4ydw/nbZadh465lcYO
	 9fsx1K9hbHGn+77HT0UouPGoS8zSRKQeZ6gdgzN0UuyHe2IRyJUTFjvOc9SlJSC6w8S4t
	 JxxX2Q9qHfDNy09Ye+vA/PNbLEUPZV1U2wnJinH2im+fz9eG0qTUO+njn7x1H1YyjEipQ
	 guWXKCvKB8vwA3XCrC6ALh+F78JnhEZczVu0uy0oo6+/i5bS970XBjX/IScrTrUngnRLM
	 tNWn9ems0oBLtVy6E+f+ZirzHbf9444oz6fh1k9e779RsW8VP1FhW9GAKi6n+/ms9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TexeZam7;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AD0606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AD0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TexeZam7
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so669220f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394784; x=1796999584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=TexeZam7VGsiywYRBNpPyTU2LgcmSlwuPhMZbiMMp4dyJXcgsxPYTTBjZJaSX4rjPF
         J4r63ge18NbkL8311mM+lykzjv/M+KpLHDEsk2ICjwbRxiVlkt7Oms9AbShP6jBpHzFR
         kAPhDRnlCX0Ybqfo6yvWVZdNq84pLze6KvCOhc0X2F41hU2Y+pYgtnMtRmq6T85tLCto
         Fw34gnFxoaiQE5WPNqr0svrFi7GCsl5FiABaKuqqQQ7L5ljWSpWe+SXYG00uVZS+5TMv
         +23EdkRMBwHIngMF1Sml6l0fR2VJ2lH68WJYbPG+NYHVPp2cll52oRI3vr96fl2xwYMw
         mpgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394784; x=1796999584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=XTQxs3U/pb63SCVSfOLzBuVIdOWUc0DQmxxImaM7HiQiZYukdVSd9XKRkWjly1lAO0
         KmI43XJ/tRPUzIRbPq3SProunSrUSQ/iDS8JHBAbxsF/n0/bNq7HrmEbvxNTseLZmI1p
         O6QzENtf5IU5OTwhYYY8bmWnIyWGwAF7kX0piiJmfXv3BV1vm0rFr4fkVsvRUUT9O0UQ
         a04pwI9dXMcoL1/gdRijptBw6iGkWGDajYgeK1aM8JBbeVN8RXTFU4k+N3rBJhkGEJuj
         5+TJtwWiPJX3TXlAPpZ0Yq4rgevJoyxG/XPAg95+WcRxjBii9Rybd6PyE7vm2wD5AwnY
         AceA==
X-Forwarded-Encrypted: i=1; AL+hErEB665+fbpzhdQKQQL6WL1jzyHQCdBUkIja2mvibEjcp7nyaFj2J0amO7hJCcjAfaIPgAwO5vFAlh05WwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSWd96mrceIpn3OWQbfKywoJmxFvFG240vEg3wvRKanM1HHMcN
	SfFD38R4mYYeL6TrdMdQslzQVuZsCTAfbArcFN4pXibZ+V4vJGr3+99R
X-Gm-Gg: AZFdTZfhr/usYPAkVymmu4rXuzWp2ySYUQTYoI89Jf0+nSYizp7ZpuXWpNs+TSFbKTO
	vNJY9E6oVHVzu5HkXdBmsXbnWmy6ANAPxKf2cs4iHHZjOOnrx/hEU42sGnVsABTas2OSxA6fqC7
	wKaC7DLiSOA1z1eyVJhaBQfb7u2PmC+eMqXB5CNBrSEVuQo72ysxP4gBIRTwJffwvpmpz2nBpXu
	4ORx0pdyhXwso4FAUMmxMEaoEUYB0K/EbTS4pV3n8SpeMTjwzxZix+eiWV9XIYwNTxIHnPEwFhZ
	posfAmIAzaDqGhJ8gi6jILiXIlEFzUj0781goeAkVlHvfa5f1aRys23Y6yOghWwHaOiJPtJNVUm
	LPW3Q1X1zKejkhBvPjRQmzkLg9kcUmyyi3jqEbN3kmr334f6ekt81d9P3C/pp4wiY3mtFdVjFlA
	kKvhzUEa/MsaNH/Dg1VaEbp1ToFQEDECWaX6rH/KTkBOro9FtTHXwE2oi+NzbxA2Zd9c6STz+p+
	XQ4KR5EwQ2oB0JpaUP9rjMoLNSh1j3HYH7uCUC8W8VY7nBf6y9Gov5RiefgnGxINU+wbnUses35
	F0UC4fzv3q76/y7up/la/vkI3cJWGKmBsBnbYkWGJehiSYOv135dlfqff852YmZUHSyr8qPL1/3
	BDG3kZMNt8A==
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr4616202f8f.26.1796394783847;
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm5972068f8f.41.2026.12.04.06.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Date: Fri, 4 Dec 2026 14:33:02 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Maxime Ripard <mripard@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261204143302.3aa7b7ed@pumpkin>
In-Reply-To: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 19:30:11 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
> divisor in at91_adc_probe().
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---
>  drivers/iio/adc/at91_adc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index ca998dc91af4..ed3431b17ad8 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -20,6 +20,7 @@
>  #include <linux/property.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  #include <linux/wait.h>
>  
>  #include <linux/iio/iio.h>
> @@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	 */
>  	mstrclk = clk_get_rate(st->clk);
>  	adc_clk = clk_get_rate(st->adc_clk);
> -	adc_clk_khz = adc_clk / 1000;
> +	adc_clk_khz = adc_clk / HZ_PER_KHZ;

That doesn't seem to be the correct name for the division.
HZ_PER_KHZ is (named) for converting between Hz and kHz,
but you are converting between MHz and kHz so it is worse than
the literal 1000.

It is also entirely pointless churn.

David

>  
>  	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
>  		mstrclk, adc_clk);
> 

