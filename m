Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510395;
	b=YcQOOZl/edjzVld8GU7BcOPMf3gv9jgp7A0I2wwEW0q8TCEh3PQOFiU7/qi+5Bh5WKst
	 7bWG+14uEZr8r0F/klSikdJ0QahzlsBa33oXsHmzppr7rfeaxzKZJnpQMUVDcUvLQZpNc
	 +iBMIaLy1L8a5NxTGH4S6c6W+KPfprCQBGaKNBPuabbg8/VUvUkYsIUvlXudR0WerORHt
	 VmkrJON8fvszcle558r7jyx0x/zGnBeDsYRQugSoU1QVVdE3lu8M87CrixoeiTY6MEBmh
	 AOc8OGMKTGJJxgejX1IMfBD/LIwMb/C/AoYMC+AT9DFmRe6N2kHTsK7tw5u0TpONIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
	b=hv8CEpz1SdfvKANcb6T3AwSpUWXfLZvKSn9BGb2jqQ6glWe72TyJMsFzWQrAt9J2lB2U
	 jest+fF1UyAS4oPxRob/7NzlJQt1yfji2qgo/12G+cDZO1IcBIg2axsVEe6DZfhHCck0T
	 iGS3pV2zt2iMCE81dXILKIeqNTiBmcr6JNiJ4Bq08KByaEEeXuwTGWbbHuVsRh6ZC2Gw1
	 6rDLMqwNpMq/jpmmllq1D22Uxxp6epiaJznUGv9vMY0Ugo1Ydcl0mp+BBTOonmm6A7cdg
	 Pi0Xg99rNNi0v6ah2BvcTRS80jR9xOe8Xzq+w8i69dMnEkrCCrGRT7KM19rffXI3Lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guYey5UY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA056606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA056606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guYey5UY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so5803225e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510393; x=1798115193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=guYey5UYkRlc+gbVpFQxXIYsnWoJEqCkcB5wq40w6uaB2ivviOHduswdeoolnRevLT
         3u8hdw68z6c5SsKc9sAmU1uQrcc547MvWZMHfAhYela3qDOjv1sq5tWQBqkbhjP6oQ4+
         dPUfBiEIydxtbuQuhezhvIXETsSrv5qgZDCtWI+ZNIDfxMYGn2EM1iwf+VqgF7tzghpu
         ILcM7pNHY20otLPl4FzDxAgzHinM1FHQCyebdH7iXbnkaltcJn4QFaekmlp3DtiX2YCX
         7i8l9NspcXJ13rrXnRo2/LNOXzSP+ii21h2oRSlXofrS1T09gsbcqSDNCI7TlaD2vqp0
         vjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510393; x=1798115193;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=xn4DHTZ7p2qTWuSRzoxo7T4WiKwG6p2xWWgKqYg7jgLQA9bZpa2J/lMSkuIULX9BTu
         WBUMEbfEsh0EgBpwH+jV8N93pP1zzsNqFQcna4mi57ucwauhavXGJb8MlZUWEKYmBuE9
         iTJtGP7fKqcjLrIx93fwZ2G2zOUvrIZyYVg8hdlCveS0VBYpK5yshe5KJgvdfOpQSUsp
         IuVLa/3d/SB5md+8AErfKRnCLxj9m5gxTfDbIPY8HOJftNSVrPDVkuoeGB5oJEcNTSu6
         wZva9GkacCtGZKcf1kOd6rpJWv0KUdxbVz9qYgkCII00NTNX4T4iAZwAqQbTktN91olb
         cSbw==
X-Forwarded-Encrypted: i=1; AL+hErG445O6MkE/W6Yw9eSsvEwN5mlpPacCM2URQ58zdoHsdR57r/ObZGUKsN585V9NDcubACqaZmuiRJHZtOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcYdSnC8KxJr0TPLNVWCcqycjaRC/+8Qh4Uvm5YtoJRIw2MFJd
	9zJ0XBs2V1wU9WzoKlkDlWnWn4XC1MPxOBNhzGnbivaG2R3KdePKnE8u
X-Gm-Gg: AZFdTZc44rjYuaglB3AjlEmLCEHzkkmXM+/iep/F/i/c958BwdiqF2J+GZiSh3gdmR0
	RYROELjkLE5Y4TQUDb04cAL/AS/oBgwo/VHoYHX4bjn0SbyqdFRsuZuXVjPuwFeyaXP9fNEfmlX
	h++lLNX8aGd1VlxQ2w4JQNF2qRWGoUqBc/Znuz+nUJuHVPRcCdtX8+Z46wUxs4G8R12z/NuE3pw
	+mMVGquT687snV0Ml9mtDEXHI/Nqy79LuWK37wSJ6pLgUFlSmnQ1r5vx4NXc/+4pNtFl7AaF/1g
	eVL7naGCJDiKMlyi7lj3hdSeSnBn+QAmL9fnLOf2WeuDw8RFhPcq5W9wo8CflHGLIMpTnU3ljbi
	oS/Bkbfa88k5BTaaP5YKbXXAj3zDld67hZNcYSgcXdHusVY/TknacmxQMSImAcXOBOqnFEGr/ia
	0HUlaPiFTMOA0OZ5MIIXfj5HgUG1ozGoreU07ARB3Pc6XLWBqZDmCAtEul3N2ocicMdhig3/bSE
	Qx8Rnj4JSu1UvFiEsBLad6nNOhylL77a0jCXLdMkBj+l2OwyIpsHINbof/xgUlTno85OD9cCNh4
	6tSqeEdsNObYG99zhuChAgXBVICWG2o8JwhymhE3zN5GCR98ZxvF5w==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr32399125e9.25.1797510392944;
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm12613559f8f.32.2026.12.17.04.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>,
	Oded Gabbay <ogabbay@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
Date: Thu, 17 Dec 2026 13:26:14 +0100
Message-ID: <ayPU3gowgWOdwRrv@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org> <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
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

On Wed, Dec 16, 2026 at 11:52:53PM -0600, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>  drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>  
>  	vkms_config_register_debugfs(vkms_device);
>  
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>  	ret = drm_dev_register(&vkms_device->drm, 0);
>  	if (ret)
>  		goto out_devres;
> 
> -- 
> 2.53.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
