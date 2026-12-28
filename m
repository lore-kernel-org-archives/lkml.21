Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=Ca8BnA+fOOR2kMEyBX0i6u43ErgibTZTKRZJI3LwZZQOwvg+RSgBOFRHq4ahnSYS3Jtw
	 higxT3WOxlUbS1o8AWkQ98mvxPfzPnUMh4gJk5pixGz4CiVzvJzXhTHYrOu3QfJJCTwkp
	 lKEuI6Oq6q4Fa9PgoYGdq6vFWTiKkobU7AhLRmW+m/BebhCol24T4yg9RH0DirRrj7x28
	 dxaXDgzQ7KXd9V+xVwz/8kMWbcbWlZ1LzV5Wo8rGAjRP2LZ0Xh1AxMqPRR7DvLVkXXGWi
	 UpNaEsjZD1TjwfbNJQOgVdyeWvXaV/+jJvYTZSdbVmbm7PE7T0gmhLNdFIbESXovlkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=SdPUEdUcfbEojluAW5UnlBWfViUS2cisdH1NCie6HDK16g38f4LXKEw2f4BqlcrmPgz3
	 IQH6coeIN2tHPD+bj/MPcl+y3wkbFNpmCb0lQAjXdru8Wqtrq+K4MKLzPZEN5Efjs06gV
	 +hLhdLIMvYiFl7e31aBG9SdjqetsF0PvmfsY6Do+NA5ivKzk43YbVfEF4XRpK82w3d4Vt
	 ptA04x/1ya85zu0uBh0YW5Fj8USGkTUz5CoPi3qD+uqTdSSv4MAcbhuwOVPFOV1d5XR4o
	 QgPYWeVC6Zb83zHzr2aD348DdeADZWKJpzwuKeF3yE79PTBsKVdpdFv5QPGv1raKweQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B888D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B888D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-68253fd60b0so853143d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=R9PHFs/sswzWF/+lyrNZc42IQs9TEZ/AHha4jP1/A1JKpqS+7gUJF2ZNjyrR6q99kz
         jrTpLokrWw0U291ZbX4EPCyRqxbLAH7I+Wb/6lopOY/IvFlhh/BOVAA844WKS+f9u/UI
         WtC8GcldKWh/gm/b3t9v9pLX+q195f5EpbIxCiWSOYU2p7/KCTS7t9lHBM6iGulWFvhN
         q9hpJp4YpzXhrxe5pZe9KO8wU2g9WpvS0ZnZSwn8FNVzA+huLmlsrFJ2uekfG6DPO8w4
         B4igCQmEHdVAhO6xtJ/a1pQhw6UIjIiazs1ZI0c+9tQHzoaTcvUCjOUr5pcnsTclN0hl
         Lk+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=Yfww4AVbDIwI04wpZg0XSuSzw1Y2qz+201h0Lpb06ng=;
        b=Fql8lCBiMrc9LeDqC/cGYbTKH1IOLj3cbs+eLlS577JQWaxjWuE9zOmpFmWvHMEQPM
         DvAV1SazSK3hnr9kRkBMFQ4Rpcmf+/uZCPLgIy+87At0NaSw9fJQ+PYAOBpRikwfWx/v
         zALs2Q3eR7IHjBa0O03bff7rcbZOj3amlEI0u11i4qZRLnANRu+zVexdHY98LkDsxoag
         39BDXhtOkADBVy2FDCNKg6hNOykH2rpsHPXx92IXQQ3qZx7MqeDYBUnN78nBg3CErQcq
         cOfU/ZqsDDtE5t5algxWA3VR1Rr5i6TCg90Xg6lizT9OWirBbmJadmn51aoUWL3lbFjj
         cpUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=QfUCjQE1dw2ZQJj977L5mrEopmgIYXA1AhyiSe84o9XH/PTiom3KVP/ytz3fWhXrIF
         9prsBYFpwLM700zK/A1BkOf9IJL7DB0b6dU5w/kbd8Y/BMNL9nJwbsGyVH/IG2hrgogL
         cPoS6k4J+v36UDtBK3avI/MK9BeBt199noYwar1SZroat8iK+C5/ixL18xIVB//xFnpi
         y7d2DhjTwg2LbLhVr7IcI3B5hSJ5WHUwxOA5Hscxq26M3MPEL6tVp3pu3eqoOPwnGl2i
         NVXLPES26NlqCcdHTJ3QZwjTaYH3G1FDvbk5LIQ1Wjis7S+YKdzORQ8JwCL085SMHgQy
         3yAg==
X-Forwarded-Encrypted: i=1; AL+hErFEcLZbCM6WTxT/0/3knIlqzJPdZ8myUzRP8+S4db/u9fT4iv5+76F+XCYOa+czCzR7E+85tWiq8mPI0cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnYMFPkSJ/XHmM7ZL7yctaXz/MrvZ7sTJy7E/pqX3dTLZeagOf
	g+PuTYqiiON9CaF2TqWGTVRlGmhL2gHLLLBBKOzth6UNO4weqkUPVSgIufrvmSas46+dVwXlvM/
	JqUhVixrXgP/+NenHHYUjF6MRARI7A4Y=
X-Gm-Gg: AZFdTZcCpo2ajg5v0cB78slJgE53zfQKKralaXfkLhdI2Hsm9ZqzawltfVbEJYgPgGC
	9Cdp5akdn66OzpJD3XJIWqUsbwvflTvuFLcVvSFRuUDpqSKCMIH1NRX19Fg0RrlkQw8AR1mOIuc
	gYoH5hHP6MNDRa4oD8nwWAlw8fJJQtRgZ0zh3XG4WtJSF7F92VhATGZHk2tk9CZwdcKeW0a8kIa
	CtWjpnFibqCtZd5VEEdGgec/vH2vxCVLqL29J0GXinvyvMqncHAvwG2jOoGnr/m68oC2f8VCetL
	IgMlg2MSoZRC3lZtH57YPZhMyCDdcJhtZnOSHCCcHgOvkFjZDB2k43FU8/lY5rYG4/ks+WvnPlO
	9XEyLZK1RIaJBRnfaKGoLR8bbeUXcWk00HADuAL1gptZgcTOWPJth2AB4lDsbuff+ZMYaum9sNx
	D9RJFXXMTdTOPCNaaklG2hnZnVyoiWNeyEIFAR5SIBuXRXvPAO0kbrSYnnvOElcnPdBd8Zh7Jw9
	R7NEiR45l+DOLxDaQr/MNTk/KSWFLHV1t/ib1/XJaNumGhpINveIskK+bFbwauj3ky2fD2TL6FJ
	dZ7higd3y1TJvepUqw==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
