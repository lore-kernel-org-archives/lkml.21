Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863654;
	b=EsN7J5wg9hphydBiYO/7uUrRYa235PYdpn11PLOEpntXKXcPOzO//3aJifFINr/n5C6N
	 oKzAvpRRehFiv9zNG/iCiR87E4YFpQQ+sdaCWV1GTZohzn6nowF1gVd+f7OF/5Y9PNp9/
	 oSjAUnuUcVheec4zdpICXcVvZ9y44GX7h04bv0Bc4dOyIYgLKuC3BOZAhHYjD3g673Lhs
	 3ptVPdImftbIUIu3KaC4mwTBz9S4kpBLJI+jdBZXNbGZRghQar7t1/30BY+NjlCZZ2VEt
	 xBIzIij5JLUA8FUoWQ3c+p9s1ADc4NN4FEYU65t4X1RdG0MIvM/F81LH3IpNedPnepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863654;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=mlzAqx1cYyLN3TBkZXM7he9vhbZoNiiiYqeufqgJRNo=;
	b=cm96i53wp4Afo1M7bjBgXD7pRjWyBZObCar2yUubyX8TdG+URkGnI2yvYJ0VCFD3QeN0
	 dfGgrFHyQdY+JtgaW5ORv0vu6w1iexEAmnR6TQHZ8u/9Vr160V/4AeN5QrSuEqsqNXWn2
	 Lxi/xw/CWb3q9XK4RBqEWb0enfkhUR8/stABRddv076bQGg1RdMN/+8NBRqABXsSJRu3V
	 OnK7TF2TbqSZJ/94U5xS+kpZLf+oJ0qSUKn2ATn+V2ew2ob8dJjuWjEXvZZBfUu5HwdtD
	 juog2tX5CAJF5NThAQ7enLKaCKRy7SXJaZye9ripduMZ6+DWGOw5CyyCXbKtGUDH1wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B443F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B443F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.63])
	by APP-03 (Coremail) with SMTP id rQCowAD3gV3cOClrLk+VAA--.7674S2;
	Mon, 21 Dec 2026 22:34:05 +0800 (CST)
Message-ID: <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>
Subject: Re: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Michail Tatas <michail.tatas@gmail.com>, Neil Armstrong
	 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>
Cc: Douglas Anderson <dianders@chromium.org>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 22:34:04 +0800
In-Reply-To: <20261221140439.916486-3-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
	 <20261221140439.916486-3-michail.tatas@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowAD3gV3cOClrLk+VAA--.7674S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXFy8ZrWUWFy3Zr17tFW3trb_yoWrGr4kpF
	47Wry2yFW8AF1qyFyqyan8Ar9xZ397t3W7GFyDGasxArn2vwsxK34UJr1xur1YqrWkXF1f
	WFsrJry7Wa1kZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07j0GQhUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-21=E4=B8=80=E7=9A=84 16:04 +0200=EF=BC=8CMichail Tatas=E5=
=86=99=E9=81=93=EF=BC=9A
> Convert the mipi_dsi_* calls to their mipi_dsi_*_multi variants, as
> listed in the DRM todo. In unprepare, still try to enter sleep mode if
> setting the display off fails, as before.
>=20
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> ---
>  .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 43 +++++++++----------
>  1 file changed, 21 insertions(+), 22 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/=
gpu/drm/panel/panel-feixin-k101-im2ba02.c
> index ff92cecf65ed..982e1e391e67 100644
> --- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> +++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> @@ -304,7 +304,7 @@ static const struct k101_im2ba02_init_cmd timed_cmds[=
] =3D {
>  static int k101_im2ba02_prepare(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
> -	struct mipi_dsi_device *dsi =3D ctx->dsi;
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
>  	unsigned int i;
>  	int ret;
> =20
> @@ -326,11 +326,12 @@ static int k101_im2ba02_prepare(struct drm_panel *p=
anel)
>  	for (i =3D 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
>  		const struct k101_im2ba02_init_cmd *cmd =3D &k101_im2ba02_init_cmds[i]=
;
> =20
> -		ret =3D mipi_dsi_dcs_write_buffer(dsi, cmd->data, K101_IM2BA02_INIT_CM=
D_LEN);
> -		if (ret < 0)
> -			goto powerdown;
> +		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT=
_CMD_LEN);
>  	}
> =20
> +	if (dsi_ctx.accum_err)
> +		goto powerdown;
> +
>  	return 0;
> =20
>  powerdown:
> @@ -338,45 +339,43 @@ static int k101_im2ba02_prepare(struct drm_panel *p=
anel)
>  	msleep(50);
>  	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> =20
> -	return ret;
> +	return dsi_ctx.accum_err;
>  }
> =20
>  static int k101_im2ba02_enable(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
>  	const struct k101_im2ba02_init_cmd *cmd =3D &timed_cmds[1];
> -	int ret;
> -
> -	msleep(150);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> =20
> -	ret =3D mipi_dsi_dcs_set_display_on(ctx->dsi);
> -	if (ret < 0)
> -		return ret;
> +	mipi_dsi_msleep(&dsi_ctx, 150);
> +	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 50);
> +	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_=
CMD_LEN);

Maybe this could be also converted to mipi_dsi_dcs_set_tear_on_multi .

Thanks,
Icenowy

> =20
> -	msleep(50);
> -
> -	return mipi_dsi_dcs_write_buffer(ctx->dsi, cmd->data, K101_IM2BA02_INIT=
_CMD_LEN);
> +	return dsi_ctx.accum_err;
>  }
> =20
>  static int k101_im2ba02_disable(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> =20
> -	return mipi_dsi_dcs_set_display_off(ctx->dsi);
> +	return dsi_ctx.accum_err;
>  }
> =20
>  static int k101_im2ba02_unprepare(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
> -	int ret;
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> =20
> -	ret =3D mipi_dsi_dcs_set_display_off(ctx->dsi);
> -	if (ret < 0)
> -		dev_err(panel->dev, "failed to set display off: %d\n", ret);
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> =20
> -	ret =3D mipi_dsi_dcs_enter_sleep_mode(ctx->dsi);
> -	if (ret < 0)
> -		dev_err(panel->dev, "failed to enter sleep mode: %d\n", ret);
> +	/* Attempt to enter sleep mode even if display off failed. */
> +	dsi_ctx.accum_err =3D 0;
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> =20
>  	msleep(200);
> =20

