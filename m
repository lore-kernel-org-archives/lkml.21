Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006495;
	b=IHNT0DOWTTdJy0QLYybU9KaZ/XF8F4oR40RNDyxGo5Qj3DFaXABGRdA5d1r4JQeCxXkV
	 Pyjq0TqmrIkHbBh5z3YkY4PMNkUjGKOicyqeMMM0yeLKuYP6sdMTtwTdFYGalbdAAVj+s
	 HtFI6z4xNvIfx7HwVksAQ4+qOmt3ADXJZjf9YQAc5Juqtrn9lZ9ShhGRVukvBleKlKrdW
	 zV/B5Ap1KvNYMWXAPcWWvHNisYC9pkGLVIxhTNN84f+PlFWgREwC9tghmn4fApubfNwcX
	 oJNchJn2ChjumPPmrRG/LAJFcASGvKnTl7dqHHtm395Vr6IyEBo7GH5eJvmBq7iVHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
	b=iUwhryxOuYN74oHBHoHJdzLsOgZXtmw5ksLQJKXFgDTZT3l5HmJItNKaDxs26GwMhp8u
	 7v6H1A5Lg0qkixfK2jBT6bqTxSNpC+oeNOYMZ7yF0KO0j6wq2Cy/vT/Ip5vWY61AoHKG6
	 Mvb9Le+lGejOf6a/ChdpzlOedKGk6hvyiESynIu4bYXOpp6qPx57GnJMWG0bvT45jN9EN
	 73z0Gfexd0TlY7oxi5Kg7AppLsUGl3hiaK0C3u17Xvu7igDPkV5HgvBMMwjN4GH7ccWhS
	 2/PCAGsgippSfviI3W4nCvVa0FTncV7VZSi2x6fTF4h+ovP5hwl8z0uKiYoAOPOz6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA3C606A6B1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA3C606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so792795f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006493; x=1797611293; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=a+T3P395lGm4XaxVwUOCIlWMGwaBqo8/rEVfKcJKrMzLL9WgbjLZRpFxir+i8qBEbm
         +SmexYdd9VmEEkFVHzcGRvFWhUihxNQgJ9Gje9l/NCy+hjokyOiyeXwspy1kCrRjqct1
         URt/zPnstZoGhrDi8qvabGieTLjny/Do/ubC+6rANijXNHiAHcibBVccTrFVQHN6n+OO
         3LBUqIxfUTyu9vqmySDnSowGYRwegK8gYTho8HG5BnyNGfgrOAN7RA57wI/TlsReCA2R
         QjpWfpEzL8NAjkzm2Kl1xM9m5ASjq0Ng761rao/2z9HDZz7ctj1pJ8K5URBEVi5BwbVh
         gc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006493; x=1797611293;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=2JBthkSOFcxvHbMZh/PWsYcn3KB6in+Pj6J7gpusvmbvQoOrrnd4eK/PzzwcaX2Vkx
         plLTaE/gqBvD4bn/nuPMWOiZNLzSeAAHUm5lXhJRghAqecw5EhvhK0DLGNJCm1IbtuBs
         fwS0yJtycjwemsbmsa+e4EiMKghmBwcrIhJz6+LGQLWUTCxvG1twUT6Mj/o4tykMd4Os
         kbL8MI4tlWpXqny2z5QfGL59HUdgvUV8uaBMdcM3Yx6lEKEs/iCVsnDdKteXJwZh+ael
         hkZvKYHFV/t1fU2H01Zs5WIhZdsNCV4fdxDq82+n1PhP2sMT6/m3rSyYJCMJUNTZiX9p
         XLCQ==
X-Forwarded-Encrypted: i=1; AL+hErGfvX6dG56VzFBGl4p0iW83CxEOHmmBpCHVoKF8B3NAjuP6ACZhhhvi6YfyUIfPOOfVUH5dsXo4iQABKj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ozBz/TbtZdCx2w+KrpY+rTU2F6R+Iwuwkd1Fyr42saH/RxVZJ
	r/0JeZAUq1DdL++XsJcrJzI58NPMQFToO/E4zwzvpD59q8L+p5m/UiWD
X-Gm-Gg: AZFdTZc9OfGDVK6Ujv1upsmNlZRmLe8DcOrtKn9Fx98YZDKEAXwmWjPJT7TR7OQoK1G
	S5Ver0We/PI5Jw9oDvvNXQ5qVHQ1A2Yg0xg4jMpDa4reWU5Fwpkj9V0+djT72KiA79qzuuJRlY6
	Ui6Fn9j6OevGnRh/G0fStV6St+mD6iNjGadnZAdHGczC/s3TJvF+XaTKsuHfZ7wdyMdyp+5JytY
	2VUnQGJvgduvhodWkTmoz7nG+BZe2Db6tQRfWywvBQdaaTbRgN2SBvtKKvxoi/YXxhO5QXHLGUc
	LXDDc3GL00xFE0WK9rwBXxXBYX5MWwKzvffusJwdN7iXOuX6+AB+zS5wlEDSEggS2dMDdLmpzww
	c8znlbVuriwtJ32R2vwhOsjm/VN41xVuq6MgoEacCo9+cumUHK9qGGCNFeCDzgFOm8orXIgiusH
	gLbYylXzABwoZyq1LYcsJMsMONDhTzK8Eq2NtCYMFUVfUvmtYGDq/pEe+bhmd562oSuFhz4NzC1
	AvE8OCx0ElfQg+Z/eNTIPDk0RNnr1KfKMa+16ZB/OlkuhuAdxXKFq/nhLfuMuflnQUA1zP8ZfpU
	u7IfWtjDjpA4lue7FH13b9i2zkhXFPCv506MK3CNtpOf87mNfpXmpLMAX0rNSIB2WP7jkcnRd/b
	gBMwcHBA/lsQfl4T9fqtdoeJON/0eIcDrFeUJyTUzuHPFwh0OTI4fCH5YSlcKT63gs0xHp1WkjX
	G2ToGCHtfHKwK/7vxPoJPQOM3Lu2/RrmxfEhisrK6QhMU5XSzC1yF06Sq60atQa4DbOtlg26HH8
	c9jUSqSPF6iymhw0lGw5unJwOVqwGmClWrgxWeYln0PpLyfFNB8f9Or/wEK8xrjWlY=
X-Received: by 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr52678315e9.31.1797006492902;
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm59064245e9.0.2026.12.11.08.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-di: init m2m device before video_register_device
Date: Fri, 11 Dec 2026 17:28:11 +0100
Message-ID: <ZzWL7WF8R2iWpJ2Wo_r_Aw@gmail.com>
In-Reply-To: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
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

Dne petek, 11. december 2026 ob 10:34:58 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> deinterlace_probe() registers the video device with
> video_register_device() before calling v4l2_m2m_init().  The character
> device is created inside video_register_device(), so /dev/videoN is
> openable while dev->m2m_dev is still NULL.
>=20
> deinterlace_open() stores that NULL pointer in the m2m context, and the
> matching close() goes through v4l2_m2m_ctx_release() into
> v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
> check.  A plain open() and close() issued while the probe is between
> the two calls therefore dereferences the NULL m2m device.
>=20
> Move v4l2_m2m_init() ahead of video_register_device() and release the
> m2m device if the video device registration fails.
>=20
> The crash seen when the device is opened and closed during the window:
>=20
>  Oops: general protection fault, probably for non-canonical address
>  0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
>   v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
>   deinterlace_release+0x78/0xa0 [sun8i_di]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../media/platform/sunxi/sun8i-di/sun8i-di.c  | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from
> deinterlace_release(); with the patch, the same open() and close()
> succeeded and no splat was reported (1/1).  The patch applies to
> v7.4-rc6 (292ac9b693fa) and checkpatch --strict is clean; W=3D1 and
> default builds add no new warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/m=
edia/platform/sunxi/sun8i-di/sun8i-di.c
> index e00be61ba324..b4e09f1d71a8 100644
> --- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> +++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> @@ -868,9 +868,19 @@ static int deinterlace_probe(struct platform_device =
*pdev)
>  		 deinterlace_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> +	if (IS_ERR(dev->m2m_dev)) {
> +		v4l2_err(&dev->v4l2_dev,
> +			 "Failed to initialize V4L2 M2M device\n");
> +		ret =3D PTR_ERR(dev->m2m_dev);
> +
> +		goto err_v4l2;
> +	}
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
> +		v4l2_m2m_release(dev->m2m_dev);
> =20
>  		goto err_v4l2;
>  	}
> @@ -878,23 +888,12 @@ static int deinterlace_probe(struct platform_device=
 *pdev)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> -	if (IS_ERR(dev->m2m_dev)) {
> -		v4l2_err(&dev->v4l2_dev,
> -			 "Failed to initialize V4L2 M2M device\n");
> -		ret =3D PTR_ERR(dev->m2m_dev);
> -
> -		goto err_video;
> -	}
> -
>  	platform_set_drvdata(pdev, dev);
> =20
>  	pm_runtime_enable(dev->dev);
> =20
>  	return 0;
> =20
> -err_video:
> -	video_unregister_device(&dev->vfd);
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
> =20
>=20




