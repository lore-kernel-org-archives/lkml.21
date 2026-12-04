Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376534;
	b=dlYdxylL6TPsIulocXLD1kmf8++4W+xqQxw2NJ4YCBQs0Q0AcaMJbHMKF07oU7xj1yEt
	 W1SIsSwvyk8d8IZfHgW4bEJ8M63DyhZf07o2WNQJScJvfet+m8upp8uGfsXLEw5IVTbbe
	 PCjp46V80e9ep7RDbh6OJFJa9a9CWNhMjktoo3S9m5MMZq88+ROTXREEx6vM3OcAkF3pV
	 eCKNsvGF72WvHLEgqxEYBlOb0iQL8bavvg3jlrAeZDqfNFIQlg3G0Q+HAv1jnJhyMRbUa
	 QHVpZKkqlVyT4c815GRZX2qdA0JKysmELSpRTeHog49ziphagDMHWzE5hhSiSPYW95A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
	b=CPGSnfkh5RISYFBIB0xxsRzRvMx+aPueZjRx5DBOF1QvBmYzE/MK3oUSi2CvBjTOiYa2
	 +qDxKKche39Fkz0VAaAWNXnUZPuiHj1Kuf7Hz36RR92yOOgNO+42wFjo4BG1h5bjmbKqd
	 frsQPEdgev/GC8DUXgAAB/dVEF0S3QLXIGGKpILROTy2OVJ6YH+g97W+do9KT3TtXgBqF
	 8vnugBiTgrSZDiovwSAyVrRfROHzqsIQNu04j001H25U96RSBDgrbuVzZs1/SuUTwUmxj
	 v38x7jj+Nby8ry+CkRdYvW5HXFHTXVHcp2aK6loAdvrunHugIQfQvxQpSfPK+S7dbvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="voQU/0Xq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF97606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF97606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voQU/0Xq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso732566eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:28:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376533; cv=none;
        d=google.com; s=arc-20260327;
        b=oeIL+b2VNO88QGgjZs9rhrXmzGLbxcER+eUM/U41a+a7bfoX5eb86mIuvrFjm6WuEa
         BCf8kXjPGKY9Ubk16dN8C7V6lTd5Ut9HadOFpqyy+OJIebZi5BmM9j8LauP2yiMxGMf3
         GsNGwk35aVtGY0RpHH5iET2PgEOoEOvZt9eu76aIzMIjz4QIrogU8H4xeT7xUFGzm0BK
         xzKtDSmaisfGDMHoUEulcsS6tlvrUOJ8Rz5QJ7xyUNUx3njJOgJzO/rr4rW8PwHXEWWD
         4veYqc4z898vo7sz1VDEWdYtEWKodyPjRkNMkFOlsKyXZF3FhTdnvI1x4RrlEgJy7sKH
         ysFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
        fh=STBcO2MfeLsG+xyxDq2Qhf0yC0AcgFFfE52KEytrYdE=;
        b=TJOR2nJn8Xlxyfo7Lrm/wryjJ0B4Rw4Yih0P7KHZC8DnqZK8zItcmQkBXowBzAnO+c
         IGYabPcnCJSzimIkcMqPDUVJVAhzEk6xdus4ryHKjK5zTa/U5wyYkzeJJnMy2FAKZW5J
         L0rLSfQ6WD8v4J45tGvxl7Ct4KSVoRAD9ajFIDswnvc1OpLg+sXPkwQWKRPAib1oXZZE
         KEihYvxxflhw0u+Qc9V3MWz5wimiPBBdrZTKrkb8QgBPQwxAnorEASyN8yPXutwmdQCO
         0oZmpVyIh9Jn9T3s64tVwbCAqrea5qEzq+ARmockYcYVTU9D5cLGpNSdgSDAuspwGkaW
         sb5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376533; x=1796981333; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
        b=voQU/0XqsxuV80057ZospHZ4Kffl22+a5eWMYFEUKFvMIbwI+IOL1jzpJ0wAWVPn7/
         c9X11j62CkhJKNTQZQ2/9F5yJZvMRvrX30VSNiXMen9azVe+S/QfYA6KsEhyIhhMRgxT
         rCpWiKcCBcBhnwgUT8MT95aubDtDHf+/LcGl2jE0nCkVaHnSLBPQhhhfTx8DanRrtwbT
         5QS5/QRqBwvGL/qMQ/kNr5bX14G+HGVpzwlf28mgADPu5G3xIrm1NzhaZivHjhH0/T0y
         +ILyh9DwohEiTcNBJLn27oUfI3vBDz2bCkTfKmv6XBoNTNZg5vllbdYmnFLEyi+lmCNg
         eFaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376533; x=1796981333;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
        b=WGUEjmD0gziUG18hKCOclKywszfKg5vgsYeoleQDabFNvCPy0c9n6KzEOHUB01HpjD
         LdVQ7dDh4Q7QQcNI6ABFQ4mj5ZcUtu2IszKUaDRR4giYo4QwaAHsYAUcW+OKCCgsLGXa
         9OGtu9I3Q/hxrwFKcpwcDHfmMOIrHHtU6AlXkHLE+QFs04An7oh+YbQllrm948vmBdUL
         81xShLc/+gitnAOKavtPVhckRXRr+ZnW5c+nFTpIyf5J0MpFzEwwVY9RaFrhZlvdAXwd
         PmSVC9X9WwbRDKedj6v15afZYkThyO2BG3HLR8Jrq6gu0OTJ8+R4vHa3gu8mecz6iY0j
         FEXA==
X-Forwarded-Encrypted: i=1; AL+hErFu0xeYejBv5+ms6eO7zsXNXpNb3rnZ43E4XLKr2X6nOSmfkewHlSYv9wZc5ICz41juxJynAvAitKaeAMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TaDeh8ZEVUhsRAZdGB7IEcJ6whQE0ZtZE9RyA52aDWPz5Uu3Q
	VWzyr8zUgCQ6kxaao9g7E78e3A7oks1rFziay90+/Nz+B8W7Zb13lV9OtKv+1rXfDAYfGImoFGW
	3l5RpN2daSaHwbEXkIyJlbzyvy0Nc+IY=
X-Gm-Gg: AZFdTZeisa6zKDjxBA+UZJWPdPoO59UqexH5bFRzRIz6NiDcjvOb6RQDZ4LOv4Jyulk
	Gu3hD/TIOaQ8ck73OFvuIx8Jga5b0TZCovOu4vvJ2i/xPms1Lke3UT1CUtjevbo6oYuiKGzEN6d
	baG3MP14dSTlkOqmgFCM8tdh0F1MiDa7PSocMjwHkhqH46JRCvvwQmruMTaX2grYZSBXhUEaxDU
	+hPVEs4DfgyhQlV1k1tN9649+Y5oKvLO01ygmTtYhRqfOlo4NGdvZuoUKAbSL9Z2ab1GStO1B5e
	MFIsFX8qHdIVoIbiZjbX669aQSy6QTPj+rLnDfyWqKXLnssB5S8xmpPWL3AgcUuJWNabsfWpkn9
	KCkA8o7InkENZoLyJkPC2ySsF1DSZtiA0YWZxatFap/3gtUg4XWuHNfSp2k1UI090i6D68o2pzd
	FOjoW8USgl7+8jkA4=
X-Received: by 2002:a05:693c:8096:b0:386:a10b:f709 with SMTP id
 5a478bee46e88-38742db7b14mr4547119eec.21.1796376533080; Fri, 04 Dec 2026
 01:28:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
In-Reply-To: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 4 Dec 2026 10:28:41 +0100
X-Gm-Features: Aa3M54qI-wtJynAot-TJOY6Q-ie4dOMjJ1l78Mo3AZxFlw2vk-bmUPt04T-90rk
Message-ID: <CAH9NwWdRCHXxw-_4_XxdvEnBVNt9oNg027kL8j7JgU86u5PYgg@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Add HWDB entry for VIPPico v3
To: Daniel Drake <ddrake@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel

Thanks for the patch - applied to drm-misc-next.

>
> This is the NPU found in the Amlogic S905D3 SoC.
>
> Feature bits taken from the Khadas common_drivers vendor driver, branch
> khadas-vims-5.15.y head 3a11a86a02e7.
>
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
> This NPU will be supported by Mesa after a few changes:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_hwdb.c | 32 ++++++++++++++++++++++++++++++++
>  1 file changed, 32 insertions(+)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> index 54e353d61be2..666040d48667 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> @@ -260,6 +260,38 @@ static const struct etnaviv_chip_identity etnaviv_chip_identities[] = {
>                 .minor_features10 = 0x108048c0,
>                 .minor_features11 = 0x00000010,
>         },
> +       {
> +               .model = 0x8000,
> +               .revision = 0x7131,
> +               .product_id = 0x8000001,
> +               .customer_id = 0x99,
> +               .eco_id = 0x2000000,
> +               .stream_count = 8,
> +               .register_max = 64,
> +               .thread_count = 256,
> +               .shader_core_count = 1,
> +               .nn_core_count = 2,
> +               .vertex_cache_size = 16,
> +               .vertex_output_buffer_size = 1024,
> +               .pixel_pipes = 1,
> +               .instruction_count = 512,
> +               .num_constants = 320,
> +               .buffer_size = 0,
> +               .varyings_count = 16,
> +               .features = 0xe0287cac,
> +               .minor_features0 = 0xc1799eff,
> +               .minor_features1 = 0xfefbfadb,
> +               .minor_features2 = 0xeb9d6fbf,
> +               .minor_features3 = 0xedfffced,
> +               .minor_features4 = 0xd30dafc7,
> +               .minor_features5 = 0x7b5ac333,
> +               .minor_features6 = 0xfc8ee200,
> +               .minor_features7 = 0x03fffa6f,
> +               .minor_features8 = 0x00fe0ef0,
> +               .minor_features9 = 0x0088003c,
> +               .minor_features10 = 0x108048c0,
> +               .minor_features11 = 0x00000010,
> +       },
>         {
>                 .model = 0x8000,
>                 .revision = 0x8002,
>
> ---
> base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
> change-id: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
