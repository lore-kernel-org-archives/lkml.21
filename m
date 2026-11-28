Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890660;
	b=if0w7q7h0fW5hi3ckC8h+vzefg7E4HQYnm32Y8Ec2IJWR7npqoVCyQVK5BPHfTTU+ee4
	 LopzSrRwcZCz+45BJ3KuQFeTYMXJZyYqcsmnJlId2Ey/wJzrbG2hu2S5ANUJKl1dnhDUk
	 MQE8EuSycxk5eQAE0DYnGJo2mi5X7/cyd+U3Bbyay9emo+qHcYN2cAIwx9Ap83HIP9Xgq
	 2ha2tMfW4zVVxZe8mw/Wg+kHcPtItTy9V8p11yvWExfXI8Bx42oAyVYs42XJYcAqq2kBe
	 CkimTzl7ggCZUQNGmZZSLN4hfTL+6OF6Hi9HJ3PSSgjsVg+8T0lfeswsJHawiYVebkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
	b=Rx9k7uUsIRPke2rCzhVyGtBw+m2QIeqcbvedTlblcPAo6Eyh5y4chV4XtrIjJY0C4b7i
	 ZW5+mGvjk5LW3V1EgGoVefOZyz0K5+iJ/jMqgWD1XNF4vBLAKE7UF+MSDloMCbCuxRL1A
	 LIabTIc7KKhERds/ME3V42hJdUWBAZuNwJtfpGbq6CXvGXgMG5aMPiXnglEI0wd9N4UdL
	 JU+Wubrsl0GSjfIhrEbk1eP3m7W5U6VvqKx+MfPsC1BuUt37+WmrQ3g2KlYo1UpnE4cJI
	 KD0kCJTiNDrszlYVpxqGpIRlgHNCHrImJqwsNJmBANZGpFv1TS3ZBQKwaGd7dvmnu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKk4OMOF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C69606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C69606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKk4OMOF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so93261375e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890658; x=1796495458; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=JKk4OMOF7lF6Ygf5hAJSjz89iQYZ2kfxj5EcN1Qi9ltt+6/4VBz2Zgv1rit5iiso8O
         06RUG/tOnYzgutkzaiTAqi0+935a1HXpMouCUhq2HzUmZiei2Qx1xSjNbhc8Jx2aXsJj
         llv6NC3rL2qWLJo4byn0XHJQIUbPoLxi9mi6zYkc+jHYjCr4IntaDIPkUGyk4vvIKE7T
         aoS8dBDRvB5byLyYibcrzWXUYqI18RfwBNYxsjkFiffEKn8p1XijXnVlNTLv31zwm3N7
         Xj7t4LYkvBgugHpkre5tBLAfxBwQ8QhKXknAED8M0huWCHF0uhNS1mM9ANQT3MBDUvAc
         tRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890658; x=1796495458;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=VocThrTrz9ICtIa3HUQzkQZdSjqdov5Nk1NoHvA6zhfqgzhf2gLJJpOo5UM+7qfefQ
         u9M2QotlEpd0PaHYUdJ+cRMaOGgwGNqh5IY1ulJ+Yvo0KbT+zhvSxI6bMXheiH36msnB
         B2UGTViHzBGTuDVNnMyItwnis3R+4exlo9TkF7ayBmvVQ8wkjBEsCU634iu/yGm69pQt
         X4DVEIHs9VDZJjDX0uJlwj86u26/qxavErno0UoIsxCU59xs/7vRWVO0L6ohcrHSIBd1
         vNP8jN0Zhzx33RDxvFpRu7c74cVmN+/H1fJQ4WaGrB1vmgJOdowPjU33ItWIEx4IjvZI
         cG+Q==
X-Forwarded-Encrypted: i=1; AL+hErG9b7Tty/+iFQ+S8rpvUuSeEKcGDxCnz/YNwlFoTsIkzW+LR83TjYAsxtorQ8SfStuWw3bXCvpzp2QNh/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eH9458a1ix5xDwZBwx3Q6TmQa82nsrS+IqY79jvPE7Mq1odqW
	S6+gnEDS0dJRfjR46NTrDADDXyc650jg5ILOAxTScqjYStUej8T36suF
X-Gm-Gg: AZFdTZdX/jK0dPWxUNoBA4Js9PernimzS2Z71d/GFHyNXrAFIe3cS4FJZKiRR5G+TGZ
	JBg2nmSuzAeEeadjUI6lyUeISL+4T+x9kYsohfXLdGBoKgK0w7OXUxHogsLWnThA5yjmR22vjCV
	ZlzLQwnKMUTMOl97DJEblxQZ6AQ7wUm+2NxCHwYGAC0LbhLk4Y1KYhijA+u/9ek/ghXPJEOBIB+
	dKbPeK21qx0DICsxGv3V8c8JquQXSdV8fxfWprKChMfQqsjyKxZhzdGZq3ecaPRJSIldn/woNXc
	FuhZdszA5QJQixqhOeKiYYpVEq0hFC1jSQnPAIE2U2WPkPekz0iCyCukMDCL2NFvGweCvk0jzzn
	MXhjHGGF29GKpu2KmPEylzCJ+Uq2Bpu4ebgrXrJIfjLcf2FTeZkXn7onO3T+dD9UKXZZ0K4FqQ4
	hXPLhmDrB876QcqiNlEod7cG2Fxdqy0KvXdfDcTtgBzMDm2j07GSD5PZk9+vzGeH/BE2IyPjCBd
	aeClP5k4+xN2dECnCq+VX5uAaGk8py8UC7nNqIXryZA+R2xHYRUai550fRjPg79x2rleo146ncv
	pqogFHt1yxpz/ScGKHH5E5oSrCT5OkbATL2ICl18oc60IvfUayfTAn7uEnJELPEvGMJ+s2GOenw
	1sJOSF6e9UFRJAoSM0zCB5kAODlS+ZgxjgrGo5gAydQ8Hh+WiwxXxP6MSX+5RxZGaCC9mspesJg
	f8pmfk/lHNhhpvWS8d/cTs/lchfBv+WXdBtpJSr1LcE0DlO0GZfqS/Jzngh5C974OEikYhgez6R
	qky+uGmwFiTny2Xwl1WxxzZ6Q==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr690441835e9.12.1795890657825;
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm772328825e9.1.2026.11.28.10.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v2 1/2] media: cedrus: fail buffer allocations that do not fit
 with -ENOMEM
Date: Sat, 28 Nov 2026 19:30:56 +0100
Message-ID: <RfFbI8ONQVOfjM3r1bq-gw@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
References:
 <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
 <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne sobota, 28. november 2026 ob 18:35:52 Srednjeevropski standardni =C4=8D=
as je Arun Iyengar via B4 Relay napisal(a):
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Behind an IOMMU, vb2-dma-contig builds buffers from GFP_KERNEL pages,
> so a buffer pool that does not fit in memory invokes the OOM killer.
> CMA allocations fail directly and are not affected.
>=20
> Set __GFP_RETRY_MAYFAIL on both queues: the request then returns fewer
> buffers or -ENOMEM.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/staging/media/sunxi/cedrus/cedrus_video.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/=
staging/media/sunxi/cedrus/cedrus_video.c
> index ad4ec3490775..9b2d24e77fdb 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> @@ -602,6 +602,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	src_vq->dev =3D ctx->dev->dev;
>  	src_vq->supports_requests =3D true;
>  	src_vq->requires_requests =3D true;
> +	src_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	ret =3D vb2_queue_init(src_vq);
>  	if (ret)
> @@ -616,6 +617,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	dst_vq->timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_COPY;
>  	dst_vq->lock =3D &ctx->dev->dev_mutex;
>  	dst_vq->dev =3D ctx->dev->dev;
> +	dst_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	return vb2_queue_init(dst_vq);
>  }
>=20
>=20




