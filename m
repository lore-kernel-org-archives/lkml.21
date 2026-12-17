Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508236;
	b=OiiKr2RJ7Zrp8HKrVSnlwOuTJ57hElFVE9E0ohD7U9nvowqe09UuL+kHcZN/LJlZkpAA
	 9oAwhYb3ho4oo/DqKQajf7sR/djLf14xUFSpkj57Vd5F3NwfpOdzAEznmDNnowHWDDven
	 09TiaV6L4R2gNyuSQ6SalzMR/AtBbLFvl7askGzCKkZ0PBLq2VTs7Wlh4Gu87XGI8Xwdu
	 EY2zP//fEZuqLTAQRYGBSzUPvQjXfeHD7hv8N7AWanajn5QGgIWZFkUFbp/3ezneJtuBI
	 A2p4DQghXG7PUh2x4zBmJvbGftm0TUOPOW6cmCi3K1h8txVuuJh1n1k8ogxcYjCnfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=pMO0eZnGBqFsBISDVwadIUhyZ7KhawnIN8XrBH+R4sc=;
	b=IE3bAqtyT93eLLzjXp/QJsS3aL41IWDJ0ipAW/xOZiiVbnW+/l3RniqxCe666YZK6olu
	 jAUltE7pqgB3rUrXhXhqy7pSbHfTjxKa9KdEbhv8M7+EPEpOLZZnj4jFTYf78/EiqPqyv
	 CXGXLjcu0AtwkGsvi2C6+XUlXkiqD87qclJjF3b5ok3kadXHnVTpUn7Nqg1H+ju2/8Mem
	 ZXPlYS6cDwK3h/3seQjIvkWMQPOJV9pQNxKOQvD1pso8JSJMkoaA9AnO+doFWLOea2tD1
	 lPTO3ihHz9B+TXp3vs2Y6uYMWnKXYjzRJgVtfNEDrVBXmR5HPozNwrWPTH24VEKPYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg2jO0dU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671D5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg2jO0dU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so403156f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508234; x=1798113034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMO0eZnGBqFsBISDVwadIUhyZ7KhawnIN8XrBH+R4sc=;
        b=Kg2jO0dU0VgpEPaKznh2OKw/fsGdYKakFj3fJ+3a4fzoz4GpZh8OLwgdkVdjBPItSD
         2B0RQl/Qpk+6w+GFAnTo2iRCh6EQ4De2/AG7uzsWseVwmyeZRrtcZoP41Cypa5Ae+jMM
         sHhN+kR38kN7LSWE5g49A+uJYEHDx/1Z68WufpMh7zWc/CV90MjC73PfT3Zu8VYillok
         mZD3cj9TZsA/lHPuu+jxbO2XECE/gfe12EeoeRFWAvQWi+fttU3K+1xB9fBv2r+KhUF3
         8E8p+uSjBp72t9tdwygeP3U3QUl2o7CF/eO2ICDE+fRnOBBgc+A5t1N2KIRvr+4tS8Kq
         9Efg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508234; x=1798113034;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pMO0eZnGBqFsBISDVwadIUhyZ7KhawnIN8XrBH+R4sc=;
        b=p59d33jnBOdJ3UFQw9bDHPM+x1ZuzsKxIyvcfAZuX+ydNGY7KfrVlvNt+Hu4klpDoG
         NkOgzbS/u35/pXL0l3f2iiYqLS1cpLO8ATlbIKn0Z2gkc/paTxN8BpV5zTm3SFyhav8W
         F5iAHId4cNJYVUhGnmTo5EH6sKR4rhrV7AHveUxRg+QrFppSLQVcntSH9cQpVEMp1Q2Q
         zpNk5lDHD7UaHw4jGnJzMw5K/tJvzpm4nTLbeXRI/1+ttwg0gX0eEC69ja8ic0HMkrmi
         5+Rs3baoR5gL/KTBpEgf7dAlK02A2EnLG1/qagfR9/DAzES71VFZD8Ckkc6JVVz9unCx
         qeTA==
X-Forwarded-Encrypted: i=1; AL+hErHB7Vo8RZpkVGAIm/Thsn3vWhMRv26r0LDLkxoIVa4rL+XZTQt69j69fgbtMHlG0cL4kgE/oOEZcGfXvlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjZwo2uESBE0xIz00goJDygcBrhnRo+ZC1UTxwjoK6cYFN+rlq
	N4olfwBXVm+QnGPIcNIcPXfPn9W3G3s/iO1ZbkXLNkEHodqeap06XanQ
X-Gm-Gg: AZFdTZdtufc6RbIuQEjY/fw3tXCJHPKvjv9nuWI7qutSwq8XkNf7MKvFQS1do/tXida
	hhzdK18fBXmXlxXWtTY6O5qiP9Q0WZCFcHC/mTTKWhTqViy9rHtIhZVYOUMPqBzUhZ/st4sya7n
	kodvIXX2TrEd+CfQj5rC3brrZne0FDQgwjcGEkEfM8PAegW0V9DYLfe70TDEmL8bNSIV7TLaUdV
	enVTps+g4wdKrlDImBfAa1PrZd7e1YE9tsiFRYUfPa+v0n2uJeCumiaj6mK0wJTAZ60JI8uYwUA
	iFxfTX4MjHFtYpYT/awkct/1yZErZiFoQ7G/YBaPgvjoznNdvqr5b+1uHFxHcCSVjIeJ4PdoTAa
	43nTCVEVTHNqv9mw7wnN9z5N4wjpqP9i2ckOSUrKSgJqV4RySnst1wm2jbMzIYRYt/hP2r8WHAJ
	bTueNmflp2V/nj2R6US4HkkcWcN3ct9zxkm+TPy/uVrwCx/yvPZC8Cxiu8anXE6zx21rsJ6RFau
	KUZYIZ0EjW8iJt7HYumOG/Rd5YdYJZpVG3aSBQglfQWaUbjToJeTZyS7aBiJjcT7yoYr3Ql9D2e
	FmAwRs1cluw0JeZWt2eilk41yChZdEP19X3a39Ygi+kSVZaA54LR
X-Received: by 2002:a5d:5c89:0:b0:4eb:33e7:d20c with SMTP id ffacd0b85a97d-4ec1f2a125emr2636680f8f.40.1797508233862;
        Thu, 17 Dec 2026 03:50:33 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm12442487f8f.32.2026.12.17.03.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:50:33 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Linlin Yang <yanglinlin@kylinos.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	Daniel Stone <daniels@collabora.com>,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm: validate plane formats at device registration
Date: Thu, 17 Dec 2026 12:50:26 +0100
Message-ID: <ayPJM0aVc247j9fL@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073256.469112-1-yanglinlin@kylinos.cn>
References: <20261215073256.469112-1-yanglinlin@kylinos.cn>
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

On Tue, Dec 15, 2026 at 03:32:56PM +0800, Linlin Yang wrote:
> drm_format_info() returns NULL for formats without an entry in the
> format table, such as DRM_FORMAT_R16 or DRM_FORMAT_GR88. A driver
> that exposes such a format on a plane without a blend mode property
> crashes at device registration when drm_mode_config_validate()
> dereferences the format info.
> 
> Core already rejects unknown formats at framebuffer creation, but
> never validates the formats that drivers register with a plane. Warn
> about unknown formats in drm_mode_config_validate(), and only report
> the blend-mode warning for formats with format info.
> 
> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
> Suggested-by: Oarora Etimis <oaroraetimis@gmail.com>
> Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
> 
> ---
> Changes in v2:
> - Warn about unknown formats in drm_mode_config_validate(), and skip
>   unknown formats when checking the blend mode, as suggested by
>   review. A plain NULL check would have made the crash disappear but
>   left the invalid format in place unnoticed.
> ---
>  drivers/gpu/drm/drm_mode_config.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
> index 48a56f23dadb..9a6ffd92f11e 100644
> --- a/drivers/gpu/drm/drm_mode_config.c
> +++ b/drivers/gpu/drm/drm_mode_config.c
> @@ -874,8 +874,8 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
>  		return;
>  
>  	for (i = 0; i < plane->format_count; i++) {
> -		fmt = drm_format_info(plane->format_types[i]);
> -		if (fmt->has_alpha) {
> +		fmt = __drm_format_info(plane->format_types[i]);
> +		if (fmt && fmt->has_alpha) {
>  			drm_warn(plane->dev,
>  				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup. Please fix.\n",

Nit: the trailing "Please fix." is redundant and doesn't match the uniform formatting.

If you drop it, feel free to add my R-b! :)


Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
>  				 plane->base.id, plane->name);
> @@ -884,6 +884,20 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
>  	}
>  }
>  
> +static void validate_plane_formats(struct drm_plane *plane)
> +{
> +	u32 i;
> +
> +	for (i = 0; i < plane->format_count; i++) {
> +		if (!__drm_format_info(plane->format_types[i])) {
> +			drm_warn(plane->dev,
> +				 "[PLANE:%d:%s] unknown pixel format %p4cc\n",
> +				 plane->base.id, plane->name,
> +				 &plane->format_types[i]);
> +		}
> +	}
> +}
> +
>  void drm_mode_config_validate(struct drm_device *dev)
>  {
>  	struct drm_encoder *encoder;
> @@ -943,6 +957,7 @@ void drm_mode_config_validate(struct drm_device *dev)
>  		if (plane->type == DRM_PLANE_TYPE_PRIMARY)
>  			num_primary++;
>  
> +		validate_plane_formats(plane);
>  		validate_blend_mode_for_alpha_formats(plane);
>  	}
>  
> -- 
> 2.25.1
> 
