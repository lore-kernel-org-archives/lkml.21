Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129634;
	b=Y1US9n4YKGVboGH+h+P2kJLBF6VDwPc5qtMNF2mHw+JiI9oNoaJiceL0Q9FfNKdloEkJ
	 2ARaQHAQZycXEmCZVP1mp3TErW6koQ+IS7HFuJdJrr3WgxfsYZ+7FyfHsbWNABCJ7sSA2
	 tRCpLy0EX5iR7RWhMC0JdfUVS4dJi/5hal4VCfp8HbozMvLP39iZTk0guwtQg3yzmJOjX
	 JaNnj0BPqzBqUpIR8Tx+epqR93YPAYhCjBCOr71Prvx4COBbpGJUbhy9mW1JhssQODSjX
	 hR9lOwcrOmshROibEEXyaNGd2EeWSbD5RaleMh03fIsKjxoE0jZhtot2YFlSmVSngBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
	b=VIg0xCQY7lMgJAUiCSF2lVtDr2xry0m45dIgdOs8SqK/OcUQiyfFwbeNMFfoNzIyXsV3
	 QBHtrt7zo4PB744Bc6wYYckBiGeT1Yo4dzc0wm7Di4wyVNC6a+3wGVKtzPxCnPGRp1O9z
	 3LSZ6SVTWh1rIJK/AG9c0amBdW2Okvt87w7Ee3oD2fPBTXmCzCd0OSDjsIGdJPutCaFwW
	 Ld5p747vINYvWiybxmxzZlyR4VlmCnWDBuareRIkDEtWH7Kc0GI98+1DiAcOQZpbDqQ6s
	 dn23Xr8r62uZfr8Dd8Q9pp9jTH/OEr1MnynG4oWDVltI3wSyx5aZ0ZWBIYBDA9hDvOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8n8YhMt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43C3606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8n8YhMt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so113416045e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129632; cv=none;
        d=google.com; s=arc-20260327;
        b=P2VaGmNxFY14S5iWlvsQk3a4BlhN05svwJWzalK4SGIgPnv03hElK1IcK+LeF4Aur3
         RsZGXIa/BxCRWp/l0mJoMzpFmGJSCR6z/H+vNYpOxcE5m94slfWHedLp/YqkzrTviExg
         1467hSfSlF3dUM40byVbVIkXW5s57tnH9vrPj58MG6k0Z3LheWhWPV58zlULyJ6sKRbg
         1V/1+xQZMfVmn1vfd5YSHgOojI+5mSVeaPVvNCs3+G4NXaF7kuSQvDwDpDUucDH7bOPD
         De0C7vmE89iDAHd9CbzyAyEZ92HZ6LhM8qUw7afWqVSsQqZHZoi78BkYF8xBiQo3CeSF
         SfnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        fh=kJ1s9AqUU9TeaFQL6TX54zj9ZWOwy5BsAe44NQqT8B8=;
        b=rer0WDLSSvxh+1QH7vEFyuu4vD/5xmzpBMeJpA+2f2Q9C60fkjLJ1IjFKudMEm+Ity
         KF7WFc5NOvaPmMgkCN3IN+MW+f3rkkbUZqQYUejVb57XA8+PFCZkoK9Hs7mYbNnrHxVj
         +RNeDgLRJ5c9eNk5MBsEZtJJ8XYsSi8yvQ8iY48rJrEIKkgKc+De3d9xZNL0PIn/3Zmh
         tNExyVCxHmHe8UEtyRbiaLc9LMcZ1Lz8iiWOSC2Nyifh38LhQV38iX4DCQu8Tjt5ZaLX
         ADND3DGNlDIsc4cfwWKEA+bjrN1TOokwSGxaWStwBKLse6tZC5Dnuw6kvwpfU/bsckwo
         HHLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129632; x=1796734432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        b=V8n8YhMt2fblSigHXXAZDH3PxUY7BQ57o6jU458uYyJiH9+kvU1PKXVf+DlP/HVQ57
         dAguiZFrsq3kk1EmHbGVkFBGN+G/h+wuEhTJ6w3/V63AVMgDKT+2MK9ozOxOBJClB6Uk
         iyxbhXF8qmlF1As1kv5YfBBEsLmhmfHyfckDYG0O/DK9kqH/+twW/ZDDE67TwZdKPqpd
         TuvOMce2M7sStw3sTDa/UhCFZdm3/32euW4IK2GeLLLFVmqGZ3Lug+8uQU1L9e+S7mWs
         EgHQgBsu6+HrFsp9cxVCxY/+lYuBWvENkF4YWq9Ikd3KoT5lCfm+RUJcmtvb6sTGes+d
         3p1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129632; x=1796734432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcp/vXIqkcgZJ6ZEulgF7x7HCu2xD0kGu7bjpn+lzaU=;
        b=JaDQeHgKh0tkBpTs+X41RI1Y4tE44oG3Wsj6Fdy4qSBcoIyXDmDVBeOYNMOJyOaqfF
         /zSz9WIRh/jkwSnJ/6ryXXiWDJZ1/GzRqYyymv+dAVuyYP6jqqUhbIdzPkU5bI22xGQz
         WoBBXu/hgaha5ab7W4Hu36G5yVNMeBDAnOEMy7GlXDDUJ0raA/H3Pk16pTLHBY2lFjNR
         X9ixnmrz5XhKOX9VNWat7vyAf6p9b8ANKLjIOllugOBMwdmue9AwP+v+g+mg9SEb5YpK
         TuW3R7SivOK7bNIJ0jHVUASxSxHMQbv943cUSJdBWgdWOFqu4Bp+dIOg14k7J/7qWi1F
         2/LA==
X-Forwarded-Encrypted: i=1; AL+hErH7T+wygGDMEqJsDRbXAmMmviH9c7gKgSiRPaYxPrqgBeX/LmCdsICpVI8kPz2DtVQA4eudJywUSGaFUSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z3AvY8QbE7WdL5TygCkh5b4/sGMA5uMroVAesqOBnpBLN22r3
	JbKe97eihn6KPGAZMWOP9IIXUv9RZhgjCMb+81CqVJ8pyWVolgbhQSnjIH6FXtyfh3U2bvRFEhW
	jrf8rcTbtXoYRtZ2lZ0uBbtC1DyrEy2v5dcsM
X-Gm-Gg: AZFdTZc2VOsGQImitdeh6kB7GJ2cFOuQmh5OHf1BEgZjXssuVUmR2v0IlndmyR+Uu3Q
	hXyIvc17S+QeFbhnjld9egNxh3cLVvZlpnWG34Kf0bzEWa2Eb5ebZdMQ54OLtKXaF5LK6J5WV0j
	hQXg61V39s6+DPEXhcob6ZT6ChRhREGXRt3pRu4tz87aVhTiMyGUdlVsaUezs8IR3//vE+4VrU9
	3j0XsnA8y238ahvmbHnicC9rK0vaJxd9VY4A8SpMc+mveKtzBXCBeeiwBivvORxl4vzF1riCJ5y
	MqBEjmuswOccCOiicQJ3TIYr05Mr9JaZS5eiuS9NXn2UKi4Z5WbY0OhNyCQsEVnI77CWDz3IQzB
	helpacZ63bpf8RGiBSft0kaOzNICoJ6ew/B+ExZU=
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id
 5b1f17b1804b1-4bb88921468mr711404365e9.19.1796129631887; Tue, 01 Dec 2026
 04:53:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
 <aw2w-bvtadKtZfnO@ashevche-desk.local> <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
 <aw6f1_BioMPdn30Q@ashevche-desk.local>
In-Reply-To: <aw6f1_BioMPdn30Q@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Tue, 1 Dec 2026 20:53:39 +0800
X-Gm-Features: Aa3M54rPsTCGdTTrURGj9QG3jaiK8OR5Ukk7oNkWJnhPT7BZdCOHRjCeRt4EjGI
Message-ID: <CANYHO6pq3UuyQJYBAwmACH0nUUYySU+i3QgdDrEtBsvuBocALw@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:22=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 01, 2026 at 03:04:16AM +0800, GaryWang wrote:
> > On Tue, Dec 1, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
> > <andriy.shevchenko@linux.intel.com> wrote:
> > >
> > > On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> > > > Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & fun=
ctions
> > >
> > > Does ISH have a single SPI interface?
> > >
> > ISH only a single SPI interface.
>
> Ok. So, does it mean I can take this patch as is?
>
yes, you can.

> > > > in adln_soc_data for device id INTC1057. The pinctrl-upboard driver=
 set
> > > > the correct pin function corresponding to these data.
> > >
> > > Note, I'm going to apply the rest two patches, this needs a clarifica=
tion.
> > Ok, I've checked with Intel EDS document.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
