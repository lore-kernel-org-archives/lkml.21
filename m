Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751425;
	b=u+kejLAVLNjaYp94HGHP/6mEOFCwhdZ0R0C1pdK5VYtOgMrjNH0sG8o+mEMhAbEfPU7d
	 V0adZnIJ8WNFXWdZ2LkTzEtCs1u0NZx9/BPFLu1MeOSCP//0R1XQXuBHlU4nMbRmczoCJ
	 Qb9/XJqGSPhsjMfJA6Lrr05aNICz6FFtk0hDkd5Dkk0igd0qJW5wMLksP+DjjstN2Brd2
	 2JS/Ey0oGMWVM0WIRSOoFvlV9ns0CDeusheRGIAnL3CD2iVD0LcuRPBWj7NirPGmTmZd3
	 xx08m84f6yEyd3XuJtLJEjh8WJD0Eg2PxfBe3pdgLjBRoxJR6NlgOYwtv91Cr0En+/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
	b=hz81eLs3TdKM1sW5IwpVlG+ayTQMoFJv1r4QdHkgm1F7y40OxA4X5/PI45LdPDSlctPL
	 cmGwrqlPfq/V1nNDzg0fOlVdvIjJ7Nchf+WBPwAbbU7+DbLV/UkKn3Gw8/0ckxCm4WjuZ
	 Vmu8L67rXhXIi1AQSqEqKkXTR6jTYnP5uIxT3d631yfbAlVqL88KoR75n155wc38D1dNI
	 dEREJq44Vs0c4C5uJVNwrC8pJpYmHon/lQZJuvd/KWnIj8KZ4Mo8X+F/liU2ZpFtdpbkB
	 irJrcMZgqxX4oEDHK5Qzf1hBIlrgJosSQYtZEhLrtOXIh8XXIo9Hmu5OxHP8ZuUEJcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00860606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00860606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11567197b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751424; cv=none;
        d=google.com; s=arc-20260327;
        b=FrDIewbOR/WQrXW7Po0Wuym4DumZTk57x4LddvW0DYPOW2slTB024YqQRg0x36kCkS
         3XOKwf8vb9YaNJPB4QCUbfm56JjXq1HsW89CEX8aLe+C8apwQuCREvRpPXK9/c+BOdQS
         SsLgsqV+bgJ83/kHThHo4OA9aQBGR+xx4suik5vRKoDva5ec7Hrvkh5xQ30KN0RF8NlH
         hJ/e/P4z95zAsojTHR7IFCKotjdSob1+h+B+5LAceXMR8VOG/00aJuBVOKb4JQbAr9n/
         3vbnAiR+4LAtswPDFsycpIlrRfxkyqxjVF5h+Pt4usvHOk4SYEyjb+GyR/hY3YM+HRct
         ZmLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        fh=OYQNx8u6Xv4e2+KXPLRmci63FKlXiXumqbmHLrgyvYc=;
        b=LRqNU+OVuBx4YVGEwLiz4noGVORU1HBv7eMfnG5X5zTKArLgOvyyluAHZlkYHvI8wt
         Hkn7TXhGGDf1EIkN/QkX74uEXEnKnbxqe2uTJsfXgEU7HD7Q/hKK1ARaQpW1vXUJlcGG
         AGd5NlaVGCPaX5mPhzE8v4RAEEVpK+/pvfh2CJxrdcHxaUx51yV+FNK9rF0KIveULHiG
         dIA8ziwg1TyaAluZWAF2Sp0DLcr9OL8Rz3H4t036ol412hrdqCbk776j2vxkws9PWqq0
         4FzL11/NGM59xtqrqMvxMuDig4BTxsF3fkuo93FDrjH1oqfZPM+NmojRgOYMR8J9cUSu
         ofgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751424; x=1798356224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=MCpQX3g3Ay/dGM/soGmCbO8BQelFCCRRo+LERrkrs/7PCmfD9vtO0QbShPZvgdIEAE
         qRsK+BqqGNcB377JHKvZaRo4VjPZ/6C8CzZ2u6ADNz3vHAyyasYA0Zu3RlbyybyqF/FD
         UaBZcDoaY7kLKsZtMj0yXVlVKr/BwPXmGVv6ktsSgh/T5RnSYfj4JLefl/NoXP/rJbXG
         BmylIBYMqJ0iOVpDMoB5XMdBcEakSDaR+hJY0s9snscDCRdRuSk/WrTVu02/cR+GcQeJ
         SPrVCoY45XQYdmJUpD1YwoM55e0wkDbJSasjxVJ7cX8m72QiLlnZ211eHt+dDD6CRLmE
         CB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751424; x=1798356224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=A6CUfIwRzpOOEjZImCnG9E3tyJf61UwMNuaD33IbHc1XzT9R0ZV6HgMjHbyY3j3g5X
         H1YxyvCbLXnze7zeb5dfFuIvATL0TMuNsbQZByeqMQ9vdBlqVacO3ifICU8mr7PWynzS
         UakQSNoz8+F88h0x4K4XZUY1VoWR7Df8NgCeYt2JCRUFodmizJi3RFR4qbaeVWAIq05l
         h2Oyg8YIMLbjca00tE75M1KfgbZyipx5k3i9Wb8JWmdCIUHo/+Z5L0bKtud42dJUapyM
         RUvtwpB0be3EX081qY8KydTf0x2tMVceLCHy2cimHMLVRKyjiIMuiV8tdAcN/28gAJmI
         Ji5Q==
X-Forwarded-Encrypted: i=1; AL+hErGV2VKkQ400OiinFJ2yImpO4cESI+VRt8Ve7+QusvrGpM1z92ihgOMqjXTagr7dYxTNTy8hpe0TrH4oNpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnWfX5eEbpLu5CouId4EMGCS/713xkEa/dw4kPT9fC4G//EJFi
	2KG36o/tMGtSrWVlF8LWCrcmZXmrfTe5CSlz2H4yfi+/1goi6S9kzyu4IxDwP1e/3b67J7DmcVE
	NDBu1W7os3UT0TOch8R7PE3Y9ArN5gho=
X-Gm-Gg: AZFdTZdeQIv0g8oDRgrnMOXZ2VXO2AtIYxhPtxVoVB6I9dBS3WHhALULxL/MSinaiV1
	8cBM2yv71OX/SDXXfsF9jxYf6xMa1QJe3/FqDRBKYOuB+GxNctT/LcdwhyOSNJiCdDb8gMFVutV
	E8RYsaMk/oJg8jAF31KQ33Os3WbggL+fy50RgpmD2h7zOyVYWCtiD8zM094olNN5ajz9dilBljc
	o9TNg6n6qHhM7IRuaO9iTAUpAdgTXxvlO5dcXsBOgXQ97lB+etDQ2vFKDOIOiCjs6g0P0Vh3B1f
	cRhIbx+xmPls9B6z34GZMJA4E7ArpYNNnhF0QYHlHcvjyO5WfQd5UUpBt0T1EJWKYHIhC7xpjNp
	9bxI7wQowI6W5i7JZqB+llIG/sqICgKcrJPIkv/4w3Eq+CxkIQMMpz6Huh4ZbfedtXDqqwjrZfw
	6yqZ4c
X-Received: by 2002:a05:690c:a845:10b0:8b4:e6b0:920b with SMTP id
 00721157ae682-8b8e327839fmr8710807b3.6.1797751424120; Sat, 19 Dec 2026
 23:23:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218164128.4065204-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:31 +0800
X-Gm-Features: Aa3M54rZ_4OJjVSw9nebCSB97piJooMNq4QFTTzVIM865G1qwSPcv0cD-8bOc5s
Message-ID: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> icc_node_add() can invoke the provider's set callback to synchronize the
> initial bandwidth. The Exynos callback updates priv->qos_req, but the
> request is currently registered only after the node is added. This makes
> the update fail and triggers a warning about an inactive PM QoS request
> when the provider is probed.
>
> Register the request before adding the node. If registration fails,
> destroy the newly created node directly, since it has not yet been added
> to the provider. Keep the existing cleanup for failures after node
> registration.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS=
 error path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/interconnect/samsung/exynos.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect=
/samsung/exynos.c
> index 00c81b7..107f5a9 100644
> --- a/drivers/interconnect/samsung/exynos.c
> +++ b/drivers/interconnect/samsung/exynos.c
> @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
>
>         icc_node->data =3D priv;
> -       icc_node_add(icc_node, provider);
>
>         /*
>          * Register a PM QoS request for the parent (devfreq) device.
> @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
>                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
>         if (ret < 0)
> -               goto err_node_del;
> +               goto err_node_destroy;
> +
> +       icc_node_add(icc_node, provider);
>
>         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
>         if (IS_ERR(icc_parent_node)) {
> @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_=
device *pdev)
>
>  err_pmqos_del:
>         dev_pm_qos_remove_request(&priv->qos_req);
> -err_node_del:
>         icc_nodes_remove(provider);
> +       return ret;
>
> +err_node_destroy:
> +       icc_node_destroy(pdev->id);
>         return ret;
>  }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
