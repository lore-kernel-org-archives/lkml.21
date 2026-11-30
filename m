Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796026024;
	b=VfXZoNkfSxbuGFBor5KuDpb6emzY5ZlBzJJSRfMu8ZNjucA9KMSFxQJhjxS6O73X7Lp2
	 Z42aYdjaqgQIlPbr7zmgY+gdVQWdgOlVu0bLGTZKTTCRCVFiFdKSwAy8N46HMmGLE3m/e
	 SJMQQB4k4FLgyG0EAmupenISsEWI92d7BBefHWO6lpZubnt/bPXbff49eMmbDhy9Gxz9r
	 4KQRmZIKbKvGkhhoCOii9DrdMMdSvehmeCUayG5RsludIqjL+5zL2U9/ABZfc1T0VSFyU
	 8AqDVd0xrn/+v6PMRsiwq/3QqjkKvlNiAya2+3ZMoCWohk89SRiIhJGcvnz0Xp+v0Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
	b=FehWXcCz9ZJmiKPs9PMRy8cYwl9RwLzPWJRCiP35oC5NYirzmBzrcRJDCxVK7QqZkjG6
	 OmFexdWrvZU9JI+z8b5wNM17ML/Asfozt6E4CNNduZFbI8F5aMKEpRC9eoDp4mmEG9jSF
	 zeM43A1e5lrq6DqC9hFqHH5WnpVSNBADnPGhRHEwyb33R9D1o0gjRIN2uwc3XX6Lg3bXI
	 Vdyys+RlgShPdM6NtA2NEa3kMzn0PXG7+E9RxyiLmlDiG8jUkB+v2TGdUR2Y4x6cSH6YK
	 eCSoC2ZIIzDceTfQXEklRudvP5O+pWld5wWtqNKfHiOSuTnucbRWdbFnG8pFBBoM8BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBpBg2bH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A81B606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A81B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBpBg2bH
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c08539c827so7871760e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796026021; cv=none;
        d=google.com; s=arc-20260327;
        b=BtAiI/qlEgprviFn4DR6njE3zjowsO8cXUIxi5zWeF9gBKQZY6nRiiqz0aofV0ThbP
         5wRwB0b4791d1uayjqq5AIUi+UOk0hc99d2pEoCWv5WelFJobLw+q5vZM8EmY+WnmVWF
         U6KFjb0h1mt9jjIEy7fh7qbIPCuvnkBuoS43mYsFhgwiUXUY8TFTbUfiJWbeLTFKmAxt
         F9PRz+IhLbC9J+udc6bLI1ba06WCqEIuEu+HiofSBDhvUBJlmTUWv4xiXYAo7V3EAIku
         Aio0RgjmohXrCMk6h6Re+Wj+HhG6D1bH4aqdOuRlREXL4oHsYfyBLV8lllMzidJcrmLz
         wIWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        fh=BDIC1aWilb5RFM9Rn06bMyyWxvbtRjflZ28KLbHHsVY=;
        b=ME7ApHwq6unoJwG5vJkM+XDICA5ZEQbGxrEzftxT32iju4F/ZfhNjOivwCgrjgBbc5
         lH3f+FJBFLlACtxCbHA9JG9/JRGXxsrmG0JRKgMdyyb5FucyTBXN1CAelwBPB0qz2tJE
         4s3gjjLety5GEZQT6MoML6LQVvNCVgl539NK41lWcynxT76IyPKvWXhR0XiLmZfCMa6F
         ZpkfsHeqWqvGokdj8jQTRcv6Nnt7nNjZZvIfK2tBsJPFKpLz64ycGqI3xT8YaXrhCwgp
         WoeMqHoJGQzVxYRwfi2fBg6H90z6vVbg7MijDMCzExAF9TMXGB4XTHCAyHdA4+E0cve3
         Sa1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026021; x=1796630821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=XBpBg2bHTgI8Vr/T8Pxg7okT/pSg4YV7ferC2kK5JQvdkVyV+S0caUi2PXDcBzA0TN
         MCw29LNo9oh1/j6TvaVku6rccd5GhwTL4+kCiVExL9Q8iLt5O8s4eG0qopuFJik6ChI/
         91x8gUm5hFH0eicAvfiqR+o6vTck77LPugr+sDyRMy71ZM56z9h4ugeOMjooTz1B8TmT
         BHIJwGMwdoUD6RaupEZR5EZM/NVjHpgA1jBYGxZYPDwzsJTtjy0tytgds1ymlY0nJiSm
         Vgjoy3BS0IjOW/TVUx2svq9+f+n1tA8ryNBOmvg/UlehCB3+SWqwoMF0PXXajYCMcU59
         Hgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026021; x=1796630821;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=rEcrAOR2uRZoqf1I17e+jcAOP737AR44zAfBzmKgxnG1NLX6tmTtvBMVkEeviVxv0M
         lY7RosilHGb5Z8fb5pWXHC/zdJ85Mca1UksxOwWHj9HhzjMw9jxa2ZLTM2gKXLPZ7nmz
         xnpZwa6bo5foZwR25aXeWP41ik0x2gbucO5Y0XZpoE43K99cCyL24csxBNZlV5RIuSin
         MlC3Q+T1JOxuBfdmw8LXbBdnmaHQpvjCUET/8WB9RHQL2Qe6lISqVkd34juDMmpfkfAJ
         j/NSROjOlmrnEKIABirVN09PeClVfCepSfRh1CTusg8so1ODCN/rNkYWH4DZibZnMzwf
         aOng==
X-Forwarded-Encrypted: i=1; AL+hErGybtRHnlHcrdoELpPt+H5bEPFqzFIf3M6q9XGDt4DpSlya8CbIwqY/efMJCbXvOQgT6vFEpsCIVcvjmao=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wlPdXexnBHZKfQek+KqPEj62/cUWE6tn60+INJ4iYRnMHD1bb
	88J+uafZqJBD2Y4SnnF3ApaFiJVSAwj8oXA8sHLR/Z4iIrKjO/f00Y8z0yqLGtgssrLo1yh7eMJ
	lIYQsNOlLimbVVJPxfps6w+4aNxBB6b8=
X-Gm-Gg: AZFdTZcD0z+d61Fucfg14a4axSRg9Jvc1fzlkJj8k7ItWm7Q4KhJVHnGTaT3XhKvwY/
	G/PkMmG/D9Sa5irTswPUcLeEyvWKj9QQZIY7JhqyztHDfiGHvDJ5W4MEzL65a/QHEshcBq9dAuR
	REq8rXeBxV4zfIlIzZX8LbaiXwYm6VEwL76FzPmR8n/hIvEzdkpQ0caNzbYCBiQQq1+u3XruYoX
	8iDDhnIOjfOls6THLakT2QlxzWDn7pif01eHn+GtVGLvq7NhEu61i/HPb5GDpRJSIiUgRMk4VfU
	OfDfyK63ZaySj1E9GuzdSziBLynkmBR5eZrhdFxEaGIeA55nU0mf5f40yB2J1o7Edk8wHGqvTXT
	EyhrNeAhXx2VLG5TSzhiNw+2c/wsvUVb0SlzCbZlQpb0gpc8z5fHiebBBrwZ+rjLm2cRkakltQj
	lxm5J6mA2fyWLrsRxN4ro4vg==
X-Received: by 2002:a05:6512:1394:b0:5bf:d004:a84d with SMTP id
 2adb3069b0e04-5c1bc6d11ebmr8624987e87.5.1796026021216; Mon, 30 Nov 2026
 00:07:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130045157.642174-1-congnt264@gmail.com>
In-Reply-To: <20261130045157.642174-1-congnt264@gmail.com>
From: Keguang Zhang <keguang.zhang@gmail.com>
Date: Mon, 30 Nov 2026 16:06:24 +0800
X-Gm-Features: Aa3M54q6uNsDTMrUGBOr7XQjW1ne1FNaR-9DutDAahW78aNIB1_oYaNK6sIzJa4
Message-ID: <CAJhJPsWBCqi8e_gBrHDGmNN7uusr20z2=C6TGaFPfwDgmq_8XA@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe
 error and remove
To: Cong Nguyen <congnt264@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:52=E2=80=AFPM Cong Nguyen <congnt264@gmail.com> =
wrote:
>
> loongson_nand_probe() maps the "nand-dma" resource with
> dma_map_resource(), but nothing ever unmaps it. Both the probe error
> path and loongson_nand_remove() go through
> loongson_nand_controller_cleanup(), which only releases the DMA
> channel.
>
> Keep the mapped size in the host structure and unmap in
> loongson_nand_controller_cleanup().
>
> Fixes: d2d10ede04b1 ("mtd: rawnand: Add Loongson-1 NAND Controller Driver=
")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  drivers/mtd/nand/raw/loongson-nand-controller.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/mtd/nand/raw/loongson-nand-controller.c b/drivers/mt=
d/nand/raw/loongson-nand-controller.c
> index 320d009ebf8c..74a3bd384e2f 100644
> --- a/drivers/mtd/nand/raw/loongson-nand-controller.c
> +++ b/drivers/mtd/nand/raw/loongson-nand-controller.c
> @@ -125,6 +125,7 @@ struct loongson_nand_host {
>         struct regmap *regmap;
>         /* DMA Engine stuff */
>         dma_addr_t dma_base;
> +       size_t dma_size;
>         struct dma_chan *dma_chan;
>         dma_cookie_t dma_cookie;
>         struct completion dma_complete;
> @@ -766,6 +767,9 @@ static void loongson_nand_controller_cleanup(struct l=
oongson_nand_host *host)
>  {
>         if (host->dma_chan)
>                 dma_release_channel(host->dma_chan);
> +
> +       dma_unmap_resource(host->dev, host->dma_base, host->dma_size,
> +                          DMA_BIDIRECTIONAL, 0);
>  }
>
>  static int ls2k1000_nand_apbdma_config(struct device *dev)
> @@ -907,6 +911,7 @@ static int loongson_nand_probe(struct platform_device=
 *pdev)
>         if (dma_mapping_error(dev, host->dma_base))
>                 return -ENXIO;
>
> +       host->dma_size =3D resource_size(res);
>         host->dev =3D dev;
>         host->data =3D data;
>         host->controller.ops =3D &loongson_nand_controller_ops;
> --
> 2.25.1
>

Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com>

--=20
Best regards,

Keguang Zhang
