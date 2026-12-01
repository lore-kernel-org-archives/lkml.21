Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133348;
	b=cSRLr8koCGBfKtfgPPBico7TTMTmpiRLLqAHLGa8VyMSlVkWNkpZDKA8KZgoUSm/s9JU
	 RympJ55agXg9iDc+KGAyON+s9qc/L71W6YqlJRMo3p3wm5Ih4Z8GgaJXOT1/KGTrlOK7e
	 iNt9DRF1NP2A7XQxYyzrr0kZh9KeZ1Z4AthknUJJGv1tmUi7sFtoc485RowKUur3B/qga
	 S4YkOqOC/yqgSL8wM712B0V4YyTaKm3lZ7DDHXvAmzcKfOe5tFYpdjtd5R2Es3kAQarbJ
	 +eSkQJSb61lpDWWgeaXQlAhYsBi6uwLSa7bGi3fWxm0M6s9AzntAQpJ5UC2XGeMWuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133348;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
	b=HYxFVasBAEgg1REY0z4CKBkwFemImSFOeXR0Mo0e3FUPgRMs7XoDy8FXKtJ4+VzEcjvE
	 gkMzHwDyb5ISSVG+Vylh1LaISp6F5Oic73RssL+RHNMS7WoEbNa66rFzQqOcXQVyGNs+8
	 dLhYLBSzjXZngXpTPQgql5gF5e8PW0k4riqqvbC/9vnONrkxhm7ln26ISqeCsRsqX96Xt
	 iWAkeJX71uKrVUYpD13jRYRoypckQMltfimLWwxucz/rqslJwdvEcf5wC8u6L0ScIR8BE
	 ZA5Lf1+7ZxiI5Se09AU1v4eeZHu8XsDKkAufv6u2awdP71Xr7iDhiG0rQx+wjMYdktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnlxFNzB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oWjsdLA3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1644606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1644606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnlxFNzB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oWjsdLA3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796133345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
	b=TnlxFNzBt4d/gkqG6o9eciNN4ZaiXhXFKT4IUmtzc6hykOh8AkBwePINTefShKuvMMBEKc
	mDjT1XSei/xKZf89jamyCbpwrTsoPLFFJvZwGkBwFlrFSdLIb8PgN5eB4l6/XlMLYiuFAH
	G/M3iFGRjxGRqO7uFG4ZoeFvBaeUMLM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-Si2SqsSJOQWSe90AD2jfmw-1; Tue, 1 Dec 2026 13:55:44 +0000
X-MC-Unique: Si2SqsSJOQWSe90AD2jfmw-1
X-Mimecast-MFC-AGG-ID: Si2SqsSJOQWSe90AD2jfmw_1796133343
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so5380509f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796133343; x=1796738143; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
        b=oWjsdLA341dAkwATpzNhm3Ey5SaWGA9EmX7oaY5K/DxIxI8aDfcLXhY6EpckBtcfI9
         RnS9QL04+u9qGVVlP6SVjNfBz5r5mRhdp9+mZeuD0k9nkgX3f+rcwjpY7Yffc3Y9RI1u
         4wNRXoiEFL2cEnqmXz8q9X6LjkybIB3sMaafMRXv4OG3fQkIFiWhS6BQ2zQrxjsL4RRx
         T9rPYilw81Tq7+jmQyH5kxyTiX+4LPWCQjLxhQjgUPetpQTX5MGNrGkmFRb3GxN84BhT
         QEM9FaDWINTMKWarjwWTbUueRpgweMFzsF+BdBGuqjJdYLOzFFZRLy0tkpnFPliBN1Xp
         TQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133343; x=1796738143;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
        b=fCe/+BdqJZ+LxyU7jdAStvoT73hdZgAu0wX72czDtci5AH47aIXwnGLsYDcvY9K3mN
         7c2zhKbIY22UiNgu/zN0+dY02AjJ53C/lpBMi87XnrPu9eCSYu6Ssi/xIkDDU/bP+oaT
         NSwJUSTPoVIrvdvDlyq24AwTpLxGBO8MJYFOla6EKpJfCjZ0f827Y60e3g3x2RjKRR5m
         55lpnMaLkKjI6phlwKz/8BxbefT75X22dps9uyoYCkWiqcutjNbSdbzSZEvFkJmLgFrd
         rMQ2wiHaobBn2QSO48YO8OTsi2wLIkFNzn7IY0YONyvc+LREjpA83FzYK1IKnz8aU9f8
         4qoA==
X-Forwarded-Encrypted: i=1; AL+hErG5SfL8xwlJPAUm9hRpQ1kU/yc22+jNTrBcGgkuPczSId0fFP8FtAw8G+GIOq+s9iW0yH/LYivtYLVN6GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TXQXo+3lul/+JJAAGuSy6SVMitCC+OF6PJEMKAN5nbmPK6nO9
	gXV0aYuMV9yXCMQwjr2p/CdZIAmnL8KA5RfYviriVL7DPP9wu9lKwEAxunKhQs+T/CRx4csUZBs
	AFElgbQtiO1iZ4ED+lQszFrGT08XcSCU9n1hnctmm8KJSs+lR5zeFMP3gd5+rJzGl+Ek855LfhQ
	==
X-Gm-Gg: AZFdTZfIQtYqyV20gjfx7NHdc/zRBrnVv0g8iOKyI8EDUM+A4LWCSw3HuAlfP11Pp32
	8tZy/okFT6dvnqq45gYI3g7+Gg+sSuCFBeOHYXTZRJIitxrd/n0FswOGOwz68KCYP9bZZ/bvzOb
	iTdoaxKoX6y/pH/D1btOnf+YS695ovCn1keRbVt8dGI3RQY0z3lG78+PVzZc3ExBKq2Dj1t2kCN
	xmsMq0EtESPUHS59a2KQTSQiBwj+Wwy0/QAbTfc+V7gQnoVJQZP8AUyAigRNhf/W2VKYaPeoh0q
	IMO5mYFmWcBVmsmfshZofQa0AMek6CGEB/CvDQnH7ouGD8edfwPGXzB6kI/30x6Ncj4eBRf4tjT
	57LQbStB6gNqk/ik072G5qhL93Yz21pqERD/HnEPKu6b941ELQJ3aVlvEwnTEvPAvobPPHgSCKz
	6ganMyX6FoWDlheRKsEXZ2l1dj+sKn/e3zGx3JsmE=
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4abaac57bf5mr68286657f8f.3.1796133342829;
        Tue, 01 Dec 2026 05:55:42 -0800 (PST)
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4abaac57bf5mr68286578f8f.3.1796133342184;
        Tue, 01 Dec 2026 05:55:42 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm73317503f8f.8.2026.12.01.05.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:55:41 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 1/5] drm/verisilicon: disable the output before
 enabling it
In-Reply-To: <20261118153448.375639-2-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-2-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:55:40 +0100
Message-ID: <xlv133shqf4z.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

Hello,

> When either of the RUNNING bits are set, change to some timing
> parameters won't take effect.
>
> This will lead to failure of the first modeset done by the kernel, if
> the bootloader sets a different mode and keeps the display running
> before it.
>
> Flip these RUNNING bits off before setting it on to fix this problem.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/gpu/drm/verisilicon/vs_bridge.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/verisilicon/vs_bridge.c
> index 3a5091c0ac2c0..c9b1422be16d9 100644
> --- a/drivers/gpu/drm/verisilicon/vs_bridge.c
> +++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
> @@ -162,6 +162,14 @@ static void vs_bridge_enable_common(struct vs_crtc *crtc,
>  			VSDC_DISP_PANEL_CONFIG_DE_EN |
>  			VSDC_DISP_PANEL_CONFIG_DAT_EN |
>  			VSDC_DISP_PANEL_CONFIG_CLK_EN);
> +
> +	/* Disable it first to prevent stale hardware state */
> +	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_START,
> +			  VSDC_DISP_PANEL_START_MULTI_DISP_SYNC |
> +			  VSDC_DISP_PANEL_START_RUNNING(output));
> +	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_CONFIG(output),
> +			  VSDC_DISP_PANEL_CONFIG_RUNNING);
> +

I'm not familiar with this hardware but the patch seems to be doing what
is mentioned in the commit message.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
