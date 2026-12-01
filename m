Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145829;
	b=zDPXZ8ChfEj2n/bginlrDd395P5FkedmBqM0RA1KhbHp6pYMSFgy+oDlvSJhIq8SoKjA
	 jXJSuIKeyImsdc22r74Lyx2sywW55CyFCeCnDRsHG4QBNpPJhY22Ke9i0uA3OyJlI7/ko
	 JlsVvmwWqsIYqqVZx6D8Dh7wICj+K20nqj2/7c0vlSjPYL2gBVbv99kN1J5XxeF33fGdY
	 KrbEzeLX9fvMnUaMCjJXpFvkt8wrnnqJ2wx0MiYQ9Om6xECLKA+Gp6rf3rjObscriSspl
	 k65Sjjxw6eJK4pvdisPUmsRLkLYIU2p7Gy/vDByN1Tgf9qzU7E4O7z1twQa/YQayBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
	b=QOB17eNa08tDyiHXvclpq01mi2bX/403s5vRHh6LDlPLQQET0hfd4oPhxkflfx3kzenb
	 FjEK3ggLidy8GP8fEcNaVH/NsYjGMsr8e1NVu1QnYak6XDviVTsxNEPzFLt+HPJO+eF9K
	 whKxqZrb7PqzKHVp+0Sz2dAtD4BE5CUX2sPWJ1IkfeNy1lC5qwewxQFKEXCCuWUP0ulwJ
	 jpUNrcp+Ugy+wUw9k7/PzSk63F94b6eSmdYk+4YAUb2gVQp4BkRJLKn0sS3BZNvsGtRE7
	 dmP5Dd3enXDb3U3tEBtq7oAJ1+oIzKozfn5HyVpCMPDj7nmZuvUjamPz92CJTSEbmAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0t/AzjzY";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AED3606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AED3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t/AzjzY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6591082f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145826; x=1796750626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
        b=0t/AzjzYc96HCXNhv/ngxwJ8o3yt0qukfyIeSPN0Ao/aAQGlhRmJQjQqeBhDGjJfrH
         RiH5I2DUKHQoeJmhCJwKYepY9CTMol/4lSWFh5zBcegOxdT55hjUSrg4zJCP6dto3ZQr
         QdRG1jlk0ebHV6vFa0USYgyu3+jkv817k+THMg+HEb8vM/vosaMcHBVOWjOoMUiUxiZB
         doNetogN4ugA4he5D0mcF8JAlepWFsO3NPek1nWwnYzWsaDk7UdacHtToWLBQaIxBV3S
         Rb4UViITgGdSxjvCW4prD4XjPnnfjH6Ljpay/fmO8ME4G+DvMPceZ/Lsax7eolDOdTO5
         zGig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145826; x=1796750626;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
        b=mtPhGorGwPAfJx6UnOctvXS1OJNBuwTWiFR0w5jNaBdsO09WyRbnOAstc0w/0BDJzn
         OBlWO19UchYO2kk61EzHOyFBx3cKOdJ5tIlMfnwdzgm3GKjny85Tx+/jgxu1eSrdwRE9
         QLilRIyS5GY3KRLoHzWpwPRXqD7xpiGWG4odlcSf0ntVd2iHRXRnOrrWu0tdGX0Klrwx
         PAobhx+dUNYjKbEIZIRBclpP8PK+hCLjDpdh5oBm2cZn6vAM3LJnZnlJUk7XjvpnQ8bK
         oBZTw2GuhnQ+VPEdJFotzxxJHm32/pTUxrEfRGAhksc3Oer4vO4etweUi4u9G8SVO95S
         avyg==
X-Forwarded-Encrypted: i=1; AL+hErE8VvKdKyXNGDGrgnJYR8YuTQqjcw5iMWxk7BDf6Moo+ggknxaP5QNDYZC3yeBs2ZCoHIAa7QYMKdNHS08=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WFnNSLHSBcVcLmRkRPWk8r2y7meH6Sxj0mj/BnpzgOgO8l1ob
	LDJOV9ILpTwC7pq/t3yRovccezbjdgbXJ1ogBjI+MwaNUIaAuwcNsY1t
X-Gm-Gg: AZFdTZdbrL43c2k3XhrZ1qEhrpAycUkjw9QxFZi3XGNJujNtXJ7W0Olau4Yf6f1BDZ3
	LqpR6xTJs2PFpVU7Atlsgl5v2emonAWFU8XoP59Pq56s0vgPAqnia/2BwlFF4aKb7pOSHN1xdIs
	rqVYKGgIlN/ic1jL4hdasWKjx/tBZY5h1UvSlQXDXh8Mb+/UlDBLUoc5VRSXoOcmr9pCT0ysWkm
	06IJLeKsBT4F/s8VylDGVjZY72O9YHwYHYTrBXmQglImbD/DBQSa4oE5Zjm3OtML20nrOJZgu0M
	UhVubtNKVA0QiZ9LfneCCwliU1kRapPHL0SOO9khJ2yD5mDcqSgDbNHz9mPgqXdze29o9MmLPnh
	zGJg+yoFmM0WvilYuCNzM1hldX+hD9Xc6KUsdluosTVAPnYJuOspa4Y4/7g/f/aa9kJXNXc9/FI
	rr2k/eJKoWRoBZL2k626Fs8AkYGUEGSp9UY4qaAK8qqujbwSsDod04Nq9aA+zm4gc/bW85OQSAi
	WmBjzPv/2VSsrymiF1hvnvg7fbgUA/pzcKlPqwfsGMAV5gRF7E8jiXCx8iGfqf7q6T31x0R3fG6
	IqpvPEj9uQ9QVu4FuI1Q67fV4dhBesQ=
X-Received: by 2002:a05:6000:26ca:b0:48d:f14a:9188 with SMTP id ffacd0b85a97d-4abb0f3c225mr69860417f8f.17.1796145826444;
        Tue, 01 Dec 2026 09:23:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm82592970f8f.14.2026.12.01.09.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v7 27/43] drm/vkms: Properly render plane using their zpos
Date: Tue,  1 Dec 2026 18:23:31 +0100
Message-ID: <aw8CiCRgYd-KVyL9@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:10PM +0100, Louis Chauvet wrote:
> Currently planes are rendered in creation order. This is not an issue, but
> with the introduction of new zpos configuration, it is required to
> properly render planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/vkms_composer.c | 15 ++++++++++++---
>  drivers/gpu/drm/vkms/vkms_crtc.c     | 16 ++++++++--------
>  drivers/gpu/drm/vkms/vkms_drv.c      |  2 ++
>  3 files changed, 22 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
> index 7a6a7875520c..4ccca8bd0c5c 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -592,7 +592,8 @@ static void blend(struct vkms_writeback_job *wb,
>  
>  		/* The active planes are composed associatively in z-order. */
>  		for (size_t i = 0; i < n_active_planes; i++) {
> -			blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
> +			if (plane[i])
> +				blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
>  		}
>  
>  		apply_lut(crtc_state, output_buffer);
> @@ -610,9 +611,13 @@ static int check_format_funcs(struct vkms_crtc_state *crtc_state,
>  	struct vkms_plane_state **planes = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!planes[i])
> +			continue;
>  		if (!planes[i]->pixel_read_line)
>  			return -1;
> +	}
>  
>  	if (active_wb && !active_wb->pixel_write)
>  		return -1;
> @@ -625,9 +630,13 @@ static int check_iosys_map(struct vkms_crtc_state *crtc_state)
>  	struct vkms_plane_state **plane_state = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!plane_state[i])
> +			continue;
>  		if (iosys_map_is_null(&plane_state[i]->frame_info.map[0]))
>  			return -1;
> +	}
>  
>  	return 0;
>  }
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
> index 019d7bc90cdc..eaddd8b70494 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -133,9 +133,6 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  		WARN_ON(!plane_state);
>  
> -		if (!plane_state->visible)
> -			continue;
> -
>  		i++;
>  	}
>  
> @@ -144,15 +141,18 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		return -ENOMEM;
>  	vkms_state->num_active_planes = i;
>  
> -	i = 0;
>  	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  
> +		/*
> +		 * normalized_zpos is computed by the DRM core and is unique
> +		 * in the range 0..n_planes-1: use it to index the array.
> +		 */
>  		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);
>  	}
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f73f136e5588..6c88e2a6a890 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -155,6 +155,8 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
>  	dev->mode_config.preferred_depth = 0;
>  	dev->mode_config.helper_private = &vkms_mode_config_helpers;
>  
> +	dev->mode_config.normalize_zpos = true;
> +
>  	return vkms_output_init(vkmsdev);
>  }
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
