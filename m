Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537330;
	b=TqXhfjI+s6fSsz9+t8Z3lx9eP2luibv6Shkg6mtez9UfEfrSPYlJUBC4ZNHBWmYnd2K4
	 Np43snYAwMrnLS9fMjvmohq8UPRScbxxdo41mAYPQg+Ktk3vpeOjlBzd6JJEcT0Vjk8Rz
	 VmOPgp1CSAiCzdWDKvNb5nEWQq5o8gSFkbTcQJIKj/cvrbPzpIquJGupSPLMqRe6k21Rj
	 vGrQ8bw9lr+Nip0IL3sVzSXZBOFpDWnEPGITr1HnoCou1Ml4b+4qCz3FTkgdQsK8aoTL+
	 cVyD27xWolEYwAmLnmfA7OJu7dZgH9IaxTK+NGcGQ+VxbUCCNXerxx2nNmG+aMGVnyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537330;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=;
	b=CXacUmyfa6F2rPsyx2QqoUsWmFxDnLz354EKey8B5p25tYVQqXA0+rUDVQTWA9bM9XHX
	 rCb7OeFnkhKcSTu1xL0QRgcK3zbPaLYl8MkJ6HhVxGkLaR/ummWoyzztnFBZTyC9BSWpE
	 xsGFJftbgjb949/jEsX2DaNZ6ejI931SEcSWEoUZYdjNPhN30RoYBsNcxdOgfxdMK6oE9
	 1mImhZwipRdBIMxgp00eb4QaKHH1iQRageSIcaFif39/BM/OybyQGh9XcMfkJq1EZrA3/
	 sMwCTffD2/H/kPLvWCVyApIL1h5bjSxGWCA1WLSsJSSdmWGgy95WHH0qN1W7KDG1Zbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=28MVEyGX;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C67606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=28MVEyGX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=; t=1798537329; x=1799746929; 
	b=28MVEyGXtgVolSeNijiMGUNBMX2laQ7aF5ak8V5CiG+YIwYhQ3HyHcMlQi/K0spHHmUzKwquLLk
	bm3UTEr91yOJaunGnxmKK3GcfoY2XRGXMxFczzgOjkwwLGCR3C4nOY9sEccrVvYbxTH39TM/Aqioq
	ScNuFXyT5fb6fxAexxoSndbrfSVe/qhyMSny6OwoaA74NbA1ou+51f8XLbVJLlSJPnCKwdi/9IhJa
	2RTOggzJmQyZod3XdkqiN9RzvdENbqWpOeFKoljL9rY0aPpXPlOY/sbM1C09WgyWsKHuSH/sLQ98Y
	bYs6+NabIRhd/oZyjht1LS3qftCApceJh06w==;
Date: Tue, 29 Dec 2026 10:42:00 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: ntxec: Register the restart handler after the
 subdevices
Message-ID: <20261229104200.339850af@kemnade.info>
In-Reply-To: <20261229060013.3907266-9-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-9-oss.patchbox@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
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

On Tue, 29 Dec 2026 05:56:23 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> ntxec_probe() installs the power-off and restart handlers and then adds
> the subdevices. When adding them fails, the probe returns an error with
> the handlers still installed. They use the I2C client, and with a module
> also its code, which may both be gone when the system restarts.
> 
> Add the subdevices first. Nothing can fail after the handlers then.
> 
With your patch installed, the system might just power off without any
handlers called, if adding subdevices fails. Please add an explanation why
that is better.
 
> Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with a test-only kprobe that makes adding the cells fail, and a
> second probe. Before, it finds the handlers of the first one:
> 
>   notifier callback ntxec_restart already registered
>   ntxec 0-0043: Failed to register restart handler: -17
> 
> With the patch neither message appears.
> 
>  drivers/mfd/ntxec.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
> index 4521f38ec256..32cc6c1cf26b 100644
> --- a/drivers/mfd/ntxec.c
> +++ b/drivers/mfd/ntxec.c
> @@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
>  	dev_info(ec->dev,
>  		 "Netronix embedded controller version %04x detected.\n", version);
>  
> +	i2c_set_clientdata(client, ec);
> +
> +	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
> +				   subdevs, n_subdevs, NULL, 0, NULL);
> +	if (res) {
> +		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
> +		return res;
> +	}
> +
>  	if (of_device_is_system_power_controller(ec->dev->of_node)) {
>  		/*
>  		 * Set the 'powerkeep' bit. This is necessary on some boards

And the following i2c transfer will not be executed if adding devices fails,
leading to system power off, making things harder to debug. Why do you prevent
executing it in such cases?

Regards,
Andreas
