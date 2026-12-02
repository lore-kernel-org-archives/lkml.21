Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182397;
	b=l0IJSrPnlA+v4wke6KvNYyzaFWtVCAWsYpRykLQfnkueiIwfTJK+L/04a5O2si3oI3+Y
	 q77YkKGhiwEFugXZJ2Ir5Geq9ja6bQjbRTjC8ZnxTjZ5GqABiLRHjWnBevReLn77GTm3F
	 W36I5Vbu4SAEkMgAmleWR8v8Nnsbq6C5HPGXYMi1MHFesWmQKwxI5u5NTYYvgJgGdIi7i
	 4QFDjy0wiRKtZKoGoygoyf4DUW0J4Iy4KEe9D4eVau2DLOs3JX9NgXjeJwC2fCdnYo/ri
	 egm6DTnkz4ZlFXQwihqDUHvSuYzJEtcxGU96M/zDXnO25eeQeIsztmtPOk0AQnGCgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
	b=EqHs/nKXBD3dh5/Ldyvly+Mvxl2+S7D6bt5iSEZlHrfEATmz02O09D7Wouixei1kHoEX
	 MJsq9ZJiSsOkBbGD/AZgwKw/toTkWvuOH0M9Kt1DuIK4wUl4I8KDiypPlJH2YYX4Mi5Gz
	 nVG/fHmmZovbEswgeC2lBuvUcBQS1wukMCnXjXakwmH6VuAKFDFQwYyif5MHeptSOsoFv
	 XY9ODP5TUAPXzuuqbekjUbj3uNnaNwG54Ropv5t7KPqAxTsUr6vNT37fxoT4eFzRSKIdC
	 IvQSSv/RXrD1bQKi6Zh14ypguxa4SuoQZ3jEBEafrBefM6Zoe+VCDYm461dz8ZKgI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsIK8Jls;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5729606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5729606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsIK8Jls
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso16613893a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796182395; x=1796787195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
        b=BsIK8JlsqXKU9q8SDbQ0qetGM9Dd7URGWQoKBP2hNw+cqh3gK6OdWNTPcBb41p32MB
         lWsMLMUiSH0GIVW1y8toShlrYtWKPkkVgsir1N3Ojj/d9YWHMjsYXiIzNs7nynVvWsFE
         pIF88sG1bjZkncsnUzZCDGfvyuCuNtEBTalHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182395; x=1796787195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
        b=sTVdC2jOO+bIjOgaMicNRosD2q8yKhlPIoxfd2DsjwPaKi6GrcNSmTjIuzwD1r2Itw
         U1sv7uXq6EIxz9b10wLerYescX/kkS+40gjrT3NpwYzul7GApjZuO4Q5HhLztTLNVRFK
         zoYjxHzR6ffUANe5cGLdmhEIovuzm0d7nqxFzSoUZIPb53usKW6EcjUinyC+DXQ+wH3X
         ygnLo3pbAFNrV2HmYGBZB1eJfCBxAxeIEZzn7ZBXGFvjzHkvAPRan+5jJMGrbrY8F9CT
         32GgtSKsbOirxNdAfJ924i5kgv4Hdczlw6G6cZxSS3cEESfJ2uSXcqO3OHstSC3HomOy
         niJQ==
X-Forwarded-Encrypted: i=1; AL+hErEqq+VG/5KX4s14LMCyHIDiaTbFBA7zMRJ7BClCkYF7tNBB17hOw6U7CI+peSOH8Lu97i7Qm/z7vtcB9j0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iqdnpsh2m0gnsgnVuDKODM8WT7CAb+wQjv6fQ/D/LHyVTRude
	Mjl9sz/nxB/idqKKXnXjjvslSQiqnCdDgpDBzpvnVklvqMdxcjQQ3VZSurXCxKLUm4bF4pe+Pai
	k+fhiDWt8
X-Gm-Gg: AZFdTZcGlho3ZVfuPMr4D7LFv8BYe23F/hjrYfpdxCMuPoxxKzeySnNC6nMyMBmt7PO
	wtmvGU3j5mS3OyA45aLHil3RytD6bS2OqLLp2NlGKRJGh7Mv2OQgvcs4axfB2TmoKqyKlqHnzT/
	Vo7wVXYNQuKFJNilwrIdVUCNkwiEctfaS5/9edLjKi6+/PUIBjLRxt+r9lio6I14M7eLbwgqddg
	aIFVW2xcas04kwvFT0i2pMabTo86SzvLFFwkjokbjHkdbdY6nLiIkEKxyLQCxY4df7S+aYAW7J8
	I8j4Evkm0TWSZXJuPz7Ls47YKQh84vyhHyKOlByCTIPhAWQiw1hBvWgf9lKy28Lcfr07pXdlh00
	wS4kV8DvO6JjhQjvNtVU4wycejfPjNxN4SrOJMXBR3gM7LBOria6fTtJ+vx/G8o6ME30gD6WuSo
	dEdQBaiRwSeFLZWnA3Vlx1v4HgtTMhhJaB0Wp5XtQFsrqOK23IG01MakXAfFJ1dIchp5ZMsFLZD
	1/OWqUxT408ySgNQKxOVl/vMSEbnN+xT7oHtGtJW2zZfYU2NxGCHlEW1FmWpYDWZFqqHhlwJNu7
	IcAwf6pWPNMoL1FDMndX/F+XjnvpyAETTd9Ufkah6jW73RbZzbekF1BBbiBByGroUbjQJJgdNAo
	CUa6ENA5WBkQ4
X-Received: by 2002:a05:6402:42c8:b0:6ba:a216:fe0b with SMTP id 4fb4d7f45d1cf-6baa21701bcmr25833744a12.42.1796182395456;
        Tue, 01 Dec 2026 19:33:15 -0800 (PST)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com. [209.85.221.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85ecsm1310861366b.70.2026.12.01.19.33.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:33:14 -0800 (PST)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7255598f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEAEnt1mAEt+eKJznInJjsV+AXfOQefYkMgIRXFl49JuM5IE+Rf88LFlq6MLiNDhEoQrfRdBPEGrabkNOk=@vger.kernel.org
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4aba53215femr77461037f8f.0.1796182392117; Tue, 01 Dec 2026
 19:33:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz> <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:00 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rY8MjsYVc1pfMApwfBa3dTL1XmdAJO64geOmF_RGJsGU68F3WZ0tRhzDs
Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: visionox-rm69299: Move off/sleep DSI
 commands to disable()
To: david@ixit.cz
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	=?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Alexander Martinz <amartinz@shiftphones.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Nov 26, 2026 at 11:57=E2=80=AFAM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:
>
> From: Guido G=C3=BCnther <agx@sigxcpu.org>
>
> With prepare_prev_first set, DRM calls visionox_rm69299_unprepare()
> after the display controller timing engine has been stopped and before
> the DSI host bridge post_disable() resets the video engine. Sending the
> display-off and enter-sleep DCS commands from unprepare() therefore
> causes DSI timeouts on every screen blank/unblank on the SHIFT6mq:
>
> dmesg:
>   msm_dsi ae94000.dsi: [drm:dsi_cmds2buf_tx] *ERROR* wait for video done =
timed out
>   dsi_cmds2buf_tx: cmd dma tx failed, type=3D0x5, data0=3D0x28, len=3D4, =
ret=3D-110
>   panel-visionox-rm69299 ae94000.dsi.0: sending DCS SET_DISPLAY_OFF faile=
d: -110
>
> Move the display-off and enter-sleep DCS commands into a new disable()
> callback so they execute while the DSI link is still active, while
> keeping the power-on and initialization commands in prepare() where the
> link is in LP11 before video starts.
>
> Fixes: 4a92ef0c57df ("drm/panel: visionox-rm69299: Make use of prepare_pr=
ev_first")
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: keep power-on and init commands in prepare() per v1 review]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-visionox-rm69299.c b/drivers/gpu=
/drm/panel/panel-visionox-rm69299.c
> index 4309e04c35c4b..bca1004656e45 100644
> --- a/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> +++ b/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> @@ -184,30 +184,37 @@ static int visionox_rm69299_power_on(struct visiono=
x_rm69299 *ctx)
>  static int visionox_rm69299_power_off(struct visionox_rm69299 *ctx)
>  {
>         gpiod_set_value(ctx->reset_gpio, 0);
>
>         return regulator_bulk_disable(ARRAY_SIZE(visionox_rm69299_supplie=
s),
>                                       ctx->supplies);
>  }
>
> -static int visionox_rm69299_unprepare(struct drm_panel *panel)
> +static int visionox_rm69299_disable(struct drm_panel *panel)
>  {
>         struct visionox_rm69299 *ctx =3D panel_to_ctx(panel);
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
>
>         ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
>
>         mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
>
>         /* 120ms delay required here as per DCS spec */
>         mipi_dsi_msleep(&dsi_ctx, 120);
>
>         mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>
> +       return dsi_ctx.accum_err;

The above should be `return 0;`. The old code didn't consider it a
fatal error if mipi_dsi_dcs_set_display_off_multi() and
mipi_dsi_dcs_enter_sleep_mode_multi() failed. You shouldn't either.
The best you can do is continue on and try to power off.
