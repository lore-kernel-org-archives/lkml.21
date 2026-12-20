Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797741069;
	b=ci+ag60QglnysoxVlILV5RMPSRLOxEC9QzzVxd4aeIRGKv6jYnSbbrJC3MNkX4+ABkUL
	 U4I0eKz6NFbO6/96FZ03qOcSuHMLrEVDpB1Tr7nlh9l17URkOwT/ahOeituc4zRLxNCCn
	 BR4SBeYW4RnC49y8vSvmNJGS/P3FNLsk+7cGpyiQTEKCmSabTC0GjmjuLcg4On1bhRO82
	 yx/qrRGrHlI+OXEUvbb0sFyvJWxs3qltQZcw5VkRL2ujfwHwxKznwfr3xsO2QIwhHBVvm
	 1lZZhjZOkg3/tYNeJViy3kLgun4N3hCx7rauzHZjEggj1mG9RQsbRSd5l1P7iHe/krg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
	b=UZKtDBzCXCMsELpCsiNB8ouiSBApJ8rKeohLS0TpeyaGWPraXFBhDj6mN09tUNMmajwx
	 E5HosdW3193W0z29esjTqzUdDWjXI4v1DM3UItmix6HkaJEigS0OzWXyX5MgyyPkXVPyI
	 Bj8lSXxme3gbybNkQF7/prCSTRoPm4uSiIJWoyDtdJ/EE3EMrQJbiXCiAgK2piaOwYS/S
	 vEDF7uGbXf0SK1gFvPvZMOY0mABq07lzF71rMdkk3IQ6WzxBS38X2ovRXQAGybNUEPfOU
	 imNr7Epcu+it4SOmt7ogAO8KHx9Ytx1zDStq5x4TKNOBB/9gsxta+IccHReZ8yTeGdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7jw1rJo+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E317B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E317B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7jw1rJo+
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c526cd606f0so490894166b.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741067; cv=none;
        d=google.com; s=arc-20260327;
        b=Q0LniK7FDqrvg7EJcEBvZyrln3LSN8lL2TlrCoGo+bl3mGOuu8DwsvUrhaDRpiheSA
         dS+GrWsjYUzAu5Nb/gQ+7TvcDn6Xahs/MGbGfBwYgaalPT3EGyQiijZGhUVLj8ta76no
         hW58LeKXSikYQn58GjG7WNp68cJYcKWhuJ4PxxFDOcK6SxcSXk7rnqRw8mEiyFPe+MBr
         gOzAtxqYPhHz0cX7hFM1ma+c7WJBBNO3/JlEKwPyI9P6/3sUWv2wF88GrptLA+qE47NV
         yp6F3CI4th10iKhoQB11wbz35zaW1vVnR0obruQ9w2iS9iY0ymPiCZ4LVZpiFnsERbPx
         X6hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        fh=JIEvJR4cT7stKNLfwBcajOlprWQpUfbheb4jnKjhA/A=;
        b=RmZATEqzimZfjHtWkSvPxUpPdODO10AcUrNfoa0/yVUNMwHrk50aaQeAAcYDCXfpQf
         WC2ISLGlnrcVg+c7H+O5eBlbEN/eDMSqp5JJtEcRDAhmHZUKOs3+s8h+kl436s9x6ifu
         izk31cF1vjNywBl/1vKS8RKH5b3rIJwag+5ZGCilh71AZoRQ52KwwUuMmxIEItqL+G89
         cvEH878Lj1YveesjPFdqQF6dI2sgHzbbT2b5xMfpUlSA++N/ChpKHmx6Rs4ApI/TG0MV
         ix9UA0mtQ82Y8Q8sDheZvKlsLgV16ra8P5bD+GLb8aw/lKdmYFGDmz7S3Z0pJjCAoQUJ
         w8LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741067; x=1798345867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=7jw1rJo+otYCXXM2PkWQ/URm3WxWGDFU/1/xtZjknYZrEBavwDo2u7kjRCrB3eXTPR
         RyI4N6AE4N5QfzFXQCNO4sj5zw8+veZnJlAH13fT5WE73UAU+wwVy9+FiHMMzgc8LCZ1
         SR/ojrIJD2vITr2rJM6JtaDeVdZ0BvvNF40CCi9X+se/xQ8oiOBqWQjGEyqUQ1WK1lvv
         GnHv4BcULCp52NgxwIpLtW8tzB/XGvhE4kAAa8S/N7xiuYupRn6FTIo0SDWYfQ8NwG9D
         4tl0YqpcE5btkqer6buH+lW/P+6BMm5nSZ2CHh5lxW+JMfdjigloNNltIA1jcu1LCx7s
         RX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741067; x=1798345867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=hfgdVVMB/3m01fCU8SXJy7LFT0E+QWj0B76uSa5iLpsN4gY0hZhWx9H+hH9bD/6kK+
         D/IgZQK0LhpHS3qGAr90bN69eSLFn5em8VIk0461VTr+Thbh1kNmW2TYUEiBuMkwb23t
         tlJXEuQUgfTCj1b23qpf9dUOjsy8BmjyDiiVsxW6XkKpgp1ydcxAn4EjUShI8EgptyrR
         2mc4mOndTk2tLLWIHj7ZXyt03E+D+EVmKF+sMy8EQXs65EZ02NJRrTpyzeOZcuDZK+ak
         U0P/99QHgK77AwUyinHImpL5YxbR8IRiE4yW5KFjFd9cAa0LklfvmmAB0q82vRpyeBUu
         x61g==
X-Forwarded-Encrypted: i=1; AL+hErFy/+/5Woha9WwSaHxioACqUtan/9swPZoAVu0T0CUhi4qpZ1AfYqfx/h5zDdsQII+EAFNN+eEsdNgNfgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlsvU+cCVFLmZGU06AfSNbZljuAi2lNVRO9n19w3H1gYNGZCuN
	UTRMXRoODyZJn4KiiJphfoQzYbN3x7p/xDrPP6ieKDdGKdK3gzMX1y9Q3OxzmMjGv/ltRQb3WC1
	CqbIl38JrNHc/MtuNdQb3xv5IdrwDrVeD2l6nPOgZIA==
X-Gm-Gg: AZFdTZchkNVGtnwTHQ+VyN/9amH/9DEvuP8L+ksWEOJ69vqmpWXi4+/n0j8q9SQkeiJ
	96T3eLewSIaXmraav5jFuRnKiKEkxQO7bcw9An9LvOUV8S8NGz55tz+MSogBS1HnGutivZ8HwWo
	Iu+dtMQvaeSOv9LjhQcbD7+y+dFtfHOgD2/6woBG8yTR0lCETVwt+7F8OYKcHpwEyzoDaa4PEPQ
	ODMoxmEgoqLUx1ilsg8JRSUqWDKYB2CzYhAcm29L8uwp22cOsi5F8ypsHTz87tIDDZF4C+Gfmg1
	DYJ9uuqFZlbFxVhdI2cOsJSKRnoMbnyGDT+kVcQz1HubMdNOzNddcifxUQ1Z8ArJtchQKo49/mX
	yg6AO56NAo6x77KfTw65whfrNqjUnKmaf4/kZ3hDgwxoppMqTf9Rl8DWzA5xHcQee/v7kCAlQZL
	8Fve41vgLBLiod
X-Received: by 2002:a17:907:3e1c:b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c599c70c8f0mr153216366b.41.1797741067264; Sat, 19 Dec 2026
 20:31:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:30:55 +0400
X-Gm-Features: Aa3M54o0SbpgqYCxJc5VRQQj9HyG5OIZFLRwc0bvrNk-mJaZ8UjsYhyEUZWKmXg
Message-ID: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chaoyi,

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
> into a helper for reuse.
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----=
------
>  1 file changed, 28 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..c7e68981707d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_at=
omic_commit *state,
>         return rate && rate <=3D HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
>  }
>
> +static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
> +                                                  struct drm_crtc *crtc,
> +                                                  struct drm_atomic_comm=
it *state,
> +                                                  struct drm_crtc_state =
*crtc_state)
> +{
> +       struct clk *pll_hdmiphy =3D NULL;
> +       struct drm_encoder *encoder;
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2_EP_H=
DMI0)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy0;
> +               else if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2=
_EP_HDMI1)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy1;
> +               else
> +                       continue;

I'm wondering if this clock source is also applicable to eDP?

Best regards,
Alexey
