Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138845;
	b=D+9SQ8fjB9jMYDAIbzE7nMi6Ti+SyGXVCd6vraK4Y9eDpm5oV1ileVksiRPQj1cVn15F
	 895NhpPwYPP5KpJDMeAz1C0u5SmJrCbDUc/vhFH9f26ff1o1YeO+qiSidr7TYNZWLdoIn
	 0sDNpdo3PD8gC70Rff8iI4WM35DfEflj8Bq6wqFx5ADnmSZap86QQYmmyBdUDYELOjUXU
	 /QV6kPdgY3BuU1iRD2Cci7HajpmbsFgNFRxlbXy2c7+XwP1QeniYzaG4U6io8W6ePe1vP
	 M43xeHSS/EqqT646h7ZI5QVpzuZzVL15WeMcDKsy2hpmDt8d0b/HOOcpX+vxj6KIF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
	b=da5ff8p7YiY2DX8oUKIsVKsNWyLwqffT1Hln8TjyR179LosZ/ogOT1UpQV/UVZfwh/49
	 1+8Ozieb5uTkS3zByujt9xE/dvtscOW5JTAyY7ovmKv/43SUFCC9qrfNWoAxUEhkEvA4K
	 OjIM3LFuucGcSikRaop2GSe1lgJI/gp7iZ21rXnpfdQ8axWAGahJK3UjcLwTHnggN2PRT
	 AdVlyAxssECulAl02jucTZ8jUNH0uSasQ2vQVaCIBeYPVQZDMwAFUxJ4g2q4Je2tlqeT9
	 0zSge6+LdUq7DntGbLR75uIhf/x12oGJ9JC3LkkTH0yC7nHbs5cqskBPQ4ENRlhbF9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aitINptD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887BC606A685
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887BC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aitINptD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so88826645e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138843; x=1796743643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
        b=aitINptDz5bMF2oPkus/QpZhQtFS44l5EBFaZ0K+XPXkjW0U9ucaVwngUVpA5tr/+x
         O+N4OpmoGVk/HBi/Y2kBtxOcNqSOweeDwUuo0Nbw4VxFVBEY7ptmHrMGxafQMI0My5fx
         UgvCxSbN80raAPJbyYn2yrEZ7QH1iWeH2NdHMzb2ERR5qnyvwLQvIlgBgy/92y6q3Opx
         Eiz/qbEcrm4qcIwz8+szzgMd6HEqdjFOj6XVRr2pPzLb3wh5MtLIY1RZJFOWs+zhp2fB
         MTl4v1KLOSFjqvA96AWzQdQTxvXBd2mNYwIu2BV0/gcrtsjk+LKEQrfu+MOnkrscMxu4
         sosg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138843; x=1796743643;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
        b=Agvtp/nQ0S24bgstEidWHu1VgDjQeem6nWjs4/crfRr0UuhX5wMD5H4oXnCAi3VPsr
         Q4HpMwppSb0tt48kIGrGj8chIkIgmyCfOD0Y+x2khurKezcJOKii3in1j3Z4+Q38jGiD
         2FYHXWHHy7gQwJ9uwhDxb0SJeslKJg8yHQjDWuYfsE/LxjSQgXrndpvO0vPcR3stE4M6
         dCkTCsse8cTzWRAYVWLZN3fM2DAnIWCV+qXLRE5b24rYw2Bm76Niq3aR2CM+TMAWEdcg
         Ty2rH6XkK1L2XQyf05+6qht07cdLUUXmmmZGr8kyzzwrtCyxvem5SKg+/LmHZwJ7pegt
         SzyA==
X-Forwarded-Encrypted: i=1; AL+hErFhPO5MgyZamJmk+Xpzh5B1wdxPv+Ba0tr8IP6XmuIHVb/NKCQEz5bKdVKIxJujajqKHcUTXxH0Jd76c/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Itn41ghSBD1R9zEfhWAyutkvGT6cz+tQNOLPsVOZjMxfupBcM
	8RqG4N+p+peuLlhAbNl1pNw41boZ+DfGilzUktRLHVMDxOPsEDskt8u/
X-Gm-Gg: AZFdTZfx4MEdu/wNVCF1fgdOL+9NUlaCGgkYYjoQEorWkTck7NHFbW8KI0eQZEa5gsQ
	+g/BD+/NpYFvhGr4RFE9vLd1LqO0DyzjA5uFZq/WE9O6Z2ilU/Kr/HO2YUXSaQ2FwhacwLcvqu5
	pgG0/9wqYYeHqcFn9hx7uxbNkImH0woS+DRQzeEjS5xU7Lwcp55Je7lJz6lh+Gh+AJLAuOUX7+s
	CiphI1VDmuvMN7yyizXgq1uRREPkgbOztuCuA0aEXKJ1xL6YAOghQHOKXDCV1LsfZN9rFm5WsAW
	58JlpW7vFel3hE+C0gZ9iwHNLNAobHHS6Hxlxr2GSfR7eVEDf3lBPfaajpFFt7uBBwGAb1WomQc
	O+JApUVR3F+hiZ9juOqQF4kuqFQ18YXkqu38p/3OVmY1XF6Z0O+oq0fKvYsGHbbt1Apeq8QRhsG
	sAb+mEY6Y2CLbMk0A8uUQKo6k3UAXlIOZJ562G0tQeReesgjajYKWRTpZHhICcrM5D7AwJjvqZL
	IxL/DcvUWL5FB6RRAdMd+tPP2CcuQJ0mCxxU40QBVxv/naZ0HP7yhq7P0tLo2wGP4O1Sog2Qbfe
	ozdBt9kSVYsQqarkiOpPwu8TBnShQhM=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr872827585e9.30.1796138842849;
        Tue, 01 Dec 2026 07:27:22 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1366540335e9.0.2026.12.01.07.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:27:22 -0800 (PST)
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
Subject: Re: [PATCH v7 20/43] drm/vkms: Introduce configfs for plane rotation
Date: Tue,  1 Dec 2026 16:27:10 +0100
Message-ID: <aw7nQu7k8VyF426n@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:03PM +0100, Louis Chauvet wrote:
> To allows the userspace to test many hardware configurations, introduce a
> new interface to configure the available rotation per planes. VKMS
> supports any rotation and reflection, so the userspace can choose any
> combination.
> 
> The supported rotations are configured by writing a rotation bitmask to
> the file `supported_rotations` and the default rotation is chosen by
> writing a rotation bitmask to `default_rotation`.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 19 ++++++++
>  Documentation/gpu/vkms.rst              |  7 ++-
>  drivers/gpu/drm/vkms/vkms_configfs.c    | 84 +++++++++++++++++++++++++++++++++
>  3 files changed, 109 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> index 55e4183046ec..07ebb797617d 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -108,6 +108,25 @@ Description:
>  	Plane type. Possible values: 0 - overlay, 1 - primary,
>  	2 - cursor.
>  
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/supported_rotations
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Available rotations for the plane, as a bitmask:
> +	0x01 - no rotation, 0x02 - rotate 90°, 0x04 - rotate 180°,
> +	0x08 - rotate 270°, 0x10 - reflect x, 0x20 - reflect y.
> +	The value may be written in decimal or hexadecimal (with
> +	a 0x prefix) and is read back as a decimal number.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/default_rotation
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Default rotation presented to userspace, using the same
> +	bit values as supported_rotations. The value must contain
> +	exactly one rotation bit; reflection bits may be set in
> +	addition.
> +
>  What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
>  Date:		Nov 2025
>  Contact:	dri-devel@lists.freedesktop.org
> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 1e79e62a6bc4..610305483716 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst
> @@ -87,10 +87,15 @@ Start by creating one or more planes::
>  
>    sudo mkdir /config/vkms/my-vkms/planes/plane0
>  
> -Planes have 1 configurable attribute:
> +Planes have 3 configurable attributes:
>  
>  - type: Plane type: 0 overlay, 1 primary, 2 cursor (same values as those
>    exposed by the "type" property of a plane)
> +- supported_rotations: Available rotation for a plane, as a bitmask: 0x01 no rotation,
> +  0x02 rotate 90°, 0x04 rotate 180°, 0x08 rotate 270°, 0x10 reflect x, 0x20 reflect y
> +  (same values as those exposed by the "rotation" property of a plane)
> +- default_rotation: Default rotation presented to the userspace, same values as
> +  supported_rotations.
>  
>  Continue by creating one or more CRTCs::
>  
> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
> index bbfc0c8a922c..5c62797627c1 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -322,10 +322,94 @@ static ssize_t plane_type_store(struct config_item *item, const char *page,
>  	return (ssize_t)count;
>  }
>  
> +static ssize_t plane_supported_rotations_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_supported_rotations;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock)
> +		plane_supported_rotations = vkms_config_plane_get_supported_rotations(plane->config);
> +
> +	return sprintf(page, "%u\n", plane_supported_rotations);
> +}
> +
> +static ssize_t plane_supported_rotations_store(struct config_item *item,
> +					       const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +	/* Should at least provide one rotation */
> +	if (!(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_rotations(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
> +static ssize_t plane_default_rotation_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_default_rotation;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		plane_default_rotation = vkms_config_plane_get_default_rotation(plane->config);
> +	}
> +
> +	return sprintf(page, "%u\n", plane_default_rotation);
> +}
> +
> +static ssize_t plane_default_rotation_store(struct config_item *item,
> +					    const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +
> +	/* Should contain exactly one rotation */
> +	if (!is_power_of_2(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_default_rotation(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
>  CONFIGFS_ATTR(plane_, type);
> +CONFIGFS_ATTR(plane_, supported_rotations);
> +CONFIGFS_ATTR(plane_, default_rotation);
>  
>  static struct configfs_attribute *plane_item_attrs[] = {
>  	&plane_attr_type,
> +	&plane_attr_supported_rotations,
> +	&plane_attr_default_rotation,
>  	NULL,
>  };
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
