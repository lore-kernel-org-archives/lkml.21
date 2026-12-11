Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006516;
	b=LnmCOWxoSHo1lQgI63sqADmQWRcLPfAAsasChAGLlMlEUB1+nhhtTjC3M+wJXY0pP7xi
	 tyzK9OWjxkBw1g4x3LfcVns6wY+kFxcmhUbud+MpAXc7/ZdtZFGI45B3Ik0JkQkpwYlSs
	 twF+qEDR9PDC6AxKk6bqXzthDAfB62rXAO873TutA2B+OvGE0Z4HcJkn8bsxzQEin1lEB
	 QPjIA+3sX3wzRDNHMwaPItoTD4NuqQe6ZjzkQ6zxG5AzITvW0+75rGTvgGGyo6XP+KeK6
	 w/JsM6mWDJQhEy9loomo5ij+iJy3pQWjM3ru10mAIif9ZztbzQI5F1B8TbypSY/7pWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
	b=Vr9vIYMtebTgsvKLWhqDqsz0OqY0WwM4A29RaoFS8Ed5Y4IuT1Fgg6XLPkTr+3kroRf4
	 CIy4pbSTxyxpLt6hTVW3UQRu9QezxaVfGegQ7Tw9XgDE8Hb4UAFts/+Gop6xNJ5uydKJA
	 M+Izw3rjQG0SLMWMAd8mPI1xRU014HzTjSlSZC8kn9gwcH+oWBmF88AZy0XpWsQUC/voF
	 nFdPiX+ggkedVOKISRA1BqK52DGVXK9+bJeft+FiMoHKgukLcDq7ThOL4PWldTaPiPJiq
	 zDwlXgwTIo64DdTfDe+NZsbGYXeFp3QioM1epq0RWhkpaYBengUIZ5c8ZJ3UtnpnUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JVK/AJ/s";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CBC606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CBC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVK/AJ/s
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso10039635e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006514; x=1797611314; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=JVK/AJ/saKYETV5GHjJVASZCGDvKbmAr0uiNQphelfY7CvbPOugasdxHwAXjw2iUbo
         lM+IGhu11WL6sQYFEY6gKgA7TkVDUR8dNNrMXrmoofra7HyjpezGFBLCIr8PPCgT9J4Q
         S6+l/eN6keQkOixugshHyNSAKwjXryyItRXlHsLrEkEtpIgjTfeHil5KrXnfclbLUIhe
         4VTbbFRSmzN/i5lcqocQEyAQQtyLlWHe39dFe8Xqqm0OjDo2h0KSmxVeSbymWaVQH3bf
         feEZURdGf5hJ8+R7GDfwmraRyEszVUhREJ09hGfFUXLnHTFsqgJqtGDXuKlj+Nbk2LUE
         7CxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006514; x=1797611314;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=DH0f4tLo0/A8wYZEQ4QgTyxuJZ/aBpQ6iOttWGpMg+wUxG/yJblNaXy2Czs80eYORN
         xNxCFW2+ixCgf7c86DE1rt6LjyP4A1RrLF3LVv6ui3cZ8kGPz6qq68/EzLmM2JRqij1+
         oV7qW0OZX6jHmA+IBUCcILNlEOyT5FglyuW1azPVCltpTvLOXWC/Sa2EVD8z43aPGWQc
         TG7PaU2d09TsI5hjHBgb4IGVhHpkNd8dZox8K6laBMO0512wn1GFw/p6h/C/EBoEwpBV
         tw/p55gVb9Fd/AGIQXv58JuuX2/u3V3WxbHNGNcdSwVOHh43JE3FSLZfdWVgTjwlj/Pp
         0ujQ==
X-Forwarded-Encrypted: i=1; AL+hErGwKOXLdOfV7ipiFNnbx0RWBCCSQrMng4vOW3iah6EpqcHJJjTEtqLWOtY4QUU/OE/xjPuUJeSBiKdWMxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UUIockcw88Fh+RUCfl1pLALEyKHycltDknzptDi8TvkDRnAIt
	yY21nGC6PTvi/PNw4tZWXh0628KqXKo9h06iG4nKwUVO7qGefFsEcEqC
X-Gm-Gg: AZFdTZeCi2BB6WCIh4/KipadAQMiqFaAienO3/GzdDmrdF4OitEy+htIBCmWkMGQp3c
	U15cxB4lCGWl37KPr8k5XDMI2RHZjyDVD3Bx44x+aauRibTPfC1Cysi7OeHLSbmnNtsF+Zj8W9m
	ULTEgYvGFqBtbTSjPWNWwAtjdyhDDe6Ituv26yrJrOYTP5HL/PLKkLL3UNr6CWe/xt5r8lPv9+e
	+4i6u9gc1/STU/IeT5s+NDnUGltxPm5CnIWAamdnXd+e2SSEw9I/pRMXerSonIIhqpXlcSRLQsG
	w+WDGqnbJWkiWaKvdONo3wphUROrQIzYjyp4ZQidnJMnghelc9RHLSIWWa5z286l59DbNzamKqM
	rc4Mn+IW2hIh8yTGJ8DN1GvKh3MkXHryoxBeziGRnxZanso+X8vliBpzQT0QMyGPJ5kBoyu/Cnh
	/3+TEsWwyo+DjmbeBQQUAzgN6nJxKo0quVcGjJyxE5r7GKjkg1bn+YRmmxhDOl/QlGmgXwtKPRe
	cvqz2B1yTtVqDubPnxuHfxSlCeB5KHDGsDfVU/ZUrI7uMreLS0lexMw1VN1KtMP/fJjHLzdqEtS
	wz07YUTEJ46fMT6pjJCjsMEWFdw7Mfj1qOWgN4csWfAqUG8Cd54P3R8eNxIpSZRYpzZDN/fE5gw
	BSZ2k+vDOf6PnZXdGlHLKVZjQoecGhxdg4eoCA9N8R/7emOBKS0zaQF4iH++1CTjjwUR1U4Tkam
	aOpsHQ9sxOKD5D/4ZMkcH5Cp8H5lroaW23ZhFkz/7x0Zl3cTaFqOhT3jK1gjxwW3jj0GlBzLiQ8
	6+PCCOyNGQIfKLvJ23lvrbF7TJLTH7rbxKKTxGVND0JjmDQNxSZ9CIrkiXATb6RgQ==
X-Received: by 2002:a05:600c:6995:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc27bec241mr62948625e9.32.1797006513967;
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm57775245e9.3.2026.12.11.08.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-rotate: init m2m before video_register_device
Date: Fri, 11 Dec 2026 17:28:32 +0100
Message-ID: <j2GqY6YFRPGC0DZ8WSAPZQ@gmail.com>
In-Reply-To: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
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

Dne petek, 11. december 2026 ob 10:35:31 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> rotate_probe() registers the video device with video_register_device()
> before calling v4l2_m2m_init().  The character device is created inside
> video_register_device(), so /dev/videoN is openable while
> dev->m2m_dev is still NULL.
>=20
> rotate_open() stores that NULL pointer in the m2m context, and the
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
>   rotate_release+0x83/0xa0 [sun8i_rotate]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../sunxi/sun8i-rotate/sun8i_rotate.c         | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from rotate_release();
> with the patch, the same open() and close() succeeded and no splat was
> reported (1/1).  The patch applies to v7.4-rc6 (292ac9b693fa) and
> checkpatch --strict is clean; W=3D1 and default builds add no new
> warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/d=
rivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> index b603f70dc6cf..077d4e3a234e 100644
> --- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> +++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> @@ -795,9 +795,19 @@ static int rotate_probe(struct platform_device *pdev)
>  		 rotate_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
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
> @@ -805,23 +815,12 @@ static int rotate_probe(struct platform_device *pde=
v)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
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




