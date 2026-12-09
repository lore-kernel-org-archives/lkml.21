Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832452;
	b=oyFXBBmK8wHvnu/GtTWbbLnBXDwLbLIYVw90TIuT45Tu7tLKlplWaYemQj5bHuEjro0K
	 CNNeU/vZJd/EBZPI4oncP6G2VoQrdLXQVVOiz7m/RbEKsgEBGJKZBrK+nhVoBbCbAFwKN
	 rROMMoPKIktblt98wt5ocq/k6rDY5bAuQD0WBuwEoLElis0VKO8Nw7q4/MudnpPvx+idn
	 SF7UvKHHjFjs+5jCsLDf3tDxXsRSiCIoa6PvLG6lfa+sAqHinNKdpeapSlqnKWtDXELSC
	 tkt8o8ArQVUdeqnfGBU2jEenotFfx3QR0+JqWc3E9oywvbvC8utnntOlnAWTSYkX6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=WhszBrvSm8DKUcOvWIHIFcPETlNFlV/1VXi0DRbi6K4=;
	b=exWdie7QBJ2a9ixId1ZG/dVIxflkz7RIXe9afQ8a6YpmLiQf6RQofXyUrqhxfBEtR/wV
	 8R57K11/KiMRswckWq2yBhO3CVPFVjew2X+nIfbXhZ1kbO2fzt57pVIDYbnt9bIeQlS2b
	 eEnS07t+xVXU983uHPb5NPYPr14krt/YaS7QIFseLAykdPSJZ+EaluwEQzE/Hs537Nh0l
	 QdKNsHU6hqUVAWzZasBpg3p42YuUTJziB8DNdZ2A2EYvJArup4YqIX9lFaaIxhRbR/n5k
	 F1P0h+ELdQHywljM8oZLMMvJ5qvYtV5W5hsl8NvZxj4Ef63kND9JiW/nJhL6XlBs7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DU8cXRlF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C53606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DU8cXRlF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso7331945e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832451; x=1797437251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhszBrvSm8DKUcOvWIHIFcPETlNFlV/1VXi0DRbi6K4=;
        b=DU8cXRlFKPpI13wKnzTBAsKO0rRYStojwv+uWNjOji1pHbpjjwf+eQ5iMua0MeFDuA
         fnORZIBgxKxVpzuO5kkNp+YJF6gIjbme/soKuLVUPIgTfMYfE29xlS2/NSIf3EwIIZOy
         T2lEPlGpYGV/OFMZJ8LppgDsQuefUE4U8V5YwPWr6yhXuONtuhdOpGpmN7yw4eXNzfRx
         u7yMfDeUf15edcHTlPBfO9gG0wk6HioBaDsK24Q/lp3gUIZnxChkcaAkZzIcpI2f/jXG
         qTb6UrTXqmrbGx/yxhctK124nb4eqjoWn0sGxGoj08VE+TtIkOhLeoEA0eAT1q6FlywX
         mGqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832451; x=1797437251;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WhszBrvSm8DKUcOvWIHIFcPETlNFlV/1VXi0DRbi6K4=;
        b=z5rFw7rDDqudl12Fa3E+zxn4QjpNcGSgW/BV6nD4W0c4YEYU94mJsu6Ufg6ZTNd+jY
         w+2+w2xZ5LLEJ0ZySiioMcO/fsn0xw7FxVBbQb8KXhctGKJquoT/uglLsFamz56CuxsH
         9Xe/bIQ6i/przKeUXrwR/3+eatjooxd6Vc73ctJiV3O6ciaxGbLjtU2s8vyJY3kS3FAB
         pMHkPEqnH0iZChFFrHeOysrRn4Arti2Lu0kpCIHw38WScVuKPk2XTJwV1IRaptE5i+AR
         5LrCTberWFbwqlcUShKeG8HHsIA6n8KPrcJTUnxZHyfLMmBIcYKi4GQ70RBv6HPNW/WQ
         HZ6w==
X-Forwarded-Encrypted: i=1; AL+hErEJVP1piij41mA0y1Fsryt3HODlR9IEwk5INDGiUf2afq+yCTtbAEkBwIqhMgnRo8ZFdcoXFiLMDjJLfrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MYfLInxTv/ssnFgYrVnPosKi+1HITZZkoXuXt/nqFrLDBk0PI
	nyGT/ts/RohHWMmKrWVVcdJ/M4PPgyh9AOkDw2cnOxO4+Cs4sXWLzSOh
X-Gm-Gg: AZFdTZcs5w56meC6nFDe0T/vZOedZgiZHmr84aJ5zNiPBzmDMQaHNr86NWnM4DwT7GQ
	uTYjXoTjRAn0R138cki+jmui1+5LikitHwjC2MXkIIELxnFD+JIegeV+pOcef6LSTX6v/GXOIjy
	CuxS1ALOcL3OyDZfn00JuzYWyueNyxKlDpi5i20Bdzl/BdRLmyTZWqV4L4HEJOcv8L88R+jThVm
	eZvJ19gRbaT1aXByxKRlcvWvjMUJcU8TCo75UDsp8K3na39LLNpVvDYlMlLDpw0X0xxy9CEnECn
	4Q68QVHgpLS8sjKCDhQZskB6YMFPOtTIlXnn2mjU9JfFdOc+5x6m10ch3lK3K97kxnC0iwc6Z8x
	B8g9hca/8iQIx3LNRh2ONN2xkXtqH7x9kBlxj3CeVptgjxeTeDQOn6WtTMtO3JxDBF0swxgxeKb
	YfXuxWCcdYagJ2IiDSKrRzbNPC70Bj1NQaYvlgIQOQXRkvDNU1xg3zkOg12rADdmysqD6dqbvVC
	kIfNZCJE9lU45ypXpsLFIsfASue5k1cOmGmnx0rzv31ICxR6uxwxSPJmO6fmnJxn0a5dBUDcH/D
	fV6fQ2aqhBZlUC9wmREa7PrZHjKmsEA=
X-Received: by 2002:a05:600c:19d0:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc0ed48d1fmr57239435e9.28.1796832450531;
        Wed, 09 Dec 2026 08:07:30 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02867144csm7295481f8f.22.2026.12.09.08.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:07:30 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Robert Mader <robert.mader@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] drm/vkms: Make LUT test reusable
Date: Wed,  9 Dec 2026 17:07:20 +0100
Message-ID: <axl8rdWp9y2aVKi8@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-3-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com> <20261204145427.221618-3-robert.mader@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 03:53:41PM +0100, Robert Mader wrote:
> Factor out the logic so we can reuse it for other LUTs and, While on it,
> add an average error which will become useful in follow-up commits.
> 
> Signed-off-by: Robert Mader <robert.mader@collabora.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_color_test.c | 32 +++++++++++++++-----
>  1 file changed, 24 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> index c3c61037cb71..c031718b0a41 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> @@ -120,20 +120,36 @@ static void vkms_color_test_linear(struct kunit *test)
>  	}
>  }
>  
> -static void vkms_color_srgb_inv_srgb(struct kunit *test)
> +static void vkms_color_test_inv_lut(struct kunit *test,
> +				    const struct vkms_color_lut *lut,
> +				    const struct vkms_color_lut *inv_lut,
> +				    u16 tolerance_max,
> +				    u16 tolerance_avg)
>  {
> -	u16 srgb, final;
> -	u16 tolerance = 11;
> -	u32 x;
> +	u32 sum = 0;
> +	u16 count = 0;
>  
>  	for (u32 i = 0; i <= 4095; i++) {
> +		u16 tmp, final;
> +		u32 x;
> +
>  		x = i * U16_MAX / 4095;
> -		srgb = apply_lut_to_channel_value(&srgb_eotf, x, LUT_RED);
> -		final = apply_lut_to_channel_value(&srgb_inv_eotf, srgb, LUT_RED);
> +		tmp = apply_lut_to_channel_value(lut, x, LUT_RED);
> +		final = apply_lut_to_channel_value(inv_lut, tmp, LUT_RED);
>  
> -		KUNIT_EXPECT_GE(test, final, (int)x - tolerance);
> -		KUNIT_EXPECT_LE(test, final, (int)x + tolerance);
> +		KUNIT_EXPECT_GE(test, final, (int)x - tolerance_max);
> +		KUNIT_EXPECT_LE(test, final, (int)x + tolerance_max);
> +
> +		sum += abs((int)x - final);
> +		count++;
>  	}
> +
> +	KUNIT_EXPECT_LE(test, sum / count, tolerance_avg);
> +}
> +
> +static void vkms_color_srgb_inv_srgb(struct kunit *test)
> +{
> +	vkms_color_test_inv_lut(test, &srgb_eotf, &srgb_inv_eotf, 11, 0);
>  }
>  
>  #define FIXPT_HALF        (DRM_FIXED_ONE >> 1)
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
