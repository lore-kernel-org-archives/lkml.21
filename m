Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138413;
	b=OD2yydlsgPd3Uqp/HvT8oe/sAVQDzYStjOlU1JhJdPr/b9uYTCbwgO7bJyqLTNYXn20/
	 VqHrZYDTPUjGN/MRy5L/p98dkxPDpO9bWPttffrcBnIeZauIVkOfCPle1f6DaykkGnuyJ
	 /r37JcKV7RzKfpWsrQHM+GorYBh29hQqgHYZSg+M5f23XX+Xr371KXWCXUmNAK7C3720c
	 n3oOQFNUXYRwe0c8LvhIeDTgo7pizK3G0D5g3PuwLAMpu6mnRGSbBHLWmSjOXPdI+Ka8n
	 DNhjcA0nqrXAuvMm/sy0TmuVftigTHJinE8QXynnqhvU7/oLJyK3JcQW33bc+vXIUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
	b=NX5fuOxjAamEK6S/6uZ31HIgwZrXNOEJako9Ka4UUNnFyqeRWAaXFX0Po06yEStOGF4n
	 wqxqzLfMkpYlr+cxKeLYLazruX0FT0b5g7pK0DtrHU6bChHXDpqJZs9lMSoLsycY4HWBJ
	 ADdhyzZFYuaSO6DHjYczXsoGwAU6fTMH3OxeoQEz8ooz/lQ16XQJlqrZth+0kx1OsSr5s
	 /a2pq0Gm0RpKLb/AjsX4k2RnqWtWTS6tE3jIljjFLX6L3ASO4JpLwmBcnhbzJjm7ELtK1
	 PAaKD73IXodLOyXPiqqKArUjualwZFJaXqRTUOMV7lGVPMeI6tYcH96LgDKPJ3vpZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoVmXzyD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21579606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21579606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoVmXzyD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9193123f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138411; x=1796743211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=qoVmXzyDv6VgcMkMPFpYI1iFO3ePhcy/fKh2g6fnIlKU9Iz5vUguX6d1+KLsvAR5r9
         0qlGvm1k27a/gPZunPvskkYQg2tVR5ji6xAKcxyQfGrzlcoROdW06jgdpK+AaDnzpi4S
         9wD5GZqNQ+tmI8pz/ayKYMskLtRcdSDZx0t/Y+/dvhP/DMqkbg68Qw3eJiC89Z6T24Mt
         xXWoGbwWXl/Lqts5E9FatcuwCAfG2u+bm206qbxtvaU2YANC7C1wFoDud2R1faGJJqS9
         8vvbrTJM6RSuKXZspMjd7l4IooI6H/Gk0/pjknFbk+hcMZp8A7/diPGX09sODE11xbpF
         BRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138411; x=1796743211;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=iCQyv4JkhxqiUommMbjOj6+aR1LsAe+0h+QN0g8ZGJJeflKqjQWSvVwxio59xKla5/
         QVIKj138lDMNrxgRyUjcnlZe0YAA1pSdVmu5bhDn0hOn07u+MEesydxhuabl/VvEPRjE
         Izy07UiPGopbmZjg3gNSqG2374x/YhpGAjyMjDK8t5Vurf8teR9YHEjLwx7dclxtBVBX
         bOxzkb58bkbVog39zeCiTXuCIIL1FdqfpSn7hesc4YvbGSL5wj6817ceyc4A2fGtDxMR
         clEXnvhZdc3nUhtjiHf25TTAI+QwyLuNrZ00nQylUpZLlrN2W6kfSrtr1a1qku3I26HZ
         Nd6w==
X-Forwarded-Encrypted: i=1; AL+hErHB4rF5+5tiZ9Aiz6xys9Hz4muLmTdWb2RIhcVNYvGdMXMITqJ3b2ESOvB1YjBxcp7Q+kQZHJ8mkRlWI3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fzNNMdNMnBxt4UzcP3pcLaime/KM8w6Yud4hmosMqt0yy5SNj
	4NqBGhFP8tN3shfxKPJe5KBqWMDaw3F2baJCznrjfp4ItAIGOIqDQlg/
X-Gm-Gg: AZFdTZfVpLyEA+HFLu/zcowlWFtScQ1pGMfhr9EJE1N0TvHW/k+Xl/rPznzuMbUmGkj
	iTTd6MsfT+//70hjU5T5byLcWqAWs3FjvgpJFvaqtWcTQNspP3zGn3yx/zcT/Iz9rLUqKrj6xQo
	3aKo2aBxxdTDimxR8mmYzLSB4sIkIFfQMb4cT9/5F0dkL0+xzsNnUXsxAr2qv2W0UHPd53KXCeM
	c5H/UJMenTobGnSMkJ51PipB4xm4WyX7Ym6L0iap7kcaT5XkUvZTzwpXJONWC4XP8yeb1X35TTq
	aBmNfVsDiQuXLSIcdhioY69AnLfOEWH/CQto31v+MLlDw0jc7QgBu5QlhYH1OJF8ISxUhdXTsDf
	JSK5+QAnlAb7ewNSaWp69T8PpeDwouRULxqNdaF/khu4ak/hvauGY05Nd8lPdQVjTxFzh3Gi1EJ
	Ph25zUHDoT1YH6hz+b/qtOBYpW06NxAF2RJa0oDc59pAJu2uHdSV/q1ywhJqSvxjPi5kYUTQIu2
	n+m0T/8eC8sDmV6cwv/4xxNwxCmHgUjJ759yVjFAjJ3uQmzJXQd1ytsHxEOb9HJI7ieYx4GcJ3n
	8aCY6ibeJMHt5wRmsQNtcQO28pTP16Y=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr681796765e9.9.1796138411183;
        Tue, 01 Dec 2026 07:20:11 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70217302f8f.49.2026.12.01.07.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:10 -0800 (PST)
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
Subject: Re: [PATCH v7 19/43] drm/vkms: Introduce config for plane rotation
Date: Tue,  1 Dec 2026 16:19:58 +0100
Message-ID: <aw7lkngdWehz4NzB@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:02PM +0100, Louis Chauvet wrote:
> VKMS driver supports all the rotation on planes, but for testing it can be
> useful to only advertise few of them. This new configuration interface
> will allow configuring the rotation per planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_config_test.c | 53 ++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.c            | 46 +++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.h            | 59 +++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_plane.c             |  5 ++-
>  4 files changed, 161 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> index 1e4ea1863420..dcb29ed8ac4a 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
> +#include <drm/drm_mode.h>
>  #include <kunit/test.h>
>  
>  #include "../vkms_config.h"
> @@ -185,6 +186,12 @@ static void vkms_config_test_default_config(struct kunit *test)
>  			n_possible_crtcs++;
>  		}
>  		KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_supported_rotations(plane_cfg),
> +				DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_default_rotation(plane_cfg),
> +				DRM_MODE_ROTATE_0);
>  	}
>  
>  	/* Encoders */
> @@ -481,6 +488,51 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
>  	vkms_config_destroy(config);
>  }
>  
> +static void vkms_config_test_valid_plane_rotations(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	config = vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	plane_cfg = get_first_plane(config);
> +
> +	/* Valid, no rotation, no reflection */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation is not supported */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, supported rotations must contain at least one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X | DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation must contain exactly one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, multiple rotation bits in default_rotation */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	vkms_config_destroy(config);
> +}
> +
>  static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
>  {
>  	struct vkms_config *config;
> @@ -1003,6 +1055,7 @@ static struct kunit_case vkms_config_test_cases[] = {
>  	KUNIT_CASE(vkms_config_test_get_connectors),
>  	KUNIT_CASE(vkms_config_test_invalid_plane_number),
>  	KUNIT_CASE(vkms_config_test_valid_plane_type),
> +	KUNIT_CASE(vkms_config_test_valid_plane_rotations),
>  	KUNIT_CASE(vkms_config_test_valid_plane_possible_crtcs),
>  	KUNIT_CASE(vkms_config_test_invalid_crtc_number),
>  	KUNIT_CASE(vkms_config_test_invalid_encoder_number),
> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
> index 56ab9ea6e141..d4f15f1c53b0 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -2,8 +2,11 @@
>  
>  #include <linux/slab.h>
>  #include <linux/string_choices.h>
> +#include <linux/log2.h>
>  
> +#include <drm/drm_blend.h>
>  #include <drm/drm_connector.h>
> +#include <drm/drm_mode.h>
>  #include <drm/drm_print.h>
>  #include <drm/drm_debugfs.h>
>  #include <kunit/visibility.h>
> @@ -176,6 +179,35 @@ static bool valid_plane_number(const struct vkms_config *config)
>  	return true;
>  }
>  
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {
> +		drm_info(dev, "Configured supported rotations must contain at least one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if (!is_power_of_2(vkms_config_plane_get_default_rotation(plane_cfg) &
> +			   DRM_MODE_ROTATE_MASK)) {
> +		drm_info(dev, "Configured default rotation must contain exactly one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if ((vkms_config_plane_get_default_rotation(plane_cfg) &
> +	     vkms_config_plane_get_supported_rotations(plane_cfg)) !=
> +	    vkms_config_plane_get_default_rotation(plane_cfg)) {
> +		drm_info(dev, "Configured default rotation is not supported by the plane\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_rotation);
> +
>  static bool valid_planes_for_crtc(const struct vkms_config *config,
>  				  struct vkms_config_crtc *crtc_cfg)
>  {
> @@ -333,6 +365,12 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
>  bool vkms_config_is_valid(const struct vkms_config *config)
>  {
>  	struct vkms_config_crtc *crtc_cfg;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	vkms_config_for_each_plane(config, plane_cfg) {
> +		if (!vkms_config_valid_plane_rotation(config, plane_cfg))
> +			return false;
> +	}
>  
>  	if (!valid_plane_number(config))
>  		return false;
> @@ -394,6 +432,10 @@ static int vkms_config_show(struct seq_file *m, void *data)
>  			seq_printf(m, "\tname=%s\n",
>  				   vkms_config_plane_get_name(plane_cfg) ?
>  				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));
> +			seq_printf(m, "\tdefault rotation=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plane_cfg)));
>  		}
>  
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> @@ -444,6 +486,10 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
>  	if (ret)
>  		goto cleanup_plane_cfg;
>  
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
>  
>  	list_add_tail_rcu(&plane_cfg->link, &config->planes);
> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
> index e428946cb70e..8587a4a28b19 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -54,6 +54,8 @@ struct vkms_config {
>   * @type: Type of the plane. The creator of configuration needs to ensures that
>   *        at least one primary plane is present.
>   * @possible_crtcs: Array of CRTCs that can be used with this plane
> + * @default_rotation: Default rotation that should be used by this plane
> + * @supported_rotation: Rotation that this plane will support
>   * @plane: Internal usage. This pointer should never be considered as valid.
>   *         It can be used to store a temporary reference to a VKMS plane during
>   *         device creation. This pointer is not managed by the configuration and
> @@ -66,6 +68,8 @@ struct vkms_config_plane {
>  
>  	const char *name;
>  	enum drm_plane_type type;
> +	unsigned int default_rotation;
> +	unsigned int supported_rotations;
>  	struct xarray possible_crtcs;
>  	bool default_pipeline;
>  
> @@ -370,6 +374,61 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
>  	plane_cfg->default_pipeline = default_pipeline;
>  }
>  
> +/**
> + * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
> + * @plane_cfg: Plane to get the default rotation from
> + *
> + * Returns:
> + * The default rotation for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_default_rotation(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_set_default_rotation() - Set the default rotation for a plane
> + * @plane_cfg: Plane to set the default rotation to
> + * @default_rotation: New default rotation for the plane
> + */
> +static inline void
> +vkms_config_plane_set_default_rotation(struct vkms_config_plane *plane_cfg,
> +				       unsigned int default_rotation)
> +{
> +	plane_cfg->default_rotation = default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_get_supported_rotations() - Get the supported rotations for a plane
> + * @plane_cfg: Plane to get the supported rotations from
> + *
> + * Returns:
> + * The supported rotations for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_supported_rotations(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->supported_rotations;
> +}
> +
> +/**
> + * vkms_config_plane_set_supported_rotations() - Set the supported rotations for a plane
> + * @plane_cfg: Plane to set the supported rotations to
> + * @supported_rotations: New supported rotations for the plane
> + */
> +static inline void
> +vkms_config_plane_set_supported_rotations(struct vkms_config_plane *plane_cfg,
> +					  unsigned int supported_rotations)
> +{
> +	plane_cfg->supported_rotations = supported_rotations;
> +}
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg);
> +#endif
> +
>  /**
>   * vkms_config_plane_set_name() - Set the plane name
>   * @plane_cfg: Plane to set the name to
> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
> index 35aabec85b33..9545bbd1744f 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -277,8 +277,9 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
>  
>  	drm_plane_helper_add(&plane->base, &vkms_plane_helper_funcs);
>  
> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));
>  
>  	drm_plane_create_color_properties(&plane->base,
>  					  BIT(DRM_COLOR_YCBCR_BT601) |
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
