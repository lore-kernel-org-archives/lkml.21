Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404634;
	b=IO84ElmK6V9PPNJzvS5DzDFOasDaE85TO1lObsRiMZFChPFyy+GGlrAV90xAzVJkQ1WX
	 hTY2SiTwoBu0cSKHpSnDXGJItHHOTBxRKs+NR+zTTFFzCKB558IahOFD+PkiqA5de0G6D
	 FUhI5GObPa/c7CXwHThqTRzfQ5C5JMVOJLttbqdPGGMCjPCabjIDi+P4komtOcWl5WObP
	 jd0xOvQguQZ5CxCbmqhoVUla5UR322LZ9FNqGRqauAQb4bAPJ0vIzj1sheKgubNWKUsfy
	 mOC8Vw/XDnUYYZIbqA7HAtCMSrxMHFbhoSMtKKf6p6Rqyjx9lzHR9FmTsLaxiUJ1ovw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
	b=jLPtzCvhMnxXIW31vxajhgDboCAbjYKRIbRf82TnAfmr1H2envRBc5wnZodVt+E3o7qd
	 5k3kq9p7t/SipfQ2AhBR3bjfbDZRFVK8Tw9FttxJVjl5rZDkzWzzFpyB3ER7d5W6VsfL5
	 HHHEt3qHi8gXRh+MMtxNNatwLIpa05C/LdsDdqsoE+lS8qxZsf/qGHav0YJzxjE7+483z
	 qXqDOeesiP1sgEkv8jNFIufBRvyPW1rmvV+/r/oDqU+bAQVwHGIGKng+Vs70Ve8tOll7M
	 0HAgduuVRtAdF7mWZ2aePlFg6irlKXIgvbhcSi90NGr10Bj4f7FxQl/f17biUvNhkuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6sSO4KY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A16606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6sSO4KY
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b6202bd026so797941c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:03:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404634; cv=none;
        d=google.com; s=arc-20260327;
        b=Vg4emizB42lTyq1TyTSGtNEtgjLxZ+wGCWbD9ocOc55vzDfkU/K5D09KlN1yeKNJB4
         EmP9dn7Lfoko7cL2vXLdLtx3E7pDAdy0A5uX3WikY5pS9RgiSTg3Cae4jV2u5M2OubaZ
         aNU2e7O2wpu7DPcm0VtEMxpsklia5K3fKHfUPygaEblL6mrNdDqrM6QZhcNH/PyX+eOq
         RrWNcnkqXlJwC7AFJZ8E3Ho7NHsc87xLjhvd9hkWGC0/zxEBRnAp2q0lYAsIS3molyif
         HUWw1NUngije6MjvvgS44NDKSUxW1hsnwtUsUV8iniOtWpf8SYhoU+TiLb6G5jv4f+rl
         XNig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        fh=bBuJq3fwOCTQ00YlvuyAp3VkE0UFAJKG6+ynq6Abii4=;
        b=c40O4Qu0Xymo9iGjNjyyrEIQDgR/Dq92mFYpsqpRGlqNI5TGFhO66nJbCLQdLYbtCV
         vKmS3N2DSAw2yxckpZWH1rNGhoWtaa/GjCfkgYiSBEIdLZFTIHitJO1JVWd0HhDMAaLi
         IzAXrlRp8tI+Jud46/jIHqAq8WPOzLXwZVRGH72gZsSeHkB2FBViKP+WSByzt2QmMOQZ
         572a66ME5PM4BPE9Irma9fPDGSBKN6TSsqTqzVNeL5BexgtkJUd1veoJ0ZuWv/WX9WRL
         JGpRR5SE1qQjGpTaKE2ySFcPYghAB40x8EswzdvArfpC1ah4bZffA4UK+M53l2kimsJr
         pe+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404634; x=1798009434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        b=u6sSO4KYnfdU6ukvImZNvcZQoAKG0JfpM/HE02nxnc6CI/cZBfwNJU1vD9CmbwL23A
         vQqir0KriofXMH6Wfz41o/24Z5HTLToYLmeFuoA5BNJstGyHbD3DGpWF0MxWVnESA0Hq
         MH7yHJ45sMjCvGQc28gg5nt3gLm7nzp8reNXKL9k2OyKRxfW2WIjP989PVosdrBSBZFs
         BkDgDsVy/QDxezVDz+pPi5jxpnndF7exUGbaEPO1nSKwI8aNwOf9MNf7H6ur81oWQnkp
         nAlzwGLrj8b5DgX2ceXUPb2qWIOGO8IahyBfzgYt7Lcdhl8to1o7wJF3HTMt1WSvuck7
         YOrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404634; x=1798009434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        b=kyR6EZQAFvrwP1BUS2HVVX1fZltqjttYOXvAnEEIKwJ5n03X85t8OqYHhOg5Taub6n
         k0MTouUNhNDiOsE1Q6dC5KW1B31kJRUXvxxl0FvFqqjT9uV+sf3NW9wQvhcvTDWYC/4R
         rtvvoRupG1KHEA/egOKhND9pBl4f3WXIiUvh0TPxEBw5VscH+9xqZPfIYZI47XCpJGCi
         YO5uirpjlQc4oTA3wOh7AdaaRGnqPcbL8ijiLfZHIFqFhjEUAlbANtMqtTZf5hz0lwqN
         Kg2y6NU9e3nva647fR+ZwhG0v9+qrtwzs5rovGOIb1dh7dQAdtDiVdiiXCcG73N7LLlG
         HubQ==
X-Forwarded-Encrypted: i=1; AL+hErFboEDFRNrJ0xddoDrwXzSyYabo+IzeKaudL+Ws17fHnpHfxK9wiAg6Qict15V+ZITboXGruGHKJhHi7XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4X5RyyqZ1COKNYFiDn2sT3Av77Xq7L8J+GjaTnGWpYZ2Nl3dl
	FhRfeKDusVKuBE2coWlTfeEH451tRpPLW9xDxk/0dzVWYylI+jZUrh9X5BcElyZsa9IuZC16cTv
	6zZV2pNTeMp0og0Twey0S6kCHZiqEBg4=
X-Gm-Gg: AZFdTZc8SMUXs1+76r86It+G8KBrgAsLpez19D88VzTlLWiA/czGJXI8ioBRsf9rJ+F
	Sxh7SA1yQk9mRLw16BODLTAzQO+/zvlPlo/JDf6M2gWxIsdAxFmqu6EJFoaYb/5bV9gpWYYmh8z
	ngGltbnG7cJaqjzSrksSs0XkTewI2hMowgv+Jk3RceB5RpTOpEIxyeiMtUMVFmBMPR8RkOnTG5B
	QroBWOGGhjl+9lOsNAp4k0L2ksjPduY+LtYflOCwJuz2NUqj5qTG+uxl0LBVS5uidm8uL4ibD1m
	w/NZareDpcxHgNgqFHRd31mFpRmopPdAfqOUNkV4jA5Mqtv0hkw9mez6qQj+78y3yq/VQBQpD+E
	QtVn2228GY/fq5X7JSkt2Dd/p/HbpIU3d9vpuqQikrdYCEann9ezC8eyk6A0gHRrBC74NEhwMV8
	lX8mFASGAzICC1zp2k
X-Received: by 2002:a05:7023:ce2:20b0:1b2:6d4d:9d8a with SMTP id
 a92af1059eb24-1b8e6aa3643mr1315560c88.2.1797404633439; Tue, 15 Dec 2026
 23:03:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
From: Elad Nachman <eladv6@gmail.com>
Date: Wed, 16 Dec 2026 09:03:41 +0200
X-Gm-Features: Aa3M54rmTIDJK4EfWYfQAGWFjfs7yo8fFLbSOdi7ast14jj9cb-PaczYaT0WVYs
Message-ID: <CACXF7qnK-Rgj5OSTJFruJiRgbWk0FH3sxvzuw3dTNaCH338VLw@mail.gmail.com>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the software FIB cache
 only once
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bin Yu <byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:27=E2=80=AFAM Shuo Qin <23159100078@stu.xidian.ed=
u.cn> wrote:
>
> KASAN reported a use-after-free in prestera_router_fini() during
> QEMU fuzzing. The free trace points to prestera_k_arb_abort(), which
> already frees the entries and destroys kern_fib_cache_ht.
>
> Remove the second call to destroy the table from prestera_router_fini().
> Keep the cleanup in prestera_router_init() since its error path does
> not call prestera_k_arb_abort().
> AI assisted with review and drafting. Compile-tested on x86_64 only.
>
> Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@k=
ernel.org
> Fixes: 333fe4d033fa ("net: marvell: prestera: Add strict cleanup of fib a=
rbiter")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>  drivers/net/ethernet/marvell/prestera/prestera_router.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router.c b/dr=
ivers/net/ethernet/marvell/prestera/prestera_router.c
> index 0c4f462baa6ef44deea97236b8c8066a0becc4f0..5d958e0737c7390a99c6d84e9=
7cc1eaeac4cd3e8 100644
> --- a/drivers/net/ethernet/marvell/prestera/prestera_router.c
> +++ b/drivers/net/ethernet/marvell/prestera/prestera_router.c
> @@ -1636,7 +1636,6 @@ void prestera_router_fini(struct prestera_switch *s=
w)
>         prestera_k_arb_abort(sw);
>
>         kfree(sw->router->nhgrp_hw_state_cache);
> -       rhashtable_destroy(&sw->router->kern_fib_cache_ht);
>         prestera_router_hw_fini(sw);
>         kfree(sw->router);
>         sw->router =3D NULL;
> --
> 2.34.1
>

Reviewed-by: Elad Nachman <eladv6@gmail.com>
